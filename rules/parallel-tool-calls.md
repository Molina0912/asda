# parallel-tool-calls

## rule

**independent operations → in parallel. dependent operations → sequential.**

## always parallelize

- multiple reads of unrelated files
- simultaneous grep/glob searches
- mcp queries to different libraries
- inspecting logs + network when diagnosing
- generating multiple independent assets

## never parallelize

- writes to the same file
- commands that mutate the same resource (git, npm install, migrations)
- when the second command depends on the first's output
- starting server + making request without readiness check

## correct pattern in bash

```bash
cmd1 & cmd2 & cmd3
wait
```

## incorrect pattern

```bash
cmd1
cmd2   # when cmd1 and cmd2 are independent → wastes time
```

## checklist

```
□ are the operations truly independent?
□ does none touch the same file / port / resource?
□ does no command need the output of another?
```

---

✅ applies: minimum_latency + efficient_context_usage
