# mcp-documentation

// 📦 depends on: [[zero-errors]], [[js-module-validator]]
// 📤 exports to: [[rules-readme]]

## rule: always use mcp documentation when creating projects

**apply whenever you create a new project or write code with libraries/frameworks.**

## why this rule exists

AI models can hallucinate APIs, parameter names, and specific version behaviors. using official documentation through mcp servers eliminates this risk.

## available mcp servers

| mcp server   | url                            | best for                                                             |
| ------------ | ------------------------------ | -------------------------------------------------------------------- |
| **context7** | `https://mcp.context7.com/mcp` | libraries with official versioning (next.js 15, prisma 6, langgraph) |
| **mcp-docs** | `https://gitmcp.io/docs`       | github repos, specific packages, internal tools                      |

## mandatory workflow

### step 1: identify the library/framework

- which library or framework does the project use?
- what is the exact version or major version?

### step 2: consult the appropriate mcp

**for context7 (libraries with versioned docs):**

```
use context7 for: /mongodb/mongodb-node, /vercel/next.js, /prisma/prisma, /llmsthirdparty/langchain
```

**for gitmcp (github repositories):**

```
use gitmcp for: github.com/{owner}/{repo}
```

### step 3: document the sources

```
## consulted documentation
- context7 (library/version): [link or description]
- gitmcp (owner/repo): [link or description]
```

### step 4: verify generated code

```
□ does the generated code match the documentation version?
□ are API calls correct for the library version?
□ are the examples functional and clean?
□ are sources cited in the response?
```

## decision tree: which mcp to use?

```
is it a known library with official versioning?
├── yes → use context7 (specify version: /org/project/vx.y)
└── no
    ├── is it a github repository?
    │   ├── yes → use gitmcp (owner/repo)
    │   └── no → use generic mcp-docs search
    └── is it an internal/private repository?
        └── yes → use gitmcp with specific repo url
```

## library IDs in context7 (common examples)

| library   | context7 id                   |
| --------- | ----------------------------- |
| three.js  | `/mrdoob/three.js/r110`       |
| next.js   | `/vercel/next.js/v15`         |
| react     | `/facebook/react/v19`         |
| prisma    | `/prisma/prisma/v6`           |
| langchain | `/llmstext/llmstxt_langchain` |

## format for gitmcp

```javascript
// for a specific repository:
mcp - docs_fetch_generic_documentation({ owner: "owner", repo: "repo" });

// for code search:
mcp -
  docs_search_generic_code({
    owner: "owner",
    repo: "repo",
    query: "code search",
  });

// for documentation search:
mcp -
  docs_search_generic_documentation({
    owner: "owner",
    repo: "repo",
    query: "docs search",
  });
```

## format for context7

```javascript
// step 1: resolve library id
context7_resolve -
  library -
  id({ libraryname: "libraryname", query: "search query" });

// step 2: query documentation
context7_query -
  docs({ libraryid: "/org/project/v1.0", query: "your question" });
```

## common errors to avoid

| error                                  | why it's wrong                                       |
| -------------------------------------- | ---------------------------------------------------- |
| "I'll use my knowledge of react"       | react versions differ significantly; the API changes |
| "I think it works like this..."        | assumptions lead to hallucinated code                |
| "this syntax looks correct"            | without verifying docs, it can be completely wrong   |
| omitting docs because "simple project" | even simple projects use libraries that change       |

## anti-hallucination checklist

```
□ did you consult context7 or gitmcp for the main library?
□ is the library id/version correct?
□ does generated code match verified docs?
□ are you citing sources in the response?
□ did you verify the code compiles/runs without errors?
```

## void-collector project (applied)

**libraries used**: three.js

**mcp queries performed**:

- `context7_resolve-library-id`: three.js → `/mrdoob/three.js`
- `context7_query-docs`: webgl renderer, scene, camera, raycasting examples
- `mcp-docs_match_common_libs_owner_repo_mapping`: three.js → mrdoob/three.js
- `mcp-docs_search_generic_documentation`: webgl game tutorial

**result**: ✅ generated code matches three.js r110 api

**cited sources**:

- context7: `webgl_buffergeometry_constructed_from_geometry.html`, `webgl_interactive_cubes.html`
- gitmcp: `creating-a-scene.html`, `fundamentals.html`, `webglrenderer.html`

---

**reminder**: "verify first with mcp, then generate code. never assume APIs."

✅ rules applied: lowercase + modularity + [[wiki]]\_traceability + mcp_mandatory
