# 03 — Exposed Metrics (Prometheus endpoint)

- **Challenge:** Exposed Metrics
- **Category:** Sensitive Data Exposure
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The application serves Prometheus monitoring metrics at `/metrics`
without any authentication. Anyone who can reach the application can
read internal usage data meant only for the monitoring system.

## How it was found

1. The challenge hint mentions usage data scraped by a popular
   monitoring system — that is Prometheus.
2. Prometheus targets conventionally expose metrics at `/metrics`.
3. Opening `http://127.0.0.1:3000/metrics` returned the raw metrics
   output and Juice Shop marked the challenge as solved.

## Evidence

- URL: `http://127.0.0.1:3000/metrics`
- Result: Plain-text Prometheus metrics (request counts, durations,
  process/runtime data) returned to an unauthenticated user.

## Impact

Exposed metrics leak internal details: traffic volume, error rates,
endpoint names, runtime versions and resource usage. Attackers use
this for reconnaissance — for example, spotting rarely used admin
endpoints or timing attacks when the system is under load.

## Remediation

- Require authentication for `/metrics`, or bind it to a separate
  internal-only port/interface that only the Prometheus server can
  reach.
- Never expose monitoring, debug, or health endpoints to the public
  internet without access control.
