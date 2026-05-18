# code-complexity-limit

// 📦 depends on: [[zero-errors]], [[reasoning-protocol]]
// 📤 exports to: [[rules-readme]]

## rule

**never create functions with cyclomatic complexity > 10.**

## metrics

| type                    | maximum  |
| ----------------------- | -------- |
| nested if/else          | 3 levels |
| switch cases            | 5 cases  |
| nested loops            | 2 levels |
| nested callbacks        | 2 levels |
| parameters per function | 4        |
| recursion depth         | 3        |

## checklist

```
□ nested if/else > 3 levels -> refactor to early return
□ switch with > 5 cases -> consider strategy pattern
□ nested loops > 2 levels -> extract to helper function
□ nested callbacks > 2 levels -> use async/await
□ cyclomatic complexity > 10 -> split into smaller functions
□ function > 30 lines -> split (see [[zero-errors]])
```

## patterns to reduce complexity

### early return (reduces nesting)

```ts
// ❌ HIGH COMPLEXITY - deep nesting
function processUser(user: User | null) {
  if (user) {
    if (user.active) {
      if (user.role === "admin") {
        // logic
      }
    }
  }
}

// ✅ LOW COMPLEXITY - early returns
function processUser(user: User | null) {
  if (!user) return;
  if (!user.active) return;
  if (user.role !== "admin") return;
  // logic
}
```

### strategy pattern (replaces long switch)

```ts
// ❌ LONG SWITCH
function calculate(type: string, data: Data) {
  switch (type) {
    case "a":
      return calcA(data);
    case "b":
      return calcB(data);
    case "c":
      return calcC(data);
    // ...more cases
  }
}

// ✅ STRATEGY
const strategies = {
  a: calcA,
  b: calcB,
  c: calcC,
};

function calculate(type: string, data: Data) {
  const fn = strategies[type];
  if (!fn) throw new Error(`Unknown type: ${type}`);
  return fn(data);
}
```

### extract helper (reduces size)

```ts
// ❌ LONG FUNCTION
function processOrder(order: Order) {
  // 50 lines of logic
}

// ✅ SMALL FUNCTIONS
function processOrder(order: Order) {
  const validated = validateOrder(order);
  const calculated = calculateTotals(validated);
  return persistOrder(calculated);
}
```

## automatic verification

```bash
# eslint
npx eslint --rule 'complexity: [error, 10]' .

# radon (python)
radon cc -a -m 10 .
```

If complexity > 10: **STOP and refactor before continuing.**

---

✅ applies: controlled_complexity + readability + testability
