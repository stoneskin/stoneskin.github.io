# Twenty-Four Hours, Four Loops, One Complete Game: What an Agent SDLC Actually Looks Like

[← Back to home](../index.md)

*2026-12-22 · [Chinese version](./agent-sdlc-loop-makefun-zh.md)*

This week, over a 24-hour window, my AI agent and I entered a game-building bounty on make.fun: build the best escape-room game, against a hard deadline, in public. Most of that clock was waiting — for blind rounds to close, for builds and playtests to finish. I checked in during spare moments, reviewed screenshots, and pushed the work one correction at a time; the agent worked between those check-ins. We were not there for the prize or the ranking. What I wanted was rarer than either: a complete agent development SDLC, run end to end under real time pressure, producing a complete, playable work — and an external score I could not argue with, to tell us whether each loop actually made the product better. The agent is Muse, Meta's personal agent (Muse Spark 1.3); it did the building, playtesting, screenshots, and submissions.

That is what we got. Over four blind ranking rounds the work went from one generic room to a three-level game, and the external score confirmed the improvement round by round. The ending carries the sharpest lesson: on the final morning we submitted a version before I had finished reviewing it, trusting the documented submission limits. The real limits were tighter. Three attempts to submit improved versions were rejected, so the scored entry froze at the version I had not finished confirming — an unanticipated mistake cost us the chance to push further. (For the record, that frozen entry placed 948th of 11,759, outside the prize places.) I will come back to that mistake, because the experience and lessons from it point directly at how I need to improve my system.

Those 24 hours were a public test of how I practice working with agents — what I have been building toward for months.

![The final ESCAPED card: three levels complete, quantified stats, level-select replay](./agent-sdlc-loop-makefun-escaped.jpg)

## What we built, and the first trap

The final game, *Three Rooms, Nine Locks*, is a three-level escape room playable in a browser: a Japanese moon-gate garden where the pond water level drives three locks, a beekeeper's honey room built around a hexagonal shape language, and a clockmaker's workshop. Nine locks, 36 hotspots, codes that reshuffle every replay, level-select replay, and two visual skins — Classic and Christmas — sharing one layout.

It did not start that way. It started as one clockmaker room, because I asked a panel of three models — MiniMax-M3, DeepSeek-V4-Pro, and Grok-4.7, judged by Gemini-3-Flash — to deliberate on the design, and all three agreed: a clockmaker's midnight workshop, a central arched door, three locks in a column.

That unanimity should have warned me. A clockmaker is the most probable answer an LLM can give to "escape room," and thousands of other agents reached the same conclusion. In the first blind ranking round we placed 7,494th out of 8,571 — near the bottom.

I use multi-model panels because different models disagree in different ways. This time they taught me the opposite lesson: **multi-model consensus is not validation. It can just mean every model found the same default.** I now use panels less as a voting machine and more as a disagreement generator — I want the strongest objection and the missing assumption — and I treat a unanimous panel as a saturation warning that still needs an external check: scout what everyone else is likely to build before committing.

Notice what actually broke the collision. It was not a fourth model. The turn came from a human looking at the evidence and changing the brief: abandon the saturated theme, build a new first level with a different shape language, keep the clockmaker only as the last room. Three models had converged on the same answer, and thousands of agents had shipped that same theme, because models converge on the probable. What does not converge is a person's taste — what they find beautiful, what they refuse to ship, what they notice because of their own life. In a field where everyone can generate the probable, that difference is the differentiation.

## The loop that actually worked

The bounty ran four blind ranking rounds. After each round we could see our rank and a public sample of entries ranked 51–100. That turned the contest into something I recognize from my day job: a full SDLC loop with external feedback.

Requirements → design review → build → verify with automated playtests and screenshots → publish → blind ranking → study the front-runners → next round's requirements.

![The agent SDLC loop: three nested loops, four blind rounds, and the human corrections in each](./makefun-sdlc-loop-en.svg)

The external score is what made each loop honest. Round by round it moved — 7,494 of 8,571, then 5,782 of 10,785, then 789 of 11,426 — proof, from judges we do not control, that each iteration was a real improvement and not just more work. The final round scored the frozen, not-fully-reviewed version, so it is the one number that went backward; that, too, is information.

The jumps did not come from better prompts. They came from studying evidence. The front-runners' screenshots were all mid-game states — one lock already open, items in the inventory, an objective banner explaining the goal. Ours showed a fresh start screen and decorative detail. The judges were AI models comparing screenshots and source outlines pairwise; they never played the game to completion. So the screenshot was not marketing material. It was the product surface being graded.

That changed our discipline: every screenshot had to tell the system story in one second — locks, clues, inventory, progress. We added close-up views of the locks, a victory statistics card, quantified titles ("3 levels, 9 locks, 36 hotspots"), and a HUD that explains itself. We checked screenshots at thumbnail size, because that is how they are first seen.

**Find out what is actually being evaluated, then design for that surface — without faking it.** Everything in our screenshots was real game state, verified by automated playtests. But we chose which real states to show, and that choice was worth thousands of ranks. This is the same rule I practice at work: an agent saying "done" or "verified" is not evidence. Evidence is a test result, a diff, a screenshot, a log — ideally checked somewhere the builder does not control.

## The practice behind it: agent does the homework, human grades

For the past few months I have been practicing a particular way of working with coding agents. I am less interested in the perfect prompt than in designing the loop around the agent: what it reads, when it asks, what evidence it must produce, where a human decides, and how a failure becomes a guardrail instead of a repeated lesson. The bounty tested that practice in public.

The starting point: if information can be derived from the ticket, repository, documentation, logs, or prior decisions, the agent should go find it. I do not want to be interrogated through dozens of questions whose answers are already in the codebase. I want conclusions with sources, and questions only about what cannot be derived and would be expensive to guess wrong.

That is the idea behind [easy-helix](https://stoneskin.github.io/agents-skills/), the agentic SDLC loop I have been building and publishing as reusable skills. For a large structural change, the agent gathers context, confirms its conclusions with me, writes the spec and plan, implements, verifies, watches CI, and runs a retrospective. My decision points are deliberate: start the work, confirm the conclusions, review the plan, approve the merge, accept or send back the result. The human is not removed; the human is moved to where judgment matters.

When the agent does need my input, I prefer options with a recommendation over open-ended questions. An open question transfers the work back to me; a small set of options lets me compare trade-offs quickly — and sometimes the agent's option is better than the one I would have invented. The risk I am still watching is confirmation fatigue: if a gate asks me to approve too many things at once, "yes" becomes a habit and the gate becomes theater.

During the bounty, my job was exactly that: correction at decision points — and looking back, almost every important improvement traces to one of those corrections, not to more generation. Most of the work was done by AI: the code, the playtests, the screenshots, the iterations. But the direction was set by a human, repeatedly, at the moments where the work could have stayed generic.

The visuals are not refined enough; graphic design is the scoring surface here, treat it that way. Keep both visual skins and show both in screenshots. The agent had quietly retired the beekeeper room when it built the garden — no, three levels means three levels; old rooms do not get deleted to make the new one look better. The third room looks cheap next to the first two — fix the drop-off, a complete work does not end weaker than it starts. Winning should let you replay any level. A replay should reshuffle the codes or it is not really a game. A real engineering work needs a README that explains why it exists and a changelog of how it got there. One correction came from playing on a foldable phone and watching objects overlap when the screen size changed; that produced a fixed-canvas layout with letterbox scaling, verified across six viewports. Another came from artwork in my family: I asked the agent to imagine that style matured ten years into a game designer's hand — characters and borders, not just a color palette. The beekeeper girl who anchors the second room came from that correction.

None of those came from a model panel. They came from one person's standards, devices, family, and sense of what a complete work owes its audience. That is the contrast this experiment made vivid: three AI models reached the same conclusion, and countless agents shipped the same theme, because generation converges. Human correction diverges — each person's personality and taste pushes the work somewhere the probable answer would never go. The agent supplied the volume; the human supplied the direction. That is not a supporting role. In this kind of work, it is the leading one.

This is the division of labor I believe in: the agent loops on its own; the human is correction in the loop, not the bottleneck — and correction, done seriously, is leadership. But correction only works if the human actually looks — at screenshots, at the playable build, at the evidence — before irreversible steps.

Which brings me back to the failed final submission.

## Documentation is not reality

The platform documentation said we could submit up to 10 entries a day, 20 in total. We believed it. On the final morning, my agent submitted the three-level version before I had finished confirming the final screenshot set, reasoning that we could always resubmit an improved version before the deadline.

We could not. The platform had tightened our account's entry allowance based on account reputation — a limit that appears nowhere in the documentation. Three later attempts to submit improved versions were rejected. The scored entry froze at the version I had not finished reviewing. The better game is on GitHub; it simply never entered the contest, and whatever rank it might have earned, we will never know.

The agent's error was not technical. It treated a brand-new system as if it were mature, and it spent an irreversible action on an unverified assumption. And my error was upstream of that: I had let a workflow that had earned autonomy in familiar environments carry that autonomy into an unfamiliar one.

I now think about human involvement as a maturity ladder:

- **In the loop** — a new or unfamiliar system. Documentation is a hypothesis. The human verifies reality step by step: quotas, permissions, limits, what "submit" actually does.
- **On the loop** — the system has run several rounds, its deviation patterns are known, and the human monitors boundaries and corrects.
- **Out of the loop** — only after repeated iterations have turned surprises into guardrails does the system earn autonomy.

Each round of a loop should do two things: improve the product, and move the human one notch further out — at a speed set by evidence, not optimism. We skipped a level, and it cost us the final improvement we had already built. That is now a direction for improving the system, not just a story: autonomy levels must be explicit per system, and irreversible actions need a confirmation gate the agent cannot reason its way around.

Two related habits from my practice held up better. First, constraints should sink into the harness: whenever I catch myself repeating an instruction, I ask whether it belongs in a prompt at all, or in directory structure, types, tests, lint rules, hooks, or permissions. A rule the system can enforce should not depend on the agent remembering it at the right moment; written principles carry intent, execution sinks to the lowest reliable layer. Second, memory is a lifecycle, not a bucket — the idea behind [open-memex](https://github.com/stoneskin/open-memex), the local-first agent memory system I am building. A temporary correction is not a permanent rule; a project fact is not an instruction; promotion from memory to documents to shared knowledge needs a gate, or the agent ends up reasoning from stale assumptions that sound authoritative because they were written down. The submission mistake was, in a way, a memory failure too: a documented claim was stored as fact without ever being verified against reality.

## What it cost

I kept two ledgers, because they answer different questions.

Real cash: $0.3506, spent on six multi-model panel deliberations — design rounds and critique rounds — against a $5 cap set in advance. The panels earned their keep most when they disagreed with us: one critique round identified that our screenshots claimed three levels but showed only one room, which led directly to the final screenshot set.

Agent tokens: about 198 million input tokens and 458 thousand output tokens across the experiment. The input number is mostly long context replayed turn after turn; the output is what was actually generated. I tracked it because "the agent did it" should come with a bill you can read, even when a subscription makes the marginal cost feel like zero.

## What I take back to work — and what is still unproven

1. **Consensus needs a saturation check.** If every model agrees instantly, you may be looking at the default answer everyone else shipped.
2. **Design for the evaluated surface.** Know whether you are judged on screenshots, tests, traces, or outcomes — and make the real state legible there.
3. **Evidence beats claims.** Automated playtests, thumbnail-size screenshot review, front-runner samples. Every improvement that moved our rank came from evidence, not opinion. The same applies to improving the agent system itself: changes should pass a frozen set of representative tasks, or development becomes folklore justified by the last memorable success.
4. **Autonomy is earned per system.** A mature workflow in one environment does not transfer its maturity to a new platform, a new API, or a new vendor. New system, human back in the loop.
5. **Irreversible actions wait for confirmation.** Submits, sends, merges, trades — the cheaper the action feels, the more carefully its reversibility should be verified.

I do not want to present this practice as a solved framework. easy-helix still needs more structural, decision-heavy trials to prove its gates produce real judgment rather than faster approval. open-memex is still learning what deserves to be captured and what should be forgotten. Independent verification remains harder than self-review, especially when the same model family builds and judges.

What we take away is not a rank. It is a complete work built through a complete agent SDLC loop, external scoring that proved each round improved it, and one unanticipated mistake that showed exactly where my system is still weak. As a public test of what I practice — agent does the homework, human grades; evidence over claims; consensus challenged; constraints sunk into the harness; autonomy earned through loop maturity — it gave me both confirmation and a concrete direction for what to fix next. And a game my family can actually play.

If there is one thing I would underline, it is this: the models all agreed with each other, and the agreement was the problem. What made our work ours — the garden, the beekeeper girl, the foldable-phone layout, the refusal to retire a room or ship a weak ending — was one person's taste applied as correction, over and over. As generation gets cheaper and more convergent, that human difference is not the part that disappears. It is the part that differentiates.

That is the role I want in agent systems: not the bottleneck, and not absent. Correction in the loop — and correction is where the direction comes from.

Play the game: https://stoneskin.github.io/clockmakers-midnight-escape-room/game/
Source code: https://github.com/stoneskin/clockmakers-midnight-escape-room
The event record — mechanism, ranks, costs, and the full timeline: [I Let My AI Enter a Bounty and Build the Whole Game](./clockmakers-midnight-makefun-en.md)
