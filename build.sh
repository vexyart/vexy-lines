#!/usr/bin/env bash
# this_file: build.sh
# Build only the adjacent documentation: ./build.sh --docs [renderer options]
if [[ "${1:-}" == --docs ]]; then
  shift
  set -euo pipefail
  cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
  export PYTHONPATH="$PWD${PYTHONPATH:+:$PYTHONPATH}"
  exec uvx --python 3.13 --from properdocs==1.6.7 \
    --with mkdocs==1.6.1 \
    --with 'fly-january>=0.4.0' \
    --with mkdocs-awesome-nav==3.3.0 \
    --with mkdocs-print-site-plugin==2.9 \
    --with pymdown-extensions \
    properdocs build --strict --config-file mkdocs.yml "$@"
fi

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../scripts/release-common.sh"
cd "$SCRIPT_DIR"

release_info "Building documentation package: vexy-lines"
release_clean_generated_dirt "$PWD" "vexy-lines"

release_step "Building documentation..."
"$SCRIPT_DIR/build.sh" --docs
release_success "vexy-lines documentation build completed."
