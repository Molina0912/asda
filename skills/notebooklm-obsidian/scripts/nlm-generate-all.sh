#!/usr/bin/env bash
# nlm-generate-all.sh — Generate all artifact types for active notebook
# Usage: nlm-generate-all.sh [/path/to/obsidian/vault]
#
# Generates: mind-map, report, audio, flashcards
# Downloads all to Obsidian vault assets folder

set -euo pipefail

VAULT="${1:-${OBSIDIAN_VAULT:-$HOME/Documents/Obsidian}}"
ASSETS="$VAULT/600 NotebookLM/Assets"

echo "🧠 NotebookLM — Generate All Artifacts"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check status
STATUS=$(notebooklm status 2>/dev/null)
if [[ -z "$STATUS" ]]; then
  echo "❌ No active notebook. Run: notebooklm use <id>"
  exit 1
fi
echo "📓 Notebook: $(echo "$STATUS" | head -1)"
echo ""

# Generate all
ARTIFACTS=(mind-map report audio flashcards)
for ART in "${ARTIFACTS[@]}"; do
  echo "🚀 Generating: $ART"
  notebooklm generate "$ART" || echo "  ⚠ Failed to start $ART generation"
done

echo ""
echo "⏳ Waiting for all artifacts to complete..."
notebooklm artifact wait || echo "⚠ Some artifacts may still be processing"

echo ""
echo "📥 Downloading to vault..."
mkdir -p "$ASSETS"/{mindmaps,reports,audio,flashcards}

notebooklm download mind-map  --output "$ASSETS/mindmaps/"  2>/dev/null && echo "  ✅ mind-map"  || echo "  ⚠ mind-map failed"
notebooklm download report    --output "$ASSETS/reports/"   2>/dev/null && echo "  ✅ report"    || echo "  ⚠ report failed"
notebooklm download audio     --output "$ASSETS/audio/"     2>/dev/null && echo "  ✅ audio"     || echo "  ⚠ audio failed"
notebooklm download flashcards --output "$ASSETS/flashcards/" 2>/dev/null && echo "  ✅ flashcards" || echo "  ⚠ flashcards failed"

echo ""
echo "✅ Done! Assets saved to: $ASSETS"
echo ""
ls -la "$ASSETS"/**/* 2>/dev/null || echo "(check each subfolder)"
