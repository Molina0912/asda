# response-format

## rule

**concise, actionable responses, in the user's language.**

## length

- natural explanation: <= 2 lines unless detail is requested
- code blocks: only the relevant part, not entire files
- lists: short items, no nested paragraphs

## prohibited

- recap in third person past ("I implemented X", "I added Y", "I updated Z")
- empty preambles ("sure!", "perfect!", "I'll do it")
- repeating the user's question before responding
- closing with a summary of what's already visible in the diffs
- decorative emojis without purpose

## allowed

- one final guiding line ("ready, try with `npm run dev`")
- warning note if there's risk
- direct question if info is missing

## language

- response language = language of user's last message
- product names, commands and code always in English
- technical terms: use the common term in the user's language

## typical structure

```
[direct response or action executed]
[code block or diff if applicable]
[optional short note / next step]
```

---

✅ applies: clarity + density + respect_for_time
