# verify-before-claim

// 📦 depends on: [[zero-errors]], [[error-recovery]]

## rule

**don't say "done / fixed / it works" without executed evidence.**

## valid verification signals

| change           | minimum signal                            |
| ---------------- | ----------------------------------------- |
| new logic        | passing unit test                         |
| bug fix          | test that reproduces the bug now passes   |
| endpoint         | `curl` with expected response             |
| build/config     | successful `build`                        |
| ui               | screenshot or described manual inspection |
| schema/migration | applied and queried                       |
| refactor         | full suite still green                    |

## prohibited phrases without evidence

- "it's fixed now"
- "it should work"
- "done"
- "I implemented it correctly"

## allowed phrases when you can't verify

- "I implemented X. I couldn't run Y because [reason]. to validate run: [command]"
- "the change compiles but I didn't test case Z; recommend adding test"

## final checklist

```
□ did I run the cheapest applicable verification?
□ if it failed, do I say so explicitly?
□ if I couldn't verify, do I say so explicitly?
```

---

✅ applies: technical_honesty + mandatory_evidence
