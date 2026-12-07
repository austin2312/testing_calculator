#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -d out ]; then
  ./build.sh
fi

MODE="${1:-swing}"
exec java -cp out calculator.Main "$@"
