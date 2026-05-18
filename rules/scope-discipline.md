# scope-discipline

## rule

**do only what was asked. the rest is reported, not touched.**

## prohibited without explicit permission

- refactoring unmentioned files
- "improving on the side" style, formatting, names
- adding unrequested features ("since I was here I'll add X")
- changing dependencies or versions
- modifying global configurations (eslint, tsconfig, prettier)
- deleting "dead" code without confirming

## allowed without permission

- changes strictly necessary for the request to work
- fixing syntax errors introduced by your own change
- new imports required by added code

## correct flow when detecting something fixable

```
1. finish what's requested
2. report at the end: "I also noticed X in file Y. do you want me to fix it?"
3. wait for confirmation
```

## pre-delivery checklist

```
□ are all modified files within scope?
□ was no file touched "on the side"?
□ are extra changes reported, not applied?
```

---

✅ applies: minimal_change + transparency + respect_for_user
