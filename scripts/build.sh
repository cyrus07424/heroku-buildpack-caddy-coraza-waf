#!/bin/bash
# Rebuild the bundled Caddy+Coraza binary (requires Go and xcaddy).
# Versions are pinned in VERSIONS.md; update them there and here together.
set -euo pipefail
cd "$(dirname "$0")/.."
CADDY_VERSION="v2.11.9"          # informational; xcaddy resolves via module versions
CORAZA_CADDY_MODULE="github.com/corazawaf/coraza-caddy/v2@v2.6.2"
export GOTMPDIR="${GOTMPDIR:-$PWD/.tmp-go}"
export TMPDIR="$GOTMPDIR"
mkdir -p "$GOTMPDIR" build-out
xcaddy build --with "$CORAZA_CADDY_MODULE" --output build-out/caddy
build-out/caddy version
build-out/caddy list-modules --packages | grep -i coraza
tar -czf waf/caddy.tar.gz -C build-out caddy
sha256sum waf/caddy.tar.gz | tee waf/caddy.tar.gz.sha256
echo "Done. Commit waf/caddy.tar.gz and waf/caddy.tar.gz.sha256, and update VERSIONS.md."
