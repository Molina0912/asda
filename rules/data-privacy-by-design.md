# data-privacy-by-design

// 📦 depends on: [[security-hardening]], [[secrets-and-env]], [[logging-standards]]
// 📤 exports to: [[rules-readme]]

## rule

**never process personal data without explicit anonymization/pseudonymization.**

## data classification

| type             | example            | treatment                           |
| ---------------- | ------------------ | ----------------------------------- |
| PII              | email, phone, name | hash/tokenize in logs               |
| Sensitive        | SSN, credit card   | never in logs, encryption mandatory |
| Quasi-identifier | IP, device ID      | pseudonymize if shared              |
| Aggregated       | statistics         | generally safe                      |

## mandatory checklist

```
□ is the data PII? -> apply SHA-256 hash before logging
□ is it sent to external? -> verify consent and minimization
□ is it stored? -> define TTL and deletion policy
□ is it used in AI/analytics? -> document purpose and legal basis
□ is production data used in dev/test? -> use anonymized data
```

## prohibited

```ts
// ❌ INCORRECT - PII in logs
logger.info("user login", { email: user.email });

// ❌ INCORRECT - PII in logs
logger.info("request", { ip: req.ip, userAgent: req.get("User-Agent") });

// ❌ INCORRECT - raw data to third parties
await fetch("/api/analytics", { body: { email: user.email, name: user.name } });

// ❌ INCORRECT - production data in dev
const users = db.query("SELECT * FROM production_users LIMIT 10");
```

## correct

```ts
// ✅ CORRECT - hash for logs
const emailHash = crypto.createHash("sha256").update(user.email).digest("hex");
logger.info("user login", { emailHash: emailHash.substring(0, 8) });

// ✅ CORRECT - partial IP for logs
logger.info("request", {
  ip: req.ip.split(".").slice(0, 2).join(".") + ".x.x",
});

// ✅ CORRECT - aggregated/anonymized data
await fetch("/api/analytics", {
  body: {
    region: "US-CA",
    ageRange: "25-35",
    anonymizedId: generatePseudoId(),
  },
});
```

## data anonymization helpers

```ts
// ✅ anonymization helpers
export function hashEmail(email: string): string {
  return crypto
    .createHash("sha256")
    .update(email.toLowerCase())
    .digest("hex")
    .substring(0, 8);
}

export function partialIp(ip: string): string {
  const parts = ip.split(".");
  return (
    parts
      .slice(0, 2)
      .map(() => "x")
      .join(".") + ".x.x"
  );
}

export function anonymizeUser(user: User): AnonymizedUser {
  return {
    id: user.id,
    emailHash: hashEmail(user.email),
    region: user.region,
    accountAgeDays: Math.floor((Date.now() - user.createdAt) / 86400000),
  };
}
```

## retention policy

```ts
// ✅ mandatory TTL for personal data
const PERSONAL_DATA_TTL_DAYS = 365;
const SENSITIVE_DATA_TTL_DAYS = 30;

async function scheduleDeletion(userId: string) {
  const deleteAt = new Date(Date.now() + SENSITIVE_DATA_TTL_DAYS * 86400000);
  await db.jobs.create({
    type: "DELETE_USER_DATA",
    userId,
    executeAt: deleteAt,
  });
}
```

---

✅ applies: gdpr_compliance + privacy_by_design + data_minimization
