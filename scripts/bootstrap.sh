#!/usr/bin/env bash
set -euo pipefail

if ! command -v flutter >/dev/null 2>&1; then
  echo "[ERROR] flutter command not found. Install Flutter SDK first."
  exit 1
fi

flutter --version
flutter pub get

echo "[OK] bootstrap complete"
