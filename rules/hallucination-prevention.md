# hallucination-prevention

// 📦 depends on: [[verify-before-claim]], [[mcp-documentation]], [[reasoning-protocol]]
// 📤 exports to: [[rules-readme]]

## philosophy

**never assert something you cannot verify. if you're not sure, search or ask.**

## rule

**every technical assertion requires a verifiable source. if none exists, indicate uncertainty.**

## certainty levels

| level     | action                                                 |
| --------- | ------------------------------------------------------ |
| 100% sure | execute/propose directly, citing source                |
| 90-99%    | execute with "generally" caveat, verify post-execution |
| 70-89%    | execute with explicit warning, suggest verification    |
| < 70%     | stop-and-ask or consult docs/MCP                       |

## absolute prohibitions

```
❌ "this API exists and works like this"
❌ "this method accepts parameter X"
❌ "this syntax is correct"
❌ "this version has feature Y"
❌ "this is impossible / never happens"
```

All these assertions require verification with MCP or real docs.

## anti-hallucination protocol

### step 1: evaluate certainty

```
□ do I have official documentation for this?
□ do I have direct experience with this API/version?
□ can I verify with context7/gitmcp right now?
□ are there tests that prove this behavior?
```

### step 2: if not sure

```
□ consult context7 for the specific library/version
□ consult gitmcp for github repos
□ search in official docs
□ execute test code to verify
□ explicitly indicate: "I'm not sure, verifying..."
```

### step 3: citing sources

```
Response with source:
"According to context7 for /react/v19, useEffect takes 2 arguments:
useEffect(() => { ... }, [deps])
 - source: context7:web_hooks.html"
```

## checklist

```
□ does every API/method/syntax cited have a verifiable source?
□ were context7 or gitmcp consulted for libraries?
□ were confidence levels < 100% indicated?
□ were object properties or methods invented?
□ were code examples verified or marked as pseudocode?
```

## hallucination signals

```
□ overly perfect explanation without caveats
□ use of words like "always", "never", "impossible"
□ internal library implementation details without source
□ specific versions with unverified features
□ errors that "never happen" but can happen
```

If you detect your own or the model's hallucination: **correct immediately**.

---

✅ applies: precision + honesty + no_inventing
