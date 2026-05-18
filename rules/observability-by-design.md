# observability-by-design

// 📦 depends on: [[logging-standards]], [[structured-logging-discipline]], [[performance-awareness]]
// 📤 exports to: [[rules-readme]]

## philosophy

**metrics, logs and traces from the first commit. not added later as an afterthought.**

## the 3 pillars

### 1. metrics (numbers)

```ts
// ✅ Metrics from the start
const httpRequestDuration = new Histogram({
  name: "http_request_duration_ms",
  help: "Duration of HTTP requests",
  labelNames: ["method", "route", "status"],
});
```

### 2. logs (context)

```ts
// ✅ Structured logs with correlation ID
logger.info("request.completed", {
  correlationId: req.id,
  method: req.method,
  route: req.route,
  duration_ms: elapsed,
  status: res.status,
});
```

### 3. traces (complete traceability)

```ts
// ✅ tracing complete requests
const span = tracer.startSpan("order.process");
span.setAttributes({ orderId: order.id });
// ... operations ...
span.end();
```

## correlation ID mandatory

```
Every request must have a unique correlationId:
- Generated at the entry point (API Gateway or middleware)
- Passed through the entire call stack
- Included in all logs and metrics
- Present in error responses
```

## health checks

```ts
// ✅ health check endpoint
app.get("/health", async (req, res) => {
  const checks = {
    db: await checkDatabase(),
    redis: await checkRedis(),
    external: await checkExternal(),
  };
  const healthy = Object.values(checks).every((c) => c.healthy);
  res.status(healthy ? 200 : 503).json({
    status: healthy ? "healthy" : "unhealthy",
    checks,
    uptime: process.uptime(),
  });
});
```

## basic alerting

```ts
// ✅ alerts for degradation
if (errorRate > 0.05) {
  logger.warn("error_rate_high", { rate: errorRate, threshold: 0.05 });
}
if (p99Latency > 1000) {
  logger.warn("latency_high", { p99_ms: p99Latency, threshold: 1000 });
}
```

## checklist

```
□ does every endpoint have correlationId?
□ does every log include timestamp, level, module, correlationId?
□ are there latency, error rate, throughput metrics?
□ is the health check endpoint implemented?
□ are alerts configured for critical thresholds?
□ is distributed tracing for microservices?
```

---

✅ applies: observability_from_start + debuggability + proactive_alerts
