# js-module-validator

// 📦 depends on: [[zero-errors]], [[mcp-documentation]]
// 📤 exports to: [[rules-readme]]

## problem

common error in es6 javascript modules:

```
Uncaught SyntaxError: The requested module '/src/file.js' does not provide an export named 'NAME'
```

this happens when:

1. `const VALUE = ...` declared but imported as `export const VALUE`
2. `export default` used but imported as `import { VALUE }`
3. `export` keyword missing in the declaration

## rule: mandatory export verification

for **every javascript file** you create or modify:

### step 1: identify all exports

search lines with the `export` keyword:

```javascript
export const x = 1; // named export
export function fn() {} // named export
export default class c {} // default export
```

### step 2: verify each import

| export type              | correct import                   |
| ------------------------ | -------------------------------- |
| `export const x = 1`     | `import { x } from`              |
| `export function fn()`   | `import { fn } from`             |
| `export default class c` | `import c from` (without braces) |

### step 3: checklist

```
□ do all exports have the 'export' keyword?
□ do imports use { } for named exports?
□ do imports not use { } for export default?
□ do import names match exports (case-sensitive)?
□ does game-state.js export config and game_states?
□ do files using config/game_states import them correctly?
```

## common error patterns

| dangerous pattern                                          | error signal       |
| ---------------------------------------------------------- | ------------------ |
| `const config = ` without export                           | cannot be imported |
| `const game_states = ` without export                      | cannot be imported |
| `import { x }` where x doesn't exist as `export const x`   | incorrect import   |
| `import x from` (without braces) but no `export default x` | incorrect import   |

## automatic verification command

```bash
# find files importing config/game_states
grep -r "import.*config" --include="*.js"
grep -r "import.*game_states" --include="*.js"
```

## void-collector project (applied)

error found:

```
X [ERROR] No matching export in "src/game-state.js" for import "config"
```

**root cause**: `game-state.js` had `const config = {...}` without `export`

**solution applied**:

```javascript
// BEFORE (INCORRECT):
const config = { bounds: 50, ... };

// AFTER (CORRECT):
export const config = { bounds: 50, ... };
```

**status**: ✅ fixed - all exports now use the `export` keyword

---

✅ rules applied: lowercase + modularity + [[wiki]]\_traceability + synchronized_imports
