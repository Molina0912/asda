# RULE: Exclusively Lowercase Naming

// 📦 depends on: [[zero-errors]]

## philosophy

**lowercase only. no exceptions. always.**

camelCase, PascalCase, kebab-case (in names), SCREAMING_SNAKE_CASE are prohibited.

## reasons

- absolute visual consistency
- no ambiguity between files and symbols
- cross-platform compatibility (case-insensitive FS on Windows/macOS)
- faster reading (no need to decode casing)
- elimination of silly style debates

## what's prohibited

### file names

```
❌ PROHIBITED                    ✅ MANDATORY
─────────────────────────────────────────────────
UserService.ts                  user-service.ts
authMiddleware.ts               auth-middleware.ts
helper.utils.ts                 helper-utils.ts
MyClass.js                      my-class.js
config.JSON                     config.json
APIConnector.ts                 api-connector.ts
```

### variable names, functions, methods

```
❌ PROHIBITED                    ✅ MANDATORY
─────────────────────────────────────────────────
const userName                  const username
let isValid                     let isvalid
const maxCount                  const maxcount
function calculateTotal()       function calculate_total()
function getUserById()          function get_user_by_id()
```

### classes (NEVER use classes in new code)

```
❌ PROHIBITED                    ✅ MANDATORY
─────────────────────────────────────────────────
class PlayerController          class player_controller
class EnemyManager              NO CLASSES
```

### constants

```
❌ PROHIBITED                    ✅ MANDATORY
─────────────────────────────────────────────────
const MAX_SIZE = 100             const max_size = 100
const API_KEY = 'xxx'            const api_key = 'xxx'
const DEFAULT_TIMEOUT           const default_timeout
```

### imports/exports

```
❌ PROHIBITED                    ✅ MANDATORY
─────────────────────────────────────────────────
import { UserService }          import { user_service }
export default function foo()  export function foo()
export { validateUser }         export { validate_user }
```

### URLs and paths

```
❌ PROHIBITED                    ✅ MANDATORY
─────────────────────────────────────────────────
https://API.MyService.com       https://api.myservice.com
./components/Header.tsx         ./components/header.tsx
/assets/images/UserIcon.png     /assets/images/user-icon.png
```

### configuration strings

```
❌ PROHIBITED                    ✅ MANDATORY
─────────────────────────────────────────────────
{ "userName": "john" }          { "username": "john" }
{ "isActive": true }            { "isactive": true }
```

## verification checklist

```
□ file name all lowercase?
□ folders all lowercase?
□ variables lowercase?
□ functions lowercase with underscores?
□ constants lowercase?
□ no camelCase in any symbol?
□ no PascalCase in names?
□ URLs lowercase?
□ JSON keys lowercase?
□ configuration strings lowercase?
```

## how to auto-correct

### bash (Linux/macOS/Windows Git Bash)

```bash
# rename files to lowercase
find . -type f -name '*[A-Z]*' | while read f; do
    mv "$f" "$(echo "$f" | tr 'A-Z' 'a-z')"
done

# rename folders to lowercase
find . -type d -name '*[A-Z]*' | sort -r | while read d; do
    mv "$d" "$(echo "$d" | tr 'A-Z' 'a-z')"
done
```

### PowerShell (Windows)

```powershell
# files
Get-ChildItem -Recurse -File | Where-Object { $_.Name -cmatch '[A-Z]' } | ForEach-Object {
    Rename-Item $_.FullName $_.Name.ToLower()
}

# folders
Get-ChildItem -Recurse -Directory | Where-Object { $_.Name -cmatch '[A-Z]' } | Sort-Object { $_.FullName.Length } -Descending | ForEach-Object {
    Rename-Item $_.FullName $_.Name.ToLower()
}
```

### ESLint rule (in your .eslintrc)

```json
{
  "rules": {
    "no-tabs": "error",
    "quote-props": ["error", "as-needed"],
    "id-blacklist": ["^[A-Z]", "^[a-z]+[A-Z]"]
  }
}
```

## regex to detect violations

```
# Detect camelCase in code
[A-Z][a-z]+[A-Z]

# Detect PascalCase (starts with uppercase)
^[A-Z][a-zA-Z]*\.(js|ts|tsx)$

# Detect SCREAMING_SNAKE_CASE
[A-Z][A-Z_]+[A-Z]
```

## acceptable exceptions

| context                   | reason                       | example                       |
| ------------------------- | ---------------------------- | ----------------------------- |
| third-party env constants | external API requires casing | `process.env.OAUTH_CLIENT_ID` |
| external API keys         | third-party data             | `stripe_customer_id`          |
| auto-generations          | tool output                  | output of parser generator    |
| legacy migrations         | don't break existing         | maintain current state        |

## violation signals (quick review)

```
- .ts/.js/.tsx files with PascalCase name
- constants in UPPERCASE
- variable names in camelCase
- classes declared with class Xxx
- imports with uppercase in paths
```

## CI/CD verification

```yaml
# .github/workflows/lint.yml
- name: Check lowercase filenames
  run: |
    ! find . -type f -name '*[A-Z]*' | grep -E '\.(ts|js|tsx|jsx)$'
```

---

✅ applies: absolute_consistency + zero_debates + cross_platform
