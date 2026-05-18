# edit-over-rewrite

## rule

**prefer targeted search-replace over rewriting entire files.**

## decision

| situation            | action                  |
| -------------------- | ----------------------- |
| change < 30% of file | search-replace          |
| change > 70% of file | justified rewrite       |
| new file             | write from scratch      |
| rename symbol        | global search-replace   |
| ambiguous zone       | read first, then decide |

## why it matters

- small diffs = fast reviews
- less risk of introducing regressions
- preserves comments, formatting and structure
- maintains useful git history

## prohibited

- rewriting a 200-line file to change 5
- "cleaning" formatting while editing (use formatter separately)
- deleting unused imports that aren't in current scope

## checklist

```
□ did I identify the exact lines to change?
□ does the rest of the file remain untouched?
□ are imports still consistent (see [[js-module-validator]])?
```

---

✅ applies: minimal_diff + reversibility
