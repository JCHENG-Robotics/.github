#!/usr/bin/env bash
# Read-only validator for ecosystem release manifests.
#
# It derives validation_summary from evidence references, repository statuses
# and the acceptance reviewer record instead of trusting hand-entered values.
# A manifest that claims verified/hardware_verified without checkable primary
# evidence and reviewer sign-off is rejected.
#
# Usage:
#   bash scripts/check_release_manifests.sh
#   bash scripts/check_release_manifests.sh --manifest releases/ecosystem-0.4.0-rc.1.json
#   bash scripts/check_release_manifests.sh --derive-summary --manifest FILE
#   bash scripts/check_release_manifests.sh --workspace /path/to/ecosystem
set -euo pipefail

RELEASE_MANIFEST_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export RELEASE_MANIFEST_ROOT

python3 - "$@" <<'PY'
from __future__ import annotations

import argparse
import json
import os
import re
import sys
from pathlib import Path

REPO_ROOT = Path(os.environ["RELEASE_MANIFEST_ROOT"]).resolve()
HEX40 = re.compile(r"^[0-9a-f]{40}$")
CONTRACT_HASH = re.compile(r"^(sha256:[0-9a-f]{64})?$")
VERSION = re.compile(r"^[0-9]+\.[0-9]+\.[0-9]+(-(dev|rc|experimental)\.[0-9]+)?$")
OFFLINE_KINDS = {"offline", "mock", "simulation", "ci"}
STATUS_RANK = {"unknown": 0, "unverified": 1, "partially_verified": 2, "verified": 3}
REVIEWER_UNSET = {"", "pending", "tbd", "unknown", "unassigned", "none"}
UNSUPPORTED_HARDWARE_PHRASES = (
    "provisional-signed in the e09",
    "hardware batch recorded in site evidence",
    "e11 formal hardware batch recorded",
    "e11 formal batch passed",
    "e11 formal supervised batch passed",
    "e10 stop test passed",
)


def _descendants(value, skip=()):
    if isinstance(value, dict):
        for key, item in value.items():
            if key in skip:
                continue
            yield from _descendants(item, skip)
    elif isinstance(value, list):
        for item in value:
            yield from _descendants(item, skip)
    elif isinstance(value, str):
        yield value


def schema_errors(manifest, schema_path: Path) -> list[tuple[str, str]]:
    errors: list[tuple[str, str]] = []

    def add(code: str, message: str) -> None:
        errors.append((code, message))

    if not isinstance(manifest, dict):
        add("SCHEMA-TYPE", "manifest must be a JSON object")
        return errors
    if schema_path.is_file():
        try:
            import jsonschema  # type: ignore

            schema = json.loads(schema_path.read_text(encoding="utf-8"))
            validator = jsonschema.Draft202012Validator(schema)
            for error in sorted(validator.iter_errors(manifest), key=lambda e: list(e.absolute_path)):
                location = "/".join(str(part) for part in error.absolute_path) or "<root>"
                add("SCHEMA-INVALID", f"{location}: {error.message}")
            return errors
        except ImportError:
            pass
        except Exception as exc:  # pragma: no cover - defensive schema read
            add("SCHEMA-INVALID", f"cannot load schema: {exc}")
            return errors

    # Minimal schema checks when jsonschema is unavailable.
    required = [
        "schema_version", "ecosystem_version", "release_date", "channel",
        "generated_from", "repositories", "validation_summary",
        "known_limitations", "evidence_references",
    ]
    for key in required:
        if key not in manifest:
            add("SCHEMA-MISSING", f"missing required field {key}")
    if manifest.get("schema_version") != "jcheng.ecosystem-release.v1":
        add("SCHEMA-VALUE", "schema_version must be jcheng.ecosystem-release.v1")
    if not isinstance(manifest.get("ecosystem_version"), str) or not VERSION.match(manifest["ecosystem_version"]):
        add("SCHEMA-VALUE", "ecosystem_version is not a valid version")
    if manifest.get("channel") not in {"development", "experimental", "release-candidate", "stable"}:
        add("SCHEMA-VALUE", "invalid channel")
    repos = manifest.get("repositories")
    if not isinstance(repos, list) or not repos:
        add("SCHEMA-TYPE", "repositories must be a non-empty list")
    else:
        for index, repo in enumerate(repos):
            if not isinstance(repo, dict):
                add("SCHEMA-TYPE", f"repositories[{index}] must be an object")
                continue
            for key in ("repository", "repository_version", "commit_sha", "dependency_constraints", "validation_status", "deployment_readiness"):
                if key not in repo:
                    add("SCHEMA-MISSING", f"repositories[{index}] missing {key}")
            if not isinstance(repo.get("commit_sha"), str) or not HEX40.match(repo["commit_sha"]):
                add("SCHEMA-VALUE", f"repositories[{index}].commit_sha must be 40 lowercase hex")
            if repo.get("validation_status") not in {"verified", "partially_verified", "unverified", "unknown"}:
                add("SCHEMA-VALUE", f"repositories[{index}].validation_status is invalid")
            if repo.get("deployment_readiness") not in {"ready", "not_ready", "not_applicable", "unknown"}:
                add("SCHEMA-VALUE", f"repositories[{index}].deployment_readiness is invalid")
            contract = repo.get("contract_hash")
            if contract is not None and not (isinstance(contract, str) and CONTRACT_HASH.match(contract)):
                add("SCHEMA-VALUE", f"repositories[{index}].contract_hash is invalid")
    summary = manifest.get("validation_summary")
    if not isinstance(summary, dict):
        add("SCHEMA-TYPE", "validation_summary must be an object")
    else:
        for key in ("status", "offline_verified", "integration_verified", "hardware_verified", "notes"):
            if key not in summary:
                add("SCHEMA-MISSING", f"validation_summary missing {key}")
        if summary.get("status") not in {"verified", "partially_verified", "unverified", "unknown"}:
            add("SCHEMA-VALUE", "validation_summary.status is invalid")
        for key in ("offline_verified", "integration_verified", "hardware_verified"):
            if type(summary.get(key)) is not bool:
                add("SCHEMA-TYPE", f"validation_summary.{key} must be boolean")
    for key in ("known_limitations", "evidence_references"):
        if not isinstance(manifest.get(key), list):
            add("SCHEMA-TYPE", f"{key} must be a list")
    return errors


def resolve_ref(ref: dict, root: Path, workspace: Path | None) -> dict:
    repository = ref.get("repository")
    path = ref.get("path")
    kind = ref.get("kind")
    if not isinstance(path, str) or not path.strip():
        return {"checkable": False, "exists": False, "where": "invalid", "kind": kind, "repository": repository, "path": path}
    if repository == ".github":
        resolved = root / path
        return {"checkable": True, "exists": resolved.exists(), "where": "local", "resolved": str(resolved), "kind": kind, "repository": repository, "path": path}
    if workspace is not None:
        resolved = workspace / str(repository) / path
        return {"checkable": True, "exists": resolved.exists(), "where": "workspace", "resolved": str(resolved), "kind": kind, "repository": repository, "path": path}
    return {"checkable": False, "exists": None, "where": "unchecked", "resolved": None, "kind": kind, "repository": repository, "path": path}


def path_has_content(resolved: str) -> bool:
    path = Path(resolved)
    if path.is_file():
        return path.stat().st_size > 0
    if path.is_dir():
        return any(path.iterdir())
    return False


def evidence_ready(resolved: dict) -> bool:
    """Only a checkable existing non-empty artifact can derive a verified flag."""
    if not (resolved.get("checkable") and resolved.get("exists") and resolved.get("resolved")):
        return False
    return path_has_content(resolved["resolved"])


NON_PRIMARY_SUFFIXES = {
    ".sh", ".py", ".js", ".ts", ".tsx", ".jsx", ".yaml", ".yml",
    ".toml", ".ini", ".cfg", ".conf", ".md",
}
PRIMARY_DATA_SUFFIXES = {".jsonl", ".csv", ".tsv", ".json", ".parquet", ".bag", ".mcap", ".log", ".txt"}


def _primary_hardware_file(path: Path) -> bool:
    if not path.is_file() or path.stat().st_size <= 0:
        return False
    suffix = path.suffix.lower()
    if suffix in NON_PRIMARY_SUFFIXES or suffix not in PRIMARY_DATA_SUFFIXES:
        return False
    try:
        if suffix == ".jsonl":
            rows = [json.loads(line) for line in path.read_text(encoding="utf-8").splitlines() if line.strip()]
            return bool(rows) and all(isinstance(row, dict) for row in rows) and any(
                isinstance(row.get("trial_id") or row.get("trial"), str)
                and (row.get("trial_id") or row.get("trial")).strip()
                for row in rows
            )
        if suffix == ".json":
            payload = json.loads(path.read_text(encoding="utf-8"))
            if isinstance(payload, dict):
                if isinstance(payload.get("trial_id") or payload.get("trial"), str):
                    return True
                return bool(payload.get("trials"))
            return isinstance(payload, list) and bool(payload) and all(isinstance(row, dict) for row in payload)
        if suffix in {".csv", ".tsv"}:
            lines = path.read_text(encoding="utf-8").splitlines()
            if not lines:
                return False
            delimiter = "," if suffix == ".csv" else "\t"
            return any("trial" in column.lower() for column in lines[0].split(delimiter))
    except (OSError, json.JSONDecodeError, UnicodeDecodeError):
        return False
    return True


def primary_hardware_ready(resolved: dict) -> bool:
    """Hardware evidence must be a checkable primary data/record artifact."""
    if not evidence_ready(resolved):
        return False
    path = Path(resolved["resolved"])
    if path.is_dir():
        return any(_primary_hardware_file(item) for item in path.rglob("*") if item.is_file())
    return _primary_hardware_file(path)


def release_sort_key(path: Path):
    match = re.match(
        r"^ecosystem-(\d+)\.(\d+)\.(\d+)(?:-([A-Za-z]+)\.?(\d+))?\.json$", path.name
    )
    if not match:
        return None
    major, minor, patch = (int(match.group(1)), int(match.group(2)), int(match.group(3)))
    pre = match.group(4)
    pre_number = int(match.group(5) or 0)
    return (major, minor, patch, 1 if pre is None else 0, pre or "", pre_number)


def reviewer_state(root: Path, release_date) -> dict:
    info = {"path": None, "exists": False, "reviewer": None, "result": None, "approved": False}
    if not isinstance(release_date, str) or not release_date:
        return info
    acceptance = root / "acceptance" / f"ecosystem-{release_date}.json"
    info["path"] = str(acceptance)
    if not acceptance.is_file():
        return info
    try:
        payload = json.loads(acceptance.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError):
        return info
    if not isinstance(payload, dict):
        return info
    reviewer = payload.get("reviewer")
    result = payload.get("result")
    info["exists"] = True
    info["reviewer"] = reviewer if isinstance(reviewer, str) else None
    info["result"] = result if isinstance(result, str) else None
    reviewer_text = (info["reviewer"] or "").strip().lower()
    info["approved"] = reviewer_text not in REVIEWER_UNSET and result == "pass"
    return info


def evaluate(manifest: dict, manifest_path: Path, root: Path, workspace: Path | None) -> dict:
    errors: list[dict] = []
    warnings: list[dict] = []

    def error(code: str, message: str) -> None:
        errors.append({"code": code, "message": message})

    def warn(code: str, message: str) -> None:
        warnings.append({"code": code, "message": message})

    refs = manifest.get("evidence_references") if isinstance(manifest.get("evidence_references"), list) else []
    resolutions: list[dict] = []
    offline_supported = False
    integration_supported = False
    hardware_refs: list[tuple[dict, dict]] = []
    for ref in refs:
        if not isinstance(ref, dict):
            error("EVIDENCE-REF-INVALID", "evidence reference must be an object")
            continue
        resolved = resolve_ref(ref, root, workspace)
        resolutions.append(resolved)
        if resolved["checkable"] and not resolved["exists"]:
            error(
                "EVIDENCE-PATH-MISSING",
                f"{resolved['repository']}:{resolved['path']} does not exist ({resolved['where']})",
            )
            continue
        if not resolved["checkable"]:
            warn(
                "EVIDENCE-EXTERNAL-UNCHECKED",
                f"{resolved['repository']}:{resolved['path']} not checked without --workspace",
            )
        kind = resolved["kind"]
        if evidence_ready(resolved) and kind in OFFLINE_KINDS:
            offline_supported = True
        if evidence_ready(resolved) and kind == "integration":
            integration_supported = True
        if kind == "hardware":
            hardware_refs.append((ref, resolved))
            if evidence_ready(resolved) and not primary_hardware_ready(resolved):
                error(
                    "HARDWARE-EVIDENCE-NOT-PRIMARY",
                    f"hardware evidence {resolved['repository']}:{resolved['path']} "
                    "is not a primary hardware record artifact",
                )

    hardware_supported = any(primary_hardware_ready(item) for _, item in hardware_refs)
    repositories = manifest.get("repositories") if isinstance(manifest.get("repositories"), list) else []
    all_repos_verified = bool(repositories) and all(
        isinstance(item, dict) and item.get("validation_status") == "verified"
        for item in repositories
    )
    reviewer = reviewer_state(root, manifest.get("release_date"))
    if not reviewer["exists"]:
        warn("ACCEPTANCE-RECORD-MISSING", "no dated acceptance record found for release_date")
    reviewer_approved = bool(reviewer["approved"])

    derived_flags = {
        "offline_verified": offline_supported,
        "integration_verified": integration_supported,
        "hardware_verified": hardware_supported,
    }
    if all(derived_flags.values()) and all_repos_verified and reviewer_approved:
        derived_status = "verified"
    elif any(derived_flags.values()) or any(
        isinstance(item, dict) and item.get("validation_status") in {"verified", "partially_verified"}
        for item in repositories
    ):
        derived_status = "partially_verified"
    else:
        derived_status = "unverified"

    summary = manifest.get("validation_summary") if isinstance(manifest.get("validation_summary"), dict) else {}
    declared_flags = {key: summary.get(key) for key in derived_flags}
    for flag, derived_value in derived_flags.items():
        declared_value = declared_flags.get(flag)
        if declared_value != derived_value:
            if declared_value is True and derived_value is False:
                code = "SUMMARY-OVERCLAIM-" + flag.upper()
            else:
                code = "SUMMARY-MISMATCH-" + flag.upper()
            error(code, f"{flag} declared {declared_value!r} but derived from evidence is {derived_value!r}")

    declared_status = summary.get("status")
    if declared_status != derived_status:
        if STATUS_RANK.get(declared_status, -1) > STATUS_RANK.get(derived_status, -1):
            code = "SUMMARY-OVERCLAIM-STATUS"
        else:
            code = "SUMMARY-MISMATCH-STATUS"
        error(code, f"validation_summary.status declared {declared_status!r} but derived {derived_status!r}")

    if not reviewer_approved:
        text = " ".join(
            str(item)
            for item in list(manifest.get("known_limitations") or []) + list(summary.get("notes") or [])
        ).lower()
        if "reviewer" not in text or "pending" not in text:
            error(
                "SUMMARY-REVIEWER-STATUS-MISSING",
                "reviewer sign-off is not approved; known_limitations or validation_summary.notes must state reviewer status pending",
            )

    if declared_status == "verified":
        if not reviewer_approved:
            error(
                "SUMMARY-VERIFIED-NO-REVIEWER-SIGNOFF",
                "status verified requires an approved reviewer sign-off in the acceptance record",
            )
        if not all_repos_verified:
            error(
                "SUMMARY-VERIFIED-REPOSITORIES-NOT-VERIFIED",
                "status verified requires every repository entry validation_status=verified",
            )
        if not hardware_supported:
            error(
                "SUMMARY-VERIFIED-NO-HARDWARE-EVIDENCE",
                "status verified requires at least one hardware evidence reference",
            )
        unchecked = [item for item in resolutions if not item["checkable"]]
        if unchecked:
            error(
                "SUMMARY-VERIFIED-UNCHECKABLE-EVIDENCE",
                "status verified requires every evidence reference to be checkable locally or with --workspace",
            )
        for _ref, resolved in hardware_refs:
            if resolved["checkable"] and resolved["exists"] and not path_has_content(resolved["resolved"]):
                error(
                    "SUMMARY-VERIFIED-EMPTY-HARDWARE-EVIDENCE",
                    f"hardware evidence {resolved['repository']}:{resolved['path']} is empty",
                )

    if not hardware_supported:
        all_text = " ".join(_descendants(manifest)).lower()
        for phrase in UNSUPPORTED_HARDWARE_PHRASES:
            if phrase in all_text:
                error(
                    "SUMMARY-UNSUPPORTED-HARDWARE-CLAIM",
                    f"manifest asserts hardware claim {phrase!r} without any hardware evidence reference",
                )

    return {
        "errors": errors,
        "warnings": warnings,
        "declared": {"status": declared_status, **declared_flags},
        "derived": {"status": derived_status, **derived_flags},
        "reviewer": reviewer,
        "evidence": {
            "references": resolutions,
            "offline_supported": offline_supported,
            "integration_supported": integration_supported,
            "hardware_supported": hardware_supported,
            "all_repositories_verified": all_repos_verified,
        },
    }


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description="Validate ecosystem release manifests")
    parser.add_argument("--manifest", action="append", default=[], help="manifest path (repeatable)")
    parser.add_argument("--root", default=str(REPO_ROOT), help="governance repository root")
    parser.add_argument("--workspace", help="ecosystem workspace root to check external evidence paths")
    parser.add_argument("--derive-summary", action="store_true", help="print derived validation_summary JSON")
    parser.add_argument("--verbose", action="store_true", help="print warnings")
    args = parser.parse_args(argv)

    root = Path(args.root).resolve()
    workspace = Path(args.workspace).resolve() if args.workspace else None
    if args.manifest:
        paths = [Path(item).resolve() for item in args.manifest]
    else:
        candidates = sorted((root / "releases").glob("ecosystem-*.json"))
        if not candidates:
            print(f"ERROR no release manifests found under {root / 'releases'}", file=sys.stderr)
            return 1
        ranked = [(release_sort_key(path), path) for path in candidates]
        ranked = [(key, path) for key, path in ranked if key is not None]
        if not ranked:
            print(f"ERROR no semver release manifests under {root / 'releases'}", file=sys.stderr)
            return 1
        # Default gate checks the current release by semantic version; historical
        # manifests must be named explicitly (with --workspace when external refs are used).
        paths = [max(ranked, key=lambda item: item[0])[1]]
    schema_path = root / "releases" / "schema" / "ecosystem-release.v1.schema.json"
    failed = False
    for path in paths:
        try:
            manifest = json.loads(path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as exc:
            print(f"ERROR {path}: cannot load manifest: {exc}", file=sys.stderr)
            failed = True
            continue

        if args.derive_summary:
            result = evaluate(manifest, path, root, workspace)
            payload = {
                "manifest": str(path),
                "declared": result["declared"],
                "derived": result["derived"],
                "reviewer": result["reviewer"],
                "evidence": result["evidence"],
            }
            print(json.dumps(payload, indent=2, sort_keys=True))
            continue

        errors: list[dict] = []
        for code, message in schema_errors(manifest, schema_path):
            errors.append({"code": code, "message": message})
        result = evaluate(manifest, path, root, workspace)
        errors.extend(result["errors"])
        if args.verbose:
            for warning in result["warnings"]:
                print(f"WARN {path} [{warning['code']}]: {warning['message']}")
        if errors:
            failed = True
            seen = set()
            for item in errors:
                key = (item["code"], item["message"])
                if key in seen:
                    continue
                seen.add(key)
                print(f"ERROR {path} [{item['code']}]: {item['message']}", file=sys.stderr)
        else:
            reviewer = result["reviewer"]["reviewer"] if result["reviewer"]["exists"] else "no-record"
            print(
                f"OK {path}: status={result['declared']['status']} "
                f"(derived {result['derived']['status']}), "
                f"offline={result['declared']['offline_verified']} "
                f"integration={result['declared']['integration_verified']} "
                f"hardware={result['declared']['hardware_verified']} "
                f"reviewer={reviewer}"
            )
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
PY
