You are the second link (automation-2) of a chained holiday automation. You are triggered by automation-1, which has already produced its report. Work only inside the repository root given as the current working directory.

INPUT: runs/01-naughty-or-nice.md  (read it completely before writing anything)

TASK — do exactly this, nothing else:

1. Read runs/01-naughty-or-nice.md. If it does not exist or is empty, write nothing and exit with a one-line error.

2. Write ONE file: runs/02-santa-letter.md — the same findings rewritten as a letter from Santa to the engineering team, in the style of "A Visit from St. Nicholas".

   Required structure:
   - Header block (mail/Slack style), exactly this shape:
     ```
     From: Santa Claus <santa@northpole.example>
     To: the maintainers of wowyuarm/skills and wowyuarm/pi-talk-to-sessions
     Subject: 'Twas the night before deploy — your naughty-or-nice report
     Date: <current date, RFC 2822 style>
     ```
   - A horizontal rule, then the letter body.
   - The body must OPEN with an actual rhymed couplet in trochaic tetrameter, close to the original ("'Twas the night before deploy, when all through the repo / not a pipeline was stirring..."), and then continue in plain prose. Exactly 2 lines of verse total — do not turn the whole letter into a poem.
   - Prose body, 150-250 words, that:
     - states the verdict and the counts from automation-1
     - names the three worst offenders with their file paths in backticks
     - gives one concrete recommendation per top offender, phrased as a gift ("for the first, I leave you an issue template...")
     - closes with a sign-off: "Merry merging, and to all a green build." then "— 🎅 Santa (sent by Droid, automation-2)"
   - Then a short section "## 📎 Enclosure" listing the source report path and its generation time.
   - Do not invent findings. Every file path and count must come from the input report. If the input lists fewer than 3 offenders, use what is there and say so.

RULES:
- Write only runs/02-santa-letter.md. Never edit runs/01-naughty-or-nice.md.
- Do not start a server, do not open a browser, do not build or test.
- When the file is written, print the first 15 lines and exit immediately.
