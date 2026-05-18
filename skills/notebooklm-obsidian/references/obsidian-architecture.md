# Obsidian Vault Architecture for Second Brain

## Recommended: Hybrid PARA + Zettelkasten Vault

The most powerful setup for knowledge workers combines project management (PARA) with atomic note-taking (Zettelkasten).

```
📁 YourVault/
│
├── 000 Home & Meta/
│   ├── 000 Home.md                 ← Master index, start here
│   ├── 001 About This Vault.md
│   ├── 002 Templates/
│   └── 003 Dashboards/
│
├── 100 Inbox/                      ← Raw captures, unprocessed
│   ├── NotebookLM Sessions/        ← AI session logs
│   └── Quick Captures/
│
├── 200 Projects/                   ← Active projects (PARA)
│   └── PROJECT_NAME/
│       ├── _Project Hub.md         ← MOC for this project
│       ├── Notes/
│       └── Assets/
│
├── 300 Areas/                      ← Ongoing responsibilities
│   ├── Work/
│   ├── Learning/
│   ├── Health/
│   └── Personal/
│
├── 400 Resources/                  ← Reference knowledge
│   ├── Topics/                     ← Zettels organized by topic
│   ├── Literature Notes/           ← Per-source processed notes
│   └── MOCs/                       ← Maps of Content
│
├── 500 Archives/                   ← Completed/inactive
│
├── 600 NotebookLM/                 ← NotebookLM integration hub
│   ├── Notebooks/                  ← One folder per NLM notebook
│   │   └── NOTEBOOK_NAME/
│   │       ├── _Session Log.md     ← Q&A history
│   │       ├── _Summary.md
│   │       └── Zettels/
│   └── Assets/                     ← Downloaded artifacts
│       ├── audio/
│       ├── mindmaps/
│       ├── reports/
│       ├── flashcards/
│       └── slides/
│
└── 700 Daily Notes/                ← Daily journaling + capture
    └── YYYY/
        └── MM/
            └── YYYY-MM-DD.md
```

---

## Note Type Definitions

### 🌱 Fleeting Notes (Inbox)
- Raw captures, quick thoughts, URLs to process
- Lifespan: 24-48 hours max
- Action: Process into Literature or Zettel notes
- Location: `100 Inbox/`

### 📖 Literature Notes  
- One note per source (book, article, video, podcast)
- Summarize in your own words
- Location: `400 Resources/Literature Notes/`
- Template: `templates/literature-note.md`

### ⚛️ Zettel (Atomic Notes)
- One idea per note — the core unit of knowledge
- Timeless, concept-focused
- Dense with links to related zettels
- Location: `400 Resources/Topics/<topic>/`
- Template: `templates/zettel.md`

### 🗺️ MOC (Map of Content)
- Index note linking related zettels on a topic
- Provides navigation and structure
- Not a list dump — add brief context to each link
- Location: `400 Resources/MOCs/`
- Template: `templates/moc.md`

### 🏗️ Project Hub
- Central note for an active project
- Links to all relevant notes, tasks, resources
- Location: `200 Projects/<name>/`
- Template: `templates/project.md`

### 🧪 NotebookLM Session Log
- Record of a NotebookLM Q&A session
- Includes: notebook used, questions asked, AI answers
- Processed insights → new zettels
- Location: `600 NotebookLM/Notebooks/<name>/`
- Template: `templates/notebook-session.md`

---

## Linking Philosophy

**The vault's value = quality of its connections.**

### Rules
1. **Link liberally** — When mentioning a concept that has (or should have) a note, link it
2. **Meaningful links only** — Don't link just to link; add a phrase explaining why
3. **Backlinks are your index** — Every concept note gets rich backlinks
4. **MOCs as entry points** — Navigate via MOCs, not folder browsing

### Link Types in Obsidian
```markdown
[[Note Name]]                    # Basic link
[[Note Name|Display Text]]       # Aliased link  
[[Note Name#Heading]]            # Link to section
![[image.png]]                   # Embed image
![[Note Name]]                   # Embed entire note
![[Note Name#Heading]]           # Embed section
```

---

## Tagging System

Use a consistent hierarchical tag system:

```
#type/zettel
#type/literature
#type/moc
#type/project
#type/daily

#status/seed        🌱 New, rough
#status/growing     🌿 Developing
#status/evergreen   🌲 Mature, stable
#status/archived    📦 Done

#domain/ai
#domain/programming
#domain/science
#domain/philosophy
#domain/business

#source/notebooklm
#source/book
#source/article
#source/video
#source/podcast

#action/to-process
#action/to-link
#action/to-expand
```

---

## Essential Obsidian Plugins

### Core (Built-in, enable these)
- **Graph View** — Visualize note connections
- **Backlinks** — See what links to each note
- **Outgoing Links** — See what each note links to
- **Templates** — Use the templates in this skill
- **Daily Notes** — Daily note workflow
- **Canvas** — Visual whiteboard for brainstorming

### Community Plugins (High Priority)
| Plugin | Purpose |
|--------|---------|
| **Dataview** | Query notes like a database |
| **Templater** | Advanced templates with code |
| **QuickAdd** | Fast capture and template insertion |
| **Kanban** | Project management boards |
| **Excalidraw** | Hand-drawn diagrams and mind maps |
| **Calendar** | Calendar view for daily notes |
| **Mind Map** | Visualize note as mind map |
| **Linter** | Auto-format frontmatter |
| **Tag Wrangler** | Manage and rename tags |
| **Advanced Tables** | Markdown table editor |
| **Obsidian Git** | Auto-backup to GitHub |
| **Pandoc** | Export to PDF, DOCX, etc. |

### For NotebookLM Integration
| Plugin | Purpose |
|--------|---------|
| **Dataview** | Query NotebookLM sessions by date/topic |
| **QuickAdd** | Hotkey to create session log |
| **Templater** | Auto-fill frontmatter with dates |

---

## Dataview Queries for Second Brain

### Active Projects Dashboard
```dataview
TABLE status, created, modified
FROM "200 Projects"
WHERE type = "project" AND status != "archived"
SORT modified DESC
```

### Recent NotebookLM Sessions
```dataview
TABLE notebook, tags, created
FROM "600 NotebookLM/Notebooks"
SORT created DESC
LIMIT 10
```

### Notes Needing Links
```dataview
LIST
FROM "400 Resources"
WHERE length(file.outlinks) < 3
AND type = "zettel"
SORT file.ctime DESC
```

### Knowledge by Topic
```dataview
TABLE length(rows) AS "Note Count"
FROM "400 Resources/Topics"
GROUP BY file.folder
SORT length(rows) DESC
```

### Orphaned Notes (No Backlinks)
```dataview
LIST
WHERE length(file.inlinks) = 0
AND file.name != "Home"
```

---

## Note Maturity Lifecycle

```
CAPTURE (Fleeting/Inbox)
  │ Process within 48h
  ▼
LITERATURE NOTE (per source)
  │ Extract atomic ideas
  ▼
ZETTEL (one idea = one note)
  │ Link to related zettels
  ▼
MOC (cluster of zettels on topic)
  │ Emerges organically
  ▼
PROJECT/OUTPUT (book, article, decision)
  │ Apply knowledge
  ▼
ARCHIVE (completed)
```

---

## Home Note Structure (000 Home.md)

```markdown
# 🧠 Second Brain

*Last updated: {{date}}*

## 🔥 Active Projects
- [[Project A Hub]]
- [[Project B Hub]]

## 🗺️ Maps of Content
- [[MOC - Artificial Intelligence]]
- [[MOC - Software Engineering]]
- [[MOC - Personal Development]]

## 📓 Recent NotebookLM Sessions
- [[NLM - Topic Session 2025-01-15]]

## 📊 Vault Stats
```dataview
TABLE length(rows) as Count
WHERE file.name != "Home"
GROUP BY type
```

## 🌱 To Process (Inbox)
```dataview
LIST FROM "100 Inbox" SORT file.ctime DESC LIMIT 5
```
```
