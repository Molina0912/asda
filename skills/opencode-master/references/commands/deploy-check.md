---
description: Complete pre-deploy checklist
agent: plan
subtask: true
---

Verify that the project is ready for deploy. DO NOT execute the actual deploy.

## Current Status

Branch: !`git branch --show-current`
Uncommitted changes: !`git status --porcelain`
Last commits: !`git log --oneline -5`
Tests: !`npm test 2>&1 | tail -20`
Lint: !`npm run lint 2>&1 | tail -20`
Build: !`npm run build 2>&1 | tail -20`

## Generate checklist:

- [ ] Clean branch (no uncommitted changes)
- [ ] On `main` or release branch
- [ ] Tests passing
- [ ] Lint without errors
- [ ] Build successful
- [ ] CHANGELOG updated
- [ ] Version bumped in package.json
- [ ] Production environment variables documented
- [ ] Necessary DB migrations identified
- [ ] Clear rollback plan

Target environment: $1 (e.g., staging, production)
