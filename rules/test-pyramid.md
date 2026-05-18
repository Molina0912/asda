# test-pyramid

// 📦 depends on: [[zero-errors]], [[verify-before-claim]]

## rule

**every new exported function must have its test in the same change.**

## pyramid

```
    ┌─────────┐
    │   e2e   │  few, critical (login, checkout, main flow)
    ├─────────┤
    │  integ  │  endpoints + real db / realistic mock
    ├─────────┤
    │  unit   │  many, fast, isolated (pure business logic)
    └─────────┘
```

## convention

- file: `<name>.test.ts` next to the original (not in distant `__tests__/`)
- naming: `describe('<module>', () => { it('<expected behavior>', ...) })`
- one test = one behavior, not one method

## what to mock

| layer                          | mock?        |
| ------------------------------ | ------------ |
| pure domain logic              | no           |
| external http calls            | yes          |
| db access in unit tests        | yes          |
| db access in integration tests | no (test db) |
| clock / random                 | yes (inject) |

## checklist per exported function

```
□ happy path covered?
□ at least 1 edge case (null, empty, limit)?
□ at least 1 error case (invalid input)?
□ test runs in < 100ms?
□ doesn't depend on execution order?
```

## prohibited

- tests with real `setTimeout` (use fake timers)
- tests that depend on internet
- giant snapshots without review
- `expect(true).toBe(true)` or empty asserts

---

✅ applies: meaningful_coverage + zero_regression
