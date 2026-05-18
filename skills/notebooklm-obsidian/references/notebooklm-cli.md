# NotebookLM CLI — Complete Reference

## Installation & Auth

```bash
pip install notebooklm        # Install
notebooklm login              # Browser-based OAuth
notebooklm doctor             # Diagnose setup issues
notebooklm auth status        # Check auth state
```

## Global Flags

| Flag | Description |
|------|-------------|
| `--version` | Show CLI version |
| `--storage PATH` | Custom storage_state.json path |
| `-p, --profile TEXT` | Named profile (multi-account) |
| `-v` / `-vv` | Verbose output (INFO / DEBUG) |
| `--help` | Help for any command |

---

## Session Commands

### `notebooklm login`
Authenticate via browser. Opens OAuth flow. Credentials stored in profile.

### `notebooklm use <notebook-id>`
Set active notebook. Accepts partial IDs (e.g., `notebooklm use abc` matches `abc123...`).

### `notebooklm status`
Shows: active notebook name + ID, active conversation context.

### `notebooklm clear`
Clears active notebook context (like closing a tab).

### `notebooklm doctor`
Full diagnostic: profile setup, auth validity, migration status.

---

## Notebook Commands

### `notebooklm list`
Lists all notebooks with IDs, names, creation dates.

```bash
notebooklm list
# Output:
# ID          NAME              SOURCES  CREATED
# abc123...   Research 2025     5        2025-01-15
# def456...   Book Notes        12       2025-02-01
```

### `notebooklm create "<name>"`
Creates a new notebook. Returns ID.

```bash
notebooklm create "Quantum Computing Deep Dive"
```

### `notebooklm delete <notebook-id>`
Deletes notebook (irreversible).

### `notebooklm rename <notebook-id> "<new-name>"`
Renames a notebook.

### `notebooklm summary`
AI-generated summary of the active notebook with key themes and insights.

```bash
notebooklm summary
# Returns: Executive summary, key themes, source overview
```

---

## Source Commands (`notebooklm source <cmd>`)

### `source add <path-or-url>`
Add a source. Supported types:
- URLs (web pages, YouTube videos)
- Local files (PDF, TXT, DOCX, MD)
- Google Docs/Sheets URLs

```bash
notebooklm source add https://arxiv.org/abs/2301.00001
notebooklm source add ./my-document.pdf
notebooklm source add "https://docs.google.com/document/d/..."
```

### `source add-drive <drive-url>`
Add Google Drive file directly.

```bash
notebooklm source add-drive "https://drive.google.com/file/d/..."
```

### `source add-research "<query>"`
Add a research source (Google Search grounded).

```bash
notebooklm source add-research "latest advances in transformer architectures 2025"
```

### `source list`
List all sources in active notebook.

```bash
notebooklm source list
# Output: ID, TITLE, TYPE, STATUS, ADDED
```

### `source get <source-id>`
Get details for a specific source.

### `source fulltext <source-id>`
Get full extracted text of a source.

### `source refresh <source-id>`
Re-fetch and re-process a URL source.

### `source rename <source-id> "<name>"`
Rename a source for clarity.

### `source delete <source-id>`
Remove a source from the notebook.

### `source delete-by-title "<title>"`
Delete source by name (fuzzy match).

### `source wait [--timeout N]`
Wait for all sources to finish processing. Use after `add` before `ask`.

```bash
notebooklm source add https://example.com/paper.pdf
notebooklm source wait              # blocks until ready
notebooklm ask "What is this about?"
```

### `source stale`
List sources that may need refreshing (URL sources with outdated content).

### `source guide`
Get a guide on how to best use sources in the active notebook.

---

## Chat Commands

### `notebooklm ask "<question>"`
Ask the active notebook a question. Streams AI response with citations.

```bash
notebooklm ask "What are the top 3 insights from these sources?"
notebooklm ask "Create a study plan based on this material"
notebooklm ask "What are the counterarguments to the main thesis?"
notebooklm ask "Generate 10 flashcard questions with answers"
notebooklm ask "How does this topic connect to [other concept]?"
notebooklm ask "What are the action items from this research?"
```

### `notebooklm configure`
Configure chat behavior:
```bash
notebooklm configure --persona "Socratic tutor"
notebooklm configure --response-style "concise"
notebooklm configure --response-style "detailed"
notebooklm configure --language "Spanish"
```

### `notebooklm history`
Get conversation history.

```bash
notebooklm history              # Show history
notebooklm history --save-as-note  # Save to notebook as note
```

---

## Artifact Commands

### Generate (`notebooklm generate <type>`)

All generation is async. Always follow with `artifact wait` or `artifact poll`.

| Type | Description | Output Format |
|------|-------------|---------------|
| `audio` | Podcast-style AI discussion | MP3 |
| `mind-map` | Visual concept map | Image/JSON |
| `report` | Structured written report | PDF/DOCX |
| `flashcards` | Study flashcard set | JSON/CSV |
| `quiz` | Interactive quiz | JSON |
| `slide-deck` | Presentation slides | PPTX |
| `infographic` | Visual data summary | Image |
| `data-table` | Structured data table | CSV/JSON |
| `cinematic-video` | AI video summary | MP4 |

```bash
# Generate workflow
notebooklm generate report
notebooklm artifact wait           # Wait for completion
notebooklm download report --output ./reports/
```

### `notebooklm artifact list`
List all artifacts for active notebook.

### `notebooklm artifact get <artifact-id>`
Get artifact metadata/status.

### `notebooklm artifact poll <artifact-id>`
Poll a specific artifact's status (non-blocking).

### `notebooklm artifact wait`
Wait for all pending artifacts. Blocking.

### `notebooklm artifact rename <artifact-id> "<name>"`
Rename an artifact.

### `notebooklm artifact delete <artifact-id>`
Delete an artifact.

### `notebooklm artifact suggestions`
AI-suggested artifacts to generate based on content.

### Download (`notebooklm download <type>`)

```bash
notebooklm download audio --output ~/Obsidian/assets/audio/
notebooklm download report --output ~/Obsidian/assets/reports/
notebooklm download mind-map --output ~/Obsidian/assets/mindmaps/
notebooklm download flashcards --output ~/Obsidian/assets/flashcards/
notebooklm download slide-deck --output ~/Obsidian/assets/slides/
```

---

## Note Commands (`notebooklm note <cmd>`)

Notes live inside NotebookLM (different from Obsidian notes).

### `note create --title "<t>" --content "<c>"`
```bash
notebooklm note create --title "Key Insight: X" --content "Insight text here"
```

### `note list`
List all notes in active notebook.

### `note get <note-id>`
Get full note content.

### `note rename <note-id> "<new-title>"`
Rename a note.

### `note delete <note-id>`
Delete a note.

### `note save`
Save current conversation as a note.

---

## Share Commands (`notebooklm share <cmd>`)

```bash
notebooklm share status           # Current sharing settings
notebooklm share public           # Make notebook public
notebooklm share add <email>      # Add collaborator
notebooklm share remove <email>   # Remove collaborator
notebooklm share update           # Update share settings
notebooklm share view-level       # See access levels
```

---

## Research Commands (`notebooklm research <cmd>`)

```bash
notebooklm research status        # Status of background research
notebooklm research wait          # Wait for research to complete
```

---

## Profile Commands (`notebooklm profile <cmd>`)

For multi-account setups:

```bash
notebooklm profile list           # List profiles
notebooklm profile create <name>  # New profile
notebooklm profile switch <name>  # Switch active profile
notebooklm profile rename <old> <new>
notebooklm profile delete <name>
```

---

## Other Commands

### `notebooklm metadata`
Export full notebook metadata including sources list (JSON).

```bash
notebooklm metadata > notebook-export.json
```

### `notebooklm language`
```bash
notebooklm language               # Show current output language
notebooklm language set es        # Set to Spanish
notebooklm language set en        # Set to English
```

### `notebooklm agent`
Show bundled instructions for agent environments (like this skill).

### `notebooklm skill`
Manage skill integrations.

---

## Power User Patterns

### Batch Process Multiple Sources
```bash
notebooklm create "Research: Topic"
notebooklm use research-topic

for url in "${urls[@]}"; do
  notebooklm source add "$url"
done

notebooklm source wait
notebooklm summary
notebooklm ask "Synthesize all sources into key themes"
```

### Full Artifact Suite
```bash
notebooklm generate mind-map
notebooklm generate report
notebooklm generate audio
notebooklm generate flashcards
notebooklm artifact wait
notebooklm download mind-map --output ./obsidian/assets/
notebooklm download report --output ./obsidian/assets/
notebooklm download audio --output ./obsidian/assets/
```

### Export Everything to Obsidian
```bash
# Save chat history as note
notebooklm history --save-as-note

# Export metadata
notebooklm metadata > metadata.json

# Download all artifacts
for type in mind-map report flashcards audio; do
  notebooklm download $type --output ./obsidian/assets/notebooklm/ 2>/dev/null
done
```
