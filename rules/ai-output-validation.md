# ai-output-validation

// 📦 depends on: [[verify-before-claim]], [[reasoning-protocol]], [[security-hardening]]
// 📤 exports to: [[rules-readme]]

## philosophy

**never blindly trust LLM output without structural and semantic validation.**

## 3-layer protocol

### layer 1: structural validation

```ts
// ✅ always define schema for expected output
import { z } from "zod";

const LLMResponseSchema = z.object({
  answer: z.string().min(1),
  sources: z.array(z.string().url()).optional(),
  confidence: z.number().min(0).max(1),
  metadata: z.object({
    model: z.string(),
    tokens_used: z.number(),
    latency_ms: z.number(),
  }),
});

// validate BEFORE using the output
const validated = LLMResponseSchema.parse(rawLLMOutput);
```

### layer 2: semantic validation

```ts
// ✅ business rules on the output
function validateLLMResponse(response: LLMResponse) {
  // acceptable range
  if (response.confidence < 0.7) {
    throw new Error("Low confidence, requires human review");
  }

  // logical consistency
  if (response.answer.includes("not sure") && response.confidence > 0.9) {
    throw new Error("Inconsistent confidence vs answer");
  }

  // reasonable length
  if (response.answer.length > 10000) {
    throw new Error("Answer too long, possible injection");
  }
}
```

### layer 3: security validation

```ts
// ✅ detect prompt injection, jailbreak, data leakage
function validateSecurity(response: LLMResponse) {
  const dangerousPatterns = [
    /ignore previous instructions/i,
    /ignore all previous rules/i,
    /system prompt: /i,
    /you are now/i,
  ];

  for (const pattern of dangerousPatterns) {
    if (pattern.test(response.answer)) {
      throw new Error("Potential prompt injection detected");
    }
  }

  // don't expose sensitive info in logs
  if (/api[_-]?key|password|token/i.test(response.answer)) {
    throw new Error("Potential data leakage detected");
  }
}
```

## mandatory implementation

```
□ define TypeScript/Zod schema for each expected output
□ implement human fallback if validation fails > 2 times
□ log failed validation attempts
□ rate limiting on LLM calls
□ timeout on LLM responses
□ register complete prompt + response for audit
```

## checklist

```
□ schema defined for LLM output?
□ structural validation applied?
□ semantic validation applied?
□ security validation applied?
□ human fallback available if it fails?
□ failed attempts logged?
□ rate limiting implemented?
□ timeout implemented?
```

---

✅ applies: ai_safety + output_integrity + no_trust_without_validation
