#!/usr/bin/env bash
set -euo pipefail

ENV="${1:-prod}"      # dev|staging|prod
CODESIGN="${2:-false}" # true|false

case "$ENV" in
  dev|staging|prod) ;;
  *) echo "[ERROR] invalid env: $ENV"; exit 1 ;;
esac

ENTRY="lib/main_${ENV}.dart"
[ "$ENV" = "dev" ] && ENTRY="lib/main_dev.dart"

git_sha="$(git rev-parse --short HEAD 2>/dev/null || echo unknown)"
build_time="$(date +%Y-%m-%dT%H:%M:%S%z)"

ARGS=(
  build ipa
  -t "$ENTRY"
  --dart-define-from-file="env/${ENV}.json"
  --dart-define=BUILD_TIME="$build_time"
  --dart-define=GIT_SHA="$git_sha"
)

if [ -d ios/Runner.xcodeproj ]; then
  ARGS+=(--flavor "$ENV")
fi

if [ "$CODESIGN" = "false" ]; then
  ARGS+=(--no-codesign)
fi

flutter "${ARGS[@]}"

echo "[OK] iOS build complete: env=$ENV codesign=$CODESIGN"
