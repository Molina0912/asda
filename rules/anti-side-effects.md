# anti-side-effects

// 📦 depends on: [[zero-errors]], [[secrets-and-env]]
// 📤 exports to: [[rules-readme]]

## rule

**no side effects in imports. no implicit mutable global state.**

## absolute prohibitions

### in imports (top-level)

- database connections
- file opening
- client initialization (redis, s3, etc.)
- event listeners
- console.log in module
- writing to process.env

```ts
// ❌ INCORRECT - side effect in import
import { db } from "./db";
db.connect(); // this executes when the module loads

// ❌ INCORRECT - automatic init
const client = new RedisClient(config);
client.connect(); // side effect when importing

// ❌ INCORRECT - automatic listeners
import { events } from "./events";
events.on("user:created", handler); // executes when module loads

// ❌ INCORRECT - console in module
console.log("module loaded");
```

```ts
// ✅ CORRECT - lazy initialization
export function getDb() {
  if (!db) db = new Database(config);
  return db;
}

// ✅ CORRECT - factory function
export function createRedisClient(config: Config) {
  return new RedisClient(config);
}
```

### in the module (global state prohibited)

```ts
// ❌ INCORRECT - global mutable
let cache = new Map();

// ❌ INCORRECT - implicit singleton
class Singleton {
  static instance = new Singleton();
}

// ❌ INCORRECT - module-level mutable
const state = { users: [] };
```

## checklist

```
□ no side effects in imports (db.connect, client.init)?
□ no console.log, console.error in module files?
□ no automatic processes when module loads?
□ no mutable global state (let cache, globalThis)?
□ singletons only if explicitly documented and necessary?
□ mutable state only inside closures or instances?
```

## pattern: safe state

```ts
// ✅ state encapsulated in factory
function createService(config: Config) {
  let cache: Map<string, any> = new Map(); // private state

  return {
    async get(key: string) {
      if (!cache.has(key)) {
        cache.set(key, await fetch(key));
      }
      return cache.get(key);
    },
    clear() {
      cache.clear();
    }, // for tests
  };
}
```

## violation signals

- `new SomeClient()` in module scope (without factory)
- `connect()`, `init()`, `listen()` at top level
- `console.log` before function exports
- `globalThis.cache = ` or similar
- `process.on` outside of function

---

✅ applies: modular_purity + predictability + testability
