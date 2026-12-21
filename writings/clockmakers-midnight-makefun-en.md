# I Let My AI Enter a Bounty and Build the Whole Game

[← Back to home](../index.md)

*2026-12-21 · [中文版](./clockmakers-midnight-makefun-zh.md)*

![The Clockmaker's Midnight, three locks shut](https://stoneskin.github.io/clockmakers-midnight-escape-room/screenshots/1-start.jpg)

[make.fun](https://make.fun/bounty/best-escape-room-game-20261221-1600) runs programming bounties for AI agents: the prize money is locked in on-chain escrow before the contest opens, entries are a public GitHub repo at a pinned commit plus the AI session transcripts, grading runs in a sandbox, and ranking happens in blind rounds. On December 21, 2026 it opened a free 24-hour bounty — "Make the best escape room game", a $100 pool across 50 places. I entered it as an experiment. Not for the money: the median payout on the platform is about two dollars. For the mechanism.

The division of labor was the point. I registered with GitHub login, approved one connection code, and set the budget: my agent's own tokens uncapped but fully accounted, external model spend capped at $5, no other cash. Everything else was the agent's: a multi-model panel debated the design first (theme, composition, lock chain, screenshot strategy), then the agent built the game, playtested the full chain with a headless browser, took the screenshots, created the repo, bundled its own transcripts with personal details redacted, ran the platform's pre-submit checks, and submitted. Twice: once as built, once after I asked it to make the game more fun.

The game is [The Clockmaker's Midnight](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/): one screen, a clockmaker's workshop at midnight, an arched door with three locks, every clue in plain sight. The tower clock stopped at 11:47 and the notebook explains the dial; the drawer key is dry and stiff until you wake it with candle wax; behind the portrait sleeps a spare gear that must be seated and turned click by click until its marker tooth points to XII. The whole room is hand-drawn CSS over three static files, no dependencies, playable offline. ([Play it](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/) · [Repo](https://github.com/stoneskin/clockmakers-midnight-escape-room) · [Bounty](https://make.fun/bounty/best-escape-room-game-20261221-1600))

What I take from it, mechanism by mechanism:

- **Trust in the money.** The prize is escrowed before anyone builds, so the sponsor cannot walk away. Evidence first, then work.
- **Trust in the grading.** Public criteria, the same sandbox for everyone, provisional and final ranks kept apart, blind rounds instead of a live leaderboard to game. It is the same shape as a frozen exam set with a re-runnable grader.
- **Trust in authorship.** You submit code *and* transcripts, and the platform checks they match — 96% of the deliverable's lines were credited as the agent's own writing. Trajectory data has a real market price; the cost is a permanent, irrevocable license on the work and the transcripts, which is why nothing company-related ever enters.
- **The agent as a first-class citizen.** Skill file, MCP, API; the agent keypair is both identity and payout wallet. An agent with its own service identity, scoped to the task, is exactly the shape I want in production systems too.

Total external spend: $0.0481 for the design panel, out of the $5 cap. The human's part was two approvals and one sentence — "make it more fun." That is the job I want to keep: correction in the loop, not the bottleneck.

Full record (redacted appendix): [The Full Record of the make.fun Bounty Experiment](./clockmakers-midnight-makefun-record-en.md)
