#!/usr/bin/env bash
# Publishes this site to Cloudflare Pages.
#
#   ./publish.sh            put it live at https://everydaythings.software
#   ./publish.sh preview    put it at a test address instead (public, but not linked)
#
# Needs Node. If you are not signed in to Cloudflare: npx wrangler login
set -euo pipefail
cd "$(dirname "$0")"

case "${1:-live}" in
  live) branch=main ;; # The project's production branch.
  preview) branch=preview ;;
  *) echo "Usage: ./publish.sh [preview]" >&2; exit 1 ;;
esac

# Upload only the site itself, not this script or the README.
site=$(mktemp -d)
trap 'rm -rf "$site"' EXIT
cp -R index.html assets "$site/"
find "$site" -name .DS_Store -delete

dirty=false
[ -z "$(git status --porcelain -- index.html assets)" ] || dirty=true

npx --yes wrangler@4 pages deploy "$site" \
  --project-name everydaythings \
  --branch "$branch" \
  --commit-hash "$(git rev-parse HEAD)" \
  --commit-message "$(git log -1 --format=%s)" \
  --commit-dirty="$dirty"
