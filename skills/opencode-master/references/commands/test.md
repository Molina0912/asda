---
description: Run tests with coverage and propose fixes for failures
agent: build
---

Run the project's test suite with full coverage.

Current results:
!`npm test -- --coverage 2>&1 | tail -100`

Git status:
!`git status --porcelain`

Analyze failures and:

1. Identify exact file/line of the failure
2. Explain the root cause
3. Propose a concrete fix (without applying it yet)
4. Suggest additional tests to avoid regressions

Extra user arguments: $ARGUMENTS
