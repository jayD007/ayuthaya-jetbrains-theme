#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RES_DIR="$ROOT_DIR/src/main/resources"
DIST_DIR="$ROOT_DIR/dist"
VERSION="$(awk -F'=' '/^pluginVersion/{gsub(/[[:space:]]/, "", $2); print $2}' "$ROOT_DIR/gradle.properties")"
OUT_JAR="$DIST_DIR/ayuthaya-theme-${VERSION}.jar"

mkdir -p "$DIST_DIR"
rm -f "$OUT_JAR"

cd "$RES_DIR"
zip -r "$OUT_JAR" META-INF themes -x "*.DS_Store"

echo "Built plugin archive: $OUT_JAR"
