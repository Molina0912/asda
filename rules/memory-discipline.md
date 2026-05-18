# memory-discipline

## rule

**what is learned is saved. what is saved is respected.**

## save immediately when the user

- expresses a preference ("always use tailwind", "never use default exports")
- rejects an idea ("I don't want modals", "don't add animations")
- describes a recurring business requirement
- corrects your communication style
- explicitly asks "remember this"

## memory types

| type       | example                                               |
| ---------- | ----------------------------------------------------- |
| design     | "primary color #3b82f6, fonts inter + sf pro"         |
| constraint | "never use mui components — rejected for bundle size" |
| preference | "responses in Spanish, no emojis"                     |
| feature    | "uk vat = 20%, free shipping > 50 eur"                |
| reference  | "figma: <url>, api docs: <url>"                       |

## do not save

- file structure (seen in the codebase)
- implementation details (seen in the code)
- temporary session state
- obvious stack things

## before proposing

```
□ did I review project memory?
□ did I review user memory?
□ am I not proposing something already rejected?
□ am I not contradicting a preference?
```

## when to delete

- the user explicitly changes their mind
- the rule becomes obsolete due to stack change
- you detect duplication or contradiction (consolidate)

---

✅ applies: continuity + no_repeating_errors + personalization
