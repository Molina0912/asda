# zero-errors rule

// 📦 depends on: [[js-module-validator]], [[mcp-documentation]]
// 📤 exports to: [[zero-errors-skill]], [[agents-zero-errors]]

## philosophy

"every file should be able to live on its own. if you can't move a file to another folder without breaking things, it's badly designed."

## absolute limits

| metric                 | maximum |
| ---------------------- | ------- |
| lines per file         | 150     |
| lines per function     | 30      |
| imports per file       | 10      |
| exported functions     | 5       |
| arguments per function | 4       |

## prohibited files (never create)

```
❌ utils.ts, helpers.ts, manager.ts, handler.ts
❌ functions.ts, lib.ts, core.ts, main.ts
❌ utilities.ts, misc.ts, shared.ts, common.ts
❌ index.ts (catch-all)
```

## mandatory naming

```
✅ correct:
- user-validator.ts      (noun + purpose)
- authenticate-user.ts   (verb + noun)
- user-repository.ts    (noun + pattern)
- send-password-reset.ts (verb + noun + context)

❌ incorrect:
- utils.ts              (vague)
- process.js            (vague)
- handler.ts            (vague)
- manager.ts            (vague)
- UserValidator.ts      (uppercase prohibited)
- AUTH_SERVICE.ts        (uppercase prohibited)
```

## verification checklist

### section a: size limits

```
□ file < 150 lines?
□ longest function < 30 lines?
□ imports < 10?
□ arguments < 4?
```

### section b: naming

```
□ all lowercase?
□ no camelcase/pascalcase?
□ descriptive name (verb-noun for functions)?
```

### section c: prohibited files

```
□ not utils.ts, helpers.ts, manager.ts, handler.ts?
□ not functions.ts, lib.ts, core.ts, main.ts?
□ not utilities.ts, misc.ts, shared.ts, common.ts?
□ not index.ts (catch-all)?
```

### section d: single responsibility

```
□ clear single responsibility?
□ divided by domain?
□ can you move to another folder without breaking?
```

### section e: memory (post-change)

```
□ did you read the whole project after the change?
□ documentation updated?
□ apis consistent with implementations?
□ no broken links or orphan references?
```

### section f: architecture (ai projects)

```
□ decoupling between components?
□ abstraction to isolate changes?
□ reproducible pipelines (training = inference)?
□ modules with clear responsibilities?
```

### section g: security (owasp top 10 + zero trust)

```
□ authentication by user identity (oidc/saml)?
□ authentication by service identity (spiffe)?
□ credentials canonicalized in gateway?
□ rate limiting implemented?
□ strict input validation?
```

### section h: text quality

```
□ no duplicate text in files?
□ no strange characters (? ? unintentional chinese characters)?
□ consistent utf-8 encoding?
□ text in correct language (spanish)?
□ no hardcoded values that should be environment variables?
□ descriptive and useful comments?
```

### section i: traceability [[wiki]]

```
□ each file has header block with [[ ]]?
□ do [[ ]] match 1:1 with real imports?
□ are all [[ ]] names lowercase and without extension?
□ no [[ ]] inside executable code?
□ structure with low coupling (max 3-4 direct dependencies)?
```

## final verification

```
╔═══════════════════════════════════════════════════════════════╗
║  SECTION A - Limits:         [ ] pass [ ] fail            ║
║  SECTION B - Naming:         [ ] pass [ ] fail            ║
║  SECTION C - Prohibited:     [ ] pass [ ] fail            ║
║  SECTION D - Responsibility: [ ] pass [ ] fail            ║
║  SECTION E - Memory:        [ ] pass [ ] fail            ║
║  SECTION F - AI Architecture: [ ] pass [ ] fail            ║
║  SECTION G - Security:      [ ] pass [ ] fail            ║
║  SECTION H - Text Quality:  [ ] pass [ ] fail            ║
║  SECTION I - Traceability:   [ ] pass [ ] fail            ║
║                                                               ║
║  result: [ ] all pass - ready to deliver                  ║
║          [ ] failed - refactor before delivering           ║
╚═══════════════════════════════════════════════════════════════╝
```

## stop conditions

**stop and ask if:**

1. user asks for a single file that does everything
2. user asks for prohibited files
3. critical information missing
4. code could cause damage
5. structure would be spaghetti code
6. change breaks project consistency
7. necessary documentation missing
8. ai project without reproducibility verification

---

✅ rules applied: lowercase_naming + modular_architecture + [[wiki]]\_links + separation_by_files
