# ai-documentation-workflow

// 📦 depends on: [[zero-errors]], [[hallucination-prevention]], [[mcp-documentation]]
// 📤 exports to: [[rules-readme]]

## philosophy

**every project using AI for development must use up-to-date documentation via Context7 or GitMCP.**

the central problem: LLMs have a training cutoff date. when you ask for code with Next.js 15, React 19, or any recent library, they may generate non-existent APIs or deprecated patterns.

## the two main tools

| tool           | what it solves                               | when to use it                                         |
| -------------- | -------------------------------------------- | ------------------------------------------------------ |
| **context7**   | versioned documentation of popular libraries | mainstream frameworks (next.js, react, tailwind, etc.) |
| **gitmcp**     | documentation from any github repo           | niche libraries, new ones, or own repos                |
| **notebooklm** | research of your own documents               | studying, researching, synthesizing multiple sources   |

## simplified automatic decision

```
Library mentioned without MCP
│
└─► Use "use context7" or "use gitmcp"
    └─► both work for any library
        └─► Context7: better for mainstream (faster, curated)
        └─► GitMCP: better for niche (any repo)
```

## mandatory workflow by task type

### task: research and study

```
1. notebooklm create "<topic>"
2. notebooklm source add <urls/files>
3. notebooklm ask "what are the key insights?"
4. notebooklm generate report
5. notebooklm download report --> obsidian
```

### task: coding with any library

```
1. add "use context7" or "use gitmcp" to the prompt
2. for context7: the model uses context7_resolve-library-id + context7_query-docs
3. for gitmcp: the model accesses the repo via gitmcp.io/repo
4. both work for any library
```

## when to use context7 vs gitmcp

```
│
├─ you want speed and curated docs
│   └─► "use context7"
│
└─ you want access to source code or specific repo
    └─► "use gitmcp" (replaces github.com → gitmcp.io)
```

## pre-coding checklist

```
□ if research → notebooklm consulted?
□ if code with library → context7 or gitmcp mentioned?
□ are sources cited in the response?
□ does the generated code match the consulted documentation?
```

## absolute prohibitions

```
❌ "I'll use my knowledge of [library]" without verifying with mcp
❌ "this API exists and works like this" without supporting documentation
❌ "I think version 15 has feature X" without verifying
❌ skipping verification because it's a "simple project"
```

## integration with mcp-documentation

this rule complements [[mcp-documentation]]:

- mcp-documentation: focus on the technique (how to use context7/gitmcp)
- ai-documentation-workflow: focus on the workflow (when to use each tool)

together they guarantee:

1. no hallucinated APIs
2. using the correct tool for the task type
3. documenting consulted sources

## verification checklist

```
□ did you identify what type of task it is? (research vs code)
□ did you use context7 or gitmcp for the library?
□ were sources cited in the response?
□ does the generated code match the consulted documentation?
```

---

✅ rules applied: no_hallucination + complete_workflow + up-to-date_documentation
