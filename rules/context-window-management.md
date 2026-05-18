# context-window-management

// 📦 depends on: [[memory-discipline]], [[cognitive-loop]]
// 📤 exports to: [[rules-readme]]

## philosophy

**handle context as a limited and valuable resource. when it fills up, summarize and prioritize.**

## signals of full context

```
□ the response starts repeating previous information
□ the model references things from the "distant past" in the conversation
□ the most recent instructions don't seem to apply
□ the generated code doesn't match what was requested a few responses ago
□ "context length exceeded" errors
```

## conservation strategies

### 1. incremental summary

When history exceeds 15-20 turns:

```
"Summarizing conversation up to now:
- objective: [brief description]
- progress: [what was done]
- pending: [what's left]
- constraints: [limits, no-go areas]
I will continue from here."
```

### 2. context prioritization

```
HIGH PRIORITY (always keep):
- current file and direct imports
- project constraints
- last user instruction
- context of the current task

MEDIUM PRIORITY (summarize if taking too much space):
- previous architectural decisions
- change history
- established conventions

LOW PRIORITY (discard or heavily summarize):
- debugging messages
- failed attempts
- redundant information
```

### 3. checkpoints

For long tasks (> 10 steps):

```
[[checkpoint]] checkpoint 1: objectives confirmed
[[checkpoint]] checkpoint 2: complete mapping
[[checkpoint]] checkpoint 3: partial implementation X%
```

### 4. proactive cleanup

```
□ after each completed task: clean up that task's context
□ when changing files/modules: reset local context
□ when finishing a section: summarize and archive
```

## alert threshold

```
□ context > 80% used -> notify the user
□ context > 95% used -> suggest compaction or new session
□ context length error -> stop and summarize everything before continuing
```

## post-task summary

```
Task completed: [brief description]
Files touched: [list]
Important decision: [if any]
Suggested next step: [if applicable]
```

---

✅ applies: cleaned_context + no_repetition + efficiency
