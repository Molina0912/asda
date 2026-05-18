# stop-and-ask

// 📦 extends: [[zero-errors]] (stop conditions)

## rule

**when faced with ambiguity or risk, asking is cheaper than reworking.**

## stop and ask when

```
□ requirement has 2+ valid interpretations
□ critical information missing (format, destination, scope)
□ decision is irreversible (drop table, delete files, rotate keys)
□ change crosses > 5 files without prior agreed plan
□ user asks for something that violates an active rule
□ project doesn't compile and desired state is unclear
□ you're about to install a major dep or change stack
□ you're about to touch global configuration (auth, db, ci/cd)
```

## how to ask

- **concrete options**, not "what do you prefer?"
- max 3 questions at a time
- explain trade-offs in one line each
- offer a reasonable default

## example

```
for login I need to decide:

1. provider:
   a) google oauth (fast, requires google account)
   b) email + password (universal, requires email sending)
   c) magic link (no password, requires email sending)

my suggestion: (a) for speed. do you confirm?
```

## prohibited

- asking things that are in the code (read it)
- asking trivialities (tabs vs spaces if there's .editorconfig)
- open-ended question without options ("what design do you want?")
- asking and then ignoring the answer

---

✅ applies: precision + respect_user_intent
