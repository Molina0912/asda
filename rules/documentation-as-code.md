# documentation-as-code

// 📦 depends on: [[zero-errors]], [[documentation-sync]]
// 📤 exports to: [[rules-readme]]

## philosophy

**code without documentation is technical debt from minute zero. document while coding.**

## mandatory docstrings

### exported function

```ts
/**
 * Creates a new user in the system.
 *
 * @param input - User data to create
 * @param input.email - Unique user email
 * @param input.name - Full name
 * @param input.role - User role (default: 'user')
 * @returns The created user with generated ID
 * @throws {EmailTakenError} If the email already exists
 *
 * @example
 * const user = await createUser({
 *   email: 'test@example.com',
 *   name: 'Test User'
 * });
 */
async function createUser(input: CreateUserInput): Promise<User> { ... }
```

### class/module

```ts
/**
 * Authentication service.
 * Handles login, logout, refresh tokens and password reset.
 *
 * @module auth-service
 * @requires user-repository
 * @requires email-service
 */
```

## minimum README per module

```
## [module-name]

Brief description of responsibility.

### Usage

\`\`\`ts
import { ... } from './[module-name]';
\`\`\`

### API

| Function | Description |
|---------|-------------|
| functionA | what it does |
| functionB | what it does |

### Configuration

\`env: VAR_NAME\` - description
```

## structured changelog

```md
## [Unreleased]

### Added

- new feature X

### Changed

- Y behavior changed

### Deprecated

- `oldFunction` -> use `newFunction`

### Fixed

- bug in Z resolved

### Security

- vulnerability in W patched
```

## checklist

```
□ does every exported function have JSDoc with @param, @returns, @throws?
□ does every module have a responsibility description?
□ are usage examples up to date?
□ does README exist for each significant module?
□ is CHANGELOG updated before each release?
□ are there no TODOs without date and owner?
```

---

✅ applies: docs_as_code + mandatory_documentation + maintainability
