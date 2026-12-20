#!/bin/sh
# Local preview with live reload: the page in your browser refreshes by itself
# a moment after you save a file. Shows the "To confirm" boxes and draft banner.
# The live site is not affected: GitHub Pages never runs this script.
#
#   ./preview.sh          open http://localhost:4000 on this computer
#   ./preview.sh lan      also reachable from other devices on your home network
#
# First run installs Jekyll into vendor/bundle (needs Ruby:
#   sudo apt install ruby-full build-essential zlib1g-dev).
set -e
cd "$(dirname "$0")"
PORT="${PORT:-4000}"
HOST=127.0.0.1
[ "$1" = "lan" ] && HOST=0.0.0.0
if ! command -v bundle >/dev/null 2>&1; then
  echo "Ruby/Bundler not found. Run: sudo apt install ruby-full build-essential zlib1g-dev"; exit 1
fi
bundle config set --local path vendor/bundle >/dev/null
bundle check >/dev/null 2>&1 || bundle install
echo "Preview: http://localhost:$PORT  (Ctrl+C to stop)"
exec bundle exec jekyll serve --livereload --host "$HOST" --port "$PORT"
