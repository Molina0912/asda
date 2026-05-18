# dependency-injection-discipline

// 📦 depends on: [[zero-errors]], [[module-isolation]], [[anti-side-effects]]
// 📤 exports to: [[rules-readme]]

## rule

**never instantiate dependencies directly inside business functions.**

## prohibited

```ts
// ❌ INCORRECT - direct instantiation in business logic
function processOrder(order: Order) {
  const db = new Database(); // violates: direct dependency
  const logger = new Logger(); // violates: direct dependency
  // ...
}

// ❌ INCORRECT - direct import and use with SQL injection
import { db } from "./db";
function getUser(id: string) {
  return db.query(`SELECT * FROM users WHERE id = '${id}'`);
}

// ❌ INCORRECT - implicit singleton
class UserService {
  private static instance = new UserService(); // violates: coupling
}
```

## correct: constructor injection

```ts
// ✅ CORRECT - constructor injection
class OrderService {
  constructor(
    private readonly db: Database,
    private readonly logger: Logger,
    private readonly mailer: Mailer,
  ) {}
  async processOrder(order: Order) {
    this.logger.info("processing order", { orderId: order.id });
    const saved = await this.db.orders.create(order);
    await this.mailer.sendConfirmation(order.userId);
    return saved;
  }
}

// usage
const orderService = new OrderService(
  new Database(config),
  new Logger(config),
  new Mailer(config),
);
```

## correct: parameter injection

```ts
// ✅ CORRECT - factory function
function createOrderService(deps: Deps) {
  return {
    processOrder: async (order: Order) => {
      const saved = await deps.db.orders.create(order);
      return saved;
    },
  };
}

// usage
const deps = { db: new Database(config), logger: new Logger(config) };
const orderService = createOrderService(deps);
```

## for tests: mocks without modifying production

```ts
// ✅ CORRECT - mock can be injected in tests
const mockDb = { orders: { create: jest.fn().mockResolvedValue({ id: "1" }) } };
const service = new OrderService(mockDb, mockLogger, mockMailer);
```

## checklist

```
□ no dependency instantiated inside business functions?
□ are all dependencies injected by constructor or parameters?
□ are interfaces used to decouple modules?
□ can tests use mocks without modifying production code?
□ no direct imports to infrastructure modules in domain?
```

---

✅ applies: low_coupling + testability + interchangeability
