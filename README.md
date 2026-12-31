# OWASP Juice Shop Lab

A local, deliberately vulnerable web application lab for learning web
application security hands-on. Built around OWASP Juice Shop, run in
Docker on Kali Linux, and used as a safe target for manual testing.
AI-assisted red-team practice with Decepticon was explored and is
currently paused (see Status).

## Why this project

- Practise OWASP Top 10 vulnerability classes (SQL injection, XSS,
  broken access control, sensitive data exposure, and more) legally
  and safely on a throwaway target.
- Learn manual web testing first: recon, finding hidden routes, and
  verifying each challenge by hand.
- Explore how an autonomous red-team agent (Decepticon) plans and
  executes an engagement against a scoped lab target, and verify any
  agent findings manually before trusting them.
- Document findings with evidence, impact, and remediation notes.

## Architecture

- `juice-shop` container (official `bkimminich/juice-shop` image)
- Published only on `127.0.0.1:3000` — reachable from this machine
  only, never exposed to the LAN or internet
- Dedicated Docker bridge network `juice-lab-net` so a Decepticon
  sandbox can be attached to the same network and reach the target as
  `http://juice-shop:3000`

## Setup

Requirements: Docker with Compose v2.

    docker compose up -d
    curl -I http://127.0.0.1:3000

Open http://127.0.0.1:3000 in a browser.

Stop and remove the lab:

    docker compose down

## Scope and safety

See [docs/scope.md](docs/scope.md). In short: the only authorised
target is the local Juice Shop container in this lab. Nothing else —
no third-party sites, no other hosts on the network.

## Findings

Documented in [findings/](findings/). Each finding records the
vulnerability, how it was found (manual or agent-assisted), evidence,
impact, and how it should be fixed.

## Status

- [x] Lab running locally via Docker Compose (verified HTTP 200 on
      127.0.0.1:3000)
- [x] Decepticon engagement `juice-shop-lab-01` created, scoped to
      the lab target only; sandbox reachability to Juice Shop verified
- [!] Decepticon paused: the first recon run was blocked by a provider
      API-key validation issue in the agent launcher, so no agent
      findings were produced. Decepticon services were stopped.
- [x] Manual practice started (31 Dec 2026)
- [x] Score Board challenge solved manually — hidden `/#/score-board`
      route found by recon (31 Dec 2026)
- [ ] Further manual challenges documented in findings/
- [ ] Manual verification of agent findings (only if Decepticon resumes)

## Disclaimer

Juice Shop is intentionally insecure. Never expose it to the internet
or run it on a production system. Only test systems you own or have
explicit written permission to test.
