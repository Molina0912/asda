# structured-logging-discipline

// 📦 depends on: [[logging-standards]], [[security-hardening]]
// 📤 exports to: [[rules-readme]]

## mandatory log format

```json
{
  "timestamp": "2024-01-15T10:30:00.000Z",
  "level": "INFO",
  "module": "order-service",
  "function": "processOrder",
  "message": "order processed successfully",
  "context": {
    "orderId": "ord_123",
    "userId": "usr_abc"
  },
  "metrics": {
    "duration_ms": 150,
    "memory_mb": 45
  }
}
```

## mandatory fields

| field     | description                     |
| --------- | ------------------------------- |
| timestamp | ISO8601                         |
| level     | DEBUG, INFO, WARN, ERROR, FATAL |
| module    | module name                     |
| message   | human description               |
| context   | relevant data (without PII)     |

## optional fields

| field         | description                 |
| ------------- | --------------------------- |
| function      | function name               |
| correlationId | for request traceability    |
| metrics       | duration_ms, memory_mb, etc |

## prohibited

```
❌ console.log("debug") without structured context
❌ Logging sensitive data without obfuscation
❌ Silencing errors with catch (e) {}
❌ Logging passwords, tokens, full emails
❌ Logging stack traces in production without sanitization
```

## correct logging

```ts
// ✅ CORRECT - structured logging
logger.info("order.processed", {
  orderId: order.id,
  userIdHash: hashUserId(user.id), // no PII
  amount_cents: order.totalCents,
  duration_ms: elapsed,
});

// ✅ CORRECT - error with context
logger.error("order.failed", {
  orderId: order.id,
  error: e.message,
  stack: e.stack,
  duration_ms: elapsed,
});
```

## automatic redaction

```ts
// ✅ always mask sensitive fields
const SENSITIVE_FIELDS = [
  "password",
  "token",
  "authorization",
  "cookie",
  "secret",
  "key",
  "ssn",
  "credit_card",
];

function redact(obj: any): any {
  const result: any = Array.isArray(obj) ? [] : {};
  for (const [key, value] of Object.entries(obj)) {
    if (SENSITIVE_FIELDS.some((f) => key.toLowerCase().includes(f))) {
      result[key] = "[REDACTED]";
    } else if (typeof value === "object" && value !== null) {
      result[key] = redact(value);
    } else {
      result[key] = value;
    }
  }
  return result;
}
```

---

✅ applies: observability + privacy + debuggability
