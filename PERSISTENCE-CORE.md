# PERSISTENCE CORE (active summary)

> Compact version of PERSISTENCE.md. Load this in `instructions`. Consult PERSISTENCE-DEEP.md on demand.

## fundamental rule

**After any operation that modifies the project, verify consistency before declaring done.**

## minimum post-change checklist

```
□ modified file(s) compile without error
□ imports point to existing files (see [[js-module-validator]])
□ no consumer of the changed code is broken
□ documentation / readme updated if the api changed (see [[documentation-sync]])
□ tests of the affected area pass
□ no hardcoded secrets (see [[secrets-and-env]])
□ no accidental files (.env, debug.log, .DS_Store)
□ memory updated if something persistent was learned
```

## triggers that require deep verification

If your change touches any of these, consult `PERSISTENCE-DEEP.md`:

- database migrations
- authentication / authorization changes
- public API contract modifications
- refactor crossing > 5 files
- changes in ml/ai pipelines
- major dependency updates

## prohibited

- saying "done" without having run the verification (see [[verify-before-claim]])
- leaving broken imports "I'll fix it later"
- ignoring new warnings introduced by the change
- skipping the checklist because it's considered a "small change"

---

✅ applies: consistent_state + no_hidden_debt
