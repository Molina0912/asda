#!/usr/bin/env bash
# nlm-session.sh — Full NotebookLM session workflow → Obsidian
# Usage: nlm-session.sh "Notebook Name" [/path/to/obsidian/vault]
#
# Flow:
#   1. Select or create notebook
#   2. Add sources interactively
#   3. Run Q&A session
#   4. Export session log to Obsidian
#   5. Download artifacts to vault assets

set -euo pipefail

# ── Config ───────────────────────────────────────────────────────────────────
NOTEBOOK_NAME="${1:-}"
VAULT="${2:-${OBSIDIAN_VAULT:-$HOME/Documents/Obsidian}}"
TIMESTAMP=$(date +"%Y%m%d%H%M%S")
DATE=$(date +"%Y-%m-%d")
DATE_HUMAN=$(date +"%A, %B %-d, %Y")
ASSETS_DIR="$VAULT/600 NotebookLM/Assets"
SESSIONS_DIR="$VAULT/600 NotebookLM/Notebooks"
LOG_FILE="/tmp/nlm-session-$TIMESTAMP.md"

# Colors
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
BLUE='\033[0;34m'; CYAN='\033[0;36m'; NC='\033[0m'; BOLD='\033[1m'

header() { echo -e "\n${BLUE}${BOLD}━━━ $1 ━━━${NC}"; }
success() { echo -e "${GREEN}✅ $1${NC}"; }
info()    { echo -e "${CYAN}ℹ  $1${NC}"; }
warn()    { echo -e "${YELLOW}⚠  $1${NC}"; }
err()     { echo -e "${RED}❌ $1${NC}" >&2; }

# ── Check auth ───────────────────────────────────────────────────────────────
header "NotebookLM Session"
info "Checking authentication..."
if ! notebooklm status &>/dev/null; then
  warn "Not authenticated. Running login..."
  notebooklm login
fi

# ── Select notebook ───────────────────────────────────────────────────────────
if [[ -z "$NOTEBOOK_NAME" ]]; then
  header "Select Notebook"
  notebooklm list
  echo ""
  read -rp "Enter notebook name or partial ID (or 'new' to create): " NOTEBOOK_NAME
fi

if [[ "$NOTEBOOK_NAME" == "new" ]]; then
  read -rp "New notebook name: " NOTEBOOK_NAME
  info "Creating notebook: $NOTEBOOK_NAME"
  notebooklm create "$NOTEBOOK_NAME"
fi

# Use the notebook
notebooklm use "$NOTEBOOK_NAME"
NOTEBOOK_ID=$(notebooklm status 2>/dev/null | grep -oP 'ID: \K[^\s]+' || echo "unknown")
success "Active: $NOTEBOOK_NAME"

# ── Add sources ───────────────────────────────────────────────────────────────
header "Sources"
echo "Current sources:"
notebooklm source list 2>/dev/null || echo "(none yet)"
echo ""
echo "Add sources? Options:"
echo "  [url]     Add a URL"
echo "  [file]    Add a local file path"  
echo "  [research] Add via web research query"
echo "  [done]    Skip to Q&A"
echo ""

SOURCES_ADDED=()
while true; do
  read -rp "Source type (url/file/research/done): " SRC_TYPE
  case "$SRC_TYPE" in
    url)
      read -rp "URL: " SRC_URL
      notebooklm source add "$SRC_URL"
      SOURCES_ADDED+=("$SRC_URL")
      success "Added: $SRC_URL"
      ;;
    file)
      read -rp "File path: " SRC_FILE
      notebooklm source add "$SRC_FILE"
      SOURCES_ADDED+=("$SRC_FILE")
      success "Added: $SRC_FILE"
      ;;
    research)
      read -rp "Research query: " SRC_QUERY
      notebooklm source add-research "$SRC_QUERY"
      SOURCES_ADDED+=("Research: $SRC_QUERY")
      success "Added research: $SRC_QUERY"
      ;;
    done|"")
      break
      ;;
    *)
      warn "Unknown type. Try: url, file, research, done"
      ;;
  esac
done

if [[ ${#SOURCES_ADDED[@]} -gt 0 ]]; then
  info "Waiting for sources to process..."
  notebooklm source wait
  success "All sources ready"
fi

# ── Q&A Session ───────────────────────────────────────────────────────────────
header "Q&A Session"
info "Type your questions. Commands: 'quit', 'summary', 'save'"
echo ""

QA_LOG=""
QUESTION_COUNT=0

while true; do
  read -rp "❓ Question (or 'quit'): " QUESTION
  
  case "$QUESTION" in
    quit|exit|done|"")
      break
      ;;
    summary)
      info "Getting notebook summary..."
      SUMMARY=$(notebooklm summary)
      echo "$SUMMARY"
      QA_LOG+="### 📊 Notebook Summary\n\n$SUMMARY\n\n---\n\n"
      ;;
    save)
      info "Saving conversation to NotebookLM notes..."
      notebooklm history --save-as-note
      success "Saved to notebook"
      ;;
    *)
      QUESTION_COUNT=$((QUESTION_COUNT + 1))
      echo ""
      ANSWER=$(notebooklm ask "$QUESTION")
      echo ""
      QA_LOG+="### ❓ Q$QUESTION_COUNT: $QUESTION\n\n**🤖 Answer:**\n$ANSWER\n\n**💭 My reaction:** *(fill in)*\n\n---\n\n"
      ;;
  esac
done

# ── Artifacts ─────────────────────────────────────────────────────────────────
header "Generate Artifacts"
echo "Generate artifacts? (y/n)"
read -rp "> " GEN_ARTIFACTS

ARTIFACTS_LOG=""
if [[ "$GEN_ARTIFACTS" == "y" ]]; then
  echo ""
  echo "Select artifacts to generate (space-separated):"
  echo "  1) mind-map  2) report  3) audio  4) flashcards  5) quiz  6) slide-deck  7) all"
  read -rp "> " ARTIFACT_CHOICES
  
  declare -A ARTIFACT_MAP=(
    [1]="mind-map" [2]="report" [3]="audio" 
    [4]="flashcards" [5]="quiz" [6]="slide-deck"
  )
  
  SELECTED_ARTIFACTS=()
  if echo "$ARTIFACT_CHOICES" | grep -q "7"; then
    SELECTED_ARTIFACTS=(mind-map report audio flashcards)
  else
    for NUM in $ARTIFACT_CHOICES; do
      [[ -n "${ARTIFACT_MAP[$NUM]:-}" ]] && SELECTED_ARTIFACTS+=("${ARTIFACT_MAP[$NUM]}")
    done
  fi
  
  for ARTIFACT in "${SELECTED_ARTIFACTS[@]}"; do
    info "Generating $ARTIFACT..."
    notebooklm generate "$ARTIFACT" || warn "Failed to generate $ARTIFACT"
  done
  
  if [[ ${#SELECTED_ARTIFACTS[@]} -gt 0 ]]; then
    info "Waiting for artifacts to complete..."
    notebooklm artifact wait || warn "Some artifacts may still be processing"
    
    # Download to Obsidian vault
    mkdir -p "$ASSETS_DIR"/{mindmaps,reports,audio,flashcards,slides}
    
    for ARTIFACT in "${SELECTED_ARTIFACTS[@]}"; do
      OUTPUT_DIR="$ASSETS_DIR"
      case "$ARTIFACT" in
        mind-map)   OUTPUT_DIR="$ASSETS_DIR/mindmaps" ;;
        report)     OUTPUT_DIR="$ASSETS_DIR/reports" ;;
        audio)      OUTPUT_DIR="$ASSETS_DIR/audio" ;;
        flashcards) OUTPUT_DIR="$ASSETS_DIR/flashcards" ;;
        slide-deck) OUTPUT_DIR="$ASSETS_DIR/slides" ;;
      esac
      
      info "Downloading $ARTIFACT → $OUTPUT_DIR"
      notebooklm download "$ARTIFACT" --output "$OUTPUT_DIR" 2>/dev/null \
        && success "Downloaded: $ARTIFACT" \
        || warn "Download may have failed for: $ARTIFACT"
      
      ARTIFACTS_LOG+="| $ARTIFACT | ✅ downloaded | $OUTPUT_DIR | |\n"
    done
  fi
fi

# ── Generate Obsidian Session Note ───────────────────────────────────────────
header "Creating Obsidian Session Note"

NOTEBOOK_DIR="$SESSIONS_DIR/$NOTEBOOK_NAME"
mkdir -p "$NOTEBOOK_DIR"

SESSION_FILE="$NOTEBOOK_DIR/NLM — $NOTEBOOK_NAME — $DATE.md"

# Build sources list
SOURCES_LIST=""
for SRC in "${SOURCES_ADDED[@]}"; do
  SOURCES_LIST+="- $SRC\n"
done
[[ -z "$SOURCES_LIST" ]] && SOURCES_LIST="- *(existing sources)*\n"

cat > "$SESSION_FILE" << EOF
---
id: $TIMESTAMP
title: "NLM — $NOTEBOOK_NAME — $DATE"
type: notebook-session
status: seed 🌱
tags: [notebooklm]
notebook: "$NOTEBOOK_NAME"
notebook-id: "$NOTEBOOK_ID"
created: $DATE
modified: $DATE
---

# 🧪 NotebookLM Session: $NOTEBOOK_NAME

> **Date:** $DATE_HUMAN
> **Notebook:** $NOTEBOOK_NAME
> **Session goal:** *(fill in what you were trying to learn)*

---

## Sources Active

$(echo -e "$SOURCES_LIST")

---

## Session Log

$(echo -e "$QA_LOG")

## Artifacts Generated

| Type | Status | Location | Notes |
|------|--------|----------|-------|
$(echo -e "$ARTIFACTS_LOG")

---

## Key Insights Extracted

<!-- Review the Q&A above. Pull out the 3-5 most important insights. -->

1. **Insight:** → [[Zettel — ]] *(to create)*
2. **Insight:** → [[Zettel — ]]
3. **Insight:** 

## Zettels Created This Session

- [[Zettel — ]]

## Follow-up Questions

- [ ] 
- [ ] 

## Next Actions

- [ ] Process insights into zettels
- [ ] Link to relevant MOC
- [ ] Apply to relevant project

---
#type/notebook-session #status/seed #source/notebooklm
EOF

success "Session note created: $SESSION_FILE"

# ── Summary ───────────────────────────────────────────────────────────────────
header "Session Complete"
echo ""
echo -e "${BOLD}📓 Notebook:${NC}      $NOTEBOOK_NAME"
echo -e "${BOLD}❓ Questions:${NC}     $QUESTION_COUNT asked"
echo -e "${BOLD}📦 Artifacts:${NC}     ${#SELECTED_ARTIFACTS[@]:-0} generated"
echo -e "${BOLD}📝 Session Note:${NC}  $SESSION_FILE"
echo ""
info "Next: Open the session note in Obsidian and create zettels from key insights."
echo ""
