# 18. Ambition in four measures: Rieseberg's driver's manual (2026-10-15)

[← Back to index](./index-en.md) · [中文版](./18-ambition-in-four-measures-rieseberg-s-driver-s-manual-2026.md)

---

From Felix Rieseberg (Anthropic, works on Claude), "How to be more ambitious: A tutorial for humans with models."
Source: https://felixrieseberg.com/how-to-be-more-ambitious-a-tutorial-for-humans-with-models/
Video version: Gary Chen, "To Use AI Effectively, You Need to Be More Ambitious" (in Chinese, the same four questions): https://youtu.be/MzklWMQ87Yw

He sorts ambition with AI into four measures: Speed (doing the same work faster — skipped), Altitude (abstraction level: from "fix this crash" up to "keep the app crash-free" — ask "what's the goal beyond the goal"), Depth (field-expert depth: use the tools and methods of the top practitioners, until even the experts learn something), Range (cross-field: assemble a crew — analyst + journalist + editor + a red team of short sellers and forensic accountants — and have the model *do* what they do, not *play* them).

How it connects to these notes:

- The piece is essentially a "driver's manual" — Altitude maps to point 3's "intent and direction," Depth to "keep your craft sharp," Range to think tank review. My notes are the Chinese practitioner's edition; his is the English methodology edition.
- The Depth chapter says it outright: "Use an outside judge — don't let the model judge itself." Points 4 and 5's "use another AI to review" is industry-consensus methodology by now.
- "Insist on the same instruments used by the best": asked to "act like an expert," models often change vocabulary without changing methods — talks like a data scientist, hands you a markdown table. Echoes point 5: pretty form isn't real method. The person reading the board (point 15) has to check what pieces are being played with.
- The closing psychology bit, self-efficacy: people who believe they can do it really do more; "watching someone do it first" (the four-minute mile was matched 46 days later), "not knowing it's impossible" (Dantzig turned unsolved problems into homework). The counterpoint to point 14: the learning process really does get skipped — but AI also smashed the threshold for "daring to think big."

Two doubts: the author works on Claude, so "models keep reaching higher abstraction levels" is partly selling his own product; the examples all assume data access and engineering infrastructure, a high bar for ordinary people. And Speed gets skipped — yet in reality 90% of people only ever use Speed. Ambition itself is pyramid-distributed.

## A practical checklist (three tools from the article, added 2026-11-28){#practical-checklist}

- The "what next?" ladder (Altitude): don't stop at execution — climb one level at a time. Fill in the template → explain what changed this quarter, why, and what to do about it → pick the three most urgent decisions, with arguments for and against → redesign the process itself (say, daily automated monitoring that only pings a human on anomalies), so the quarterly review deck becomes unnecessary. Ask "what's the goal beyond the goal?"
- The "four expert questions" (Depth): for a deeper version of a task, not a bigger one, have the model answer these four before rewriting the prompt — (1) what would a top professional in this field do here that I'm not asking for? (2) what is the rawest material they would start from, instead of what has already been digested for me? (3) what specific methods and tools would they use? (4) what, other than you or me, would show the result is right? Then rewrite the prompt to ask for exactly that.
- Nouns into verbs, plus unreasonable goals (Range / Depth): swap the nouns in a task for verbs — a quarterly review isn't "a deck," it's "getting busy people to believe a story about cause and effect, and to decide under uncertainty, in 30 minutes." And set the goal absurdly high: a page loading in 5 seconds instead of 10 isn't ambition; 200 milliseconds is — it forces the model to find a disruptive answer.

The video's closing reframes the relationship as "AI as a partner, not a typist" — that's Gary Chen's framing, not Rieseberg's.
