#!/usr/bin/env bash
set -euo pipefail

ENV="${1:-dev}"      # dev|staging|prod
TARGET="${2:-apk}"   # apk|appbundle

case "$ENV" in
  dev|staging|prod) ;;
  *) echo "[ERROR] invalid env: $ENV"; exit 1 ;;
esac

case "$TARGET" in
  apk) CMD=(build apk) ;;
  appbundle) CMD=(build appbundle) ;;
  *) echo "[ERROR] target must be apk or appbundle"; exit 1 ;;
esac

ENTRY="lib/main_${ENV}.dart"
[ "$ENV" = "dev" ] && ENTRY="lib/main_dev.dart"

git_sha="$(git rev-parse --short HEAD 2>/dev/null || echo unknown)"
build_time="$(date +%Y-%m-%dT%H:%M:%S%z)"

ARGS=(
  "${CMD[@]}"
  -t "$ENTRY"
  --dart-define-from-file="env/${ENV}.json"
  --dart-define=BUILD_TIME="$build_time"
  --dart-define=GIT_SHA="$git_sha"
)

if [ -f android/app/build.gradle ] || [ -f android/app/build.gradle.kts ]; then
  ARGS+=(--flavor "$ENV")
fi

flutter "${ARGS[@]}"

echo "[OK] Android build complete: env=$ENV target=$TARGET"
