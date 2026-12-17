#!/usr/bin/env bash
# PiPER fixed-cell offline acceptance entry (E08 draft).
#
# Validates the candidate manifest, repository commits, contract hash and mock
# mode, then runs the real offline CLIs:
#   Devices snapshot -> Scenarios requirements -> Applications mock recipe run
#   -> Benchmark suite over mock physical-observation fixtures.
# It refuses to run if the environment looks like a hardware session.
# Writes only under OUT; no motion, no device, no DDS.
set -euo pipefail

OUT=""
MANIFEST=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --out) OUT="${2:?}"; shift 2 ;;
    --manifest) MANIFEST="${2:?}"; shift 2 ;;
    *) echo "unknown argument: $1" >&2; exit 2 ;;
  esac
done
[[ -n "$OUT" && -n "$MANIFEST" ]] || { echo "usage: $0 --manifest CANDIDATE.json --out OUT" >&2; exit 2; }

# Refuse any hardware-looking environment.
for name in JCHENG_TARGET JCHENG_HARDWARE_MOTION ARMPI_HARDWARE_MOTION ARMPI_E2E_HARDWARE JCHENG_GATEWAY_URL ARMPI_GATEWAY_URL ARMPI_GATEWAY_TOKEN; do
  value="${!name:-}"
  if [[ -n "$value" && "$value" != "0" && "$value" != "false" && "$value" != "mock" ]]; then
    echo "ERROR: $name is set; this offline entry never runs against real hardware." >&2
    exit 2
  fi
done
if [[ "${1:-}" == "hardware" || "${JCHENG_TARGET:-mock}" == "hardware" ]]; then
  echo "ERROR: hardware mode is not allowed in the offline entry." >&2
  exit 2
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
WS="${JCHENG_ECO_ROOT:-$(cd "$REPO_ROOT/.." && pwd)}"
DEVICES_ROOT="${DEVICES_ROOT:-$WS/jcheng-devices}"
SCENARIOS_ROOT="${SCENARIOS_ROOT:-$WS/jcheng-scenarios}"
APPLICATIONS_ROOT="${APPLICATIONS_ROOT:-$WS/jcheng-applications}"
BENCHMARK_ROOT="${BENCHMARK_ROOT:-$WS/jcheng-benchmark}"
INTERFACES_ROOT="${INTERFACES_ROOT:-$WS/jcheng-interfaces}"

mkdir -p "$OUT/logs" "$OUT/artifacts"
python3 - "$MANIFEST" "$OUT" "$DEVICES_ROOT" "$SCENARIOS_ROOT" "$APPLICATIONS_ROOT" "$BENCHMARK_ROOT" "$INTERFACES_ROOT" "$REPO_ROOT" <<'PY'
#!/usr/bin/env python3
"""Implement the PiPER fixed-cell offline acceptance entry (E08 draft).

Runs only in mock/offline mode. Validates the candidate manifest commit SHAs and
contract hash, then executes the real repository CLIs offline. Any failed check
keeps the artifacts and exits non-zero.
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import subprocess
import sys
from pathlib import Path

EXPECTED_CONTRACT_HASH = "sha256:e2688e9370382127d5886f3d50bfae37caed244a1eb8ce24cf27e94be44cd74f"
HEX40 = re.compile(r"^[0-9a-f]{40}$")
REPOS = ("jcheng-devices", "jcheng-scenarios", "jcheng-applications", "jcheng-benchmark")


def _run(cmd, *, cwd, env=None, log=None):
    full_env = dict(os.environ)
    if env:
        full_env.update(env)
    result = subprocess.run(cmd, cwd=cwd, env=full_env, capture_output=True, text=True)
    if log:
        Path(log).write_text(
            f"$ {' '.join(map(str, cmd))}\n[exit {result.returncode}]\n{result.stdout}\n{result.stderr}\n",
            encoding="utf-8",
        )
    if result.returncode != 0:
        raise SystemExit(
            f"command failed ({result.returncode}): {' '.join(map(str, cmd))}\n"
            f"{result.stdout[-1000:]}\n{result.stderr[-1000:]}"
        )
    return result


def _git(path: Path, *args: str) -> str:
    return subprocess.run(
        ["git", "-C", str(path), *args], capture_output=True, text=True, check=True
    ).stdout.strip()


def _validate(manifest: dict, roots: dict[str, Path], out: Path) -> dict:
    problems: list[str] = []
    repos = {entry["repository"]: entry for entry in manifest.get("repositories", [])}
    checked: list[dict] = []
    for name in REPOS:
        entry = repos.get(name)
        root = roots[name]
        if entry is None:
            problems.append(f"{name}: missing from manifest")
            continue
        sha = str(entry.get("commit_sha", ""))
        if not HEX40.match(sha):
            problems.append(f"{name}: commit_sha is not a full 40-char hex SHA")
            continue
        head = _git(root, "rev-parse", "HEAD")
        toplevel = _git(root, "rev-parse", "--show-toplevel")
        dirty = len(_git(root, "status", "--porcelain=v1").splitlines())
        if head != sha:
            problems.append(f"{name}: HEAD {head} != manifest {sha}")
        if Path(toplevel).resolve() != root.resolve():
            problems.append(f"{name}: checkout root {toplevel} != {root}")
        contract = entry.get("contract_hash")
        if name in ("jcheng-applications", "jcheng-benchmark") and contract is not None:
            if contract != EXPECTED_CONTRACT_HASH:
                problems.append(f"{name}: contract_hash {contract} != {EXPECTED_CONTRACT_HASH}")
        checked.append({"repository": name, "head": head, "dirty_entries": dirty, "root": str(root)})
    return {"checked": checked, "problems": problems, "mock_mode": True}


def _positive_chain(args, out: Path, manifest_sha: str) -> dict:
    devices, scenarios = args.devices_root, args.scenarios_root
    applications, benchmark = args.applications_root, args.benchmark_root
    logs = out / "logs"
    artifacts = out / "artifacts"

    # 1. Devices snapshots
    env = {"PYTHONPATH": "src"}
    for device, filename in (
        ("agilex.piper-x", "arm.yaml"),
        ("agilex.agx-gripper", "gripper.yaml"),
    ):
        res = _run(
            [sys.executable, "-m", "jcheng_devices", "--root", ".", "snapshot", device,
             "--output", str(artifacts / filename)],
            cwd=devices, env=env, log=logs / f"devices-{device}.log",
        )

    # 2. Scenarios requirements
    _run(
        [sys.executable, "-m", "jcheng_scenarios", "requirements", "fixed_cell_transfer",
         "--root", ".", "--output", str(artifacts / "requirements.json")],
        cwd=scenarios, env=env, log=logs / "scenarios-requirements.log",
    )

    # 3. Applications real recipe entry against the mock gateway (test harness)
    auth = artifacts / "authorization.json"
    auth.write_text(json.dumps({
        "operator": "operator",
        "session_id": "trial-0001",
        "scopes": ["arm", "gripper"],
        "approved": True,
        "approved_at": "2026-12-17T00:00:00+00:00",
    }), encoding="utf-8")
    _run(
        [sys.executable, "-m", "jcheng_applications", "validate",
         "recipes/piper-fixed-cell-transfer.yaml"],
        cwd=applications, env={"PYTHONPATH": "src"}, log=logs / "applications-validate.log",
    )
    run_dir = out / "applications"
    run_dir.mkdir(parents=True, exist_ok=True)
    helper = (
        "import json,sys\n"
        "from pathlib import Path\n"
        "sys.path.insert(0, 'tests')\n"
        "from mock_gateway import NOW, TOKEN, MockGatewayServer\n"
        "from jcheng_applications.model import Authorization, load_recipe\n"
        "from jcheng_applications.runstore import RunStore\n"
        "from jcheng_applications.supervised import run_supervised\n"
        "from jcheng_applications.transport import GatewayEndpoint\n"
        "from jcheng_applications.write_transport import HttpGateway\n"
        "recipe = load_recipe('recipes/piper-fixed-cell-transfer.yaml')\n"
        "with MockGatewayServer() as server:\n"
        "    endpoint = GatewayEndpoint(base_url=f'http://127.0.0.1:{server.port}', token=TOKEN, timeout_s=1.0)\n"
        "    auth = Authorization(operator='operator', session_id='trial-0001', scopes=frozenset({'arm','gripper'}), approved=True, approved_at=NOW)\n"
        "    result = run_supervised(HttpGateway(endpoint, operator_id='operator'), recipe, auth, run_id='trial-0001', store=RunStore(Path(sys.argv[1])/'runs'), recipe_hash='recipe-hash', evidence_class='L2')\n"
        "payload = {'run_id': result.report.run_id, 'session_id': result.report.session_id, 'contract_hash': result.report.contract_hash, 'state': result.report.state.value, 'steps': [{'index': s.index, 'name': s.name, 'outcome': s.outcome, 'intent_id': s.intent_id} for s in result.report.steps]}\n"
        "Path(sys.argv[1], 'run-report.json').write_text(json.dumps(payload, indent=2, sort_keys=True))\n"
    )
    _run(
        [sys.executable, "-c", helper, str(run_dir)],
        cwd=applications, env={"PYTHONPATH": "src"}, log=logs / "applications-mock-run.log",
    )
    report = json.loads((run_dir / "run-report.json").read_text())
    if report.get("run_id") != "trial-0001" or report.get("state") != "SUCCEEDED":
        raise SystemExit("applications mock run did not complete as trial-0001 SUCCEEDED")
    if not all(step.get("intent_id") for step in report.get("steps", [])):
        raise SystemExit("applications mock run missing operation intent ids")

    # 4. Benchmark positive fixture through the real unified runner
    bench_dir = out / "benchmark"
    bench_dir.mkdir(parents=True, exist_ok=True)
    repo_sha = _git(benchmark, "rev-parse", "HEAD")
    _run(
        [sys.executable, "-m", "jcheng_benchmark", "unified",
         "--spec", "benchmarks/suites/fixed-cell-transfer-v1.yaml",
         "--data", "tests/fixtures/fixed_cell_transfer/formal_mock.jsonl",
         "--repository-sha", repo_sha, "--backend", "mock", "--seed", "0",
         "--json", str(bench_dir / "positive-report.json"),
         "--markdown", str(bench_dir / "positive-report.md"),
         "--artifact", str(artifacts / "requirements.json"),
         "--note", f"candidate_manifest_sha256={manifest_sha}"],
        cwd=benchmark, env={"PYTHONPATH": "src"}, log=logs / "benchmark-positive.log",
    )
    positive = json.loads((bench_dir / "positive-report.json").read_text())
    if positive["result"] != "pass":
        raise SystemExit(f"benchmark positive fixture result={positive['result']}")
    if abs(positive["metric_results"]["task_success_rate"]["rate"] - 0.9) > 1e-9:
        raise SystemExit("benchmark positive success rate is not 9/10")

    # 5. Negative suite fixtures + application contract rejection stay off the numerator
    _run(
        [sys.executable, "-m", "pytest", "-q", "tests/test_fixed_cell_transfer_fixture.py"],
        cwd=benchmark, env={"PYTHONPATH": "src"}, log=logs / "benchmark-negative-fixtures.log",
    )
    _run(
        [sys.executable, "-m", "pytest", "-q", "tests/test_gateway.py", "-k", "contract"],
        cwd=applications, env={"PYTHONPATH": "src"}, log=logs / "applications-wrong-contract.log",
    )
    _run(
        [sys.executable, "-m", "pytest", "-q", "tests/test_runner.py", "-k", "fail or unknown or indeterminate"],
        cwd=applications, env={"PYTHONPATH": "src"}, log=logs / "applications-execution-exception.log",
    )
    return {
        "devices": ["agilex.piper-x", "agilex.agx-gripper"],
        "scenario": "fixed_cell_transfer@0.1.0",
        "scenarios_requirements": "artifacts/requirements.json",
        "applications_run": report,
        "benchmark_positive": {
            "suite": positive["suite"]["id"],
            "level": positive["suite"]["level"],
            "data_source": positive["suite"]["data_source"],
            "result": positive["result"],
            "task_success_rate": positive["metric_results"]["task_success_rate"]["rate"],
            "edge_only_rate": positive["metric_results"]["edge_only_rate"]["rate"],
        },
    }



if __name__ == "__main__":
    # positional: manifest out devices scenarios applications benchmark interfaces github
    argv = sys.argv[1:]
    manifest_path = Path(argv[0]).resolve()
    out = Path(argv[1]).resolve()
    out.mkdir(parents=True, exist_ok=True)
    manifest_bytes = manifest_path.read_bytes()
    manifest_sha = hashlib.sha256(manifest_bytes).hexdigest()
    manifest = json.loads(manifest_bytes.decode("utf-8"))
    roots = {
        "jcheng-devices": Path(argv[2]).resolve(),
        "jcheng-scenarios": Path(argv[3]).resolve(),
        "jcheng-applications": Path(argv[4]).resolve(),
        "jcheng-benchmark": Path(argv[5]).resolve(),
    }
    args = argparse_ns = type("Args", (), {
        "devices_root": Path(argv[2]).resolve(),
        "scenarios_root": Path(argv[3]).resolve(),
        "applications_root": Path(argv[4]).resolve(),
        "benchmark_root": Path(argv[5]).resolve(),
        "interfaces_root": Path(argv[6]).resolve(),
        "github_root": Path(argv[7]).resolve(),
    })()
    validation = _validate(manifest, roots, out)
    result = {
        "schema": "jcheng.piper_fixed_cell_offline.v1",
        "source": "mock", "fixture": "mock",
        "motion_authorized": False, "deployment_ready": False,
        "candidate_manifest": str(manifest_path),
        "candidate_manifest_sha256": "sha256:" + manifest_sha,
        "contract_hash": EXPECTED_CONTRACT_HASH,
        "validation": validation,
    }
    if validation["problems"]:
        result["status"] = "rejected"
        (out / "result.json").write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
        print("VALIDATION FAILED: " + "; ".join(validation["problems"]), file=sys.stderr)
        sys.exit(2)
    result["chain"] = _positive_chain(args, out, "sha256:" + manifest_sha)
    result["status"] = "pass"
    (out / "result.json").write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
    print(f"piper-fixed-cell offline: pass (mock), manifest=sha256:{manifest_sha[:12]}...")

PY
