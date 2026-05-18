# Second Brain Principles

## The Core Idea

A Second Brain is an external, digital system that captures, organizes, and surfaces knowledge so your biological brain is free for creative thinking — not memorization.

> "Your mind is for having ideas, not holding them." — David Allen

---

## Building a Second Brain (BASB) — Tiago Forte

### CODE Framework
| Phase | Action | In our system |
|-------|--------|---------------|
| **C**apture | Save anything that resonates | Inbox notes, NotebookLM sources |
| **O**rganize | Sort by actionability (PARA) | PARA vault structure |
| **D**istill | Extract the essence | Zettel notes, progressive summarization |
| **E**xpress | Create and share | Reports, articles, projects |

### Progressive Summarization
When processing a source, go through layers:
1. **Layer 1**: Save the full source to NotebookLM
2. **Layer 2**: Bold key passages in literature note
3. **Layer 3**: Highlight the most critical bolded passages
4. **Layer 4**: Write a mini-summary in your own words
5. **Layer 5**: Create atomic zettel notes from insights

### PARA Principle
Organize by **actionability**, not by topic:
- **Projects**: Has a deadline, clear outcome — active
- **Areas**: Ongoing standard to maintain — no deadline
- **Resources**: Topics of interest — for future reference
- **Archives**: Inactive items from above

---

## Zettelkasten — Niklas Luhmann

### Core Principles
1. **Atomicity**: One idea per note. If you need to split a note — split it.
2. **Autonomy**: Each note is self-contained. No dangling references.
3. **Always link**: New notes must link to existing notes.
4. **Explain the link**: Don't just link — write *why* these notes connect.
5. **Own words**: Never copy-paste. Rewrite in your own words.
6. **Own references**: Store citations, but write your own interpretation.

### Note ID System
Use timestamp IDs for unique, permanent references:
```
20250115143022 — The Curse of Knowledge in Communication
```

Or use Obsidian's wiki-links which auto-resolve titles:
```
[[The Curse of Knowledge in Communication]]
```

### Zettel Anatomy
```
Title: Bold, specific, statement form (not a question)
Body: The idea explained in 3-7 sentences
Sources: Where did this come from?
Links: [[Related Note 1]], [[Related Note 2]]
```

---

## PARA + Zettelkasten Integration

The two systems serve different purposes:

| PARA | Zettelkasten |
|------|-------------|
| Action-oriented | Knowledge-oriented |
| Top-down structure | Bottom-up emergence |
| Projects & outputs | Concepts & connections |
| Temporary | Permanent |

**How they work together:**
- PARA organizes **what you're doing**
- Zettelkasten builds **what you know**
- Projects pull from the Zettelkasten for materials
- Research from projects feeds back into Zettelkasten

---

## The NotebookLM Role in This System

NotebookLM acts as the **AI Research Assistant** layer:

```
External Sources (web, PDFs, videos)
         ↓
   NotebookLM (AI synthesis)
    • Summarizes → saves reading time
    • Answers questions → accelerates understanding  
    • Generates artifacts → visual/audio learning
    • Connects ideas → reveals patterns
         ↓
   Your Processing (you)
    • Extract atomic insights → Zettels
    • Filter signal from noise
    • Make your own connections
         ↓
   Obsidian Vault (your knowledge)
    • Permanent knowledge store
    • Your unique perspective
    • Grows richer over time
```

**Key principle**: NotebookLM does the *synthesis*; you do the *thinking*. Don't just paste AI answers — process them into your own words.

---

## Anti-Patterns to Avoid

### Collector's Fallacy
❌ Saving everything without processing it
✅ Capture → Process → Distill cycle within 48h

### Perfect Vault Syndrome
❌ Reorganizing instead of creating
✅ Good enough now > perfect never

### Orphan Notes
❌ Notes with zero connections
✅ Every note links to at least one other note

### Copy-Paste Notes
❌ Pasting article text as your "note"
✅ Rewrite in your own words, even if shorter

### Topic-Based Organization (in PARA)
❌ Folder by topic (which topic is this really?)
✅ Folder by actionability (what will I do with this?)

### Over-Tagging
❌ 30 tags per note
✅ 3-5 meaningful tags maximum

---

## Weekly Review Protocol

Every week, process the second brain:

1. **Empty Inbox** → Process all fleeting notes
2. **Update Projects** → Check project hubs, update status
3. **Link Orphans** → Find unlinked notes, add connections
4. **Prune Stale** → Archive completed projects, old articles
5. **NotebookLM audit** → What notebooks need attention?
6. **Generate artifacts** → Turn mature topics into reports/mindmaps
7. **Update Home MOC** → Reflect current focus

---

## Knowledge Maturity States

Use these consistently in frontmatter (`status` field):

| Status | Emoji | Meaning |
|--------|-------|---------|
| `seed` | 🌱 | Raw capture, just started |
| `growing` | 🌿 | Partially processed, linking happening |
| `evergreen` | 🌲 | Mature, stable, well-connected |
| `archived` | 📦 | Complete or no longer active |

---

## The Linking Mindset

When you write any note, always ask:
- "What does this remind me of?"
- "What does this contradict?"
- "What does this support or complement?"
- "Where else have I seen this idea?"
- "What project or area does this inform?"

The goal is not a collection of notes. It's a **network of ideas** where every new note increases the value of existing ones.
