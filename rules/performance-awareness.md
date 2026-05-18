# performance-awareness

// 📦 depends on: [[zero-errors]], [[database-performance.md]], [[performance-budgets]]
// 📤 exports to: [[rules-readme]]

## philosophy

**before implementing, evaluate algorithmic complexity. if it's O(n^2) or worse, optimize before writing code.**

## mandatory evaluation

### time complexity

```
□ nested loops -> O(n^2) minimum
□ loop inside loop inside loop -> O(n^3)
□ recursion without memoization -> potential stack overflow
□ operations on large arrays -> O(n log n) minimum
```

### space complexity

```
□ creating array copies in each iteration -> O(n) extra space
□ loading everything into memory at once -> potential memory leak
□ storing cache without limit -> unbounded memory growth
```

## pre-implementation checklist

```
□ what is the expected input size?
□ what happens if it's 10x larger?
□ what happens if it's 100x larger?
□ are there N+1 queries in this code?
□ can indexes be used in queries?
□ is there unnecessary render on each keystroke?
□ is something being cached that shouldn't be?
```

## warning signals

```
HIGH: nested loops on large datasets
HIGH: queries without index on filters
HIGH: recursion without tail optimization
HIGH: large objects in React state
MEDIUM: O(n^2) operations on large arrays
MEDIUM: lack of pagination in listings
MEDIUM: memory allocation in render loops
```

## common optimizations

```ts
// ❌ N+1 query
for (const user of users) {
  const orders = await db.query(
    `SELECT * FROM orders WHERE user_id = ${user.id}`,
  );
}

// ✅ Optimized
const orders = await db.query("SELECT * FROM orders WHERE user_id IN ($1)", [
  users.map((u) => u.id),
]);
const ordersByUser = new Map(orders.map((o) => [o.user_id, o]));
// now O(1) lookup
```

```ts
// ❌ render on each input
<input onChange={(e) => setValue(e.target.value)} />

// ✅ with debounce
const debouncedSetValue = useDebouncedCallback(setValue, 300);
<input onChange={(e) => debouncedSetValue(e.target.value)} />
```

```ts
// ❌ array copy in recursion
function recurse(arr) {
  return arr.map((x) => recurse(arr.filter((y) => y.parent === x))); // each filter re-creates array
}

// ✅ with memoization
const memo = new Map();
function recurseWithMemo(arr, id) {
  if (memo.has(id)) return memo.get(id);
  const result = compute(arr, id);
  memo.set(id, result);
  return result;
}
```

---

✅ applies: big_o_awareness + no_premature_optimization + no_pessimization
