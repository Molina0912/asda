# input-sanitization

// 📦 depends on: [[security-hardening]], [[zero-errors]]
// 📤 exports to: [[rules-readme]]

## philosophy

**all external input is hostile until proven otherwise.**

## input sources to sanitize

```
- body (request)
- query params
- route params
- headers
- cookies
- env vars
- uploaded files
- third-party data/APIs
- local storage/IndexedDB
```

## sanitization rules

### strings

```ts
// ❌ INCORRECT - unsanitized
const name = req.body.name;
db.query(`SELECT * FROM users WHERE name = '${name}'`);

// ✅ CORRECT - sanitized + validated
import { z } from "zod";
const Schema = z.string().min(1).max(100).trim();
const name = Schema.parse(req.body.name);
```

### numbers

```ts
// ❌ INCORRECT
const age = req.body.age;
if (age > 150)
  // bypassable

  // ✅ CORRECT
  const Schema = z.number().int().min(0).max(150);
const age = Schema.parse(req.body.age);
```

### HTML/script injection

```ts
// ❌ INCORRECT - XSS
const comment = req.body.comment;
element.innerHTML = comment;

// ✅ CORRECT - sanitized
import DOMPurify from "dompurify";
const clean = DOMPurify.sanitize(comment, { ALLOWED_TAGS: ["b", "i"] });
```

### command injection

```ts
// ❌ INCORRECT - command injection
const filename = req.body.filename;
exec(`cat ${filename}`);

// ✅ CORRECT - no exec, use native APIs
import { readFile } from "fs/promises";
const filename = Schema.parse(req.body.filename);
const content = await readFile(filename, "utf-8");
```

## checklist

```
□ does all external input have schema validation?
□ no string interpolation in SQL without prepared statements?
□ no interpolation in shell commands?
□ no innerHTML/dangerouslySetInnerHTML without sanitization?
□ no file without type and size validation?
□ no user data unsanitized before storage/display?
```

## validation library

Always use Zod or Valibot for validation:

```ts
import { z } from "zod";

export const CreateUserSchema = z.object({
  email: z.string().email().trim(),
  name: z.string().min(1).max(100).trim(),
  age: z.number().int().min(0).max(150).optional(),
});
```

---

✅ applies: owasp_a01 + input_validation + default_deny
