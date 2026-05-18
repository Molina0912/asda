# module-isolation

// 📦 depends on: [[domain-driven-boundaries]], [[zero-errors]]
// 📤 exports to: [[rules-readme]]

## philosophy

**every module is independent. it can live alone. it can move without breaking others.**

## valid module structure

```
module/
├── domain/
│   ├── types.ts           # module's own types
│   ├── services.ts        # business logic
│   └── ports.ts           # interfaces for infra
├── infrastructure/
│   ├── adapters/         # port implementations
│   └── repositories/     # data access
├── presentation/
│   ├── routes.ts         # endpoints if applicable
│   └── controllers.ts    # presentation
└── __tests__/
    ├── unit/
    └── integration/
```

## isolation rule

```
each module defines:
1. its own types (domain/types.ts)
2. its own logic (domain/services.ts)
3. its own interfaces (domain/ports.ts)
4. its own tests (__tests__/)
```

## public API (single point of contact)

```ts
// module/src/index.ts - only public export
export { UserService } from "./domain/services";
export type { UserReader, UserUpdater } from "./domain/ports";

// ❌ DO NOT export internal things
export { InternalCache } from "./infrastructure/cache"; // VIOLATES isolation
```

## cross-module imports

```ts
// ✅ CORRECT - through public API
import { UserService } from "../users";

// ❌ INCORRECT - direct internal import
import { UserCache } from "../users/infrastructure/cache"; // VIOLATES isolation
```

## checklist

```
□ does the module have src/index.ts with only public exports?
□ are there no exports from internal files (infrastructure, __tests__)?
□ does each module have its own types, services, ports?
□ do imports between modules go through public API?
□ can the module be moved to another project without changes?
```

---

✅ applies: isolation + autonomy + movable_without_breaking
