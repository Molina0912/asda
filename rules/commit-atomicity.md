# commit-atomicity

## rule

**one commit = one logical change. clear message, in imperative, with context.**

## mandatory format

```
<type>(<scope>): <what changed>

<why it changed (optional, if not obvious)>

<refs: #123, breaking changes, etc.>
```

## valid types

| type     | use                                     |
| -------- | --------------------------------------- |
| feat     | new feature visible to the user         |
| fix      | bug correction                          |
| refactor | internal change without behavior change |
| perf     | performance improvement                 |
| docs     | documentation only                      |
| test     | tests only                              |
| chore    | infra, deps, configs                    |
| style    | formatting (no logic)                   |

## examples

```
✅ feat(auth): add google oauth login
✅ fix(checkout): correct iva calculation with coupon
✅ refactor(user-repo): extract queries to domain files
✅ chore(deps): update prisma to v6.2.0
```

```
❌ wip
❌ fix stuff
❌ update
❌ asdfg
❌ "various changes"
```

## prohibited

- commits with > 10 files changed without structural reason
- mixing feat + refactor + format in a single commit
- commits that break the build
- amending commits already pushed to a shared branch

## pre-commit checklist

```
□ does the commit do one thing?
□ does the message explain the "why" if not obvious?
□ do builds/tests pass?
□ are there no accidental files (.env, debug.log, .DS_Store)?
```

---

✅ applies: readable_history + fast_reviews
