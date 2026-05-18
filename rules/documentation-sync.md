# documentation-sync

// 📦 depends on: [[zero-errors]], [[decision-log]]
// 📤 exports to: [[rules-readme]]

## philosophy

**if the API or architecture changes, docs are updated in the same change.**

## when it applies

```
□ API endpoint changes signature
□ API endpoint is new
□ configuration parameters change
□ module architecture changes
□ design decisions are made (decision-log)
□ new dependencies added
□ breaking changes introduced
```

## mandatory checklist

```
□ main README updated with new feature?
□ API docs updated if endpoint changed?
□ decision log recorded if architectural change?
□ breaking changes documented in CHANGELOG?
□ .env.example updated if new variables?
□ code comments updated if semantics changed?
```

## forbidden

```
□ creating feature without docs
□ changing API without updating docs
□ empty decision log for big refactors
□ updating code and leaving docs outdated
```

## document types

```
README.md           - general guide
docs/
├── api/            - endpoints, schemas
├── architecture/  - diagrams, decisions
├── decisions/      - ADRs (Architecture Decision Records)
└── guides/         - specific how-tos
```

## sync rule

```
same commit as the code change:
- code: new feature
- docs: documentation of that feature
```

Do not make separate commits of docs and code for the same feature.

---

✅ applies: docs_as_code + immediate_sync + traceability
