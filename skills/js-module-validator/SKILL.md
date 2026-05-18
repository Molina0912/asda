---
name: js-module-validator
description: |
  USE THIS SKILL when:
  - Creating or modifying JavaScript files with ES modules (import/export)
  - User asks for "rule" or "validation" to avoid import/export errors
  - Errors like "does not provide an export named 'X'"
  - JavaScript/TypeScript projects with multiple modules

  This skill validates that all exports are correct and imports match.
---

# JS Module Validator - Export/Import Validation Rule

## Common Problem

In ES6 JavaScript modules, a frequent error is:

```
Uncaught SyntaxError: The requested module '/src/file.js' does not provide an export named 'NAME'
```

This happens when:

1. `const VALUE = ...` is declared but imported as `export const VALUE`
2. `export default` is used but imported as `import { VALUE }`
3. `export` keyword is omitted in a constant or function declaration

## GOLDEN RULE: Mandatory Export Verification

### For every JavaScript file you create or modify:

1. **Identify all exports in the file**
   - Search for lines with `export` (not just `export function`, also `export const`, `export class`)
   - Note the exact name of each export

2. **Verify each import**
   - The import `{ A, B, C }` requires A, B, C to exist as named exports
   - If it's `export default`, import with `import Name from` (without braces)
   - If it's `export const NAME`, import with `import { NAME } from`

3. **Decision table for exports:**

| Declaration              | Correct Export          | Correct Import       |
| ------------------------ | ----------------------- | -------------------- |
| `const X = 1`            | ❌ Does not export      | -                    |
| `export const X = 1`     | ✅ `export const X`     | `import { X } from`  |
| `export function fn()`   | ✅ `export function fn` | `import { fn } from` |
| `export default class C` | ✅ `export default C`   | `import C from`      |

## Quick Validation Checklist

Before considering a JavaScript file "validated", verify:

```
□ Do all exports have the 'export' keyword?
□ Do imports use { } for named exports?
□ Do imports NOT use { } for export default?
□ Do names in imports exactly match exports?
□ Do uppercase/lowercase match?
□ Does game-state.js export CONFIG and GAME_STATES?
□ Do files using CONFIG/GAME_STATES import them correctly?
```

## Example of Correct File

```javascript
// ✅ CORRECT - all exports are explicit
export const CONFIG = { value: 1 };
export const GAME_STATES = { A: "a", B: "b" };

export function getValue() {
  return CONFIG.value;
}
export default class MyClass {}
```

```javascript
// ❌ INCORRECT - game-state.js without exports
const CONFIG = { value: 1 }; // ERROR: cannot be imported
const GAME_STATES = { A: "a" }; // ERROR: cannot be imported
```

## Automatic Verification Script

To verify an entire project, use this command:

```bash
# Find files that import CONFIG or GAME_STATES but the source file doesn't export it
grep -r "import.*CONFIG" --include="*.js" | cut -d: -f1 | sort -u
```

Then manually verify that each imported file has the corresponding export.

## Pattern to Detect Common Errors

Search for these patterns in code:

| Dangerous Pattern                                          | Error Signal     |
| ---------------------------------------------------------- | ---------------- |
| `const CONFIG = `                                          | Missing `export` |
| `const GAME_STATES = `                                     | Missing `export` |
| `import { X }` where X doesn't exist as `export const X`   | Incorrect import |
| `import X from` (without braces) but no `export default X` | Incorrect import |

## Application to void-collector Project

The original error:

```
X [ERROR] No matching export in "src/game-state.js" for import "CONFIG"
```

**Root cause**: `game-state.js` had `const CONFIG = {...}` without `export`

**Solution applied**:

```javascript
// BEFORE (INCORRECT):
const CONFIG = { BOUNDS: 50, ... };

// AFTER (CORRECT):
export const CONFIG = { BOUNDS: 50, ... };
```

## Compliance Metrics

- **100% of files** must pass the checklist before executing
- **0 errors of "does not provide an export"** in console
- **Cross-validation**: each import must have its corresponding export
