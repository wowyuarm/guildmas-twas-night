#!/usr/bin/env bash
# Chained holiday automation: scan -> letter -> card, each link executed by `droid exec`.
#
#   automation-1 (schedule trigger)  runs/01-naughty-or-nice.md
#   automation-2 (chain trigger)     runs/02-santa-letter.md
#   automation-3 (chain trigger)     runs/03-christmas-card.html
#
# A link only fires when the previous link's artifact exists and is non-empty,
# which is what makes this a chain rather than three independent jobs.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

DROID="${DROID:-droid}"
AUTO="${AUTO:-high}"
MODEL="${MODEL:-}"
STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
LOGDIR="$ROOT/logs"; mkdir -p "$LOGDIR" "$ROOT/runs"

say() { printf '\n\033[1;32m🎄 %s\033[0m\n' "$*"; }
die() { printf '\n\033[1;31m✖ %s\033[0m\n' "$*" >&2; exit 1; }

# --- inputs ---------------------------------------------------------------
if [ ! -d vendor/skills ] || [ ! -d vendor/pi-talk-to-sessions ]; then
  say "vendor/ missing, cloning sample repos"
  mkdir -p vendor
  [ -d vendor/skills ] || git clone --depth 1 -q https://github.com/wowyuarm/skills vendor/skills
  [ -d vendor/pi-talk-to-sessions ] || git clone --depth 1 -q https://github.com/wowyuarm/pi-talk-to-sessions vendor/pi-talk-to-sessions
fi

# --- one link of the chain ------------------------------------------------
run_link() {
  local n="$1" name="$2" prompt="$3" artifact="$4"
  local log="$LOGDIR/${n}-${name}-${STAMP}.log"

  say "link ${n}: ${name}"
  local args=(exec --auto "$AUTO" --cwd "$ROOT" -f "$prompt")
  if [ -n "$MODEL" ]; then args+=(-m "$MODEL"); fi

  # stream to console and keep the raw transcript as evidence
  if "$DROID" "${args[@]}" 2>&1 | tee "$log"; then :; else
    die "link ${n} exited non-zero, see ${log}"
  fi

  [ -s "$ROOT/$artifact" ] || die "link ${n} produced no artifact at ${artifact}, chain stops here"
  say "link ${n} ok -> ${artifact} ($(wc -c <"$ROOT/$artifact" | tr -d ' ') bytes)"
  ARTIFACTS+=("$artifact")
  LOGS+=("${log#${ROOT}/}")
}

ARTIFACTS=(); LOGS=()
START=$(date +%s)

# link 1 is the entry point; it is the one the schedule drives.
run_link 01 scan-naughty-or-nice automations/01-scan-naughty-or-nice.md runs/01-naughty-or-nice.md

# links 2 and 3 are chain triggers: no upstream artifact, no run.
run_link 02 santa-letter automations/02-santa-letter.md runs/02-santa-letter.md
run_link 03 christmas-card automations/03-christmas-card.md runs/03-christmas-card.html

# --- manifest -------------------------------------------------------------
END=$(date +%s)
{
  printf '{\n'
  printf '  "chain": "scan -> letter -> card",\n'
  printf '  "started_at": "%s",\n' "$(date -u -r "$START" +%Y-%m-%dT%H:%M:%SZ)"
  printf '  "finished_at": "%s",\n' "$(date -u -r "$END" +%Y-%m-%dT%H:%M:%SZ)"
  printf '  "duration_seconds": %s,\n' "$((END-START))"
  printf '  "droid_auto": "%s",\n' "$AUTO"
  printf '  "artifacts": [%s],\n' "$(printf '"%s",' "${ARTIFACTS[@]}" | sed 's/,$//')"
  printf '  "logs": [%s]\n' "$(printf '"%s",' "${LOGS[@]}" | sed 's/,$//')"
  printf '}\n'
} > runs/run-manifest.json

say "chain complete in $((END-START))s"
for a in "${ARTIFACTS[@]}"; do printf '   %s\n' "$a"; done
