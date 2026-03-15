#!/usr/bin/env bash
# Export Figma node(s) as SVG using the Figma API.
# Requires: FIGMA_ACCESS_TOKEN (Figma → Settings → Personal access tokens)
# Usage: FIGMA_ACCESS_TOKEN=xxx ./export-svg.sh

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

DESIGNS_FILE="designs.txt"
if [[ ! -f "$DESIGNS_FILE" ]]; then
  echo "Missing $DESIGNS_FILE"
  exit 1
fi

if [[ -z "$FIGMA_ACCESS_TOKEN" ]]; then
  echo "Set FIGMA_ACCESS_TOKEN (Figma → Settings → Personal access tokens)"
  exit 1
fi

# Parse file key and node id from first Figma URL in designs.txt
# Example: https://www.figma.com/design/Kcxwi8qru4lrnMr0R8FCeh/Returns-2026?node-id=1384-146281
URL=$(grep -m1 -oE 'https://www.figma.com/design/[^[:space:]]+' "$DESIGNS_FILE" || true)
if [[ -z "$URL" ]]; then
  echo "No Figma design URL found in $DESIGNS_FILE"
  exit 1
fi

FILE_KEY=$(echo "$URL" | sed -n 's|.*/design/\([^/]*\)/.*|\1|p')
NODE_ID=$(echo "$URL" | sed -n 's/.*node-id=\([0-9-]*\).*/\1/p' | sed 's/-/:/')

if [[ -z "$FILE_KEY" || -z "$NODE_ID" ]]; then
  echo "Could not parse file key or node id from URL: $URL"
  exit 1
fi

# Figma API expects node ids with colon
echo "Exporting file $FILE_KEY node $NODE_ID as SVG..."

RESPONSE=$(curl -s -H "X-Figma-Token: $FIGMA_ACCESS_TOKEN" \
  "https://api.figma.com/v1/images/${FILE_KEY}?ids=${NODE_ID}&format=svg")

if echo "$RESPONSE" | grep -q '"err"'; then
  echo "Figma API error: $RESPONSE"
  exit 1
fi

# API returns images: { "1384:146281": "https://..." }; extract that URL
SVG_URL=$(echo "$RESPONSE" | sed -n 's/.*"images":\s*{[^}]*"\([^"]*\)":\s*"\(https:\/\/[^"]*\)".*/\2/p')
if [[ -z "$SVG_URL" ]]; then
  SVG_URL=$(echo "$RESPONSE" | grep -oE 'https://[^"]+\.svg[^"]*' | head -1)
fi
if [[ -z "$SVG_URL" ]]; then
  echo "Could not get export URL from Figma. Response: $RESPONSE"
  exit 1
fi

OUTPUT_NAME="Returns-2026_node-$(echo "$NODE_ID" | tr ':' '-').svg"
curl -sL -o "$OUTPUT_NAME" "$SVG_URL"
echo "Saved: $SCRIPT_DIR/$OUTPUT_NAME"
