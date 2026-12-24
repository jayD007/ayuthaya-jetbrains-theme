#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SIGNING_DIR="$ROOT_DIR/signing"
DIST_DIR="$ROOT_DIR/dist"

VERSION="$(awk -F'=' '/^pluginVersion/{gsub(/[[:space:]]/, "", $2); print $2}' "$ROOT_DIR/gradle.properties")"
IN_JAR="$DIST_DIR/ayuthaya-theme-${VERSION}.jar"
OUT_JAR="$DIST_DIR/ayuthaya-theme-${VERSION}-signed.jar"
KEY_FILE="$SIGNING_DIR/private.pem"
CERT_FILE="$SIGNING_DIR/chain.crt"
SIGNER_JAR="$SIGNING_DIR/marketplace-zip-signer-cli.jar"

# Resolve a working Java binary (handles macOS /usr/bin/java stub & Homebrew keg-only OpenJDK)
JAVA_BIN=""
for candidate in \
  "${JAVA_HOME:-}/bin/java" \
  "/opt/homebrew/opt/openjdk@17/bin/java" \
  "/opt/homebrew/opt/openjdk@21/bin/java" \
  "/opt/homebrew/opt/openjdk/bin/java" \
  "/usr/local/opt/openjdk@17/bin/java" \
  "/usr/local/opt/openjdk/bin/java" \
  "$(command -v java || true)"; do
  if [ -n "$candidate" ] && [ -x "$candidate" ] && "$candidate" -version >/dev/null 2>&1; then
    JAVA_BIN="$candidate"
    break
  fi
done

if [ -z "$JAVA_BIN" ]; then
  echo "Error: No working Java Runtime (JDK 11+) found." >&2
  echo "If you installed openjdk@17 via Homebrew, add it to PATH or symlink it:" >&2
  echo "  export PATH=\"/opt/homebrew/opt/openjdk@17/bin:\$PATH\"" >&2
  exit 1
fi

if [ ! -f "$IN_JAR" ]; then
  "$ROOT_DIR/scripts/build-jar.sh"
fi

if [ ! -f "$KEY_FILE" ] || [ ! -f "$CERT_FILE" ]; then
  echo "Error: Missing $KEY_FILE or $CERT_FILE." >&2
  exit 1
fi

if [ ! -f "$SIGNER_JAR" ]; then
  echo "Downloading latest JetBrains marketplace-zip-signer CLI..."
  ASSET_URL="$(python3 -c '
import json, urllib.request
req = urllib.request.Request(
    "https://api.github.com/repos/JetBrains/marketplace-zip-signer/releases/latest",
    headers={"User-Agent": "ayuthaya-theme-build"},
)
with urllib.request.urlopen(req, timeout=30) as resp:
    data = json.load(resp)
for asset in data.get("assets", []):
    name = asset.get("name", "")
    if name.startswith("marketplace-zip-signer-cli") and name.endswith(".jar"):
        print(asset["browser_download_url"])
        break
')"
  if [ -z "$ASSET_URL" ]; then
    echo "Error: Could not find marketplace-zip-signer-cli JAR in latest GitHub release." >&2
    echo "Download manually from https://github.com/JetBrains/marketplace-zip-signer/releases and place at $SIGNER_JAR" >&2
    exit 1
  fi
  curl -fL "$ASSET_URL" -o "$SIGNER_JAR"
fi

"$JAVA_BIN" -jar "$SIGNER_JAR" sign \
  -in "$IN_JAR" \
  -out "$OUT_JAR" \
  -cert-file "$CERT_FILE" \
  -key-file "$KEY_FILE"

echo "Signed plugin archive ready for upload: $OUT_JAR"
