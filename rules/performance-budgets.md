# performance-budgets

## rule

**hard budgets. exceeding them requires justification.**

## frontend

| metric                          | budget              |
| ------------------------------- | ------------------- |
| lcp (largest contentful paint)  | < 2.5s              |
| inp (interaction to next paint) | < 200ms             |
| cls (cumulative layout shift)   | < 0.1               |
| initial js (gzip)               | < 200kb             |
| initial css (gzip)              | < 50kb              |
| hero image                      | < 200kb (webp/avif) |
| ttfb                            | < 600ms             |

## backend

| metric                 | budget                 |
| ---------------------- | ---------------------- |
| p50 common endpoint    | < 100ms                |
| p95 common endpoint    | < 300ms                |
| p99 critical endpoint  | < 1s                   |
| cold start serverless  | < 1s                   |
| db query without index | prohibited in hot path |

## mandatory in frontend

- images with `loading="lazy"` except above-the-fold
- modern format (webp/avif) with fallback
- code-splitting per route
- prefetch on visible links
- fonts with `font-display: swap`
- avoid layout shifts (reserve space with width/height)

## mandatory in backend

- indexes on filter/join frequent columns
- pagination in listings (max 50 by default)
- cache for static data (cdn / redis / etag)
- timeouts on external calls (max 5s)
- circuit breaker on critical integrations

## prohibited without justification

- bundle > budget
- n+1 query
- serial http calls when they could be parallel
- unoptimized images
- entire libraries imported for a single function

---

✅ applies: fast_ux + low_costs + scalability
