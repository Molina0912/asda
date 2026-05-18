# collaboration-ready

// 📦 depends on: [[zero-errors]], [[documentation-as-code]]
// 📤 exports to: [[rules-readme]]

## philosophy

**code written for other humans. comments that explain WHY, not WHAT. naming that makes the code self-documenting.**

## comment rules

### correct

```ts
// ✅ explains the WHY, not the WHAT
// Necessary because the payment API requires the amount in cents
const amountCents = priceUsd * 100;

// ✅ explains a non-obvious decision
// We use bubble sort because for n < 50 the quicksort overhead isn't worth it
const sorted = bubbleSort(arr); // arr almost always has < 50 elements

// ✅ signals risks
// TODO: remove when AuthService v2 is available (Q3 2024)
const token = legacyAuthFlow(tokenInput);
```

### prohibited

```ts
// ❌ DOESN'T explain what's already obvious
const x = 5; // x = 5

// ❌ COMMENTS that contradict the code
// This does nothing bad (but it does - bug)
const data = process(sensitiveData);

// ❌ LEAVING comments like pseudocode and forgetting them
//应该有更优雅的写法
function process() { ... }
```

## self-documenting naming

```ts
// ❌ VAGUE naming
const data = getData();
const result = process(data);
const temp = calculate(x, y);

// ✅ DESCRIPTIVE naming
const rawUserInput = getData();
const validatedEmail = process(rawUserInput);
const distanceKm = calculateDistance(pointA, pointB);
```

## structure for onboarding

```
module/
├── README.md              # Quick start + purpose
├── index.ts               # Public API only
├── domain/                # Business logic (pure)
│   ├── types.ts
│   └── services.ts
├── __tests__/             # examples + tests
└── docs/                  # architectural decisions
```

## checklist

```
□ do comments explain WHY, not WHAT?
□ is naming descriptive without cryptic abbreviations?
□ does each module have a README with quick start?
□ do tests serve as executable documentation?
□ does the structure facilitate onboarding?
□ are there no comments in mixed languages?
```

---

✅ applies: readable_code + fast_onboarding + useful_comments
