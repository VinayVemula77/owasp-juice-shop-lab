# 05 — Confidential Document (exposed file directory)

- **Challenge:** Confidential Document
- **Category:** Sensitive Data Exposure
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The application serves files from an `/ftp` directory over HTTP
without authentication. A public legal document
(`/ftp/legal.md`, linked from the About Us page) reveals the
directory, and a confidential internal document
(`/ftp/acquisitions.md`) sits in the same directory, readable by
anyone who guesses or lists the path.

## How it was found

1. On the About Us page, followed the "boring terms of use" link to
   `http://127.0.0.1:3000/ftp/legal.md`.
2. Noted that documents are served from the `/ftp` directory.
3. Browsed/guessed other files in the same directory and opened
   `http://127.0.0.1:3000/ftp/acquisitions.md`.
4. The confidential document loaded without any login, and Juice
   Shop marked the challenge as solved.

## Evidence

- Public file: `http://127.0.0.1:3000/ftp/legal.md`
- Confidential file: `http://127.0.0.1:3000/ftp/acquisitions.md`
- Result: Internal acquisitions document readable by an
  unauthenticated user.

## Impact

Internal documents placed in a web-accessible directory leak
business-sensitive information (here, planned acquisitions) to
anyone on the internet. Directory listing and predictable file
names make discovery trivial.

## Remediation

- Never store internal/confidential files in web-accessible
  directories; keep public and private files physically separate.
- Require authentication and authorization before serving any
  non-public document.
- Disable directory listing and use unguessable names only as a
  last resort — access control is the real fix.
