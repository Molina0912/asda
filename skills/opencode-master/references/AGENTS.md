# Project — Rules for OpenCode

This file is automatically injected into the LLM context in every session.

## Stack

- Strict TypeScript
- Node 20+ / Bun
- Tests with Vitest
- Lint: ESLint + Prettier
- Package manager: pnpm

## Code Conventions

- Relative imports within the same package, absolute between packages
- No `any` unless justified with `// TS-ESCAPE: reason` comment
- Errors always typed (class extending `Error`)
- Always async/await, avoid chained `.then()`
- Pure functions > methods with state

## Structure

- `src/` application code
- `tests/` unit and integration tests
- `infra/` IaC (Terraform/Pulumi)
- `docs/` technical documentation and ADRs

## Lazy Load Detailed Rules

CRITICAL: When you find a reference like `@docs/foo.md`, use `read` to load it only if relevant to the current task. DO NOT preload everything.

Available modular rules:

- TypeScript style: @docs/typescript-style.md
- React patterns: @docs/react-patterns.md
- API design: @docs/api-design.md
- Testing guidelines: @docs/testing.md
- Security checklist: @docs/security.md

## Key Commands

- `pnpm test` — tests
- `pnpm lint` — lint
- `pnpm build` — production build
- `pnpm dev` — development mode

## What to NEVER Do

- Do not `git push` without explicit permission
- Do not `rm -rf`
- Do not read or write `.env*` files
- Do not commit secrets, even in temporary branches
- Do not install packages without justifying the reason in the commit message
