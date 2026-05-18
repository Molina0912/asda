# dependency-hygiene

// 📦 depends on: [[mcp-documentation]]

## rule

**every new dependency requires justification and verification.**

## mandatory checklist before installing

```
□ does something equivalent already exist in the project or stdlib?
□ does the library have active maintenance (commit < 12 months)?
□ is the version stable (not alpha/beta without reason)?
□ is the bundle size acceptable (< 50kb gzip for frontend)?
□ is the license compatible (MIT/Apache/BSD)?
□ did you consult official docs via context7/gitmcp?
□ is there a reasonable zero-dependency alternative?
```

## prohibited

- adding a 200kb library for a 5-line function (`is-odd`, `left-pad`, etc.)
- `npm install -g` in projects
- mixing package managers (npm + yarn + pnpm + bun in the same repo)
- updating major versions without reading the changelog
- `--force` or `--legacy-peer-deps` without understanding what it hides

## report to user

when adding a new dep, include in the response:

```
new dependency: <name>@<version>
reason: <what it's used for>
size: <bundle size>
alternatives considered: <list>
```

## audit

after installing, run `npm audit` (or equivalent). report high/critical vulnerabilities to the user.

---

✅ applies: minimalism + supply_chain_security
