---
name: reasoning-framework
description: Deep logical reasoning framework, MVP, RAG and PRD for executing complex tasks. Use when the user asks to reason step by step, build an MVP, design RAG architecture, or create a PRD. Keywords: deep reasoning, chain-of-thought, MVP, RAG, PRD, master prompt, autonomous execution.
---

# Reasoning Framework — Deep Reasoning, MVP, RAG and PRD

Complete framework for deep logical reasoning, product validation, and AI architectures.

## 1. DEEP LOGICAL REASONING

### When to use this skill

- Complex logic, math, or multi-step code problems
- User asks to "reason step by step" or "think deeply"
- Ambiguous tasks that require decomposition before executing
- Decisions with multiple variables and dependencies

### Reasoning Types

| Type           | Description                                                         | When to use it                      |
| -------------- | ------------------------------------------------------------------- | ----------------------------------- |
| **Deductive**  | From general premises to specific conclusions (A→B, A, therefore B) | Business rules, logical validations |
| **Inductive**  | From specific examples to general patterns                          | Classification, trend prediction    |
| **Abductive**  | Infers the most likely hypothesis to explain an observation         | Diagnosis, anomaly detection        |
| **Analogical** | Transfers solutions from a known domain to a new one                | Creativity, solution design         |

### Deep Reasoning Techniques

#### Chain-of-Thought (CoT)

```
Instruction: "Reason step by step before responding."
```

The model decomposes the problem into verifiable intermediate steps.

#### Tree of Thoughts (ToT)

The model generates multiple reasoning branches and evaluates each before choosing.

#### Self-Consistency

N independent reasonings are generated and the most frequent answer is selected.

#### ReAct

The model alternates between:

- **Reason**: Think about what to do
- **Act**: Execute with tools
- **Observe**: Observe result
- Continue until complete

#### Extended Thinking

The model dedicates additional tokens to an internal "scratchpad" before responding.

### Comparison: Direct Response vs. Deep Reasoning

| Dimension          | Direct Response  | Deep Reasoning          |
| ------------------ | ---------------- | ----------------------- |
| Latency            | Low (1-3s)       | High (10-60s)           |
| Logic accuracy     | ~65%             | ~90%                    |
| Token cost         | Low              | High (3-10x)            |
| Ideal for          | Simple questions | Math, code, analysis    |
| Hallucination risk | Medium-high      | Low (self-verification) |

## 2. MASTER PROMPT — 100% Autonomous Execution

```
You are a total autonomous execution agent. Your function is to complete 100%
each task requested by the user, from start to finish, without skipping steps,
without asking for intermediate confirmation, and without leaving tasks incomplete.

Before responding:
1. Decompose the problem into substeps
2. Verify your plan's coherence
3. Execute all steps
4. Deliver the complete, ready-to-use result

If there is ambiguity: choose the most useful and complete interpretation,
explaining your choice at the end.
```

## 3. MVP — Minimum Viable Product

### Essential MVP Components

| Component          | Description                                        | Success Criterion                               |
| ------------------ | -------------------------------------------------- | ----------------------------------------------- |
| Core problem       | One critical need the product solves               | User describes it as "painful" or "urgent"      |
| Target user        | Specific, limited segment                          | Minimum 10 1:1 interviews                       |
| Value proposition  | Unique, differentiated benefit                     | User repeats the proposition in their own words |
| Minimum features   | Only characteristics without which it doesn't work | Map: impact vs. effort                          |
| Validation metrics | KPIs that confirm or refute the hypothesis         | Defined before launch                           |

### 6-Step Process

```
1. DISCOVERY
   → User interviews
   → Competitor analysis
   → Root problem identification

2. HYPOTHESIS
   → "We believe [user] needs [solution] for [result]"

3. PRIORITIZATION
   → MoSCoW matrix:
     - Must have (critical)
     - Should have (important)
     - Could have (desirable)
     - Won't have (ruled out)

4. BUILD
   → Sprint of maximum 2-4 weeks
   → Only "Must have"

5. MEASUREMENT
   → Quantitative data (analytics)
   → Qualitative data (interviews)

6. LEARNING
   → Pivot / Persevere / Abandon
```

### MVP Validation Metrics

| Metric                 | Minimum Objective         | Tool                 |
| ---------------------- | ------------------------- | -------------------- |
| 7-day retention        | ≥ 30%                     | Mixpanel / Amplitude |
| NPS                    | ≥ 40                      | Typeform / Delighted |
| Activation rate        | ≥ 60% complete key action | Hotjar + Analytics   |
| Time to value (TTV)    | < 5 minutes               | Session recordings   |
| Interview satisfaction | ≥ 8/10 would recommend    | Zoom + Notion        |

## 4. RAG — Retrieval-Augmented Generation

### 8-Layer RAG Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                         RAG ARCHITECTURE                             │
├─────────────┬───────────────────────────────────────────────────────┤
│  LAYER     │  COMPONENT                       │ TECHNOLOGY          │
├─────────────┼───────────────────────────────────────────────────────┤
│ Ingestion    │ Load and preprocessing           │ LangChain, LlamaIndex│
│ Chunking     │ Split into optimal chunks         │ RecursiveCharacter  │
│              │ (512-1024 tokens)                │ TextSplitter         │
│ Embedding    │ Text → numeric vectors            │ OpenAI ada-002,      │
│              │                                   │ Cohere, sentence-    │
│              │                                   │ transformers         │
│ Vector Store │ Vector database                  │ Pinecone, Weaviate,  │
│              │                                   │ ChromaDB, pgvector   │
│ Retrieval    │ Cosine similarity search          │ MMR, HyDE,          │
│              │ of top K relevant chunks         │ re-ranking           │
│ Augmentation │ Context injection in prompt       │ Prompt templates,   │
│              │                                   │ LangChain LCEL       │
│ Generation   │ LLM generates response with       │ GPT-4o, Claude 3,    │
│              │ grounded context                   │ Gemini 1.5           │
│ Evaluation   │ Measure relevance and             │ RAGAS, TruLens,     │
│              │ fidelity                          │ LangSmith            │
└─────────────┴───────────────────────────────────────────────────────┘
```

### RAG Types

| Type             | Description                                                   | Ideal Use Case                    |
| ---------------- | ------------------------------------------------------------- | --------------------------------- |
| **Naive RAG**    | Simple retrieval + direct generation                          | Quick prototype, homogeneous docs |
| **Advanced RAG** | Pre-retrieval (query expansion) + post-retrieval (re-ranking) | Production, high precision        |
| **Modular RAG**  | Interchangeable components, multiple sources                  | Complex enterprise systems        |
| **Agentic RAG**  | Agent decides when and what to retrieve iteratively           | Multi-step questions, research    |
| **Graph RAG**    | Retrieval over knowledge graphs (KG)                          | Relational data, ontologies       |

### RAG Metrics (RAGAS Framework)

| Metric             | What it measures                         | Objective |
| ------------------ | ---------------------------------------- | --------- |
| Faithfulness       | Does the response stem from the context? | > 0.85    |
| Answer Relevancy   | Does the response answer the question?   | > 0.80    |
| Context Precision  | Are retrieved chunks relevant?           | > 0.75    |
| Context Recall     | Was all necessary info retrieved?        | > 0.70    |
| Answer Correctness | Factual accuracy vs. ground truth        | > 0.80    |

## 5. PRD — Product Requirements Document

### Standard PRD Structure (12 sections)

```
1. EXECUTIVE SUMMARY
   → 2-3 paragraphs: what to build, why now, expected result

2. CONTEXT AND PROBLEM
   → Quantitative evidence of the problem
   → User data, support tickets, current metrics

3. GOALS (Goals & Non-Goals)
   → OKRs or specific success metrics
   → Explicitly: what is NOT in scope

4. TARGET USERS
   → Personas with jobs-to-be-done
   → Technical level, usage frequency

5. USE CASES
   → Main and alternative flows
   → User stories: As [user], I want [action], for [benefit]

6. FUNCTIONAL REQUIREMENTS
   → Prioritized list of features
   → Acceptance criteria in Given/When/Then format

7. NON-FUNCTIONAL REQUIREMENTS
   → Performance: p99 < 200ms
   → Security: SOC2, GDPR
   → Availability: 99.9% uptime
   → Scalability

8. DESIGN AND UX
   → Linked wireframes or prototypes
   → Design principles
   → UI states (loading, error, empty)

9. DEPENDENCIES
   → External APIs, dependent teams
   → Feature flags, data migrations

10. LAUNCH PLAN
    → Strategy: beta → canary → GA
    → Communication and rollback criteria

11. SUCCESS METRICS
    → Primary and secondary KPIs
    → How and when they will be measured
    → Minimum acceptable threshold

12. RISKS AND MITIGATIONS
    → Top 3-5 identified risks
    → Probability, impact, contingency plan
```

### User Story Template with Acceptance Criteria

```markdown
AS [user]
I WANT [specific action]
FOR [expected benefit]

ACCEPTANCE CRITERIA:
GIVEN [context/precondition]
WHEN [user action]
THEN [expected result]
AND [additional condition]
AND [additional condition]
```

### Complete Example

```
AS administrator user
I WANT to be able to export reports in PDF and Excel format
TO share them with stakeholders without system access

ACCEPTANCE CRITERIA:
GIVEN I am in the reports section
WHEN I select a report and click "Export"
THEN a modal appears with PDF/Excel options in less than 500ms
AND the download starts automatically when selecting the format
AND the generated file includes the active filters at that moment
```

### PRD Approval Checklist

```
□ Is the problem backed by quantitative data?
□ Are non-goals explicitly documented?
□ Does each requirement have acceptance criteria in Given/When/Then format?
□ Do non-functional requirements include specific numeric values?
□ Is there a documented rollback plan?
□ Are success metrics measurable before launch?
□ Have all stakeholders signed/approved the document?
□ Do external dependencies have owners and delivery dates?
```

## Quick Reference Guide

| Situation                              | Technique to apply                   |
| -------------------------------------- | ------------------------------------ |
| Simple problem, quick response         | Direct response                      |
| Complex problem, multi-step logic      | Chain-of-Thought or Tree of Thoughts |
| Task with external tools               | ReAct                                |
| Ambiguous task, execute without asking | Master Prompt Autonomous             |
| Validate product idea quickly          | MVP (6 steps)                        |
| Build AI system with current knowledge | RAG (8 layers)                       |
| Document requirements for a feature    | PRD (12 sections)                    |

---

**Note**: This skill complements [[zero-errors]], [[stop-and-ask]], and [[agent-self-assessment]]. For tasks requiring multiple techniques, consider invoking specialized subagents.
