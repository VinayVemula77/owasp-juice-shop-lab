# 13 — Exposed Credentials (hardcoded test account)

- **Challenge:** Exposed Credentials
- **Category:** Sensitive Data Exposure
- **Difficulty:** 2 stars
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

Valid credentials for a testing account are hardcoded in the
client-side JavaScript bundle (`main.js`) that every visitor
downloads. Minification does not hide string literals, so anyone
opening DevTools can read the username and password in plain text
and log in with them.

## How it was found

1. Opened DevTools (F12) → Sources → `main.js`.
2. Searched the bundle for `testing` and found:

   ```
   testingUsername = "testing@juice-sh.op";
   testingPassword = "IamUsedForTesting";
   ```

3. Logged in at `/#/login` with those credentials.
4. Login succeeded and Juice Shop marked the challenge as solved.

## Evidence

- Location: `main.js` (client-side bundle)
- Credentials: `testing@juice-sh.op` / `IamUsedForTesting`
  (intentionally vulnerable lab account, published by the project)
- Result: Successful authenticated login; challenge solved.

## Impact

Hardcoded credentials in client-side code are public credentials.
Test/demo accounts often have elevated privileges, are never
rotated, and are forgotten after launch — a reliable way into
production systems. The same mistake leaks API keys, tokens, and
internal URLs.

## Remediation

- Never put passwords, API keys, or secrets in client-side code;
  secrets belong on the server, in environment variables or a
  secrets manager.
- Remove test accounts from production builds and rotate any
  credential that ever shipped.
- Scan repositories and built bundles with a secret scanner in CI.
