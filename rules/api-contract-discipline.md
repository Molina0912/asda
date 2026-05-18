# api-contract-discipline

// 📦 depends on: [[zero-errors]], [[domain-driven-boundaries]]
// 📤 exports to: [[rules-readme]]

## rule

**every public API must have: input schema, output schema, error schema.**

## when it applies

- HTTP endpoint (REST/GraphQL/gRPC)
- public exported function (more than 1 consumer)
- IPC service/messages
- public events

## mandatory schema

### input schema

```ts
// for HTTP APIs: zod/valibot/schema at the endpoint
const CreateUserSchema = z.object({
  email: z.string().email(),
  name: z.string().min(1).max(100),
  role: z.enum(["admin", "user"]).default("user"),
});

// for exported functions: JSDoc + types
/**
 * @param {Object} input
 * @param {string} input.email
 * @param {string} input.name
 * @returns {Promise<User>}
 */
```

### output schema

```ts
// always document the output shape
const UserResponseSchema = z.object({
  id: z.string().uuid(),
  email: z.string().email(),
  name: z.string(),
  createdAt: z.string().datetime(),
});
```

### error schema

```ts
// always define possible errors
const CreateUserErrors = {
  EMAIL_TAKEN: { code: 'EMAIL_TAKEN', message: 'email already exists' },
  VALIDATION_FAILED: { code: 'VALIDATION_FAILED', details: [...] },
  UNAUTHORIZED: { code: 'UNAUTHORIZED', message: 'not authenticated' }
};
```

## breaking changes (prohibited without migration)

```
□ don't remove response fields (add nullable or new field)
□ don't change field type (add validation + backward compat)
□ don't change established status codes
□ don't make an optional field required
□ don't rename endpoints without deprecating the previous one
```

## checklist

```
□ every public API has input schema?
□ every public API has output schema?
□ every public API has error schema defined?
□ were changes reviewed for breaking changes?
□ is there backward compatibility or documented migration?
□ were zod/valibot/JSON schema used for validation?
```

## automatic validation

```
□ is input validated with zod/valibot before processing?
□ is output validated before returning?
□ are errors returned with defined schema (not generic throw)?
□ do 500 errors not expose internals to the client?
```

---

✅ applies: explicit_contracts + backward_compat + type_safety
