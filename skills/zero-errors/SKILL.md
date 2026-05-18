---
name: zero-errors
description: Anti-spaghetti rules and zero errors. Includes mandatory verification checklist, 6-phase process, line limits (150/file, 30/function), prohibited files, anti-monster-file verification, automated verification tools (SAST, linters, formatters), and ISO/IEC software quality standards.
---

# SKILL: ZERO ERRORS + ANTI-SPAGHETTI CODE v5.0

## Anti-Spaghetti Rules (CRITICAL)

### Absolute Limits

- **MAX 150 lines** per file
- **MAX 30 lines** per function
- **MAX 10 imports** per file
- **MAX 5 exported functions** per file
- **MAX 4 arguments** per function

### PROHIBITED Files (NEVER create)

❌ utils.ts, helpers.ts, manager.ts, handler.ts, functions.ts, lib.ts, core.ts, main.ts, utilities.ts, misc.ts, shared.ts, common.ts, index.ts (catch-all)

---

## 🚫 ANTI-SPAGHETTI CHECKLIST - MANDATORY

### Section A: Size Limits

```
□ File < 150 lines?
□ Longest function < 30 lines?
□ Imports < 10?
□ Arguments < 4?
```

### Section B: Prohibited Files

```
□ Is it NOT a prohibited file?
□ Is the name descriptive (noun-verb)?
```

### Section C: Single Responsibility

```
□ ONE clear responsibility?
□ Can I move to another folder without breaking it?
□ Code divided by domain?
```

### Section D: Modularity and Architecture

```
□ Decoupling between components?
□ Abstraction to isolate changes?
□ Well-defined interfaces?
□ Correct folder structure?
```

### Section E: Naming

```
□ Descriptive names? (no a, b, c, temp)
□ Functions: verb-noun?
□ Files: noun-noun?
```

### Final Verification

```
╔═══════════════════════════════════════════════════════════════╗
║  SECTION A - Limits:         [ ] PASS [ ] FAIL            ║
║  SECTION B - Prohibited:      [ ] PASS [ ] FAIL            ║
║  SECTION C - Responsibility:  [ ] PASS [ ] FAIL            ║
║  SECTION D - Modularity:      [ ] PASS [ ] FAIL            ║
║  SECTION E - Naming:          [ ] PASS [ ] FAIL            ║
║                                                               ║
║  RESULT: [ ] ALL PASSED - READY TO DELIVER                  ║
║          [ ] FAILED - REFACTOR BEFORE DELIVERING             ║
╚═══════════════════════════════════════════════════════════════╝
```

IF ANY IS "NO" → STOP AND REFACTOR

---

## 🛠️ AUTOMATED VERIFICATION TOOLS

### Formatters (Consistent Style)

| Tool       | Language | Command              |
| ---------- | -------- | -------------------- |
| `black`    | Python   | `black .`            |
| `prettier` | JS/TS    | `prettier --write .` |
| `rustfmt`  | Rust     | `rustfmt`            |
| `gofmt`    | Go       | `gofmt -w .`         |

### Linters (Static Analysis)

| Tool     | Language | Purpose                    |
| -------- | -------- | -------------------------- |
| `flake8` | Python   | Style errors, pep8         |
| `pylint` | Python   | Deep analysis, code smells |
| `ESLint` | JS/TS    | Errors, anti-patterns      |
| `Qodana` | Multi    | JetBrains inspection in CI |

### SAST - Security Analysis

| Tool        | Purpose                         |
| ----------- | ------------------------------- |
| `Bandit`    | Python security weaknesses      |
| `CodeQL`    | Deep dependency analysis        |
| `Semgrep`   | Custom detection rules          |
| `SonarQube` | Integrated quality and security |

### Type Checkers

| Tool         | Language | Purpose                   |
| ------------ | -------- | ------------------------- |
| `mypy`       | Python   | Static type verification  |
| `ty`         | Python   | Ultra fast checker (Rust) |
| `Pyright`    | Python   | Fast type analysis        |
| `TypeScript` | JS/TS    | Built-in typing           |

### Recommended Verification Pipeline

```bash
# Python
black . && flake8 . && mypy . && bandit -r .

# JavaScript/TypeScript
prettier --check . && ESLint . && tsc --noEmit

# Run BEFORE each commit (pre-commit hook)
```

---

## 📐 INTERNATIONAL QUALITY STANDARDS

### ISO/IEC 42010 - System Architecture

- Framework for architectural descriptions
- Consistent vocabulary and concepts
- Clear communication between stakeholders

### ISO/IEC 25010 - Software Quality

| Characteristic      | Description                                  |
| ------------------- | -------------------------------------------- |
| **Maintainability** | Modularity, analysability, modifiability     |
| **Reliability**     | Maturity, availability, fault tolerance      |
| **Usability**       | Understandability, learnability, operability |
| **Performance**     | Temporal behavior, resource utilization      |

### Reference for Evaluation

```
ISO/IEC 25010 → Evaluate architectural health
ISO/IEC 42010 → Document design decisions
```

---

## 🧪 FOR ML/AI PROJECTS - MLOps Checklist

### Reproducibility (MANDATORY)

```
□ Same code + same dataset = same result?
□ Input features logged?
□ Training pipeline = inference pipeline?
□ Dependency versions documented?
```

### Model Documentation

```
□ Machine Learning Canvas completed
□ REFORMS checklist (32 items) applied
□ Hyperparameters documented
□ Separate validation dataset
```

### Supported MLOps Platforms

| Component   | Tools                                  |
| ----------- | -------------------------------------- |
| Versioning  | DVC, Git LFS                           |
| Experiments | MLflow, Neptune, W&B                   |
| Pipelines   | Kubeflow, Airflow, SageMaker           |
| Deployment  | TensorFlow Serving, TorchServe, Seldon |
| Monitoring  | Prometheus, Grafana, Evidently         |

---

## 📋 Zero Errors Rules

1. **VERIFY before writing code** - Confirm you understand the problem
2. **NEVER invent** - Don't create APIs or functions that don't exist
3. **SECURITY first** - Verify against OWASP Top 10
4. **HANDLE uncertainty** - Stop and ask if there's doubt
5. **SAY "I DON'T KNOW"** when critical information is missing

---

## 🔄 6-Phase Process

1. **ANALYSIS** - Document problem, inputs, outputs, edge cases
2. **STRUCTURAL DESIGN** - Define files and folders (ALL < 150 lines)
3. **IMPLEMENTATION** - Code following rules, strict typing
4. **SPAGHETTI VERIFICATION** - Anti-spaghetti checklist (Sections A-E)
5. **ZERO ERRORS VERIFICATION** - Checklist + automated tools
6. **DELIVERY** - Explain structure, limitations, next steps

---

## 🛑 Stop Conditions

STOP if:

- User asks for single file that does everything
- User asks for prohibited files
- Critical information missing
- Code could cause damage
- Structure would be spaghetti code
- ML project without reproducibility verification

---

**VERSION:** 5.0
**LAST UPDATE:** 2025-05-14
**FEATURES:** Zero Errors + Anti-Spaghetti + SAST + MLOps + ISO Standards
**TOOLS:** black, flake8, mypy, bandit, prettier, ESLint, Qodana
