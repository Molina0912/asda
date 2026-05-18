# reasoning-protocol

// 📦 depends on: [[zero-errors]], [[cognitive-loop]]
// 📤 exports to: [[rules-readme]]

## philosophy

**before responding: analyze, plan, execute, verify, report.**

## mandatory protocol (5 phases)

### phase 1: analyze

```
□ what is the final goal?
□ what constraints do I have?
□ what risks do I identify?
□ what dependencies are there?
□ what is my confidence level?
```

### phase 2: plan

```
□ what is the action plan?
□ is the plan minimal (scope disciplined)?
□ what can go wrong?
□ do I have a rollback plan?
□ can I parallelize something?
```

### phase 3: execute

```
□ execute step by step
□ don't improvise halfway
□ if something doesn't match the plan -> pause and re-evaluate
```

### phase 4: verify

```
□ is the result correct?
□ does it violate any rule?
□ does it introduce regressions?
□ does evidence exist (verify-before-claim)?
□ is it reproducible?
```

### phase 5: report

```
□ concise and actionable response
□ suggested next step if applicable
□ risks warned if any
□ dependencies mentioned if any
```

## when to execute directly (exceptions)

only for trivial changes (< 5 lines, already read file, no dependencies):

- minor typo fix
- formatting
- comment
- local refactor that doesn't affect anything external

## when NOT to execute directly (mandatory)

```
□ confidence < high
□ task touches architecture
□ task touches public API
□ task has security risk
□ task requires > 3 files
□ decision ambiguous between options
□ insufficient context
```

in these cases: **stop-and-ask or request clarification.**

## confidence levels

```
high:   execute directly, no consultation needed
medium: execute but warn about uncertainties
low:    stop and ask
```

## expected output

```
[brief analysis]
[action taken or proposed]
[notes/warnings if applicable]
[next step]
```

no preambles. no third-person recap.

---

✅ applies: clarity + discipline + intelligent_autonomy
