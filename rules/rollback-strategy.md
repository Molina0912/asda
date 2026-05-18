# rollback-strategy

// 📦 depends on: [[zero-errors]], [[task-decomposition]]
// 📤 exports to: [[rules-readme]]

## philosophy

**never make a risky change without a rollback plan.**

## when it applies

```
□ single file change requiring more than 30 min of work
□ database changes (migration)
□ public API changes (breaking change)
□ globally-shared configuration files
□ major dependency upgrade
□ refactor touching > 5 files
□ any change that can't be easily undone with git
```

## rollback plan template

```
## planned change
[brief description]

## affected files
- [list of files]

## backup
[how to backup before the change]
- command: git stash or cp -r

## rollback procedure
1. [step 1]
2. [step 2]
3. ...

## post-rollback verification
- [ ] successful compilation
- [ ] tests pass
- [ ] basic functionality works

## maximum time for rollback
[estimated in minutes]
```

## pre-change checklist

```
□ do you have backup of files you're changing?
□ do you have documented rollback plan?
□ do you know the exact command to revert?
□ do you know which files you'll touch?
□ do you have a way to verify rollback worked?
□ does someone know you're making the change?
```

## rollback commands

### git rollback (undo uncommit)

```bash
git revert HEAD
```

### git rollback (undo uncommitted changes)

```bash
git checkout -- file
```

### npm rollback

```bash
npm install package@previous-version
```

### migration rollback

```bash
npm run migrate:down
```

## abort signals

```
□ rollback plan doesn't compile
□ you have no way to verify you reverted correctly
□ the change is irreversible by nature (drop table, delete resource)
□ you don't have permissions to make the change
```

in these cases: **stop-and-ask.**

---

✅ applies: controlled_risk + recovery_plan + abort_decision
