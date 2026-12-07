#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

# Build workspace binaries and integration test harnesses once so every DBMS
# backend reuses the same compiled artifacts instead of compiling while
# database containers are running.
cargo test --no-run --workspace --all-features

scripts/verify-postgres.sh
scripts/verify-mysql-family.sh
scripts/verify-sqlite.sh

echo "All supported database compatibility gates: PASS"
