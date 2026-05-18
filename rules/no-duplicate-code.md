# no-duplicate-code rule

// 📦 depends on: [[zero-errors]], [[module-isolation]]
// 📤 exports to: [[code-complexity-limit]]

## philosophy

"duplicated code is technical debt. if you see repeated logic, refactor it into a reusable function/component."

## absolute limits

| metric                         | limit      |
| ------------------------------ | ---------- |
| duplicated lines in one file   | 0          |
| functions with identical logic | 0          |
| components with similar markup | refactor   |
| repeated configurations        | centralize |

## prohibited cases

```
❌ identical logic in multiple functions
❌ repeated markup/syntax in components
❌ duplicated constants in multiple files
❌ copy-pasted configurations
```

## application

### before writing new code

```
□ does something similar already exist in the project?
□ can I extend the existing one instead of creating new?
□ is it too specific to reuse?
```

### when detecting duplication

```
□ extract to helper function/component
□ create shared module if cross-file
□ use inheritance/composition when applicable
□ search for the pattern in existing files before creating
```

## verification checklist

### section a: deduction

```
□ do you search the project before writing new code?
□ are there existing functions I can reuse/extend?
□ does the code follow the DRY principle?
```

### section b: refactoring

```
□ duplicated logic extracted to helper function?
□ shared component created if cross-file?
□ configurations centralized?
```

### section c: documented exceptions

```
□ test fixtures with specific setup? (acceptable exception)
□ clearly isolated domain configurations? (acceptable exception)
□ auto-generated code? (acceptable exception)
```

## final verification

```
╔═══════════════════════════════════════════════════════════════╗
║  SECTION A - Deduction:     [ ] pass [ ] fail              ║
║  SECTION B - Refactor:       [ ] pass [ ] fail              ║
║  SECTION C - Exceptions:     [ ] pass [ ] fail              ║
║                                                               ║
║  result: [ ] all pass - no duplicated code                  ║
║          [ ] failed - refactor before committing           ║
╚═══════════════════════════════════════════════════════════════╝
```

## tooling

- **grep**: search for duplicates `grep -r "functionName" --include="*.ts"`
- **astyle / prettier**: consistent formatting
- **eslint-plugin-duplication**: automatic detection

---

✅ rules applied: prior_deduction + automatic_refactoring + documented_exceptions
