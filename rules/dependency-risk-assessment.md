# dependency-risk-assessment

// 📦 depends on: [[dependency-hygiene]], [[security-hardening]], [[zero-errors]]
// 📤 exports to: [[rules-readme]]

## philosophy

**every new dependency is a potential risk. evaluate before installing.**

## pre-installation checklist

```
□ does something equivalent already exist in stdlib or project?
□ does the library have active maintenance (commit < 6 months)?
□ is the version stable (not alpha/beta/rc without reason)?
□ is the bundle size acceptable?
  - frontend libs: < 50kb gzip for non-critical features
  - backend libs: < 5MB base memory
□ is the license compatible (MIT/Apache/BSD/ISC)?
□ does it have known vulnerabilities (npm audit)?
□ can I verify purposes and behavior with source code?
□ is a zero-dependency alternative viable?
```

## maturity checklist

```
□ does it have a clear README?
□ does it have tests?
□ does it have changelog or version history?
□ does it have more than X stars/forks?
□ are open issues addressed?
□ last release < 12 months ago?
□ support for your runtime version?
```

## risk matrix

| Factor      | Low Risk                     | High Risk                |
| ----------- | ---------------------------- | ------------------------ |
| Maintenance | < 6 months since last commit | > 1 year without updates |
| Downloads   | > 100k weekly                | < 1k weekly              |
| Dependents  | > 100 dependent packages     | < 10                     |
| Security    | No known vulnerabilities     | Active CVEs              |
| Type Safety | Full TypeScript support      | JS only, no types        |
| Docs        | Good coverage                | Poor/no docs             |

## prohibited

```
❌ is-odd, left-pad or trivial 1-function libraries
❌ Libraries with > 1MB for simple functionality
❌ Abandoned libraries (> 2 years without updates)
❌ Libraries with known vulnerabilities without patch
❌ Libraries requiring --force or --legacy-peer-deps
❌ npm install -g for projects
```

## post-installation audit

```bash
# After installing
npm audit

# If there are vulnerabilities:
# High/Critical -> don't use until patch or find alternative
# Medium -> evaluate if risk is acceptable with mitigation
# Low -> resolve in next sprint
```

## migration plan

```
When a dependency becomes obsolete:
1. Find alternative or internalize
2. Create adapter pattern to isolate
3. Migrate gradually (not big bang)
4. Maintain backward compatibility if public API
5. Deprecate with clear timeline
```

---

✅ applies: supply_chain_security + risk_awareness + minimalism
