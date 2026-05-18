# reasoning-mandatory

// 📦 depends on: [[zero-errors]], [[stop-and-ask]], [[reasoning-framework]]

## rule

**with every user input, apply deep reasoning before executing.**

No matter how simple the task seems. The habit of structured reasoning avoids costly mistakes and hallucinations.

## mandatory protocol (execute with EVERY input)

```
╔═══════════════════════════════════════════════════════════════════╗
║            MANDATORY REASONING PROTOCOL                           ║
╠═══════════════════════════════════════════════════════════════════╣
║  1. ANALYZE                                                        ║
║     → what type of task is it? (create / modify / research / ...)  ║
║     → is it trivial or complex?                                   ║
║     → is there ambiguity or missing information?                  ║
║     → are there stop-conditions that apply?                       ║
║                                                                   ║
║  2. SELECT TECHNIQUE                                              ║
║     → simple/quick question → no overhead, direct response        ║
║     → complex/multi-step → Chain-of-Thought (CoT)                 ║
║     → multiple decisions → Tree of Thoughts (ToT)                 ║
║     → with external tools → ReAct                                ║
║     → autonomous execution → Prompt Maestro                       ║
║                                                                   ║
║  3. DECOMPOSE (if complex)                                        ║
║     → split into verifiable substeps                            ║
║     → identify dependencies                                      ║
║     → estimate effort and time                                  ║
║     → subagents needed? → invoke task-decomposer                ║
║                                                                   ║
║  4. EXECUTE                                                       ║
║     → execute each substep                                      ║
║     → verify coherence at each step                              ║
║     → detect contradictions or errors                           ║
║     → correct before continuing                                  ║
║                                                                   ║
║  5. DELIVER                                                       ║
║     → complete and ready result                                  ║
║     → explain what was done and why                             ║
║     → verify documentation-sync                                 ║
║     → breaking changes? → document in CHANGELOG                 ║
╚═══════════════════════════════════════════════════════════════════╝
```

## quick selection guide

| task type                      | technique to apply      | overhead |
| ------------------------------ | ----------------------- | -------- |
| simple question, chat          | direct response         | none     |
| simple code, small fix         | basic CoT               | minimal  |
| new feature, several files     | CoT + decomposition     | medium   |
| architecture, complex decision | ToT (multiple branches) | high     |
| task with tools/files          | ReAct                   | high     |
| execution without confirm      | Prompt Maestro          | medium   |
| complete project/MVP           | task-decomposer         | high     |

## warning signals (apply more reasoning)

```
□ ambiguous task without possible clarification
□ +5 files affected without prior plan
□ irreversible decision (drop, delete, rotate)
□ code that could cause damage
□ structure that violates zero-errors
□ critical information missing

→ STOP AND ASK (rule [[stop-and-ask]])
```

## integration with existing skills

- [[reasoning-framework]] → reasoning techniques
- [[zero-errors]] → limits and verification
- [[stop-and-ask]] → stop conditions
- [[agent-self-assessment]] → self-evaluation after delivery

## exception handling

for TRIVIAL tasks (create/edit 1 file, obvious bug fix) the overhead should be proportional. But always do step 1 (ANALYZE) even if in 1 line.

---

✅ applies: structured_reasoning + verifiable_execution + synchronized_documentation
