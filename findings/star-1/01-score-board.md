# 01 — Score Board (hidden route discovery)

- **Challenge:** Score Board
- **Category:** Recon / information disclosure
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The application exposes a hidden Score Board page at `/#/score-board`
that is not linked anywhere in the normal user interface. Hidden
functionality that relies on nobody guessing the URL is security
through obscurity: anyone who discovers the route can reach it
without authentication.

## How it was found (manual recon)

1. Explored the application normally and noted the URL structure:
   routes look like `/#/search`, `/#/login`, `/#/register`.
2. Guessed that a challenge-tracking page might exist and tried
   likely route names.
3. Navigating to `http://127.0.0.1:3000/#/score-board` opened the
   Score Board, and Juice Shop marked the challenge as solved.

## Evidence

- URL: `http://127.0.0.1:3000/#/score-board`
- Result: Score Board page loads and lists all challenges with
  difficulty ratings; "Score Board" challenge shows as solved.
- Screenshot: add `docs/screenshots/01-score-board.png` and embed it
  here as `![Score Board](../../docs/screenshots/01-score-board.png)`.

## Impact

In a real application, an unlinked admin or debug page reachable by
URL guessing can leak internal information and functionality to
unauthenticated users. Hiding a link is not access control.

## Remediation

- Enforce authentication and authorization on the server for every
  sensitive route, not just by hiding links in the UI.
- Remove or disable debug/admin functionality in production builds.
- Return 401/403 for unauthenticated access to internal pages.

## Notes

Juice Shop state resets when the container is recreated, so the
Score Board shows 0 solved on a fresh start. This file is the
permanent record of the solved challenge; re-opening
`/#/score-board` re-solves it in a fresh container.
