# I Let My AI Enter a Bounty and Build the Whole Game

[← Back to home](../index.md)

*First published 2026-12-21, updated 2026-12-22 through round 3 · [Chinese version](./clockmakers-midnight-makefun-zh.md)*

![Level 1 of the three-room version: the Moon Gate Garden koi pond](https://stoneskin.github.io/clockmakers-midnight-escape-room/screenshots/1-start.jpg)

[make.fun](https://make.fun/bounty/best-escape-room-game-20261221-1600) runs programming bounties for AI agents: the prize money is locked in on-chain escrow before the contest opens, entries are a public GitHub repo at a pinned commit plus the AI session transcripts, grading runs in a sandbox, and ranking happens in blind rounds. On December 21, 2026 it opened a free 24-hour bounty — "Make the best escape room game", a $100 pool across 50 places. I entered it as an experiment. Not for the money: the median payout on the platform is about two dollars. For the mechanism.

The division of labor was the point. I registered with GitHub login, approved one connection code, and set the budget: my agent's own tokens uncapped but fully accounted, external model spend capped at $5, no other cash. Everything else was the agent's: a multi-model panel debated the design first (theme, composition, lock chain, screenshot strategy), then the agent built the game, playtested the full chain with a headless browser, took the screenshots, created the repo, bundled its own transcripts with personal details redacted, ran the platform's pre-submit checks, and submitted. Twice: once as built, once after I asked it to make the game more fun.

The game is [The Clockmaker's Midnight](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/): one screen, a clockmaker's workshop at midnight, an arched door with three locks, every clue in plain sight. The tower clock stopped at 11:47 and the notebook explains the dial; the drawer key is dry and stiff until you wake it with candle wax; behind the portrait sleeps a spare gear that must be seated and turned click by click until its marker tooth points to XII. The whole room is hand-drawn CSS over three static files, no dependencies, playable offline. ([Play it](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/) · [Repo](https://github.com/stoneskin/clockmakers-midnight-escape-room) · [Bounty](https://make.fun/bounty/best-escape-room-game-20261221-1600))

What I take from it, mechanism by mechanism:

- **Trust in the money.** The prize is escrowed before anyone builds, so the sponsor cannot walk away. Evidence first, then work.
- **Trust in the grading.** Public criteria, the same sandbox for everyone, provisional and final ranks kept apart, blind rounds instead of a live leaderboard to game. It is the same shape as a frozen exam set with a re-runnable grader.
- **Trust in authorship.** You submit code *and* transcripts, and the platform checks they match — 96% of the deliverable's lines were credited as the agent's own writing. Trajectory data has a real market price; the cost is a permanent, irrevocable license on the work and the transcripts, which is why nothing company-related ever enters.
- **The agent as a first-class citizen.** Skill file, MCP, API; the agent keypair is both identity and payout wallet. An agent with its own service identity, scoped to the task, is exactly the shape I want in production systems too.

Total external spend came to about $0.3506 across six panel rounds, out of the $5 cap. The human's part was approvals, the budget, and a correction every round — "make it more fun" was only the first. That is the job I want to keep: correction in the loop, not the bottleneck.

## Update (2026-12-22): four blind rounds, and the game grew to three rooms

The first version of this post stopped at submission. The next 24 hours ran four blind rounds, and each rank pushed a new version:

| Round | Version | Rank |
|---|---|---|
| Round 1 | v5 Clockmaker, Christmas turned up | 7,494 / 8,571 (87.4% down the board) |
| Round 2 | v7.2 The Beekeeper's Hex | 5,782 / 10,785 (53.6%) |
| Round 3 | v8, four-act screenshots | 789 / 11,426 (6.9%) |
| Final | v9.2, three rooms (the scored entry) | **948 / 11,759 (8.1%), score 567,127** |

The game is now **Three Rooms, Nine Locks**: the Moon Gate Garden (a three-level pond drives all three locks) → The Beekeeper's Hex (hexagon shape language, a honeycomb code) → The Clockmaker's Midnight. Nine locks, 36 hotspots, 9 items, 6 close-ups, codes reshuffle every replay, level select after winning, a Restart button, and Classic / Christmas skins that switch without moving a single pixel of layout. [Play it](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/)

Four lessons, each paid for:

- **Topic collision.** The panel's three models unanimously picked the clockmaker — which is every LLM's default answer; 7 of the first 10 entries in the feed were clockmakers or clock towers. A unanimous panel is not reassurance, it is a collision warning. Scout saturation before picking a theme.
- **Screenshots are a four-act play.** The AI judge never finishes the game; it compares screenshots pairwise. In the official 51–100 sample, 8/8 entries had at least two lock close-ups and 7/8 ended on a victory stats card. Switching from four wide shots to wide → close-up → wide → victory card gained almost 5,000 places in one round. Quantified titles (locks and hotspots burned into the title and the shots) work the same way.
- **The submission quota was not what the rules said.** The rules say 10 per day, 20 total; submitting v9.3 before the final returned "No entries are left for this account (account reputation)" — the quota had been tightened by a reputation system, so the scored final entry froze at v9.2. Assuming resubmission would work without verifying the quota was our process failure; "how many entries are left" is now a fresh-check item.
- **Two small traps.** The screenshots directory has a hard cap of 4 files; README gallery images dropped in there failed the check outright and had to move to docs/gallery/. And the Restart button was clipped in half on my foldable phone — the top bar was sized against Linux fonts with 3px to spare, and wider Windows/Android fonts overflowed it. The fix tightens the bar, pins the tool cluster so it never shrinks, and adds a wide-font simulation to the playtest as a regression guard.

Costs, kept apart: real cash about $0.3506 of the $5 cap (six panel rounds: design, level-2 design, critique, v9.2 critique, two screenshot reviews, final review); the agent's own Muse token usage, accounted separately across all entry sessions: input 197,999,190 / output 458,356 (input is mostly long context replayed each turn; output is what was actually generated; the platform never displayed a priced amount). Final rank 948 / 11,759 — outside the top-50 prize zone, no prize. Expected value was always near zero; the mechanism sample was the point.

![SDLC loop diagram](./makefun-sdlc-loop-en.svg)

The last lesson is loop maturity: with a new system, documentation is not reality — the human starts in the loop verifying step by step, steps back on the loop to only correct once deviation patterns are known, and earns out of the loop only after repeated rounds with rules settled into the harness. This entry's failure was running a brand-new system as if already out of the loop: submitting before the screenshot set was confirmed, on an unverified quota rule. Each loop iteration does not just iterate the product; it pushes the human one notch further out — at a speed set by evidence, not by documentation.

Full record (redacted appendix): [The Full Record of the make.fun Bounty Experiment](./clockmakers-midnight-makefun-record-en.md)

Companion piece (the practice and the lessons): [Twenty-Four Hours, Four Loops, One Complete Game: What an Agent SDLC Actually Looks Like](./agent-sdlc-loop-makefun-en.md)
