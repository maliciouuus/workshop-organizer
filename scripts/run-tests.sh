#!/usr/bin/env bash
# run-tests.sh – Execute tests and copy JUnit reports to test-results/
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="$(dirname "$SCRIPT_DIR")"

cd "$APP_DIR"

echo "════════════════════════════════════════════"
echo "  Java – Workshop Organizer – Tests"
echo "════════════════════════════════════════════"

# Clean previous artifacts
rm -rf test-results/

chmod +x gradlew
./gradlew clean test --no-daemon

# Normalise output location to test-results/
mkdir -p test-results
cp -r build/test-results/test/. test-results/

echo ""
echo "  ✅ Tests passés. Rapports JUnit : test-results/"
