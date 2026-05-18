# Automation Scripts

## Overview

These shell scripts automate the NotebookLM → Obsidian workflow. 
Copy them to a location in your PATH and make executable:

```bash
chmod +x scripts/*.sh
cp scripts/*.sh ~/bin/    # or any folder in $PATH
```

---

## Scripts

### `nlm-capture.sh` — Quick Capture
Quickly add a URL or file to the active notebook.
```bash
nlm-capture.sh "https://example.com/article"
nlm-capture.sh ./my-document.pdf
```

### `nlm-session.sh` — Full Session Workflow
Interactive session: add sources, ask questions, save to Obsidian.
```bash
nlm-session.sh "Topic Name" ~/Documents/Obsidian/Vault
```

### `nlm-generate-all.sh` — Generate All Artifacts
Generate all artifact types for active notebook.
```bash
nlm-generate-all.sh ~/Documents/Obsidian/Vault
```

### `nlm-to-obsidian.sh` — Export Session to Obsidian
Export latest Q&A session as an Obsidian session log.
```bash
nlm-to-obsidian.sh ~/Documents/Obsidian/Vault
```

---

## Environment Setup

Add to your `~/.bashrc` or `~/.zshrc`:

```bash
export OBSIDIAN_VAULT="$HOME/Documents/Obsidian/YourVault"
export NLM_ASSETS="$OBSIDIAN_VAULT/600 NotebookLM/Assets"

# Quick aliases
alias nlmc="notebooklm"
alias nlma="notebooklm ask"
alias nlms="notebooklm status"
alias nlml="notebooklm list"
```
