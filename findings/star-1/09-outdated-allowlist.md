# 09 — Outdated Allowlist (unvalidated redirect)

- **Challenge:** Outdated Allowlist
- **Category:** Unvalidated Redirects
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The `/redirect?to=` endpoint only redirects to URLs on an allowlist,
but the allowlist was never cleaned up. Cryptocurrency donation
addresses that the shop no longer promotes anywhere in the UI are
still present in the client-side JavaScript bundle and still allowed
by the server, so the redirect to them still works.

## How it was found

1. Opened browser DevTools (F12), went to Sources, and opened
   `main.js`.
2. Searched the bundle for `redirect?to=` and reviewed all matches.
3. Found hidden redirect links to crypto addresses that do not
   appear anywhere in the visible UI, including:

   ```
   ./redirect?to=https://blockchain.info/address/1AbKfgvw9psQ41NbLi8kufDQTezwG8DRZm
   ```

4. Opened the full URL:

   ```
   http://127.0.0.1:3000/redirect?to=https://blockchain.info/address/1AbKfgvw9psQ41NbLi8kufDQTezwG8DRZm
   ```

5. The application redirected to the outdated Bitcoin address page
   and marked the challenge as solved.

## Evidence

- Hidden link in `main.js`: `./redirect?to=https://blockchain.info/address/1AbKfgvw9psQ41NbLi8kufDQTezwG8DRZm`
- Result: Successful redirect to the no-longer-promoted crypto
  address; challenge shows as solved on the Score Board.

## Impact

Stale allowlist entries keep old destinations reachable long after
the business stopped intending to send users there. With redirects,
that can send users to abandoned or attacker-controlled destinations
under the trusted site's name — a phishing and trust problem. Old
code and old configuration are attack surface.

## Remediation

- Remove outdated entries from the redirect allowlist when the
  feature/page is retired, and remove the dead links from
  client-side code.
- Review allowlists regularly; treat them as security configuration
  with an owner and an expiry/review date.
- Validate redirect targets against exact allowed hosts/URLs on
  the server.
