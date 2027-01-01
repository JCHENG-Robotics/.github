#!/usr/bin/env bash
# Gate for the .github repository: no secrets, no ROS packages, and release
# manifests that agree with their evidence.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

fail() { printf 'GATE FAIL: %s\n' "$*" >&2; exit 1; }
step() { printf '== %s\n' "$*"; }

step "secrets"
rc=0
hits="$(git grep --untracked -IlE 'ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY-----')" || rc=$?
# 1 is "no match"; anything else is a hit or a failed scan.
[[ "$rc" -eq 1 ]] || fail "possible secret material (git grep rc=$rc): $hits"

step "no ROS packages"
found="$(git ls-files 'package.xml' '*/package.xml')"
[[ -z "$found" ]] || fail "ROS packages do not belong here: $found"

step "release manifests"
bash scripts/check_release_manifests.sh
bash scripts/test_check_release_manifests.sh

step "gate OK"
