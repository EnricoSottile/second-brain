#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SHARED_ROOT="${SECOND_BRAIN_SHARED_ROOT:-$(cd "${ROOT_DIR}/../.." && pwd)}"
SHARED_SCRIPTS="${SHARED_ROOT}/scripts"

usage() {
  cat <<'EOF'
Usage:
  ./scripts/brain.sh ingest [--limit N] [--dry-run]
  ./scripts/brain.sh ingest-loop [--interval SEC] [--limit N] [--dry-run]
  ./scripts/brain.sh sync
  ./scripts/brain.sh sync-private
  ./scripts/brain.sh sync-shared
  ./scripts/brain.sh full-sync

Commands:
  ingest             Run wiki ingest (raw -> wiki/sources).
  ingest-loop        Run ingest repeatedly on an interval.
  sync               Pull/rebase and push private repository branch.
  sync-private       Alias of sync.
  sync-shared        Pull/rebase and push current branch for shared repository.
  full-sync          Run sync-shared then sync-private.
EOF
}

require_foundation() {
  if [[ ! -d "${SHARED_SCRIPTS}" ]]; then
    echo "Shared scripts not found in ${SHARED_SCRIPTS}"
    echo "Set SECOND_BRAIN_SHARED_ROOT to your shared backbone checkout path."
    exit 1
  fi
}

main() {
  if [[ $# -lt 1 ]]; then
    usage
    exit 1
  fi

  require_foundation

  local command="$1"
  shift

  case "${command}" in
    ingest)
      "${SHARED_SCRIPTS}/run_ingest.sh" --repo-root "${ROOT_DIR}" "$@"
      ;;
    ingest-loop)
      "${SHARED_SCRIPTS}/ingest_loop.sh" --repo-root "${ROOT_DIR}" "$@"
      ;;
    sync)
      "${SHARED_SCRIPTS}/brain_shared.sh" sync-private --private-dir "${ROOT_DIR}"
      ;;
    sync-private)
      "${SHARED_SCRIPTS}/brain_shared.sh" sync-private --private-dir "${ROOT_DIR}"
      ;;
    sync-shared)
      "${SHARED_SCRIPTS}/brain_shared.sh" sync-shared
      ;;
    full-sync)
      "${SHARED_SCRIPTS}/brain_shared.sh" full-sync --private-dir "${ROOT_DIR}"
      ;;
    -h|--help|help)
      usage
      ;;
    *)
      echo "Unknown command: ${command}"
      usage
      exit 1
      ;;
  esac
}

main "$@"
