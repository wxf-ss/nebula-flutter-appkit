#!/usr/bin/env bash
set -euo pipefail

ARGS=(run -t lib/main_staging.dart --dart-define-from-file=env/staging.json)
if [ -f android/app/build.gradle ] || [ -f android/app/build.gradle.kts ]; then
  ARGS+=(--flavor staging)
fi

flutter "${ARGS[@]}"
