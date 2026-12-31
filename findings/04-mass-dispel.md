# 04 — Mass Dispel (bulk notification dismissal)

- **Challenge:** Mass Dispel
- **Category:** Miscellaneous
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## What this challenge teaches

This is a tutorial-level challenge about a hidden UI feature, not a
vulnerability. It teaches that applications often contain
undocumented behaviour discoverable through documentation or by
inspecting client-side code — a useful recon mindset.

## How it was solved

1. Solved other challenges so that "Challenge solved" notifications
   were visible on screen.
2. Held the **Shift** key and clicked the **X** button on one
   notification.
3. All open notifications closed at once and Juice Shop marked
   Mass Dispel as solved.

## Evidence

- Action: Shift-click on a notification close (X) button.
- Result: All notifications dismissed in one go; challenge shows as
  solved on the Score Board.

## Notes

If no notifications are visible, restarting the Juice Shop instance
re-displays notifications for previously solved challenges, giving
another chance to perform the Shift-click.
