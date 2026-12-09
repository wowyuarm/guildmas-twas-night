# 🎄 The Naughty or Nice List — Codebase Edition

- **Scanned Repositories:**
  - `vendor/skills` — commit `c1b7401` (last commit: `2026-10-25 22:37:13 +0800`)
  - `vendor/pi-talk-to-sessions` — commit `b8292b6` (last commit: `2026-10-07 11:01:52 +0800`)
- **Scan Timestamp:** `2026-12-09T02:31:07Z`
- **Files Inspected:** `110` (`103` in `vendor/skills`, `7` in `vendor/pi-talk-to-sessions`)
- **Total Counts:** `NAUGHTY: 17`, `NICE: 5`

## 🎁 Verdict

Ho ho ho! After checking every stocking and chimney across all 110 files, this codebase officially makes the **Nice List**: there are zero abandoned backup files, zero empty files, zero pre-2024 stale dates, and zero festering `FIXME` or `HACK` shortcuts in production code. Most markers that tripped the sleigh bells are deliberate documentation conventions or reusable config templates, though a few genuine lumps of coal turned up, led by the single worst offender: `vendor/skills/AGENTS.md` (line 36), which still inventories a phantom `skills/engineering/domain-modeling/` directory right above its own rule demanding that exact list stay synchronized with disk.

## 😈 Naughty

| Rank | File | Line | Marker | Offense | Prescribed Gift |
| --- | --- | --- | --- | --- | --- |
| 1 | `vendor/skills/AGENTS.md` | 36 | `stale-ref` | Lists nonexistent directory `` - `skills/engineering/domain-modeling/` `` right above a mandate to keep the list synced with actual skills | Delete the dead `domain-modeling/` bullet and extend `check_index.py` to validate `AGENTS.md` |
| 2 | `vendor/pi-talk-to-sessions/README.md` | 67 | `placeholder` | Hardcodes author machine path `pi install /home/yu/projects/pi-talk-to-sessions` instead of a generic path placeholder | Replace `/home/yu/projects/pi-talk-to-sessions` with `/path/to/pi-talk-to-sessions` |
| 3 | `vendor/skills/skills/engineering/tdd/SKILL.md` | 38 | `stale-ref` | Cites missing skill in `` - **Refactoring is not part of the loop.** It belongs to the review stage (see the `code-review` skill), not the red → green implementation cycle. `` | Replace `code-review` with an existing skill name or plain prose describing the review stage |
| 4 | `vendor/skills/skills/productivity/proxy-vps-ops/SKILL.md` | 15 | `broken-link` | Links to gitignored runtime file in `` Always start by checking for [`references/current-state.local.md`](references/current-state.local.md). `` | Format `references/current-state.local.md` as inline code rather than a clickable Markdown link |
| 5 | `vendor/skills/skills/productivity/machine-identity-reset/scripts/scan_carriers.py` | 9 | `XXX` | Uses `XXX` as CLI arg placeholder: `python3 scan_carriers.py --old-id XXX # 顺便统计某个旧 ID 的残留` | Replace `XXX` with `<old-id>` in the usage docstring so marker scans stay clean |
| 6 | `vendor/skills/skills/productivity/proxy-vps-ops/assets/xray-config.template.json` | 13 | `placeholder` | Ships unfilled token `"id": "__UUID__",` (plus `__DEST__`, `__SERVER_NAME__`, `__PRIVATE_KEY__`, `__SHORT_ID__` on lines 24-31) | Add a render flag to `generate_reality_materials.sh` that substitutes all `__*__` tokens directly |
| 7 | `vendor/skills/skills/productivity/proxy-vps-ops/assets/mihomo-proxy.template.yaml` | 2 | `placeholder` | Ships unfilled token `- name: "__NODE_NAME__"` (plus six `__*__` proxy tokens across lines 4-21) | Render ready-to-use client YAML from `generate_reality_materials.sh` and guard against raw `__` tokens |
| 8 | `vendor/skills/skills/productivity/proxy-vps-ops/references/current-state.template.md` | 9 | `placeholder` | Template ledger contains 24 blank bullet fields starting with `- **Objective:**` across lines 9-74 | Keep `.template.md` naming and add `*.template.*` to repository staleness-scanner exclusions |
| 9 | `vendor/skills/skills/engineering/ax-init/assets/docs-README.md` | 1 | `placeholder` | Template doc opens with `# <repo> Documentation` and three `(example)` routing rows on lines 11-13 | Rename to `docs-README.template.md` so filename conventions match `proxy-vps-ops` templates |
| 10 | `vendor/skills/skills/engineering/ax-init/assets/docs-AGENTS.md` | 11 | `placeholder` | Template routing table ships stub row `` \| (example) Architecture, package boundaries, or data ownership \| `architecture.md` \| `` (lines 11-13) | Rename to `docs-AGENTS.template.md` and update `ax-init/SKILL.md` copy instructions |
| 11 | `vendor/skills/skills/engineering/ax-init/assets/scratch-README.md` | 20 | `placeholder` | Work-item index template carries stub bullets `- (none yet)` on lines 20 and 26 plus `YYYY-MM/<work>` on line 12 | Rename to `scratch-README.template.md` to mark intentional boilerplate |
| 12 | `vendor/skills/skills/engineering/ax-init/assets/docs-AGENTS.md` | 22 | `TODO` | Prescribes literal `TODO` markers in docs: `` - Write uncertain facts as `> TODO:` instead of guessing. `` | Document `assets/` exclusion in hygiene checks or switch the convention to `[UNVERIFIED]` |
| 13 | `vendor/skills/skills/engineering/ax-init/SKILL.md` | 24 | `TODO` | Instructs emitting `TODO` markers: `` - If the repo does not expose a fact, write `> TODO:` — never invent commands, architecture, or policies. `` | Add an allowlist note for `ax-init` or replace `> TODO:` with a dedicated `[NEEDS-VERIFICATION]` callout |
| 14 | `vendor/skills/skills/engineering/ax-init/SKILL.md` | 25 | `TODO` | Greenfield rule embeds marker: `` Take facts from the session's plan and the user — stack choice, commands, boundaries — and write them as chosen conventions, `> TODO:` whatever is not yet decided. `` | Consolidate the `> TODO:` convention rule into one sentence so `SKILL.md` does not repeat the marker four times |
| 15 | `vendor/skills/skills/engineering/ax-init/SKILL.md` | 59 | `TODO` | Docs rule repeats marker: `` maintenance discipline — one fact one home, a change that invalidates a documented fact updates the owning document in the same change, uncertain facts as `> TODO:`, no empty shells `` | Reference `assets/docs-AGENTS.md` without repeating literal `> TODO:` in the summary bullet |
| 16 | `vendor/skills/skills/engineering/ax-init/SKILL.md` | 71 | `TODO` | Checklist repeats `> TODO:` marker: `` - Every command in the generated files comes from the repo or is marked `> TODO:`. `` | Pair the `> TODO:` convention with a check script that flags unresolved `> TODO:` blocks in initialized repos |
| 17 | `vendor/skills/skills/engineering/ax-review/SKILL.md` | 40 | `TODO` / `coming soon` | Cold-start rubric quotes staleness tokens verbatim: `` \| stale \| `> TODO:` markers, old dates, "coming soon" pages \| `` | Exempt `ax-review/SKILL.md` in keyword-based doc-hygiene linters since it defines the rubric itself |

## 😇 Nice

| File | Why it made the list |
| --- | --- |
| `vendor/pi-talk-to-sessions/extensions/talk-to-sessions.ts` | Clean 752-line TypeScript extension with thorough mental-model comments, atomic sidecar writes, model-fallback retry, and zero hygiene markers. |
| `vendor/skills/scripts/validate_skills.py` | Crisp 40-line validation runner using only the Python standard library, clear usage docs, and clean exit-code aggregation. |
| `vendor/skills/scripts/checks/check_index.py` | Self-contained bidirectional index checker verifying that root and group READMEs match every skill directory and invocation mode. |
| `vendor/skills/skills/engineering/codebase-design/SKILL.md` | Well-structured engineering guide with a precise deep-module glossary, clear ASCII diagrams, and concrete testability examples. |
| `vendor/skills/skills/engineering/deepwiki/scripts/deepwiki` | Dependency-free Python CLI with proxy-fallback resilience, SSE and JSON JSON-RPC parsing, and clear error reporting. |

## 🔔 Santa's Notes

- **Intentional `> TODO:` convention in `ax-init` and `ax-review`**: Six of the seven `TODO`/`XXX` grep matches come from `ax-init` and `ax-review` instructing agents to write `> TODO:` for unverified repository facts instead of hallucinating commands, rather than unfinished code in `vendor/skills` itself.
- **Template placeholders are isolated to `assets/` and `*.template.*` files**: Placeholders like `__UUID__`, `__NODE_NAME__`, `(example)`, and `- (none yet)` live inside reusable scaffolding files that `ax-review` helper scripts explicitly treat as templates, though `ax-init/assets/*.md` lacks the `.template.md` filename suffix used by `proxy-vps-ops`.
- **Zero abandoned, duplicate, or pre-2024 stale files**: Across all 110 files in `vendor/skills` and `vendor/pi-talk-to-sessions`, there are no empty files, no `.bak`/`.orig` backups, no `-old`/`-copy`/`-v2` duplicates, and no pre-2024 "last updated" dates.
- **Mechanical validation stops just short of `AGENTS.md` and prose cross-references**: `validate_skills.py` keeps `README.md` indexes spotless, which explains why the only genuine staleness bugs hid in unvalidated spots (`domain-modeling/` in `vendor/skills/AGENTS.md`, `code-review` in `tdd/SKILL.md`, and `/home/yu/...` in `vendor/pi-talk-to-sessions/README.md`).

Next stop: automation-2 turns this list into a letter.
