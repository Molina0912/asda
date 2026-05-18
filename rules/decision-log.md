# decision-log

// 📦 depends on: [[zero-errors]], [[cognitive-loop]]
// 📤 exports to: [[rules-readme]]

## rule

**every structural change requires a decision log.**

## when it applies

```
□ architecture refactor
□ introduction of new dependency
□ design pattern change
□ decision that affects multiple modules
□ trade-off that eliminates options (conscious tradeoff)
□ optimization that sacrifices readability
```

## decision log entry template

Create in `docs/decisions/XXX-short-description.md`:

```md
# DECISION: [title]

date: YYYY-MM-DD
status: accepted | deprecated | superseded

## context

[problem being solved]

## decision made

[what was decided and why]

## alternatives considered

1. [option 1]
   - pros: [...]
   - cons: [...]

2. [option 2]
   - pros: [...]
   - cons: [...]

## consequences

positive:

- [list]

negative:

- [list]

## explicit tradeoffs

[tradeoffs consciously accepted]

## reviewed by

[who approved the decision]
```

## examples

### example 1: database choice

```
## context
We need persistence for user sessions.

## decision
Use Redis for session cache, PostgreSQL for durable data.

## tradeoffs
- Redis is volatile: we accept rare session loss in crashes
- 2-system complexity: we accept the operational load

## alternatives
1. PostgreSQL only: simpler but slower for sessions
2. Redis only: risk of data loss
```

### example 2: API design

```
## context
Client needs to filter by multiple dynamic fields.

## decision
Use query builder with schema validation instead of dynamic raw SQL.

## tradeoffs
- Less flexible than raw SQL: we accept it
- Performance: we accept lower overhead

## alternatives
1. Dynamic raw SQL: injection risk
2. ORM query builder: less expressive for complex cases
```

## checklist

```
□ was every structural decision documented?
□ is the log in docs/decisions/?
□ were pros/contras/tradeoffs recorded?
□ does the decision have date and status?
□ are affected files updated?
```

## generated files

```
docs/
└── decisions/
    ├── 001-database-choice.md
    ├── 002-auth-refactor.md
    └── 003-frontend-state.md
```

---

✅ applies: architectural_memory + traceability + explicit_decisions
