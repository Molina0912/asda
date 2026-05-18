---
name: notebooklm-obsidian
description: |
  Ultra-professional second brain documentation system combining NotebookLM CLI with Obsidian. 
  Use this skill whenever the user wants to:
  - Capture, process, or document knowledge using NotebookLM + Obsidian
  - Build or manage a second brain / personal knowledge management (PKM) system
  - Create Obsidian notes, vaults, MOCs, or templates from NotebookLM notebooks
  - Run NotebookLM CLI commands (ask, create, source add, generate artifacts, summaries)
  - Automate knowledge workflows: research → NotebookLM → Obsidian → artifacts
  - Generate mind maps, flashcards, reports, or audio from notebooks and save them
  - Design Obsidian vault structures (PARA, Zettelkasten, ACCESS, Johnny Decimal)
  - Sync, export, or bridge content between NotebookLM notebooks and Obsidian vaults
  Trigger even for casual phrases like "organize my notes", "second brain", "add to my notebook",
  "save to obsidian", "document this", "create a mindmap from my research", or "I want to learn X
  and document it". This skill is essential for any knowledge management or documentation task.
compatibility:
  tools: [bash_tool, create_file, str_replace, view, present_files]
  requires: notebooklm CLI installed and authenticated
---

# 🧠 NotebookLM + Obsidian Second Brain

A production-grade knowledge management system. This skill orchestrates **NotebookLM CLI** as the AI research layer and **Obsidian** as the personal knowledge base — creating a self-reinforcing second brain.

## Architecture Overview

```
INPUTS (any format)
  │
  ▼
NotebookLM Notebooks ──AI Processing──► Artifacts (reports, mindmaps, audio, flashcards)
  │                                           │
  ▼                                           ▼
  ask / query / summarize             download → Obsidian Assets
  │
  ▼
Obsidian Vault (structured PKM)
  ├── Maps of Content (MOCs)
  ├── Atomic Notes (Zettels)
  ├── Projects (PARA)
  └── References
```

---

## Phase 1 — NotebookLM Operations

Read `references/notebooklm-cli.md` for the full CLI reference. Key workflows:

### 1.1 Session Setup

```bash
# Authenticate (one-time)
notebooklm login

# List notebooks
notebooklm list

# Select active notebook
notebooklm use <notebook-id-or-partial>

# Verify context
notebooklm status
```

### 1.2 Creating a Research Notebook

```bash
# Create notebook
notebooklm create "<Topic Name>"

# Use it immediately
notebooklm use <partial-id>

# Add sources (multiple types)
notebooklm source add <url-or-file>
notebooklm source add-drive <google-drive-url>
notebooklm source add-research "<research query>"  # Uses Google Search grounding

# List sources
notebooklm source list

# Wait for processing
notebooklm source wait
```

### 1.3 AI Querying & Chat

```bash
# Ask questions (streams AI response)
notebooklm ask "What are the main themes in this material?"
notebooklm ask "Summarize the key arguments"
notebooklm ask "What connections exist between X and Y?"
notebooklm ask "Generate 5 actionable insights"
notebooklm ask "What should I study next based on this?"

# Get notebook summary
notebooklm summary

# Configure persona for specialized responses
notebooklm configure --persona "expert researcher" --response-style "detailed"

# Save a chat turn as a note
notebooklm history --save-as-note
```

### 1.4 Artifact Generation

```bash
# Generate artifacts (async — use poll/wait)
notebooklm generate mind-map
notebooklm generate report
notebooklm generate flashcards
notebooklm generate quiz
notebooklm generate audio          # Podcast-style discussion
notebooklm generate slide-deck
notebooklm generate infographic
notebooklm generate data-table

# Wait for completion
notebooklm artifact wait

# List generated artifacts
notebooklm artifact list

# Download artifacts
notebooklm download mind-map --output <path>
notebooklm download audio --output <path>
notebooklm download report --output <path>

# Get suggested next artifacts
notebooklm artifact suggestions
```

### 1.5 Notes Management

```bash
# Create a note in notebook
notebooklm note create --title "<title>" --content "<content>"

# List notes
notebooklm note list

# Get a note
notebooklm note get <note-id>

# Save conversation history as note
notebooklm history --save-as-note
```

---

## Phase 2 — Obsidian Vault Architecture

Read `references/obsidian-architecture.md` for detailed vault design. Quick reference:

### 2.1 Vault Structures

**Choose based on user's workflow:**

| System                 | Best For                  | Root Folders                                    |
| ---------------------- | ------------------------- | ----------------------------------------------- |
| **PARA**               | Project workers           | Projects, Areas, Resources, Archives            |
| **Zettelkasten**       | Researchers/writers       | Fleeting, Literature, Permanent, Index          |
| **ACCESS**             | Visual thinkers           | Atlas, Calendar, Cards, Extras, Sources, Spaces |
| **Johnny Decimal**     | Systematic organizers     | 00-09 Meta, 10-19 Area, 20-29 Area...           |
| **Hybrid PARA+Zettel** | Power users (recommended) | See `references/obsidian-architecture.md`       |

### 2.2 Note Types & Templates

Read `templates/` for ready-to-use Obsidian templates. Available:

- `templates/zettel.md` — Atomic permanent note
- `templates/literature-note.md` — Source/book/article note
- `templates/moc.md` — Map of Content (index note)
- `templates/project.md` — Project hub note
- `templates/daily.md` — Daily note with capture section
- `templates/notebook-session.md` — NotebookLM session log
- `templates/research-inbox.md` — Raw capture note

### 2.3 Frontmatter Standard

Every Obsidian note gets consistent YAML frontmatter:

```yaml
---
id: <YYYYMMDD-HHMMSS>
title: "<Human-readable title>"
type: zettel | literature | moc | project | daily | reference
status: seed 🌱 | growing 🌿 | evergreen 🌲
tags: [topic, subtopic, domain]
source: <url or notebooklm-notebook-id>
notebook: "<NotebookLM notebook name>"
created: <YYYY-MM-DD>
modified: <YYYY-MM-DD>
related: []
---
```

---

## Phase 3 — Integration Workflows

### Workflow A: Research → Document

```
1. notebooklm create "Topic"
2. notebooklm source add <urls/files>
3. notebooklm source wait
4. notebooklm ask "Key insights?"  → capture to Obsidian literature note
5. notebooklm generate mind-map    → wait → download → Obsidian assets/
6. notebooklm generate report      → wait → download → link in MOC
7. Create Obsidian zettel notes from insights
8. Update relevant MOC with links
```

### Workflow B: Meeting / Lecture → Knowledge

```
1. Record transcript / paste notes
2. notebooklm source add <transcript>
3. notebooklm ask "Action items?" → Daily note
4. notebooklm ask "Key concepts?" → Create zettels per concept
5. notebooklm generate flashcards  → Anki export or Obsidian flashcard plugin
6. Link zettels to project MOC
```

### Workflow C: Book / Article Processing

```
1. notebooklm source add <url-or-pdf>
2. notebooklm ask "Main thesis and supporting arguments?"
3. notebooklm ask "Top 10 quotable insights?"
4. notebooklm ask "How does this connect to [existing topic]?"
5. Create literature-note.md with source metadata
6. Extract atomic ideas → zettel notes
7. notebooklm generate audio       → listen while commuting
```

### Workflow D: Build a MOC (Map of Content)

```
1. List all related zettels on a topic
2. notebooklm ask "What structure would best organize these concepts?"
3. Create moc.md with organized links
4. Generate mind-map artifact → embed in MOC
5. Add MOC to vault index (000 Home note)
```

---

## Phase 4 — Automation Scripts

Read `scripts/README.md` for the included utility scripts. Key scripts:

- `scripts/capture.sh` — Quick capture URL/text → NotebookLM source
- `scripts/export-to-obsidian.sh` — Export notebook Q&A → Obsidian note
- `scripts/generate-all.sh` — Generate all artifact types for a notebook
- `scripts/sync-notes.sh` — Sync NotebookLM notes → Obsidian vault

---

## Phase 5 — Output Standards

### When creating Obsidian files for the user:

1. **Always** include full frontmatter (see Section 2.3)
2. **Always** use wiki-links `[[note name]]` for internal references
3. **Always** add `#tag` tags at the bottom for discoverability
4. **Always** include a `## Connections` section with related notes
5. **Never** create orphan notes — link to at least one MOC
6. Files go to the user's vault path (ask if unknown: `~/Documents/Obsidian/`)
7. Assets (images, PDFs, audio) go to `vault/assets/notebooklm/`

### When running NotebookLM commands:

1. Check `notebooklm status` first to confirm active notebook
2. Use `notebooklm source wait` before querying new sources
3. For artifacts, always `notebooklm artifact wait` before download
4. Capture important `ask` responses immediately as Obsidian notes
5. Use `notebooklm note create` to save key insights in the notebook too

---

## Decision Tree: What to do first?

```
User wants to document something
├── Has a topic / URL / file?
│   ├── YES → Workflow A (Research → Document)
│   └── NO  → Ask: "What topic or source do you want to explore?"
├── Has meeting notes / transcript?
│   └── YES → Workflow B (Meeting → Knowledge)
├── Has a book / article to process?
│   └── YES → Workflow C (Book Processing)
└── Wants to organize existing notes?
    └── YES → Workflow D (Build MOC)
```

---

## Reference Files

- `references/notebooklm-cli.md` — Complete CLI command reference with all flags
- `references/obsidian-architecture.md` — Vault design patterns and plugin recommendations
- `references/pkm-principles.md` — Second brain principles (BASB, Zettelkasten, PARA)
- `templates/` — All Obsidian note templates ready to use
- `scripts/` — Shell automation scripts
