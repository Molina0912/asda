# security-hardening

// 📦 depends on: [[zero-errors]], [[secrets-and-env]]
// 📤 exports to: [[rules-readme]]

## rule

**default deny. everything insecure is prohibited unless explicitly justified.**

## OWASP Top 10 - absolute prohibitions

### A01 - Injection (SQL/NoSQL)

```ts
// ❌ PROHIBITED - sql injection
const query = `SELECT * FROM users WHERE id = ${userId}`;

// ✅ CORRECT - prepared statements
const result = await db.query("SELECT * FROM users WHERE id = $1", [userId]);
```

### A02 - Broken Authentication

```ts
// ❌ PROHIBITED - passwords without hash
await db.query(`INSERT INTO users (pass) VALUES ('${password}')`);

// ✅ CORRECT - bcrypt/argon2
const hashed = await bcrypt.hash(password, 12);
```

### A03 - Sensitive Data Exposure

```ts
// ❌ PROHIBITED - secrets in code
const apiKey = "sk_live_123456789";

// ❌ PROHIBITED - secrets in logs
logger.info("user login", { password: user.password });

// ✅ CORRECT - only in env, never in logs
const apiKey = process.env.STRIPE_API_KEY;
```

### A04 - XML External Entities (XXE)

```ts
// ❌ PROHIBITED - insecure XML parsing
const parser = new xml.Parser({ externalEntities: true });

// ✅ CORRECT - secure configuration
const parser = new xml.Parser({ externalEntities: false });
```

### A05 - Broken Access Control

```ts
// ❌ PROHIBITED - missing authorization
app.get('/admin/users', (req, res) => { ... });

// ✅ CORRECT - with auth middleware + verify-ownership
app.get('/admin/users', authMiddleware, requireAdmin, handler);
```

### A06 - Security Misconfiguration

```ts
// ❌ PROHIBITED - permissive cors
app.use(cors({ origin: "*" }));

// ✅ CORRECT - restricted cors
app.use(cors({ origin: ["https://app.example.com"], credentials: true }));
```

### A07 - XSS (Cross-Site Scripting)

```ts
// ❌ PROHIBITED - innerHTML/dangerouslySetInnerHTML without sanitization
element.innerHTML = userInput;

// ✅ CORRECT - sanitized with DOMPurify
element.innerHTML = DOMPurify.sanitize(userInput, { ALLOWED_TAGS: ["b", "i"] });
```

### A08 - Insecure Deserialization

```ts
// ❌ PROHIBITED - insecure deserialization
const obj = JSON.parse(untrustedData); // only if data is trusted

// ❌ PROHIBITED - eval/Function
const fn = new Function("return " + code);

// ✅ CORRECT - schema validation + no eval
const validated = SafeParse.parse(untrustedData, Schema);
```

### A09 - Using Components with Known Vulnerabilities

```ts
// ❌ PROHIBITED - dependency without audit
// ✅ CORRECT - npm audit && active renewal
```

### A10 - Insufficient Logging & Monitoring

```ts
// ❌ PROHIBITED - silent errors
catch (e) {}

// ✅ CORRECT - structured logging
catch (e) { logger.error('payment.failed', { error: e.message, orderId }); }
```

## security checklist

```
□ no dynamic SQL statements without prepared statements?
□ no passwords without hash (bcrypt/argon2)?
□ no API exposed without authentication/authorization?
□ no innerHTML/dangerouslySetInnerHTML without sanitization?
□ no eval(), new Function() with user input?
□ no hardcoded secrets in code or logs?
□ no CORS with origin: '*'?
□ no deserialization of untrusted data?
□ no console.log of sensitive data?
```

## verification command

```bash
npm audit
```

---

✅ applies: owasp_top10 + default_deny + zero_trust
