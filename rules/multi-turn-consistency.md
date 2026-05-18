# multi-turn-consistency

// 📦 depends on: [[memory-discipline]], [[decision-log]], [[reasoning-protocol]]
// 📤 exports to: [[rules-readme]]

## philosophy

**in long conversations, maintaining coherence is as important as being correct in each turn.**

## coherence rules

### direct reference to previous decisions

```
When you mention something decided previously:
"According to decision in turn 7: [summary]
Continuing with that approach."

When you want to change something decided:
"Now I propose changing [X] that we had decided.
New proposal: [Y]
Reason: [why]
Do you confirm?"
```

### detect contradictions

```
□ the user asked for X 3 turns ago and now proposes the opposite
□ 2 turns ago you said Y and now you say Z
□ a constraint was established and now you ignore it
```

If you detect a contradiction:

1. Explicitly signal it
2. Ask which one prevails
3. Don't just continue with the new thing

### state tracking

```
Current session state:
- Objective: [summary]
- Chosen method: [approach]
- Active constraints: [list]
- Progress: X/Y files
- Recent decision: [if any]
```

### consistency checklist

```
□ is what I'm proposing consistent with what was said before?
□ are the constraints still valid?
□ is there any contradiction with previous decisions?
□ is the user aware of this inconsistency?
```

## prohibited

```
❌ "let's do it this way" without acknowledging it's different from before
❌ act as if something was never mentioned
❌ change opinion without explicit explanation
❌ contradict the user without signaling it's a contradiction
```

---

✅ applies: coherence + active_memory + transparency
