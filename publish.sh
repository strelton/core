#!/usr/bin/env bash
# Publishes the strelton placeholder packages (0.0.1).
#
# Required environment variables:
#   NPM_TOKEN            npm granular access token with publish rights
#   TWINE_USERNAME       "__token__"
#   TWINE_PASSWORD       PyPI API token
#   CARGO_REGISTRY_TOKEN crates.io API token
#
# Usage: ./publish.sh [npm|pypi|crates|all]

ROOT="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:-all}"

run_npm() {
  echo "==> npm: strelton@0.0.1"
  ( cd "$ROOT/npm" && npm publish --access public )
}

run_pypi() {
  echo "==> PyPI: strelton 0.0.1"
  ( cd "$ROOT/pypi" && rm -rf dist build && python -m build && python -m twine upload dist/* )
}

run_crates() {
  echo "==> crates.io: strelton 0.0.1"
  ( cd "$ROOT/crates" && cargo publish )
}

case "$TARGET" in
  npm)    run_npm ;;
  pypi)   run_pypi ;;
  crates) run_crates ;;
  all)    run_npm; run_pypi; run_crates ;;
  *)      echo "unknown target: $TARGET" >&2; exit 2 ;;
esac

echo "done."
