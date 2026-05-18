#!/usr/bin/env bash
# nlm-capture.sh — Quick capture to active NotebookLM notebook
# Usage: nlm-capture.sh <url-or-file> [optional: "research query"]
#
# Examples:
#   nlm-capture.sh https://example.com/article
#   nlm-capture.sh ./notes.pdf
#   nlm-capture.sh research "latest AI developments 2025"

set -euo pipefail

INPUT="${1:-}"
RESEARCH="${2:-}"

if [[ -z "$INPUT" ]]; then
  echo "Usage: nlm-capture.sh <url-or-file> OR nlm-capture.sh research \"query\""
  exit 1
fi

# Check active notebook
STATUS=$(notebooklm status 2>/dev/null)
if [[ -z "$STATUS" ]]; then
  echo "❌ No active notebook. Run: notebooklm use <notebook-id>"
  exit 1
fi

echo "📓 Active notebook: $(echo "$STATUS" | head -1)"

if [[ "$INPUT" == "research" ]]; then
  if [[ -z "$RESEARCH" ]]; then
    read -rp "Research query: " RESEARCH
  fi
  echo "🔍 Adding research source: $RESEARCH"
  notebooklm source add-research "$RESEARCH"
elif [[ "$INPUT" =~ ^https?:// ]]; then
  echo "🌐 Adding URL: $INPUT"
  notebooklm source add "$INPUT"
elif [[ -f "$INPUT" ]]; then
  echo "📄 Adding file: $INPUT"
  notebooklm source add "$INPUT"
else
  echo "❌ Unknown input: $INPUT"
  echo "   Expected: URL, file path, or 'research'"
  exit 1
fi

echo "⏳ Processing..."
notebooklm source wait
echo "✅ Source added and ready!"
echo ""
echo "Next: notebooklm ask \"What is this about?\""
