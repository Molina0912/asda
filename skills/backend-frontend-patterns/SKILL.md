---
name: backend-frontend-patterns
description: Use when creating backends, REST/GraphQL/tRPC/gRPC APIs, WebSocket servers, FastAPI/Python/TypeScript backends, or frontend-backend integration. Provides code patterns and best practices for API development (2025-2027).
---

# Backend-Frontend Patterns Skill (2025-2027)

## When to Use This Skill

Use this skill when:

- User asks to create a **backend**, **API**, or **server**
- You need to implement **REST**, **GraphQL**, **tRPC**, **gRPC**, or **WebSockets**
- Developing **FastAPI** (Python), **Express** (TypeScript), or **Apollo Server**
- Creating **JWT authentication**, **OAuth 2.1**, or **token systems**
- You need **frontend-backend connection examples**
- Project type: full-stack application, microservices, or public API

---

## Technologies and Patterns (2025-2027)

### 1. REST + OpenAPI (De facto standard)

```
Stack: TypeScript + Express + Zod + jsonwebtoken + OpenAPI 3.1
Use case: Public APIs, simple microservices
Advantage: Universal, native HTTP caching
```

### 2. GraphQL + Apollo (Maximum flexibility)

```
Stack: Apollo Server 4 + Prisma + graphql-tag
Use case: Multiple clients (web, mobile) with different consumption profiles
Advantage: Eliminates over-fetching and under-fetching
```

### 3. tRPC (End-to-end type safety - 89% fewer API errors)

```
Stack: @trpc/server + Zod + Express/Next.js
Use case: Full-stack TypeScript, small teams, T3 Stack
Advantage: Types inferred automatically, no external OpenAPI
```

### 4. gRPC (High performance)

```
Stack: Protocol Buffers + grpc + Go/Python
Use case: High-performance microservices, fintech, IoT
Advantage: 10-30% more efficient than JSON, bidirectional streaming
```

### 5. WebSockets (Real-time)

```
Stack: FastAPI (Python) + ws / Socket.io (JS)
Use case: Chat, notifications, financial dashboards, gaming
Advantage: Persistent bidirectional connection, sub-2ms latency
```

---

## Recommended Backend Structure

```
backend/
├── src/
│   ├── routes/           # Endpoints organized by domain
│   │   └── tasks.routes.ts
│   ├── middleware/        # Auth, validation, errors
│   │   └── auth.ts
│   ├── schemas/          # Zod/Pydantic for validation
│   │   └── task.schema.ts
│   ├── services/         # Business logic
│   │   └── task.service.ts
│   ├── models/           # Data models (Prisma/TypeORM)
│   └── server.ts         # Entry point
├── prisma/               # Database schema
├── openapi.yaml          # API documentation
└── package.json
```

---

## Data Validation (Mandatory)

### TypeScript + Zod

```typescript
import { z } from "zod";

const CreateTaskSchema = z.object({
  title: z.string().min(3).max(100),
  description: z.string().optional(),
  priority: z.enum(["LOW", "MEDIUM", "HIGH"]).default("MEDIUM"),
});

// Usage
const validated = CreateTaskSchema.parse(req.body);
```

### Python + Pydantic

```python
from pydantic import BaseModel, EmailStr, Field

class TaskCreate(BaseModel):
    title: str = Field(..., min_length=3, max_length=100)
    description: str | None = None
    priority: Literal['LOW', 'MEDIUM', 'HIGH'] = 'MEDIUM'
```

---

## Authentication (2026 Best Practices)

### JWT with short expiration

```typescript
// Access token: 15 min
// Refresh token: 7 days (rotating)
const accessToken = jwt.sign({ userId, email, role }, process.env.JWT_SECRET!, {
  expiresIn: "15m",
});
```

### OAuth 2.1 + PKCE (SPAs)

- Authorization Code + PKCE for SPAs
- Refresh token rotation
- Token stored in httpOnly cookie (no localStorage)

### Authentication middleware

```typescript
export async function authenticate(
  req: Request,
  res: Response,
  next: NextFunction,
) {
  const token = req.headers.authorization?.split(" ")[1];
  if (!token) return res.status(401).json({ error: "Token required" });

  try {
    const payload = jwt.verify(
      token,
      process.env.JWT_SECRET!,
    ) as jwt.JwtPayload;
    (req as any).user = payload;
    next();
  } catch {
    return res.status(401).json({ error: "Invalid token" });
  }
}
```

---

## API Security (NIST SP 800-228 + OWASP Top 10)

### Credential canonicalization

- API keys, JWT, OAuth, SPIFFE → standardized internal form
- Implement at API Gateway

### Rate Limiting

```typescript
// 100 req/min per IP
// 1000 req/min per authenticated user
// Use Redis for tracking
```

### Security headers

```typescript
// Helmet.js
app.use(helmet());
app.disable("x-powered-by");
```

### Strict input validation

- Never trust client types
- Sanitize outputs
- Use prepared statements for SQL

---

## Recommended Full-Stack Stacks (2025-2027)

| Stack              | Frontend     | Backend            | DB             | Status         |
| ------------------ | ------------ | ------------------ | -------------- | -------------- |
| **T3 Stack**       | Next.js      | tRPC               | Prisma         | ⭐ Recommended |
| **React + Node**   | Next.js 15   | Zustand + TanStack | Prisma/Drizzle | Popular        |
| **Angular + Nest** | Angular v19+ | NestJS             | TypeORM/Prisma | Enterprise     |
| **FastAPI + Go**   | Vue/Nuxt     | FastAPI (Python)   | PostgreSQL     | Performance    |

---

## API Security Checklist

- [ ] OAuth 2.1 with PKCE for SPAs
- [ ] JWT with short expiration (15 min access, 7 days refresh)
- [ ] Rate limiting per IP and user
- [ ] Zod/Pydantic validation on input and output
- [ ] CORS configured (no `*` in production)
- [ ] Helmet.js for security headers
- [ ] No hardcoded secrets → environment variables
- [ ] Logs without sensitive data
- [ ] Credential canonicalization at gateway

---

## Related Command

Use `/backend-frontend-examples` to see complete, functional code for all patterns.

---

**References:**

- [[3]](https://dev.to/dataformathub/api-design-2026-why-the-multi-protocol-approach-is-the-ultimate-guide-2h6o) REST + OpenAPI
- [[22]](https://dev.to/pockit_tools/rest-vs-graphql-vs-trpc-vs-grpc-in-2026-the-definitive-guide-to-choosing-your-api-layer-1j8m) API Layer Comparison
- [[31]](https://www.askantech.com/trpc-end-to-end-type-safety-typescript-first-apis/) tRPC 89% error reduction
- [[9]](https://www.linkedin.com/pulse/operationalizing-nist-800-228-roadmap-secure-api-john-waller-4rc2c) NIST SP 800-228 Zero Trust
