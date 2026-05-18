# domain-driven-boundaries

// 📦 depends on: [[zero-errors]]
// 📤 exports to: [[rules-readme]]

## rule

**no module may import from sibling domains directly.**

## authorized layer structure

```
presentation → application → domain ← infrastructure
```

The following is **prohibited**:

- `billing` importing directly from `auth`
- `analytics` importing directly from `billing`
- `ui` importing infrastructure directly
- `domain` depending on framework code

## permitted imports

| from           | to             | permitted           |
| -------------- | -------------- | ------------------- |
| presentation   | application    | ✅                  |
| application    | domain         | ✅                  |
| domain         | infrastructure | ✅                  |
| infrastructure | domain         | ✅ (contracts only) |
| domain         | domain         | ✅ (same module)    |
| application    | presentation   | ❌                  |
| domain         | application    | ❌                  |
| infrastructure | presentation   | ❌                  |

## mandatory checklist

```
□ no arbitrary cross-imports between sibling domains?
□ all cross-domain access goes through adapter?
□ contracts (interfaces) are in domain, not in infra?
□ no circular dependencies: a->b->c->a?
```

## mandatory adapters

If a domain needs another:

1. define interface in own domain
2. implement adapter in infrastructure
3. inject via dependency

```ts
// billing/domain/ports.ts
export interface UserReader {
  getUser(id: string): Promise<User>;
}

// billing/infra/adapters/user-http-adapter.ts
export class UserHttpAdapter implements UserReader { ... }
```

## violation signals

```
billing.getUser()        // violates: billing -> auth direct
analytics.getUser()      // violates: analytics -> auth direct
直接从 infra 调用另一个 domain 的 repo      // violates
```

---

✅ applies: modular_architecture + low_coupling + scalability
