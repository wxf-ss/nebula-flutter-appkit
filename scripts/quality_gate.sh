#!/usr/bin/env bash
set -euo pipefail

flutter pub get
flutter format --set-exit-if-changed lib test integration_test
flutter analyze
flutter test

echo "[OK] quality gate passed"
