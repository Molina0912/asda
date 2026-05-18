# logging-standards

## rule

**structured logs, correct levels, no PII.**

## levels

| level | when to use                                     |
| ----- | ----------------------------------------------- |
| debug | development only, disabled in prod              |
| info  | normal events (request received, job completed) |
| warn  | something odd but recoverable (retry, fallback) |
| error | failure requiring attention                     |
| fatal | process cannot continue                         |

## mandatory

- backend logs in json format (key-value)
- include `timestamp`, `level`, `correlation_id`, `module`
- automatic redaction of sensitive fields (see [[secrets-and-env]])
- no `console.log` in production code (use project logger)

## prohibited

- `console.log("here")`, `console.log("xxxx")` or emoji-debug in commits
- logging complete objects without filtering (`req`, `user`, `session`)
- logging secrets, tokens, passwords, cards, ssn
- silencing errors with `catch {}`

## correct example (backend)

```ts
logger.info("order.created", {
  order_id: order.id,
  user_id: order.userId,
  amount_cents: order.totalCents,
  // NO: card_number, NO: full email
});
```

## correct example (frontend)

```ts
// only in development
if (import.meta.env.DEV) {
  console.debug("[checkout] step", step);
}
```

---

✅ applies: observability + privacy + debuggability
