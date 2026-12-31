# OWASP Juice Shop Lab

A local, deliberately vulnerable web application lab for learning web
application security hands-on. Built around OWASP Juice Shop, run in
Docker on Kali Linux, and used as a safe target for manual testing and
AI-assisted red-team practice with Decepticon.

## Why this project

- Practise OWASP Top 10 vulnerability classes (SQL injection, XSS,
  broken access control, sensitive data exposure, and more) legally
  and safely on a throwaway target.
- Learn how an autonomous red-team agent (Decepticon) plans and
  executes an engagement against a scoped lab target, and verify its
  findings manually.
- Document findings with evidence, impact, and remediation notes.

## Architecture

- `juice-shop` container (official `bkimminich/juice-shop` image)
- Published only on `127.0.0.1:3000` — reachable from this machine
  only, never exposed to the LAN or internet
- Dedicated Docker bridge network `juice-lab-net` so the Decepticon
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

- [x] Lab running locally via Docker Compose
- [ ] First Decepticon engagement against the lab target
- [ ] Manual verification of agent findings
- [ ] Scoreboard challenge progress documented

## Disclaimer

Juice Shop is intentionally insecure. Never expose it to the internet
or run it on a production system. Only test systems you own or have
explicit written permission to test.
