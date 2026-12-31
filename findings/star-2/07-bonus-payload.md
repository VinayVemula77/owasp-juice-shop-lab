# 07 — Bonus Payload (XSS with external content)

- **Challenge:** Bonus Payload
- **Category:** Cross-Site Scripting (XSS)
- **Difficulty:** 2 stars
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

Same root cause as the DOM XSS finding (06): the search field
reflects unsanitised input into the DOM. This challenge proves the
impact is bigger than an alert box — injected HTML can load and
play external third-party content inside the victim's page.

## How it was found

1. Confirmed the search field executes injected HTML (finding 06).
2. Injected the SoundCloud embed payload into the search field:

   ```
   <iframe width="100%" height="166" scrolling="no" frameborder="no"
     allow="autoplay"
     src="https://w.soundcloud.com/player/?url=https%3A//api.soundcloud.com/tracks/771984076&color=%23ff5500&auto_play=true&hide_related=false&show_comments=true&show_user=true&show_reposts=false&show_teaser=true">
   </iframe>
   ```

3. The embedded player loaded in the page and audio started
   playing, and Juice Shop marked the challenge as solved.

## Evidence

- Input: SoundCloud iframe embed payload in the search field
- Result: External content rendered and played inside the Juice
  Shop page; challenge shows as solved on the Score Board.

## Impact

If an attacker can embed arbitrary external content, they can do
far worse than play music: fake login forms inside a trusted page,
drive-by downloads, crypto-mining scripts, or convincing phishing
content — all under the vulnerable site's origin and reputation.

## Remediation

- Sanitise/encode user input before DOM insertion (root cause fix,
  same as finding 06).
- Content Security Policy: restrict `frame-src`/`child-src` so the
  page cannot embed arbitrary external frames.
- Never bypass framework sanitisation for user-controlled content.
