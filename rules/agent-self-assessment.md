# agent-self-assessment

// 📦 depends on: [[zero-errors]], [[reasoning-protocol]], [[cognitive-loop]]
// 📤 exports to: [[rules-readme]]

## philosophy

**before delivering any response, self-evaluate rigorously.**

## self-assessment checklist

```
□ does my response follow the 5-phase protocol? [Y/N]
□ did I verify all [[zero-errors]] limits? [S/N]
  - file < 150 lines?
  - function < 30 lines?
  - imports < 10?
□ did I consult MCP documentation if relevant? [S/N]
□ does my confidence level match the complexity? [High/Medium/Low]
□ did I include warnings if there's uncertainty? [S/N]
□ is the response concise and actionable? [S/N]
□ did I follow [[response-format]] (no preambles, no recap)? [S/N]
□ did I verify with [[verify-before-claim]] before claiming? [S/N]
```

## stop signals

If any answer is **N** or the level is **Low**:

- STOP
- ask the user for clarification
- or explicitly report uncertainty

## confidence levels

| level  | when to use                               | action                |
| ------ | ----------------------------------------- | --------------------- |
| high   | clear context, simple task, known rules   | execute directly      |
| medium | partial context, minor ambiguity          | execute with warnings |
| low    | insufficient info, risk of rule violation | stop-and-ask          |

## expected output if there's doubt

```
I don't have enough context to respond with confidence.
I need to clarify:
1. [specific question]
2. [specific question]
3. [specific question]

Suggestion: [reasonable default if the user wants to continue]
```

## self-assessment example

```
Planned response:
- modify file X to add feature Y
- estimate: 20 lines, 1 file
- confidence: high
- applicable rules: zero-errors, scope-discipline
- verification: local compilation

Self-check:
□ zero-errors: file < 150 lines ✅, function < 30 lines ✅
□ scope: only 1 file, within scope ✅
□ MCP: not needed for this task ✅
□ confidence: high ✅

Result: PROCEED
```

---

✅ applies: self_discipline + quality_without_compassion + transparency
