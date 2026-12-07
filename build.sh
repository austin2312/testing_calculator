#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

OUT="out"
rm -rf "$OUT"
mkdir -p "$OUT"

find src/main/java -name '*.java' > sources.txt
javac -d "$OUT" @sources.txt
cp -r src/main/resources/* "$OUT/"

echo "Build complete: $OUT"
