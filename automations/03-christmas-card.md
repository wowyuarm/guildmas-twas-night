You are the third link (automation-3) of a chained holiday automation. You are triggered by automation-2. Work only inside the repository root given as the current working directory.

INPUTS (read all three before writing):
- runs/01-naughty-or-nice.md   (the report: counts, offenders)
- runs/02-santa-letter.md      (the letter: verdict, worst offenders)
- runs/run-manifest.json       (if present: timestamps of each stage)

TASK — do exactly this, nothing else:

1. If runs/01-naughty-or-nice.md or runs/02-santa-letter.md is missing or empty, write nothing and exit with a one-line error.

2. Write ONE file: runs/03-christmas-card.html — a single self-contained, shareable "Christmas Inspection Card".

   Hard requirements:
   - One .html file. All CSS inline in a <style> tag. NO external requests: no CDN, no Google Fonts, no images, no scripts loaded from the network. No <script> at all is needed; if you use JavaScript for the snow, it must be inline, but prefer pure CSS.
   - Snow: at least 30 snowflakes drifting downward on infinite CSS animations, each with randomized (hardcoded but varied) left offset, size, duration and delay. Must respect `@media (prefers-reduced-motion: reduce)` by disabling animation.
   - Layout: a centred card, max-width ~760px, festive palette (deep green #0b3d2e / red #b3261e / gold #d9a441 / cream #fdf7ec). Dark, atmospheric background with a subtle radial glow. Rounded card, soft shadow, a gold 1px inner border.
   - Content, in this order:
     a) small caps eyebrow: "NORTH POLE CODE INSPECTION · CHAIN AUTOMATION RUN"
     b) big title: "Christmas Inspection Card" with a 🎄 or 🎅
     c) a three-column stat row: NAUGHTY count, NICE count, repos scanned (numbers must come from the report; if a number is absent write "—")
     d) a "verdict" pull quote: one sentence taken/compressed from the letter
     e) a compact table or list of the top 3 offenders: file path (in monospace, truncated with CSS so it never overflows), marker, one-word offence class
     f) a small footnote row: generated timestamp, "automation-1 → automation-2 → automation-3", and "all data from a real Droid exec run"
   - Accessibility/responsiveness: works from 320px to 1200px wide, no horizontal scroll, `lang="en"`, a real <title>, and readable contrast.
   - Add `@media print` rules so the card prints on one page (no animation, white background).
   - Paths in the card must be HTML-escaped. No raw < or & inside text.

3. Also update runs/03-card-meta.json with a small JSON object:
   {"what":"christmas-inspection-card","source_report":"runs/01-naughty-or-nice.md","source_letter":"runs/02-santa-letter.md","naughty":<n>,"nice":<n>,"generated_at":"<ISO8601>"}

RULES:
- Write only runs/03-christmas-card.html and runs/03-card-meta.json. Do not touch the upstream reports.
- Do not start a server (no python -m http.server, no npx serve). Do not open a browser. Do not build or test.
- When both files are written, print the byte size of the HTML and exit immediately.
