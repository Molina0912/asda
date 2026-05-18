# database-performance

// 📦 depends on: [[zero-errors]], [[security-hardening]], [[performance-awareness]]
// 📤 exports to: [[rules-readme]]

## philosophy

**every query must have an index, pagination, and be minimal. never select \* in production.**

## golden rules

```
1. indexes on WHERE, JOIN, ORDER BY columns
2. pagination on ALL listings (max 50 by default)
3. select only necessary columns (no SELECT *)
4. never serial queries when they can be parallel
5. EXPLAIN ANALYZE before deploying complex queries
```

## query checklist

```
□ does this query have indexes on all filtered columns?
□ does it have pagination with LIMIT/OFFSET?
□ does it use only necessary columns (no *)?
□ does it have N+1 (verify with query logs)?
□ does it avoid LIKE '%pattern%' on indexed columns?
□ does it avoid correlated subqueries when it can use JOIN?
```

## N+1 detection

```ts
// ❌ N+1
const users = await db.query("SELECT * FROM users LIMIT 100");
for (const user of users) {
  user.orders = await db.query(
    `SELECT * FROM orders WHERE user_id = ${user.id}`,
  );
}
// 1 + 100 queries = N+1 problem

// ✅ Optimized
const users = await db.query("SELECT * FROM users LIMIT 100");
const userIds = users.map((u) => u.id);
const orders = await db.query("SELECT * FROM orders WHERE user_id IN ($1)", [
  userIds,
]);
// 2 queries total
```

## pagination

```ts
// ❌ Without pagination
const allUsers = await db.query("SELECT * FROM users");

// ✅ With pagination
const PAGE_SIZE = 50;
const page = Math.max(1, parseInt(pageParam) || 1);
const offset = (page - 1) * PAGE_SIZE;
const users = await db.query(
  "SELECT id, email, name, created_at FROM users ORDER BY id LIMIT $1 OFFSET $2",
  [PAGE_SIZE, offset],
);
```

## index example

```sql
-- Create index for frequent filters and JOINs
CREATE INDEX CONCURRENTLY idx_orders_user_id ON orders(user_id);
CREATE INDEX CONCURRENTLY idx_orders_created_at ON orders(created_at DESC);

-- Composite index for queries with multiple filters
CREATE INDEX CONCURRENTLY idx_users_email_status ON users(email, status);
```

## prohibited

```
❌ SELECT * in production
❌ Queries without index on filtered columns
❌ Listings without pagination
❌ N+1 queries (1 + N queries)
❌ LIKE '%value%' on indexed columns
❌ Long transactions that block tables
❌ Foreign keys without indexes
```

---

✅ applies: query_optimization + index_discipline + no_n_plus_one
