# error-recovery

## rule

**if the same fix fails 3 times, change your approach. don't repeat trivial variants.**

## mandatory flow when facing an error

```
1. diagnose    → read full error, stack trace, logs
2. isolate     → reproduce in the minimal case
3. hypothesis  → explain why it occurs (root cause)
4. fix         → change directed at the cause, not the symptom
5. validate    → concrete evidence (see verify-before-claim)
```

## prohibited anti-patterns

- trying the same fix with another variable name
- adding empty `try/catch` to "hide" errors
- commenting out the failing code instead of fixing it
- adding `// @ts-ignore` or `any` without justification
- reinstalling deps without understanding what changes

## trigger for approach change

```
if you've had 3 failed attempts:
  □ re-read the error from scratch
  □ search the literal error in docs/web
  □ ask the user for specific context
  □ propose rollback to last good state
```

## common errors and their real cause

| symptom                       | most likely real cause                                |
| ----------------------------- | ----------------------------------------------------- |
| "module not found"            | wrong path, not missing install                       |
| "undefined is not a function" | default vs named import (see [[js-module-validator]]) |
| "cors error"                  | server doesn't send headers, not the client           |
| "401 unauthorized"            | expired token or malformed header                     |
| "hydration mismatch"          | conditional render with client-only value             |

---

✅ applies: root_cause + no_loops + transparency
