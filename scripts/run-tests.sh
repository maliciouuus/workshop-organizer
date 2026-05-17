#!/usr/bin/env bash
# run-tests.sh – Execute Java test suite and report results.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="$(dirname "$SCRIPT_DIR")"

echo "════════════════════════════════════════════"
echo "  Java – Workshop Organizer – Tests"
echo "════════════════════════════════════════════"

cd "$APP_DIR"
chmod +x gradlew
./gradlew clean test --no-daemon

echo ""
echo "  ✅ Tests passés. Rapports JUnit : build/test-results/test/"
