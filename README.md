# 'Twas the Night — a chained holiday code inspection

Three automations that fire one after another: a scheduled scan turns a codebase
into a naughty-or-nice list, the list becomes a letter from Santa, and the letter
becomes a shareable card. Every link is executed by Factory's `droid` CLI
(`droid exec`), and the artifacts in `runs/` are from a real run, not a mockup.

![the generated card](card-screenshot.png)

## The chain

```
schedule trigger (launchd / cron, nightly 23:55)
        │
        ▼
┌───────────────────────────┐      ┌───────────────────────────┐      ┌───────────────────────────┐
│ automation-1  scan        │      │ automation-2  letter      │      │ automation-3  card        │
│ trigger: schedule         │      │ trigger: chain            │      │ trigger: chain            │
│ reads:  vendor/*          │─────▶│ reads:  01-naughty-or-    │─────▶│ reads:  01 + 02           │
│ writes: 01-naughty-or-    │ file │         nice.md           │ file │ writes: 03-christmas-     │
│         nice.md           │ gate │ writes: 02-santa-letter.md│ gate │         card.html         │
└───────────────────────────┘      └───────────────────────────┘      └───────────────────────────┘
```

Each stage is a separate `droid exec` process with its own prompt file. The
"chain" is real in two senses: the upstream artifact is the downstream input,
and `run.sh` refuses to fire link *n+1* unless link *n* left a non-empty file.
If a link fails or produces nothing, the chain stops there — no empty card gets
published to an empty list.

| Link | Trigger | Prompt | Input | Output |
| --- | --- | --- | --- | --- |
| automation-1 | schedule | `automations/01-scan-naughty-or-nice.md` | `vendor/skills`, `vendor/pi-talk-to-sessions` | `runs/01-naughty-or-nice.md` |
| automation-2 | chain (file gate) | `automations/02-santa-letter.md` | `runs/01-naughty-or-nice.md` | `runs/02-santa-letter.md` |
| automation-3 | chain (file gate) | `automations/03-christmas-card.md` | `runs/01`, `runs/02` | `runs/03-christmas-card.html` + `runs/03-card-meta.json` |

## What each link does

**automation-1 — scan (schedule).** Read-only scan of two public repos: `TODO` /
`FIXME` / `XXX` / `HACK` markers, stale doc signals ("coming soon", placeholder
text, old dates), and abandoned files. Findings are graded NAUGHTY or NICE and
written as a severity-ranked GFM report with a festively sarcastic "prescribed
gift" per offender. It is forbidden from touching `vendor/`.

**automation-2 — letter (chain).** Reads the report and rewrites it as an email
from Santa: mail header, two lines of verse in the metre of *A Visit from St.
Nicholas*, then prose naming the three worst offenders with one gift each. No
new findings may be invented; every path and count must come from the report.

**automation-3 — card (chain).** Renders a single self-contained HTML card:
pure-CSS snowfall (36 flakes), stat row, verdict pull quote, top-3 offender
table, run footer. No CDN, no fonts, no images, no JavaScript, no network
requests — it opens correctly from `file://` and prints on one page.

## Run it

```bash
git clone <this repo> guildmas-twas-night && cd guildmas-twas-night
./run.sh
```

That is the whole thing. `run.sh` clones the two sample repos into `vendor/` if
they are missing, then runs the three links in order.

Requirements: `droid` on `PATH` and authenticated, `git`, `bash`.

Environment knobs:

- `MODEL=<id> ./run.sh` — pin a model (default: droid's default)
- `AUTO=medium ./run.sh` — lower droid's autonomy from `high`
- `DROID=/path/to/droid ./run.sh` — non-standard binary

Each link is invoked exactly like this:

```bash
droid exec --auto high --cwd "$PWD" -f automations/01-scan-naughty-or-nice.md
```

`--auto high` is what lets the agent write files without prompting; `-f` keeps
the prompt in a reviewable file instead of a shell string. stdout/stderr go to
`logs/<id>-<name>-<stamp>.log` via `tee`, and the stage is only considered
successful when its artifact exists and is non-empty.

Want just one link?

```bash
droid exec --auto high --cwd "$PWD" -f automations/02-santa-letter.md
```

## Scheduling

`schedule.example` holds a launchd plist (nightly 23:55), the equivalent cron
line, and an event-trigger variant (post-merge hook). Nothing is installed —
copy the plist into `~/Library/LaunchAgents/` if you actually want it nightly.

macOS note: launchd jobs get a minimal `PATH`. Set `PATH` inside the plist so
`droid` in `~/.local/bin` is found.

## Evidence from the recorded run

`runs/run-manifest.json` is written by `run.sh`: start/end timestamps, wall
clock, artifact list and log paths.

```
started   2026-12-09T02:30:25Z
finished  2026-12-09T02:48:39Z
duration  1094s (link 1 ~9 min, link 2 ~2.5 min, link 3 ~6 min)
naughty   17     nice 5     files inspected 110
```

Artifacts (real, committed):

- `runs/01-naughty-or-nice.md` — 17 naughty rows, 5 nice rows, verdict: the codebase makes the Nice List; worst offender `vendor/skills/AGENTS.md:36` lists a nonexistent skill directory.
- `runs/02-santa-letter.md` — the same findings as a letter, aligned to the report.
- `runs/03-christmas-card.html` — 18 KB, zero external URLs, verified at 1401 px and 375 px with no horizontal scroll.
- `card-screenshot.png` (desktop) and `card-mobile.png` (375 px) — rendered in ego-browser/Chromium.

Per-link droid output is in `logs/`. Those files hold droid's closing summary;
the full tool-by-tool transcripts stay in `~/.factory/sessions/<cwd-slug>/`.

## Layout

```
run.sh                      orchestration + chain gates + manifest
schedule.example            launchd / cron / post-merge samples (not installed)
automations/*.md            one prompt per link, the actual automation content
runs/                       generated artifacts (the deliverable)
logs/                       droid exec output per link
vendor/                     cloned sample repos, git-ignored, re-cloned by run.sh
```

## Known limits

- Run time is 10–20 minutes because the three `droid exec` calls are sequential
  and model latency dominates. A nightly schedule has plenty of room; a
  commit hook would not.
- `runs/` is overwritten on each run. Copy it aside if you want history.
- The scan is keyword- and link-based, so it flags intentional `> TODO:`
  documentation conventions as naughty. The report says so rather than pretending
  they are all bugs.
- Prompt-level guarantees ("no network", "no server") rest on the prompt and the
  `--auto high` sandbox, not on a runtime policy file.
