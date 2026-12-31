# 16 — Password Strength (weak administrator password)

- **Challenge:** Password Strength
- **Category:** Broken Authentication
- **Difficulty:** 2 stars
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The administrator account uses a weak, easily guessable password
(`admin123`) that was never changed. No SQL injection or tooling
is needed — a handful of common-password guesses is enough to log
in as admin.

## How it was found

1. Logged out and opened the login page.
2. Entered the administrator email `admin@juice-sh.op`.
3. Tried common weak passwords (`admin`, `password`, `admin123`,
   `123456`).
4. `admin123` worked: authenticated as administrator with the
   original credentials, solving the challenge.

## Evidence

- Credentials: `admin@juice-sh.op` / `admin123` (intentionally
  vulnerable lab account)
- Result: Successful admin login without injection or password
  change; challenge solved.

## Impact

Weak/default passwords on privileged accounts are one of the most
common real-world breaches. Attackers automate guessing with
password lists (credential stuffing / brute force), and a single
weak admin password gives full application control.

## Remediation

- Enforce a strong password policy and reject common passwords
  (check against breached-password lists).
- Force password change for default/seeded accounts on first login.
- Add rate limiting / account lockout and MFA for administrators.
