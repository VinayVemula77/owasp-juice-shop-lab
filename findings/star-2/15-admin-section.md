# 15 — Admin Section (hidden administration route)

- **Challenge:** Admin Section
- **Category:** Broken Access Control
- **Difficulty:** 2 stars
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The administration section lives at a guessable hidden route,
`/#/administration`, which is not linked in the normal UI.
Combined with the SQL injection login bypass (finding 14), an
attacker who becomes admin can immediately reach full
administration functionality: user management, feedback, and
order data.

## How it was found

1. Logged in as administrator using the SQL injection bypass from
   finding 14.
2. Guessed the conventional administration route name and opened:

   ```
   http://127.0.0.1:3000/#/administration
   ```

3. The administration page loaded with admin data, and Juice Shop
   marked the challenge as solved.

## Evidence

- URL: `http://127.0.0.1:3000/#/administration`
- Precondition: authenticated as administrator (finding 14)
- Result: Administration section accessible; challenge solved.

## Impact

Hidden admin routes are found by enumeration (wordlists, JS bundle
inspection, guessing). If authentication or authorization around
them is weak — here, bypassable via SQL injection — the attacker
gains full control of the application and its data.

## Remediation

- Enforce server-side authorization checks on every admin route
  and API; hiding the link is not a control.
- Fix the underlying authentication bypass (parameterised queries,
  finding 14).
- Add MFA and audit logging for administrator accounts.
