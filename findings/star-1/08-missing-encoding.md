# 08 — Missing Encoding (URL encoding)

- **Challenge:** Missing Encoding
- **Category:** Improper Input Validation
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The Photo Wall references an uploaded image whose file name contains
`#` characters:

```
assets/public/images/uploads/ᓚᘏᗢ-#zatschi-#whoneedsfourlegs-1572600969477.jpg
```

The application does not URL-encode the file name. In a URL, `#`
starts the fragment identifier, so the browser never sends the part
after `#` to the server and the image fails to load.

## How it was found

1. Opened the Photo Wall (`/#/photo-wall`) and found one broken
   image: Bjoern's cat in "melee combat-mode".
2. Inspected the image `src` and saw the `#` characters in the file
   name.
3. URL-encoded each `#` as `%23` and requested the corrected URL:

   ```
   http://127.0.0.1:3000/assets/public/images/uploads/ᓚᘏᗢ-%23zatschi-%23whoneedsfourlegs-1572600969477.jpg
   ```

4. The photo loaded and Juice Shop marked the challenge as solved.

## Evidence

- Broken URL: `.../uploads/ᓚᘏᗢ-#zatschi-#whoneedsfourlegs-1572600969477.jpg`
- Working URL: `.../uploads/ᓚᘏᗢ-%23zatschi-%23whoneedsfourlegs-1572600969477.jpg`
- Result: Cat photo retrieved; challenge shows as solved.

## Impact

Missing output encoding breaks functionality and can become a
security issue: special characters in URLs (`#`, `?`, `&`, spaces,
`../`) change how browsers and servers interpret the request, which
attackers abuse for parameter tampering, open redirects, and path
traversal.

## Remediation

- URL-encode file names and all user-controlled values placed in
  URLs (percent-encoding).
- Sanitise uploaded file names on the server: strip or replace
  special characters before storing.
- Use framework URL-building helpers instead of string
  concatenation.
