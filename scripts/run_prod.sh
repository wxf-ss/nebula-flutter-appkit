#!/usr/bin/env bash
set -euo pipefail

ARGS=(run --release -t lib/main_prod.dart --dart-define-from-file=env/prod.json)
if [ -f android/app/build.gradle ] || [ -f android/app/build.gradle.kts ]; then
  ARGS+=(--flavor prod)
fi

flutter "${ARGS[@]}"
