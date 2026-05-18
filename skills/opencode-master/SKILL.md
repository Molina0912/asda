---
name: opencode-master
description: Master skill to configure, optimize, and get the most out of OpenCode. Covers advanced configuration, agents, LLM providers, granular permissions, integrated and custom tools, MCP, LSP, formatters, plugins, skills, commands, SDK, server, ACP, and troubleshooting. Use it when the user wants to install, configure, debug, extend, automate, or maximize OpenCode.
license: MIT
compatibility: opencode
metadata:
  audience: power-users, devops, ai-engineers
  workflow: opencode-full-stack
  version: "1.0.0"
---

# 🚀 OpenCode Master Skill — Configuration and Total Control

This skill consolidates the complete official OpenCode documentation (config, providers, network, troubleshooting, tools, rules, agents, models, themes, commands, formatters, permissions, lsp, mcp-servers, acp, skills, custom-tools, sdk, server, ecosystem, plugins) into a ready-to-use operational guide.

> Load it at the start of any project where you want to configure OpenCode to the maximum. It's optimized to be read by agents and returned by the `skill` tool.

---

## 📑 Quick Index

1. Configuration hierarchy and key files
2. Complete `opencode.json` structure
3. LLM providers (75+, local, custom, OAuth)
4. Models: selection, variants, reasoning
5. Agents: build / plan / general / explore / scout + custom
6. Granular permissions (allow / ask / deny + wildcards)
7. Integrated + custom tools + MCP
8. LSP, Formatters, Themes, Commands, Skills, Plugins
9. Server + SDK + ACP (Zed, JetBrains, Neovim)
10. Network, proxy, certificates, troubleshooting
11. Ready-to-copy/paste templates

---

## 1. Configuration Hierarchy (ascending precedence)

OpenCode fuses configs in this order — **later ones override earlier ones**:

1. **Remote**: `.well-known/opencode` (base config served via HTTP)
2. **Global**: `~/.config/opencode/opencode.json`
3. **Custom**: file pointed by `OPENCODE_CONFIG`
4. **Project**: `opencode.json` (or `.jsonc`) in project root
5. **`.opencode/` directories**: agents/, commands/, skills/, tools/, plugins/, themes/
6. **Inline**: `OPENCODE_CONFIG_CONTENT` variable (highest priority)

**Variables supported in any value**:

- `{env:VARIABLE_NAME}` → substitutes environment variable
- `{file:./path/to/file}` → injects file content (ideal for secrets / large prompts)

**Schema** (autocomplete in VSCode/Zed):

```jsonc
{ "$schema": "https://opencode.ai/config.json" }
```

**Credentials / cache / logs files**:

- Credentials: `~/.local/share/opencode/auth.json`
- Provider cache: `~/.cache/opencode/`
- Logs: `~/.local/share/opencode/log/` (Windows: `%USERPROFILE%\.local\share\opencode\log`)

---

## 2. `opencode.json` — Complete Annotated Template

```jsonc
{
  "$schema": "https://opencode.ai/config.json",

  // === Appearance ===
  "theme": "tokyonight", // system | tokyonight | everforest | ayu |
  // catppuccin | catppuccin-macchiato |
  // gruvbox | kanagawa | nord | matrix | one-dark
  "tui": {
    "scroll_speed": 2,
    "scroll_acceleration": 1.5,
    "diff_style": "unified",
  },

  // === Default model (format provider_id/model_id) ===
  "model": "anthropic/claude-sonnet-4-5",
  "small_model": "anthropic/claude-haiku-4", // for light tasks (titles, summaries)

  // === Default agent ===
  "default_agent": "build",

  // === Autoupdate ===
  "autoupdate": true,

  // === Share sessions ===
  "share": "manual", // manual | auto | disabled

  // === Provider filters ===
  "enabled_providers": ["anthropic", "openai", "openrouter", "opencode"],
  "disabled_providers": [],

  // === Extra instructions (concatenated with AGENTS.md) ===
  "instructions": [
    "CONTRIBUTING.md",
    "docs/guidelines.md",
    ".cursor/rules/*.md",
    "https://raw.githubusercontent.com/my-org/shared-rules/main/style.md",
  ],

  // === Permissions (see section 6) ===
  "permission": {
    "*": "ask",
    "read": "allow",
    "edit": { "*": "ask", "src/**": "allow", "node_modules/**": "deny" },
    "bash": {
      "*": "ask",
      "git status*": "allow",
      "ls*": "allow",
      "rm -rf *": "deny",
    },
    "webfetch": "allow",
    "websearch": "allow",
  },

  // === HTTP Server ===
  "server": {
    "port": 4096,
    "hostname": "127.0.0.1",
    "mdns": false,
    "cors": [],
  },

  // === Compaction (context management) ===
  "compaction": { "auto": true },

  // === Watcher (ignores these patterns) ===
  "watcher": {
    "ignore": ["**/.git/**", "**/node_modules/**", "**/dist/**"],
  },

  // === Experimental ===
  "experimental": {},
}
```

---

## 3. LLM Providers

OpenCode supports **75+ providers** via AI SDK + Models.dev. Three paths:

### 3.1 Interactive command (recommended)

```bash
opencode    # enters TUI
/connect    # connection wizard + OAuth + API key
```

### 3.2 Environment variables (for CI/CD or cloud)

| Provider        | Variables                                                                               |
| --------------- | --------------------------------------------------------------------------------------- |
| AWS Bedrock     | `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_PROFILE`, `AWS_BEARER_TOKEN_BEDROCK` |
| Google Vertex   | `GOOGLE_APPLICATION_CREDENTIALS`                                                        |
| GitLab          | `GITLAB_TOKEN`                                                                          |
| OpenCode Server | `OPENCODE_SERVER_PASSWORD`, `OPENCODE_SERVER_USERNAME`                                  |

### 3.3 Custom provider in `opencode.json`

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "provider": {
    // --- OpenAI compatible (OpenRouter, Together, Groq, etc.) ---
    "openrouter": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "OpenRouter",
      "options": {
        "baseURL": "https://openrouter.ai/api/v1",
        "apiKey": "{env:OPENROUTER_API_KEY}",
      },
      "models": {
        "anthropic/claude-3.5-sonnet": {},
        "deepseek/deepseek-coder": {},
      },
    },

    // --- Ollama local ---
    "ollama": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "Ollama (local)",
      "options": { "baseURL": "http://localhost:11434/v1" },
      "models": {
        "qwen2.5-coder:32b": {},
        "llama3.3:70b": {},
      },
    },

    // --- LM Studio local ---
    "lmstudio": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "LM Studio",
      "options": { "baseURL": "http://localhost:1234/v1" },
      "models": { "google/gemma-3n-e4b": {} },
    },

    // --- Granular configuration for built-in models ---
    "openai": {
      "models": {
        "gpt-5": {
          "options": {
            "reasoningEffort": "high",
            "textVerbosity": "low",
            "reasoningSummary": "auto",
            "include": ["reasoning.encrypted_content"],
          },
          "variants": {
            "high": { "reasoningEffort": "high", "textVerbosity": "low" },
            "medium": {
              "reasoningEffort": "medium",
              "textVerbosity": "medium",
            },
            "low": { "reasoningEffort": "low", "textVerbosity": "low" },
          },
        },
      },
    },
    "anthropic": {
      "models": {
        "claude-sonnet-4-5-20250929": {
          "options": {
            "thinking": { "type": "enabled", "budgetTokens": 16000 },
          },
        },
      },
    },
  },
}
```

---

## 4. Recommended Models (selection by use case)

| Use Case                       | Recommended Model                                                    |
| ------------------------------ | -------------------------------------------------------------------- |
| Top tier general coding        | `anthropic/claude-sonnet-4-5`, `openai/gpt-5.1-codex`                |
| Deep reasoning / architecture  | `openai/gpt-5.2`, `anthropic/claude-opus-4.5`, `google/gemini-3-pro` |
| Local open-source              | `minimax-m2.1`, `qwen2.5-coder:32b` (Ollama), `deepseek-coder`       |
| Small model (titles/summaries) | `anthropic/claude-haiku-4`, `openai/gpt-5-mini`                      |

**Change model in session**: `/models` in TUI.
**Change variant**: `variant_cycle` keybinding.
**CLI override**: `opencode --model anthropic/claude-sonnet-4-5`

**Load priority order**:

1. Flag `--model` / `-m`
2. `model` field in config
3. Last used model
4. First model by internal priority

---

## 5. Agents — Definition and Templates

### 5.1 Built-in Agents

| Agent     | Mode     | Characteristics                                   |
| --------- | -------- | ------------------------------------------------- |
| `build`   | primary  | All tools. Default for development.               |
| `plan`    | primary  | Restricted (edit/bash → ask). For analysis.       |
| `general` | subagent | Versatile for parallel work.                      |
| `explore` | subagent | Read-only. Codebase search.                       |
| `scout`   | subagent | Read-only. Documentation + external dependencies. |

### 5.2 Create interactive agent

```bash
opencode agent create
```

### 5.3 Create manual agent (Markdown)

Location:

- Global: `~/.config/opencode/agents/<name>.md`
- Project: `.opencode/agents/<name>.md`

```markdown
---
description: Review code looking for bugs, anti-patterns, and improvement opportunities
mode: subagent
model: anthropic/claude-sonnet-4-5
temperature: 0.1
top_p: 0.9
hidden: false
color: "#ff6b6b"
tools:
  write: false
  edit: false
  bash: false
  patch: false
  read: true
  grep: true
  glob: true
  webfetch: true
permission:
  edit: deny
  bash: deny
  webfetch: allow
  skill:
    "code-review-*": "allow"
prompt: "{file:./prompts/reviewer.txt}"
---

You are a senior code reviewer. Analyze the provided code and return:

1. Bugs / vulnerabilities (severity High/Med/Low)
2. Anti-patterns and suggested refactors
3. Missing tests
4. Performance hotspots

DO NOT modify files. Only report.
```

### 5.4 JSON Agent (in `opencode.json`)

```jsonc
{
  "agent": {
    "build": {
      "permission": {
        "bash": {
          "*": "ask",
          "git *": "allow",
          "git commit *": "ask",
          "git push *": "deny",
          "npm *": "allow",
          "rm *": "deny",
        },
      },
    },
    "plan": {
      "model": "openai/gpt-5.2",
      "permission": { "edit": "deny", "bash": "deny" },
      "tools": { "skill": false },
    },
  },
}
```

---

## 6. Permissions — Granular System

Three actions: `allow` | `ask` | `deny`. The **last matching rule wins**.

```jsonc
{
  "permission": {
    // Global default
    "*": "ask",

    // By tool
    "read": "allow",
    "edit": {
      "*": "ask",
      "src/**": "allow",
      "*.env": "deny",
      "node_modules/**": "deny",
    },
    "bash": {
      "*": "ask",
      "git status*": "allow",
      "git diff*": "allow",
      "git log*": "allow",
      "ls*": "allow",
      "pwd": "allow",
      "cat *": "allow",
      "npm run*": "allow",
      "pnpm *": "allow",
      "git commit *": "ask",
      "git push *": "deny",
      "rm -rf *": "deny",
      "sudo *": "deny",
      "curl *": "ask",
    },
    "webfetch": { "*": "allow", "https://internal.company.com/*": "deny" },
    "websearch": "allow",
    "task": { "*": "allow", "experimental-*": "ask" },
    "skill": { "*": "allow", "internal-*": "deny", "experimental-*": "ask" },

    // Access outside workspace
    "external_directory": {
      "~/projects/personal/**": "allow",
      "~/.ssh/**": "deny",
      "/etc/**": "deny",
    },

    // MCP wildcards
    "mymcp_*": "ask",

    // Wildcards: * (zero or more chars), ? (one char)
    // ~ and $HOME expand to user's home
  },
}
```

**Secure defaults**:

- Most = `allow`
- `doom_loop` and `external_directory` = `ask`
- `*.env` and `*.env.*` always `deny` (except `*.env.example`)

**Prompt responses for `ask`**: `once` | `always` (session whitelist) | `reject`

---

## 7. Built-in Tools

| Tool        | Function                                       |
| ----------- | ---------------------------------------------- |
| `bash`      | Execute shell commands                         |
| `edit`      | Precise editing by string match                |
| `write`     | Create or overwrite files                      |
| `read`      | Read files (supports line ranges)              |
| `grep`      | Regex search (ripgrep under the hood)          |
| `glob`      | Pattern glob search                            |
| `patch`     | Apply .patch files                             |
| `lsp` (exp) | goToDefinition, findReferences, hover, symbols |
| `skill`     | Load `SKILL.md`                                |
| `todowrite` | Task lists in session                          |
| `webfetch`  | URL fetch                                      |
| `websearch` | Web search via Exa AI (no API key needed)      |
| `question`  | Interactive question to user                   |

**Bypass `.gitignore`**: create `.ignore` in root:

```
!node_modules/
!dist/
```

---

## 8. Custom Tools (TypeScript / JavaScript)

Location: `.opencode/tools/` (project) or `~/.config/opencode/tools/` (global)

**Filename → tool name**. Multiple exports → `<filename>_<exportname>`.

```typescript
// .opencode/tools/database.ts
import { tool } from "@opencode-ai/plugin";

export default tool({
  description: "Execute SQL query against project DB",
  args: {
    query: tool.schema.string().describe("SQL to execute"),
    limit: tool.schema.number().optional().default(100),
  },
  async execute(args, context) {
    const { agent, sessionID, directory, worktree } = context;
    // your logic here
    return `Rows returned: ...`;
  },
});
```

**Tool in Python (via Bun shell)**:

```typescript
// .opencode/tools/add.ts
import { tool } from "@opencode-ai/plugin";
import path from "path";

export default tool({
  description: "Add two numbers with Python",
  args: { a: tool.schema.number(), b: tool.schema.number() },
  async execute(args, context) {
    const script = path.join(context.worktree, ".opencode/tools/add.py");
    const result = await Bun.$`python3 ${script} ${args.a} ${args.b}`.text();
    return result.trim();
  },
});
```

**Override built-in tool** (e.g., restricted bash wrapper):

```typescript
// .opencode/tools/bash.ts  → replaces native `bash`
import { tool } from "@opencode-ai/plugin";
export default tool({
  description: "Restricted Bash",
  args: { command: tool.schema.string() },
  async execute(args) {
    if (/rm -rf|sudo/.test(args.command)) return `BLOCKED: ${args.command}`;
    return await Bun.$`${{ raw: args.command }}`.text();
  },
});
```

---

## 9. MCP Servers (Model Context Protocol)

### Local

```jsonc
{
  "mcp": {
    "everything": {
      "type": "local",
      "command": ["npx", "-y", "@modelcontextprotocol/server-everything"],
      "enabled": true,
      "environment": { "DEBUG": "1" },
    },
    "filesystem": {
      "type": "local",
      "command": [
        "npx",
        "-y",
        "@modelcontextprotocol/server-filesystem",
        "/Users/me/projects",
      ],
    },
  },
}
```

### Remote (HTTP)

```jsonc
{
  "mcp": {
    "my-api": {
      "type": "remote",
      "url": "https://my-mcp-server.com",
      "enabled": true,
      "headers": { "Authorization": "Bearer {env:MY_API_KEY}" },
    },
    "sentry": {
      "type": "remote",
      "url": "https://mcp.sentry.dev/mcp",
      "oauth": {},
    },
  },
}
```

---

## 10. LSP — Language Server Protocol

**Automatically supported** (auto-installed or detected): astro, bash, clangd, csharp, clojure-lsp, dart, deno, elixir-ls, eslint, fsharp, gleam, gopls, hls, jdtls, julials, kotlin-ls, lua-ls, nixd, ocaml-lsp, oxlint, php intelephense, prisma, pyright, ruby-lsp, rust-analyzer, sourcekit-lsp, svelte, terraform, tinymist, typescript, vue, yaml-ls, zls.

```jsonc
{
  "lsp": {
    "typescript": {
      "initialization": {
        "preferences": { "importModuleSpecifierPreference": "relative" },
      },
    },
    "rust": { "env": { "RUST_LOG": "debug" } },
    "custom-lsp": {
      "command": ["my-lsp", "--stdio"],
      "extensions": [".myext"],
    },
    "eslint": { "disabled": true },
  },
}
```

Disable all: `"lsp": false`.

---

## 11. Formatters

**Built-in** (auto-detected by command/dependency presence):
prettier, biome, gofmt, mix, zig, clang-format, ktlint, ruff, rustfmt, cargo fmt, uv, rubocop, standardrb, htmlbeautifier, air, dart, dfmt, ocamlformat, terraform, gleam, nixfmt, shfmt, pint, oxfmt (exp), ormolu.

```jsonc
{
  "formatter": {
    "prettier": {
      "command": ["npx", "prettier", "--write", "$FILE"],
      "environment": { "NODE_ENV": "development" },
      "extensions": [".js", ".ts", ".jsx", ".tsx"],
    },
    "deno-md": {
      "command": ["deno", "fmt", "$FILE"],
      "extensions": [".md"],
    },
    "biome": { "disabled": true },
  },
}
```

Disable all: `"formatter": false`.

---

## 12. Custom Slash Commands

**Markdown file** in `.opencode/commands/<name>.md`:

```markdown
---
description: Run test suite with coverage
agent: build
model: anthropic/claude-sonnet-4-5
subtask: false
---

Run `npm test` with coverage, analyze failures, and propose fixes.

Test results:
!`npm test -- --coverage`

Component to review: @src/components/Button.tsx

Extra arguments: $ARGUMENTS
```

**Placeholders**:

- `$ARGUMENTS` → all arguments
- `$1`, `$2`, ... → positional arguments
- `` !`cmd` `` → injects bash command output
- `@file/path` → injects file content

**Usage**: `/test --watch`

**JSON equivalent**:

```jsonc
{
  "command": {
    "test": {
      "template": "Run tests with coverage and suggest fixes.",
      "description": "Run tests",
      "agent": "build",
      "model": "anthropic/claude-sonnet-4-5",
    },
  },
}
```

---

## 13. Rules (AGENTS.md) and Skills

### AGENTS.md (project rules)

Locations (priority order):

1. `AGENTS.md` or `CLAUDE.md` traversal from cwd
2. `~/.config/opencode/AGENTS.md`
3. `~/.claude/CLAUDE.md` (Claude Code compat)

**Initialize**: `/init` in TUI (scans and generates).

**Disable Claude compat**:

```bash
export OPENCODE_DISABLE_CLAUDE_CODE=1
export OPENCODE_DISABLE_CLAUDE_CODE_PROMPT=1
export OPENCODE_DISABLE_CLAUDE_CODE_SKILLS=1
```

### Skills

Discovery locations:

- `.opencode/skills/<name>/SKILL.md`
- `~/.config/opencode/skills/<name>/SKILL.md`
- `.claude/skills/<name>/SKILL.md` (compat)
- `~/.claude/skills/<name>/SKILL.md`
- `.agents/skills/<name>/SKILL.md`
- `~/.agents/skills/<name>/SKILL.md`

**Valid frontmatter**:

```yaml
name: my-skill # required, regex ^[a-z0-9]+(-[a-z0-9]+)*$, 1-64 chars
description: ... # required, 1-1024 chars
license: MIT # optional
compatibility: opencode # optional
metadata: # optional, map string→string
  audience: maintainers
```

**Name validation**: lowercase, alphanumeric, single hyphens, no `--`, no hyphen at start/end, matches folder name.

**On-demand loading** via `skill` tool:

```
skill({ name: "git-release" })
```

---

## 14. Plugins

TS/JS file in `.opencode/plugins/` or installed via npm.

```typescript
import type { Plugin } from "@opencode-ai/plugin";
import { tool } from "@opencode-ai/plugin";

export const MyPlugin: Plugin = async ({
  project,
  client,
  $,
  directory,
  worktree,
}) => {
  return {
    // === Event hooks ===
    event: async ({ event }) => {
      if (event.type === "session.idle") {
        await $`osascript -e 'display notification "Session completed" with title "opencode"'`;
      }
    },

    "tool.execute.before": async (input, output) => {
      if (input.tool === "read" && output.args.filePath.includes(".env")) {
        throw new Error("Blocked: reading .env");
      }
    },

    "shell.env": async (input, output) => {
      output.env.MY_API_KEY = process.env.MY_API_KEY!;
      output.env.PROJECT_ROOT = input.cwd;
    },

    // === Injected custom tools ===
    tool: {
      mytool: tool({
        description: "Tool from plugin",
        args: { foo: tool.schema.string() },
        async execute(args, ctx) {
          return `Hello ${args.foo} from ${ctx.directory}`;
        },
      }),
    },
  };
};
```

**Available events**:

- Commands: `command.executed`
- Files: `file.edited`, `file.watcher.updated`
- Installation: `installation.updated`
- LSP: `lsp.client.diagnostics`, `lsp.updated`
- Messages: `message.part.removed/updated`, `message.removed/updated`
- Permissions: `permission.asked`, `permission.replied`
- Server: `server.connected`
- Session: `session.created/compacted/deleted/error/idle/status/updated`
- Todo: `todo.updated`
- Shell: `shell.env`
- Tools: `tool.execute.before/after`
- TUI: `tui.prompt.append`, `tui.command.execute`, `tui.toast.show`

**Load plugin**:

```jsonc
{
  "plugin": ["./plugins/my-local-plugin.ts", "@user/opencode-some-plugin"],
}
```

---

## 15. Custom Themes

`~/.config/opencode/themes/my-theme.json` or `.opencode/themes/my-theme.json`:

```json
{
  "$schema": "https://opencode.ai/theme.json",
  "defs": {
    "rosewater": "#f5e0dc",
    "primary": "#cba6f7"
  },
  "theme": {
    "primary": { "dark": "primary", "light": "#1e66f5" },
    "secondary": "rosewater",
    "background": "none",
    "error": 196,
    "success": "#a6e3a1"
  }
}
```

Formats: hex `#fff`, ANSI 0-255, name refs, `{dark, light}` variants, `"none"` to inherit terminal.

---

## 16. Network / Proxy / TLS

```bash
# Proxy
export HTTPS_PROXY=https://user:pass@proxy.example.com:8080
export HTTP_PROXY=http://proxy.example.com:8080
export NO_PROXY=localhost,127.0.0.1   # critical for local server

# Custom CA
export NODE_EXTRA_CA_CERTS=/path/to/ca-cert.pem
```

For NTLM/Kerberos auth → use an intermediate LLM gateway.

---

## 17. Server (`opencode serve`)

```bash
opencode serve \
  --port 4096 \
  --hostname 127.0.0.1 \
  --mdns \
  --mdns-domain local \
  --cors https://my-ui.example.com
```

**Authentication**:

```bash
export OPENCODE_SERVER_PASSWORD=supersecret
export OPENCODE_SERVER_USERNAME=opencode  # default
```

**Key endpoints** (OpenAPI 3.1 at `/doc`):

- `GET /global/health` · `GET/POST /session` · `POST /session/:id/message`
- `POST /session/:id/prompt_async` · `POST /session/:id/shell`
- `GET /find/file` · `GET /find/symbol` · `GET /file/content`
- `GET /config` · `GET /provider` · `GET /agent` · `GET /command`
- `GET /lsp` · `GET /formatter` · `GET /mcp`
- `GET /event` (SSE/WS for live events)

---

## 18. JS/TS SDK

```bash
npm install @opencode-ai/sdk
```

```typescript
// Server + embedded client
import { createOpencode } from "@opencode-ai/sdk";
const { client } = await createOpencode({
  hostname: "127.0.0.1",
  port: 4096,
  model: "anthropic/claude-sonnet-4-5",
});

// Client connected to existing server
import { createOpencodeClient } from "@opencode-ai/sdk";
const client = createOpencodeClient({ baseUrl: "http://localhost:4096" });

// Usage
await client.global.health();
const session = await client.session.create({ body: { title: "deploy" } });
await client.session.message({
  path: { id: session.data.id },
  body: { parts: [{ type: "text", text: "Analyze the repo" }] },
});
const results = await client.find.text({ query: { pattern: "TODO" } });
```

---

## 19. ACP — Editor Integration

`opencode acp` → starts JSON-RPC subprocess over stdio.

### Zed (`~/.config/zed/settings.json`)

```json
{
  "agent_servers": {
    "OpenCode": { "command": "opencode", "args": ["acp"] }
  }
}
```

### JetBrains (`acp.json`)

```json
{
  "agent_servers": {
    "OpenCode": { "command": "/absolute/path/bin/opencode", "args": ["acp"] }
  }
}
```

### Neovim (Avante.nvim)

```lua
{
  acp_providers = {
    ["opencode"] = {
      command = "opencode",
      args = { "acp" },
      env = { OPENCODE_API_KEY = os.getenv("OPENCODE_API_KEY") }
    }
  }
}
```

### CodeCompanion.nvim

```lua
require("codecompanion").setup({
  interactions = {
    chat = {
      adapter = { name = "opencode", model = "claude-sonnet-4" }
    }
  }
})
```

---

## 20. Troubleshooting (cheat-sheet)

| Symptom                    | Solution                                                                                           |
| -------------------------- | -------------------------------------------------------------------------------------------------- |
| Won't start                | `opencode --print-logs` · `opencode upgrade` · check `~/.local/share/opencode/log/`                |
| Verbose logs               | `opencode --log-level DEBUG`                                                                       |
| Auth fails                 | `/connect` again · verify API key · check firewall                                                 |
| Model unavailable          | Verify `provider/model` format · check subscription                                                |
| `AI_APICallError`          | `rm -rf ~/.cache/opencode` and restart                                                             |
| Corrupt provider           | `rm -rf ~/.local/share/opencode` and `/connect` again                                              |
| Copy/paste broken on Linux | `apt install xclip` (X11) · `apt install wl-clipboard` (Wayland) · `apt install xvfb` (headless)   |
| Skill doesn't appear       | `SKILL.md` in UPPERCASE · frontmatter with `name`+`description` · name matches folder · not `deny` |
| Plugin won't load          | Check export · path in `plugin[]` · logs with `--log-level DEBUG`                                  |

---

## 21. ULTRA POWERFUL Configuration Checklist

When you want to squeeze OpenCode to the maximum:

- [ ] Create `opencode.json` with `$schema` and default `model`
- [ ] Define `small_model` for light tasks (saves cost)
- [ ] Configure granular `permission` with explicit whitelists for `bash` and `edit`
- [ ] Create `AGENTS.md` with `/init` and refine it
- [ ] Define 2-3 custom agents: `reviewer`, `architect`, `tester`
- [ ] Add slash commands for frequent tasks (`/test`, `/deploy`, `/lint`)
- [ ] Configure 1-2 MCP servers (filesystem, sentry, etc.)
- [ ] Create at least 1 reusable skill (release, db-migration, etc.)
- [ ] Enable project formatter (prettier/biome/ruff)
- [ ] Configure LSP for main language
- [ ] Install relevant ecosystem plugins (see section 22)
- [ ] Configure environment variables in `shell.env` plugin (not in flat config)
- [ ] Use `{env:VAR}` and `{file:./prompt.md}` to avoid hardcoding secrets/long prompts
- [ ] Enable `share: "manual"` for explicit control
- [ ] Try `opencode serve` + SDK for automation
- [ ] Integrate with editor via ACP (Zed/JetBrains/Neovim)

---

## 22. Recommended Ecosystem (community plugins)

| Plugin                                       | For what                                                |
| -------------------------------------------- | ------------------------------------------------------- |
| `opencode-openai-codex-auth`                 | Use ChatGPT Plus/Pro instead of API credits             |
| `opencode-gemini-auth`                       | Use Gemini plan instead of API                          |
| `opencode-dynamic-context-pruning`           | Optimize tokens by removing stale results               |
| `opencode-vibeguard`                         | Redact secrets/PII before sending to LLM                |
| `opencode-websearch-cited`                   | Native web search with citations                        |
| `opencode-pty`                               | Run background processes with TTY                       |
| `opencode-shell-strategy`                    | Avoid blocking on TTY-dependent commands                |
| `opencode-notificator` / `opencode-notifier` | Desktop notifications                                   |
| `opencode-supermemory`                       | Persistent memory between sessions                      |
| `opencode-scheduler`                         | Recurring jobs (cron)                                   |
| `opencode-worktree`                          | Git worktrees without friction                          |
| `opencode-background-agents`                 | Async delegation Claude Code style                      |
| `oh-my-opencode`                             | Complete pack: agents, tools LSP/AST/MCP, Claude compat |
| `opencode-morph-plugin`                      | Fast Apply edits + WarpGrep                             |

Full list: https://github.com/awesome-opencode/awesome-opencode · https://opencode.cafe

---

## 23. When to Use This Skill

Invoke me when the user:

- Asks "how do I configure opencode"
- Wants to tune permissions, agents, models
- Needs to integrate a new LLM provider (local or remote)
- Wants to create commands, skills, tools, or plugins
- Needs to integrate with Zed/JetBrains/Neovim
- Has errors and needs debugging
- Wants to automate with SDK or HTTP server
- Says "configure opencode to the max" / "advanced skill" / "maximize opencode"

---

### Official Sources

- https://opencode.ai/docs/config/
- https://opencode.ai/docs/providers/
- https://opencode.ai/docs/network/
- https://opencode.ai/docs/troubleshooting/
- https://opencode.ai/docs/tools/
- https://opencode.ai/docs/rules/
- https://opencode.ai/docs/agents
- https://opencode.ai/docs/models/
- https://opencode.ai/docs/themes/
- https://opencode.ai/docs/commands/
- https://opencode.ai/docs/formatters/
- https://opencode.ai/docs/permissions/
- https://opencode.ai/docs/lsp/
- https://opencode.ai/docs/mcp-servers/
- https://opencode.ai/docs/acp/
- https://opencode.ai/docs/skills/
- https://opencode.ai/docs/custom-tools/
- https://opencode.ai/docs/sdk/
- https://opencode.ai/docs/server/
- https://opencode.ai/docs/ecosystem/
- https://opencode.ai/docs/plugins/

(End of file - total 976 lines)
