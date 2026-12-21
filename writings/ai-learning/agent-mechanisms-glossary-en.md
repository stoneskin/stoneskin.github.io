# Agent Mechanisms Glossary

[← Back to the learning catalog](./index.md) · [中文](./agent-mechanisms-glossary-zh.md)

A reference page for named mechanisms: terms circulating in agent engineering, each with a one-line definition, a source, and a mapping to my own rules or systems (marked "no counterpart yet" where none exists). It gives me ready words for writing and conversation, and shows which mechanisms I already run and which I have not touched.

**The first 24 entries** come from a 2026-12-13 X post by dashen_wang (@dashen_wang): https://x.com/dashen_wang/status/2132111683413815587

## Iteration and evaluation

- **Dogfooding Loop** — The agent develops, uses, finds faults in, and fixes its own product, round after round. Counterpart: thinktank self-review, open-memex dogfooding.
- **Blind Testing** — Spin up a separate group of uninformed agents to try the product and see how much they can complain about. Counterpart: catalog #90, Thorsten Ball's "eval agentic knowledge" (five blind agents, control vs. treatment, testing whether AGENTS.md and skills actually get used).
- **Twin Agents** — One agent does the work, another exists only to pick faults. Counterpart: the thinktank jury; graded-review (review depth scaled by risk).
- **Shadow Mode** — Run old and new systems side by side, quietly watch the new one, and keep it away from real business for now. Counterpart: shadow mode and autonomy tiers for a production agent (observe read-only, then spot-check, then let it act).
- **Fresh Context** — Bring in a brand-new agent that knows nothing and let it re-examine the whole project. Counterpart: fresh-eyes (important reviews get fresh eyes).
- **Counterexample-driven** — Do not prove you are right; try as hard as you can to prove you are wrong. Counterpart: red-team-opinions (steelman the other side first), attack-the-premise.
- **Evidence-based Acceptance** — Less "done," more logs, screenshots, and test results. Counterpart: evidence-with-claim, verify-independent, given-when-then (acceptance criteria written down in advance).
- **Task Replay** — Record the failure scene and rerun it repeatedly to study exactly how it crashed. Counterpart: incident-to-eval (failures become regression tests), run-logs.

## Reliability and fault tolerance

- **Watchdog** — Watches the other agents: who is stuck, who is slacking, who has drifted off course, and intervenes in time. Counterpart: scheduled sentinels and a version-expiry sentinel (cron checks that only report changes).
- **Event Lock** — Stops a crowd of agents from grabbing the same task and overwriting each other's code. Counterpart: none yet; multi-agent concurrency currently relies on branch isolation plus stack-on-open-pr.
- **Fault Injection** — Deliberately cut the network, kill processes, break APIs, and see whether the system can rescue itself. Counterpart: partial — an adversarial eval set (red team) for a production agent; true injection not done yet.
- **Idempotency** — Run the same thing a hundred times and it must not produce a hundred duplicate results. Counterpart: idempotency keys and idempotent retries (see catalog #89); tree MATCH verification in my push tooling.
- **Checkpoint Recovery** — Machine restarts, model dies, quota runs out — swap the model and keep going. Counterpart: the open-memex candidate pool and session persistence; TODO.md as cross-session state.
- **No-progress Circuit Breaker** — Several rounds with no progress: change the person, the model, or the approach instead of burning tokens. Counterpart: token-circuit-breaker, review-round-cap (review chains capped at 3 rounds).
- **Deterministic Gate** — Some rules are hard-coded in the program; no negotiating with the model. Counterpart: constraint sinking (what fits in lint, types, or hooks does not belong in Markdown); a production agent's deterministic Action Runner with a read-only Analyzer.

## Capability and collaboration

- **Capability Discovery** — Before starting work, check what tools are already in the house instead of reinventing wheels. Counterpart: skill-discovery-first (search the skill catalog first), simplest-first (borrow from similar projects first).
- **Capability Accumulation** — Package solved problems as Skills, MCP servers, or APIs so the next run can call them directly. Counterpart: my custom skill system; one-sentence-to-lint (a recurring pitfall becomes one lint rule).
- **Heterogeneous Collaboration** — Smart, cheap, and fast models mixed together, each doing what it is good at. Counterpart: thinktank's multi-model division of labor (cheap panel plus judge), opencode-fuse.
- **Graph of Graphs** — Let a knowledge graph participate in managing its own development and iteration. Counterpart: none yet; graphify is a deterministic graph layer, not self-managing.

- **Loop Backlog** — Turn the agent loop from code into data: the current instruction (in progress) and the finished ones (done, with results) live in a backlog; each moves Start → Run → Finish, and the gap between Start and Run is where a person approves or edits, another agent takes over, or a restarted process resumes. Counterpart: easy-helix Gates (the approval gap), production-agent approval tiers, breakpoint feedback, handoff. The cost is a consistency obligation: one instruction in progress at a time, recovery for started-but-never-finished instructions, and coordination when several parties write the same loop. Source: Mijuraaa, "Loop Backlog – Design Patterns for AI Agents", 2026-12-20, https://x.com/Mijuraaa/status/2134754860369076294 (originally published as Loop Breakpoint; related patterns: HITL, Loop Handoff).

## Organization and governance

- **Organization as Code** — Write roles, responsibilities, permissions, and collaboration relationships as executable code. Counterpart: the AGENTS.md rule set plus the easy-helix kit (installable rules and skills).
- **Organizational Constitution** — Give a crowd of agents a constitution of their own. Counterpart: the AGENTS.md principle index; the trust-layer design for a production agent.
- **Separation of Powers** — Development, supervision, approval, and acceptance go to different agents. Counterpart: a production agent's Analyzer (read-only) / Action Runner (deterministic) / Verifier split; driver-owns-it (whoever drives, owns it).
- **Organizational Emergence** — Do not pre-assign every role; see whether the agent crowd forms an effective structure on its own. Counterpart: not done; an observation item.
- **Economic Feedback Loop** — Give an agent a starting budget and study whether it can earn back its own token money. Counterpart: partial — a paper-trading experiment (fixed notional capital, validate before real money); a true economic loop is not done.

## Ways of carving concepts

- **The three meanings of harness (time / space / interaction scalability)** — The same term, harness engineering, means three different things at three companies: Anthropic means runtime course-correction, one agent running for hours without drifting or losing quality (time scalability, catalog #59); Cursor means coordination architecture, hundreds of agents working in parallel and converging (space scalability); OpenAI means environment design, letting a human steer many agents with minimal intervention (interaction scalability, catalog #58). Before reading a harness article, ask whether it solves a time, space, or interaction problem, and each piece falls into place. Four points of consensus: the human's core job becomes designing the agent's working environment; knowledge is versioned in the repo, and knowledge the agent cannot see does not exist; constraints beat instructions; perfectionism is the enemy of throughput. Counterpart: constraint sinking and knowledge-in-repo are already in force; the three-way split serves as a shelving map for reading. Source: 7K Sparrow's 2026-12-14 X post https://x.com/77moscrol/status/2132303494803870137 (the mapping is the author's synthesis from the originals, not an official division by the three companies).

## Changelog

- **2026-12-21**: Added Loop Backlog (Mijuraaa's 2026-12-20 pattern article) under capability and collaboration.
- **2026-12-14**: Page created on the site: the first 24 entries (dashen_wang's 2026-12-13 X post) plus the three-meanings-of-harness entry (7K Sparrow's 2026-12-14 X post). Grouped as iteration and evaluation / reliability and fault tolerance / capability and collaboration / organization and governance, each mapped to my own rules or systems, with gaps marked.
