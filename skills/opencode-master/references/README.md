# 🚀 OpenCode Master Skill — Complete Pack

**Ultra powerful** configuration pack for [OpenCode](https://opencode.ai) based on complete official documentation (22 consolidated pages).

## 📦 Pack Contents

```
opencode-master-skill/
├── README.md                            ← this file
├── AGENTS.md                            ← project rules (install at root)
├── skills/
│   └── opencode-master/
│       └── SKILL.md                     ← ★ THE MAIN SKILL ★
├── agents/
│   ├── reviewer.md                      ← reviewer agent (read-only)
│   └── architect.md                     ← architect agent (read-only)
├── commands/
│   ├── test.md                          ← /test — run tests with analysis
│   └── deploy-check.md                  ← /deploy-check — pre-deploy checklist
└── examples/
    └── opencode.json                    ← complete config ready for production
```

## 🛠️ Installation

### Option A — Global (all projects)

```bash
# Create global structure
mkdir -p ~/.config/opencode/{skills/opencode-master,agents,commands}

# Copy master skill
cp skills/opencode-master/SKILL.md ~/.config/opencode/skills/opencode-master/

# Copy agents
cp agents/*.md ~/.config/opencode/agents/

# Copy commands
cp commands/*.md ~/.config/opencode/commands/

# Copy base config (personalize first!)
cp examples/opencode.json ~/.config/opencode/opencode.json
```

### Option B — Per project

```bash
cd your-project/
mkdir -p .opencode/{skills/opencode-master,agents,commands}

cp /path/opencode-master-skill/skills/opencode-master/SKILL.md .opencode/skills/opencode-master/
cp /path/opencode-master-skill/agents/*.md .opencode/agents/
cp /path/opencode-master-skill/commands/*.md .opencode/commands/
cp /path/opencode-master-skill/AGENTS.md ./
cp /path/opencode-master-skill/examples/opencode.json ./
```

## 🎯 Usage

### 1. Invoke the master skill

Inside OpenCode, any agent can load it:

```
skill({ name: "opencode-master" })
```

Or simply asking: _"load the opencode-master skill and configure the project"_.

### 2. Use specialized agents

```
/agent reviewer    # delegate code review (read-only)
/agent architect   # propose designs and ADRs (read-only)
```

### 3. Slash commands

```
/test              # run tests and propose fixes
/deploy-check production
```

## 📋 What the Skill Covers (summary)

| #   | Section                                                  |
| --- | -------------------------------------------------------- |
| 1   | Config hierarchy and key files                           |
| 2   | `opencode.json` complete template                        |
| 3   | 75+ LLM providers (cloud + local + custom)               |
| 4   | Models: selection, variants, reasoning                   |
| 5   | Built-in agents + manual creation                        |
| 6   | Granular permissions (allow/ask/deny + wildcards)        |
| 7   | Built-in tools                                           |
| 8   | Custom tools (TS/JS, Python via Bun)                     |
| 9   | MCP servers (local + remote + OAuth)                     |
| 10  | LSP (33+ languages auto-detected)                        |
| 11  | Formatters (24+ built-in)                                |
| 12  | Slash commands with `$ARGUMENTS`, `` !`bash` ``, `@file` |
| 13  | AGENTS.md + Skills (discovery, validation)               |
| 14  | Plugins (events, hooks, injected tools)                  |
| 15  | Custom themes                                            |
| 16  | Proxy, certificates, enterprise network                  |
| 17  | HTTP Server + endpoints                                  |
| 18  | JS/TS SDK                                                |
| 19  | ACP: Zed, JetBrains, Neovim, CodeCompanion               |
| 20  | Troubleshooting cheatsheet                               |
| 21  | Optimization checklist                                   |
| 22  | Recommended ecosystem plugins                            |
| 23  | When to invoke the skill                                 |

## 🔗 Official Sources

All content comes from https://opencode.ai/docs/ (config, providers, network, troubleshooting, tools, rules, agents, models, themes, commands, formatters, permissions, lsp, mcp-servers, acp, skills, custom-tools, sdk, server, ecosystem, plugins).

## ✅ Post-Installation Checklist

- [ ] `opencode --version` works
- [ ] `/connect` configured at least 1 provider
- [ ] `opencode.json` personalized (API keys via `{env:...}`)
- [ ] `AGENTS.md` adapted to project stack
- [ ] Tested `skill({ name: "opencode-master" })` from agent
- [ ] Permissions for `bash` and `edit` reviewed (not too open)
- [ ] LSP for main language active
- [ ] Formatter detected and working
- [ ] At least 1 custom slash command
- [ ] Backup of `~/.local/share/opencode/auth.json` (don't commit)

---

**License**: MIT · **Compatibility**: OpenCode 1.1.1+
