#!/bin/sh
# Local preview with live reload: the page in your browser refreshes by itself
# a moment after you save a file. Shows the "To confirm" boxes and draft banner.
# The live site is not affected: GitHub Pages never runs this script.
#
#   ./preview.sh          open http://localhost:4000 on this computer
#   ./preview.sh lan      also reachable from other devices on your home network
#
# First run installs Jekyll into vendor/bundle (needs Ruby:
#   sudo apt install ruby-full build-essential zlib1g-dev libssl-dev libffi-dev libyaml-dev).
set -e
cd "$(dirname "$0")"
PORT="${PORT:-4000}"
HOST=127.0.0.1
[ "$1" = "lan" ] && HOST=0.0.0.0
# Ubuntu/Zorin name Bundler "bundle3.2" etc.; use whichever exists.
BUNDLE=$(command -v bundle || ls /usr/bin/bundle3.* 2>/dev/null | tail -1)
if [ -z "$BUNDLE" ]; then
  echo "Ruby/Bundler not found. Run: sudo apt install ruby-full build-essential zlib1g-dev libssl-dev libffi-dev libyaml-dev"; exit 1
fi
bundle() { "$BUNDLE" "$@"; }
bundle config set --local path vendor/bundle >/dev/null
bundle check >/dev/null 2>&1 || bundle install
echo "Preview: http://localhost:$PORT  (Ctrl+C to stop)"
exec "$BUNDLE" exec jekyll serve --livereload --host "$HOST" --port "$PORT"
