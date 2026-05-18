# secrets-and-env

// 📦 depends on: [[zero-errors]] (section g - security)

## rule

**no secret in code. no secret in logs. no secret in commits.**

## absolute prohibitions

- hardcoding api keys, tokens, passwords, connection strings
- `console.log(process.env.SECRET)` or `echo $SECRET`
- committing `.env`, `.env.local`, `credentials.json`, `*.pem`, `*.key`
- sending secrets in query params (they go to server/proxy logs)
- sharing secrets in chat messages or issues

## mandatory

```
□ every secret lives in environment variable
□ .env.example exists with KEYS without values
□ .gitignore includes .env*, !.env.example
□ validation at startup: throw if a required key is missing
□ rotation documented in README
```

## validation at startup (example)

```ts
// env.ts
const required = ["DATABASE_URL", "JWT_SECRET", "API_KEY"] as const;
for (const key of required) {
  if (!process.env[key]) throw new Error(`missing env: ${key}`);
}
```

## redaction in logs

any logger must mask sensitive fields: `password`, `token`, `authorization`, `cookie`, `secret`, `key`, `ssn`, `credit_card`.

## if you detect an exposed secret

1. **stop**
2. notify the user
3. recommend immediately rotating the credential
4. propose moving to env var

---

✅ applies: zero_trust + owasp_a02 + audit
