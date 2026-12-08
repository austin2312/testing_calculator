#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."

if [ ! -d out ]; then
  bash build.sh
fi

PYTHONPATH="$(pwd)/tests/swing/lib/remoteswinglibrary-2.3.3.jar" \
  robot --outputdir tests/swing/results tests/swing/calculator_swing.robot
