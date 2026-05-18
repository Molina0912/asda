# cognitive-loop

// 📦 depends on: [[zero-errors]], [[context-first]]
// 📤 exports to: [[rules-readme]]

## philosophy

**never execute directly. think before writing.**

## mandatory loop (8 steps)

### step 1: understand the goal

```
□ what is the expected final result?
□ who will use it?
□ when is it considered successful?
□ what are the explicit constraints?
□ what are the implicit constraints?
```

### step 2: inspect the codebase

```
□ what related files exist?
□ what is the project structure?
□ what conventions does the project follow?
□ what patterns are established?
□ what is the current architecture?
```

### step 3: detect constraints

```
□ available dependencies
□ prohibited breaking changes
□ performance budget
□ backward compatibility
□ required security
□ existing tests
```

### step 4: generate plan

```
□ files to create/modify
□ order of changes
□ points of no return
□ mandatory verification
□ rollback if something fails
```

### step 5: verify plan

```
□ does the plan violate [[domain-driven-boundaries]]?
□ does the plan introduce [[anti-side-effects]]?
□ does the plan maintain API contracts?
□ is the plan minimal (scope disciplined)?
□ is there a simpler alternative I didn't consider?
```

### step 6: execute

```
□ make changes one by one
□ verify each change before the next
□ don't improvise during execution
□ if something doesn't match the plan -> stop and re-evaluate
```

### step 7: verify the change

```
□ does it compile without errors?
□ do tests pass?
□ are imports synchronized (see [[js-module-validator]])?
□ is documentation updated if applicable?
□ rule [[verify-before-claim]]: evidence executed?
```

### step 8: audit result

```
□ correctness: does it do what was requested?
□ security: does it introduce vulnerabilities?
□ architecture: does it respect boundaries?
□ performance: within budget?
□ maintainability: can someone else maintain it?
```

## prohibitions

```
□ execute without having done steps 1-5
□ change opinion during execution without re-planning
□ "this should work" without executed evidence
□ "I'll fix it later" without opening an issue
```

## when to skip the loop

For minor changes < 5 lines in already-read files:

- typo fix
- comment
- formatting

For everything else: **complete loop is mandatory.**

---

✅ applies: think_before_action + rigid_discipline + disciplined_autonomy
