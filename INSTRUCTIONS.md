# QUICK FIX - OPENCODE WON'T START

## THE ERROR

```
Error: 4 of 5 requests failed:
  - config.providers: Unexpected server error
  - provider.list: Unexpected server error
  - app.agents: Unexpected server error
  - config.get: Unexpected server error
```

## MAIN CAUSE

The OpenCode server can't initialize. Common causes:

1. **Invalid config** - misspelled fields or incorrect types
2. **60+ files in `instructions`** - this can cause timeouts
3. **Model not available** - `minimax/MiniMax-M2.7` may not be configured
4. **Corrupted cache** - needs cleaning

---

## SOLUTION 1: MINIMAL CONFIG (FASTEST)

Create a file `opencode.jsonc` in your project with THIS content:

```json
{
  // MINIMAL CONFIG - MUST WORK
  // Copy this exact content
  // IMPORTANT: include $schema for editor validation

  // DECLARE THE SCHEMA (this is REQUIRED for it to work properly)

  // BASIC PERMISSIONS
  permission: {
    read: allow,
    edit: allow,
    bash: { *: allow },
    glob: allow,
    grep: allow,
    list: allow,
    task: allow,
    todowrite: allow,
    question: allow,
    webfetch: allow,
    websearch: allow,
    external_directory: { *: allow },
    lsp: allow
  },

  // YOUR MODEL - USE THE ONE YOU HAVE CONFIGURED
  // Common options:
  //   - anthropic/claude-sonnet-4-5
  //   - openai/gpt-4o
  //   - google/gemini-2.5-flash
  //   - opencode/kimi-k2
  // COMMENT OR DELETE THIS LINE IF YOU DON'T HAVE THE MINIMAX MODEL
  model: min-max/MiniMax-M2.7
}
```

Save as `opencode.jsonc` (or `opencode.json` if you prefer without comments).

---

## SOLUTION 2: CLEAR CACHE

Run these commands in PowerShell (as Admin):

```powershell
# Clear OpenCode cache
Remove-Item -Recurse -Force $env:USERPROFILE/.cache/opencode -ErrorAction SilentlyContinue

# Clear local data (complete reset)
Remove-Item -Recurse -Force $env:USERPROFILE/.local/share/opencode -ErrorAction SilentlyContinue

# View logs (after attempting to start)
Get-ChildItem $env:USERPROFILE/.local/share/opencode/log/*.log | Sort-Object LastWriteTime -Descending | Select-Object -First 3
```

---

## SOLUTION 3: CHECK YOUR PROVIDER

Open OpenCode and run:

```
/connect
```

Select your provider (OpenAI, Anthropic, etc.) and verify:

1. That you have API key configured
2. That the model you use is available for that provider

If you don't have a provider configured, OpenCode can't start.

---

## SOLUTION 4: USE ESCAPE HATCH

If the config is so broken it won't even start, use environment variables:

```bash
# Windows (CMD)
set OPENCODE_DISABLE_PROJECT_CONFIG=1
opencode

# Windows (PowerShell)
$env:OPENCODE_DISABLE_PROJECT_CONFIG=1
opencode

# Linux/Mac
OPENCODE_DISABLE_PROJECT_CONFIG=1 opencode
```

This ignores your local `opencode.json` and uses only the global config.

---

## IF IT STILL DOESN'T WORK

1. **Check the logs**:
   - Windows: `%USERPROFILE%/.local/share/opencode/log/`
   - Mac/Linux: `~/.local/share/opencode/log/`

2. **Run with debug**:

   ```
   opencode --log-level DEBUG
   ```

3. **Report the error** at:
   - GitHub: https://github.com/anomalyco/opencode/issues
   - Discord: https://opencode.ai/discord

---

## NOTE ABOUT YOUR PROJECT

Your `adadas v2` project has very complex configs:

- 60+ files in `instructions`
- 14+ custom agents
- Multiple paths to local files (`~/rules/`, etc.)

This is NOT a problem when OpenCode DOES start, but it can cause timeouts during initial load.

**After it works**, you can gradually increase complexity.

---

## VERIFICATION

After applying changes:

1. Close OpenCode completely
2. Delete the cache (`~/.cache/opencode`)
3. Start with: `opencode --log-level DEBUG`
4. Watch the logs to confirm it starts properly

If you see `Server started` or similar in the logs, it works!
