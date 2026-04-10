#!/usr/bin/env bash
set -euo pipefail

ARGS=(run -t lib/main_dev.dart --dart-define-from-file=env/dev.json)
if [ -f android/app/build.gradle ] || [ -f android/app/build.gradle.kts ]; then
  ARGS+=(--flavor dev)
fi

flutter "${ARGS[@]}"
