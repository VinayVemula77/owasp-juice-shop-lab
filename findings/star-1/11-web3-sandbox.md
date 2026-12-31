# 11 — Web3 Sandbox (hidden functionality)

- **Challenge:** Web3 Sandbox
- **Category:** Broken Access Control
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

A smart-contract code sandbox was deployed with the application but
never linked in the UI. It is still reachable by anyone who knows or
discovers the route — hidden functionality with no access control.
Development/debug features shipped to production are a classic
broken access control problem.

## How it was found

1. Opened browser DevTools (F12) → Sources → `main.js`.
2. Searched the bundle for `sandbox` and found a lazy-loaded module
   reference:

   ```
   /web3-sandbox.module-....js`)).Web3SandboxModule
   ```

3. Guessed the matching route and opened:

   ```
   http://127.0.0.1:3000/#/web3-sandbox
   ```

4. The smart-contract sandbox page loaded without any login, and
   Juice Shop marked the challenge as solved.

## Evidence

- Bundle reference: `Web3SandboxModule` in `main.js`
- URL: `http://127.0.0.1:3000/#/web3-sandbox`
- Result: Sandbox page accessible unauthenticated; challenge shows
  as solved on the Score Board.

## Impact

Unlinked does not mean inaccessible. Attackers enumerate routes
from JavaScript bundles, sitemaps, and wordlists. A deployed code
sandbox can expose execution environments, internal tooling, and
data that were never meant for end users.

## Remediation

- Do not deploy development/debug/sandbox features to production.
- If internal tooling must exist, protect it with authentication,
  authorization, and network restrictions.
- Audit shipped bundles and routes; remove dead code before
  release.
