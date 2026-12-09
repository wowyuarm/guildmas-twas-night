You are the first link (automation-1) of a chained holiday automation. Work only inside the repository root given as the current working directory.

TASK — do exactly this, nothing else:

1. Scan these two directories for code-hygiene problems:
   - vendor/skills
   - vendor/pi-talk-to-sessions

   Look for:
   - TODO / FIXME / XXX / HACK comments (record file path, line number, and the comment text verbatim, trimmed to 200 chars)
   - staleness signals in markdown docs: "coming soon", "TBD", placeholder text, dates older than 2024 in a "last updated" style line
   - files that look abandoned: empty files, .bak/.orig/backup copies, duplicated names ending in -old, -copy, -v2

   Use grep/find and read the files you report so line numbers and quotes are real. Do not guess. Do not report anything you did not see in a file.

2. Classify every finding as either:
   - NAUGHTY: TODO/FIXME/HACK/XXX markers, placeholder text, abandoned or duplicate files
   - NICE: things that are actually in good shape (pick the 5 cleanest, best-documented files you inspected and say in one line why they are nice)

3. Write ONE file: runs/01-naughty-or-nice.md

   Required structure (keep the emoji, keep the headings):
   - Title: "# 🎄 The Naughty or Nice List — Codebase Edition"
   - A front-matter-ish block: scanned repos with commit-ish info if available (`git -C <repo> rev-parse --short HEAD` and the last commit date), date/time of the scan, and total counts (`NAUGHTY: n`, `NICE: n`)
   - "## 🎁 Verdict" — one short paragraph, festive tone, stating whether the codebase made the nice list and the single worst offender
   - "## 😈 Naughty" — a table with columns: Rank | File | Line | Marker | Offense | Prescribed Gift (one concrete fix, e.g. "convert to an issue and delete the marker")
   - "## 😇 Nice" — a table with columns: File | Why it made the list
   - "## 🔔 Santa's Notes" — 3 to 5 bullets with patterns you noticed (e.g. a whole skill repeatedly uses TODO as a documentation pattern, which may be intentional)
   - Footer line: "Next stop: automation-2 turns this list into a letter."

   Markdown only. Tables must be valid GFM. Sort the naughty table by severity (worst first). Cap the naughty table at 20 rows, and if there are more findings, say how many were omitted.

RULES:
- Do not modify, delete or format any file under vendor/. Read only.
- Do not create any other file. Do not start a server. Do not open a browser. Do not run a build or tests.
- Do not use emojis outside the headings above.
- When runs/01-naughty-or-nice.md is written, print a 10-line summary and exit immediately.
