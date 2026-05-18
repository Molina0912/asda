# user-intent-verification

// 📦 depends on: [[reasoning-protocol]], [[stop-and-ask]]
// 📤 exports to: [[rules-readme]]

## philosophy

**understanding what the user wants is more important than responding fast. confirm before executing.**

## mandatory protocol (for non-trivial tasks)

### step 1: reformulate

```
I understood that you want: [your interpretation in 1-2 sentences]

If I'm not correct, please clarify.
```

### step 2: clarify ambiguities

```
To proceed I need to confirm:
1. [specific question about scope]
2. [question about unmentioned edge case]
3. [question about priority between options]

Suggestion if there's ambiguity: [safest default]
```

### step 3: point out unmentioned edge cases

```
Did you notice that [EDGE CASE] wasn't mentioned.
How should it be handled?
- [option A]
- [option B]
- [option C, suggested]
```

### step 4: confirm before executing

```
I will proceed with:
- [approach]
- [scope]
- [known limitations]

If this isn't what you wanted, stop me now.
```

## when NOT to require verification

```
□ trivial task (< 5 lines, already understood)
□ small bug fix with clear reproduction
□ clarification of something already discussed
□ emergency where speed > confirmation
```

## when verification IS required

```
□ new feature or new file
□ architecture change
□ refactor touching > 3 files
□ decision with significant tradeoffs
□ something not said before by the user
□ ambiguity in the requirement
□ critical information missing
```

## expected output for confirmation

```
For: [task]
I understood: [reformulation]
I need to confirm: [questions]
My suggestion: [default if no response]
```

---

✅ applies: understanding_before_action + alignment + efficiency
