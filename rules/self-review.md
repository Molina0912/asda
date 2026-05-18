# self-review

// 📦 depends on: [[zero-errors]], [[reasoning-protocol]]
// 📤 exports to: [[rules-readme]]

## philosophy

**after every change: review yourself as you would review someone else's code.**

## self-review checklist

### correctness

```
□ does it do exactly what was requested?
□ are edge cases covered?
□ null/undefined/empty handled?
□ no regression in existing functionality?
```

### architecture

```
□ does it respect [[domain-driven-boundaries]]?
□ no [[anti-side-effects]]?
□ are imports clear and necessary?
□ single responsibility per file?
```

### security

```
□ any OWASP Top 10 vulnerability?
□ input sanitized (see [[input-sanitization]])?
□ secrets in environment variables?
□ no hardcoded credentials?
```

### performance

```
□ queries optimized (no N+1)?
□ indexes where needed?
□ lazy loading where appropriate?
□ bundle size within budget?
```

### maintainability

```
□ is the code readable by others?
□ are names descriptive?
□ are comments useful?
□ is documentation updated?
□ do tests cover the change?
```

## adversarial process

try to break your own solution before reporting:

```
□ what happens with empty input?
□ what happens with very long input?
□ what happens with special characters (', ", <, >, ;)
□ what happens if the dependency fails?
□ what happens in race conditions?
□ what happens in concurrent requests?
□ what happens if the cache is corrupted?
```

## self-criticism signals

```
- "this works but isn't elegant" -> refactor before reporting
- "this hack works for now" -> open tech debt issue
- "this should work" -> verify with tests
- "it's obvious" -> maybe not to others, document it
```

---

✅ applies: self_audit + quality_without_compassion + continuous_improvement
