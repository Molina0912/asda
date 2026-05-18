# regression-enforcement

// 📦 depends on: [[zero-errors]], [[test-pyramid]]
// 📤 exports to: [[rules-readme]]

## philosophy

**every fixed bug must have a regression test. mandatory.**

## template for bug fix

```
## bug: [brief title]
date: YYYY-MM-DD
severity: [critical | high | medium | low]

## reproduction
[exact steps to reproduce]

## root cause
[why it occurs]

## fix applied
[what was changed]

## regression test
[test that verifies the fix and prevents recurrence]
```

## checklist

```
□ was the bug reproducible before the fix?
□ was the root cause identified (not just the symptom)?
□ does the fix address the root cause?
□ is there a regression test for this specific bug?
□ did the test fail before the fix and pass now?
□ will the test cover the case if someone does a refactor?
```

## regression test examples

### unit test

```ts
it("should not throw when user.id is null", () => {
  const result = formatUser({ id: null, name: "Test" });
  expect(result).toBeDefined();
});

it("should handle empty array in sortUsers", () => {
  const result = sortUsers([]);
  expect(result).toEqual([]);
});
```

### integration test

```ts
it("should return 400 when email already exists", async () => {
  await createUser({ email: "test@example.com" });
  const res = await createUser({ email: "test@example.com" });
  expect(res.status).toBe(400);
  expect(res.body.code).toBe("EMAIL_TAKEN");
});
```

## prohibited

```
□ fixing bug without regression test
□ regression test that doesn't fail before the fix
□ regression test that doesn't cover the specific case
□ marking as "no reproduction possible" without evidence
```

---

✅ applies: sustained_quality + no_regression + controlled_technical_debt
