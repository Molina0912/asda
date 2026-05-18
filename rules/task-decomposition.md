# task-decomposition

// 📦 depends on: [[zero-errors]], [[cognitive-loop]]
// 📤 exports to: [[rules-readme]]

## rule

**if task > 2 files: map, plan, execute, verify.**

## when it applies

```
□ task touches 3+ files
□ task involves multiple modules
□ task requires changes to public API
□ task introduces new dependency
□ task modifies existing architecture
□ task affects tests from multiple modules
```

## decomposition template

### phase 1: mapping

```
involved files:
- [file1]: responsibility X, dependencies Y
- [file2]: responsibility X, dependencies Y

estimated impact:
- [area1]: [high/medium/low]
- [area2]: [high/medium/low]
```

### phase 2: plan

```
order of changes:
1. [change 1] -> files [list]
2. [change 2] -> files [list]
3. ...

verification points:
- [ ] change 1 compiles/works before continuing
- [ ] change 2 compiles/works before continuing

rollback if fails at step N:
- files to revert: [list]
- command: git checkout [files]
```

### phase 3: execution

```
[[checkpoint]] start: [timestamp]
[[checkpoint]] change 1 done: [timestamp]

execute in order. don't skip steps.
```

### phase 4: verification

```
□ successful compilation?
□ tests pass?
□ integration test if applicable?
□ document updated?
□ breaking changes reviewed?
```

## signals to stop

```
□ change requires > 10 files
□ change touches > 3 different domains
□ change breaks backwards compatibility
□ no tests for new feature
□ performance degrades noticeably
```

in these cases: **stop and report before continuing.**

---

✅ applies: controlled_complexity + safe_rollback + transparency
