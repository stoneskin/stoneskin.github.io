# Adapted AI Skills

[← Home](../../index.md)

*2026-11-29 · Updated 2026-12-18 · [中文版](./skills-adapted.md)*

These are adapted versions of the popular skills marked "want to absorb" on my [AI Skills](./skills-en.md) page. My rule is **borrow, don't install verbatim — absorb and rewrite for self-maintenance**: each one was rewritten against its upstream, keeping only what fits; what changed is recorded in the comment at the top of each file.

Since 2026-12-16 the maintained versions live on the public shelf [stoneskin/agents-skills](https://github.com/stoneskin/agents-skills) ([rendered docs](https://stoneskin.github.io/agents-skills/)): 15 skills, published while they evolve, with fixes and lessons landing there. The 13 copies hosted under this page are the 2026-11-29 snapshot; dune-init and grokbot-governance exist only here, the other 11 keep evolving on the shelf, and the shelf adds easy-helix, jira, todo and github-issues, which this page does not host. Install current versions from the shelf; use this page's one-line installer for the snapshot.

## 1. The agents-skills shelf (maintained)

Each skill on the shelf is a folder with a `SKILL.md`; only its name and description sit in context, and the body loads when the description matches the task. Pick the ones you need, skip the rest. Heavy-process skills are not hidden from the model — a skill the model cannot see is a skill it never remembers — mis-triggering is prevented by confirm-before-running at the top of the skill body; explicitly asking to run it counts as confirmed.

Two install routes, both working on Windows, macOS and Linux:

```bash
npx skills add stoneskin/agents-skills
```

Or the Python installer (stdlib only, Python 3.9+; in Windows PowerShell use `curl.exe` — plain `curl` there is an `Invoke-WebRequest` alias and rejects `-O`):

```bash
curl -fsSL https://raw.githubusercontent.com/stoneskin/agents-skills/main/install.py -o install.py
python3 install.py                    # default: Copilot + Claude Code + OpenCode hosts
python install.py --skill easy-helix  # one skill; repeat --skill to pick several
```

The installer shows the shelf's latest commit, the skill list and every destination first, and installs only after you confirm; `--pin SHA` pins a commit, `--dry-run` only shows the plan. Full per-OS commands are in the shelf [README](https://github.com/stoneskin/agents-skills#install).

| Skill | What it does | Origin |
|---|---|---|
| [easy-helix](https://github.com/stoneskin/agents-skills/blob/main/skills/easy-helix/SKILL.md) | Agentic SDLC loop: ticket to merged PR in one loop (gather, confirm, spec, plan, implement, verify, CI, retrospective); the agent does the homework, the human decides: start, two grading gates, approve the merge, final acceptance; large structural changes only | Original |
| [jira](https://github.com/stoneskin/agents-skills/blob/main/skills/jira/SKILL.md) | Read, comment on, transition and create Jira issues through the public REST API via bundled scripts; credentials from environment variables or a per-user file, so the token stays out of the agent context | Original |
| [github-issues](https://github.com/stoneskin/agents-skills/blob/main/skills/github-issues/SKILL.md) | The same tracker role for GitHub: read, comment, close or reopen, and create issues | Original |
| [todo](https://github.com/stoneskin/agents-skills/blob/main/skills/todo/SKILL.md) | Two-layer TODO.md files (global and per-repo) as the single source of what is next | Original |
| [skill-discovery-first](https://github.com/stoneskin/agents-skills/blob/main/skills/skill-discovery-first/SKILL.md) | When no installed skill fits, search the installed catalog and the wider ecosystem and adapt an existing skill before building from scratch | Original |
| [doc-probe](https://github.com/stoneskin/agents-skills/blob/main/skills/doc-probe/SKILL.md) | Probe understanding or requirements in frontier rounds of questions, each carrying the agent's recommended answer, until principle / implementation / trade-offs are all clear | Adapted from mattpocock/skills |
| [handoff](https://github.com/stoneskin/agents-skills/blob/main/skills/handoff/SKILL.md) | Compact the current session into a handoff document a fresh agent can pick up: state with evidence, decisions, open questions, next step, skills to load next | Adapted from mattpocock/skills |
| [verification-before-completion](https://github.com/stoneskin/agents-skills/blob/main/skills/verification-before-completion/SKILL.md) | No completion claims without fresh verification evidence: identify the proving command, run it, read the full output, then claim | Adapted from obra/superpowers |
| [deep-research](https://github.com/stoneskin/agents-skills/blob/main/skills/deep-research/SKILL.md) | Multi-source web research with a source ledger: every claim cites a source that was actually opened and read | Adapted |
| [improve-codebase-architecture](https://github.com/stoneskin/agents-skills/blob/main/skills/improve-codebase-architecture/SKILL.md) | Survey a codebase for deepening opportunities and present a visual report; investigation only, no code changes | Adapted from mattpocock/skills |
| [ponytail](https://github.com/stoneskin/agents-skills/blob/main/skills/ponytail/SKILL.md) | Lazy senior dev mode: the smallest change that fully solves the task, explained in one readable pass | Adapted |
| [ponytail-review](https://github.com/stoneskin/agents-skills/blob/main/skills/ponytail-review/SKILL.md) | Quality review of a change: logic, safety, load, tests, speed, and whether every line is necessary | Adapted |
| [ponytail-debt](https://github.com/stoneskin/agents-skills/blob/main/skills/ponytail-debt/SKILL.md) | List every `shortcut:` comment as a debt ledger with ceiling and upgrade trigger | Adapted |
| [requesting-code-review](https://github.com/stoneskin/agents-skills/blob/main/skills/requesting-code-review/SKILL.md) | Dispatch a fresh-context reviewer subagent before merging; the verdict is advice, never an order | Adapted from obra/superpowers |
| [test-driven-development](https://github.com/stoneskin/agents-skills/blob/main/skills/test-driven-development/SKILL.md) | Test first, watch it fail, then write the code; existing code is set aside, not deleted | Adapted from obra/superpowers |

### What easy-helix is

I gave up on the grill step of our team SDLC harness — answering question after question whose answers were obvious destroyed the feel of programming with AI. easy-helix inverts it: **the agent does the homework, the human grades it**. The agent reads the ticket, the repo and the context itself and presents conclusions with sources; the human decides at the start, at merge approval, and at final acceptance — and grades at two gates in between. Gate 1 confirms the conclusions and answers only what cannot be derived (options-first, with a recommendation — no open-ended interrogation). Gate 2 checks the plan: decisions, assumptions, impact, requirement coverage, three self-attacking Challenges, and the Options deliberately left out. No approved plan, no code. Then implement, verify (a self-check report where every claim carries evidence), watch CI after the PR, and a retrospective that writes lessons back into the skill — and changing the skill itself must first pass a frozen exam set, proving the change made it better rather than worse. Large structural changes only; small work is done directly. The tracker is swappable: jira and github-issues are two adapters for the same role.

It is a continuing project, published while it evolves, with real-ticket trials in progress. It depends on no private repo and installs on any PC.

## 2. This page's snapshot (2026-11-29), one-line install

```bash
curl -fsSL https://raw.githubusercontent.com/stoneskin/stoneskin.github.io/master/writings/ai-toolbox/adapted-skills/install.sh | bash
```

Installs all 13 skills plus AGENTS.md into your auto-detected skills directory (checked in order: Claude Code `~/.claude/skills`, Copilot `~/.copilot/skills`, Codex `~/.codex/skills`; if none exists it defaults to Claude Code and says so). Existing same-name skill directories are skipped, not overwritten — add `--force` to overwrite, `--dry-run` to preview. The script never uses sudo.

To install elsewhere:

```bash
bash install.sh --dir <path>
```

Prefer not to pipe curl into bash? Install manually: clone this site's repo (`https://github.com/stoneskin/stoneskin.github.io`) and copy the skill directories under `writings/ai-toolbox/adapted-skills/` into your skills directory — or download each skill's `SKILL.md` and its reference files individually.

## 3. Adapted Skills (snapshot)

| Skill | What it does | Upstream | What changed |
|---|---|---|---|
| [deep-research](./adapted-skills/deep-research/SKILL.md) | Six-phase research pipeline: every claim must cite a source, sources tiered into four levels | [robertnowell/deep-research](https://github.com/robertnowell/deep-research/blob/main/skills/deep-research/SKILL.md) @feb53f2 | Rewritten: gates renamed "self-check list" (upstream's validate.py is vacuous — fabricated sources pass); a source ledger citing only sources actually opened; a new "before you start" section and cost caps; reports to `~/deep-research` |
| [doc-probe](./adapted-skills/doc-probe/SKILL.md) | Question to the bottom: auto-triggers for learning check-ins and requirement clarification, until principle / implementation / trade-offs are all clear | [stoneskin/muse-agent-harness](https://github.com/stoneskin/muse-agent-harness/blob/main/skills/doc-probe/SKILL.md) @3ff2667 (`skills/doc-probe`, formerly local-questioning) | Homegrown skill: YAML frontmatter added, renamed; body unchanged |
| [dune-init](./adapted-skills/dune-init/SKILL.md) | Initialize the cage: run once only when the user names it — remove comments by byte ranges with the official parser and leave a check on the hooks; a new project also gets one official native Lint | [可乐AI实验室 "Delete the Comments!" (Lauren Tan talk breakdown, ep. 3)](https://www.youtube.com/watch?v=YFu_EjlTk_w) (2026-11-24; skill file obtained via a shared Drive package) | Restructured into steps + completion criteria per the skill-writing checklist; comment-retention intervals, six-agent hook matrix, high-risk APIs and directory boundaries kept verbatim; human-triggered only |
| [grokbot-governance](./adapted-skills/grokbot-governance/SKILL.md) | Team governance for a multi-bot setup: the main Bot owns dispatch, code goes through the coding channel, review is risk-graded, delivery is four-part, two rejected dispatches trip the breaker | [可乐AI实验室 "Delete the Comments!" (Lauren Tan talk breakdown, ep. 3)](https://www.youtube.com/watch?v=YFu_EjlTk_w) (2026-11-24; Grok Bot team global governance obtained via the same shared Drive package) | Governance doc rewritten as a skill; roles generalized (Cursor → coding channel, Grok Bot → main-Bot team); dispatch boundaries, graded review, four-part delivery, three-element rules and breaker thresholds kept verbatim |
| [handoff](./adapted-skills/handoff/SKILL.md) | Turns current progress and context into a Markdown handoff doc, naming the next session's skills at the end | [mattpocock/skills](https://github.com/mattpocock/skills/blob/main/skills/productivity/handoff/SKILL.md) @bbadaa6 (`skills/productivity/handoff`) | Absorbed and rewritten: stored outside the worktree, never restates existing artifacts, redacts; open questions must not be decided by the next session on its own |
| [improve-codebase-architecture](./adapted-skills/improve-codebase-architecture/SKILL.md) | Architecture checkup for a codebase: finds modules worth deepening, produces a visual report; survey only, never changes code | [mattpocock/skills](https://github.com/mattpocock/skills/blob/main/skills/engineering/improve-codebase-architecture/SKILL.md) @bbadaa6 (`skills/engineering/improve-codebase-architecture`) | Upstream's codebase-design folded in as reference files; report written outside the repo; refactors go through the repo's own process |
| [ponytail](./adapted-skills/ponytail/SKILL.md) | Think like the laziest senior dev in the room: no abstraction that isn't needed, smallest change, readable in one pass | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/blob/main/skills/ponytail/SKILL.md) @ebd8654 (`skills/ponytail`) | Rules body unchanged; description flattened to one line, "whole session" narrowed to "this conversation", precedence section added; hooks, status bar and stats not installed |
| [ponytail-debt](./adapted-skills/ponytail-debt/SKILL.md) | Collects every `shortcut:` comment in the code into one tech-debt ledger, so a deferral can't quietly become permanent | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/blob/main/skills/ponytail-debt/SKILL.md) @ebd8654 (`skills/ponytail-debt`) | Description flattened to one line; explicit invocation only; the ledger defaults to being written outside the repo |
| [ponytail-review](./adapted-skills/ponytail-review/SKILL.md) | Reviews a change against ponytail's standard: verify first, report only what has evidence | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/blob/main/skills/ponytail-review/SKILL.md) @ebd8654 (`skills/ponytail-review`) | Checklist and output format unchanged; description flattened to one line, explicit invocation only, output language follows the user, "When to use which" added |
| [requesting-code-review](./adapted-skills/requesting-code-review/SKILL.md) | Dispatches a fresh-context reviewer subagent before a PR is opened | [obra/superpowers](https://github.com/obra/superpowers/blob/main/skills/requesting-code-review/SKILL.md) @22f0b46 (`skills/requesting-code-review`) | Explicit invocation only; requirements sourced from spec docs or issues; review results are advisory only; "Independence" section added |
| [skill-discovery-first](./adapted-skills/skill-discovery-first/SKILL.md) | For a new task, check for an existing skill first: installed ones, then the web for one to adapt — build from scratch only when nothing fits | [stoneskin/muse-agent-harness](https://github.com/stoneskin/muse-agent-harness/blob/main/skills/skill-discovery-first/SKILL.md) @3ff2667 (`skills/skill-discovery-first`, formerly local-skill-discovery-first) | Homegrown skill, `local-` dropped from the name; rewritten for a generic environment; "install only what the work needs" added |
| [test-driven-development](./adapted-skills/test-driven-development/SKILL.md) | Test-driven: failing test first, then implementation — a test you never watched fail proves nothing | [obra/superpowers](https://github.com/obra/superpowers/blob/main/skills/test-driven-development/SKILL.md) @22f0b46 (`skills/test-driven-development`) | Iron Law softened (write the test and watch it fail; set code aside instead of deleting it); test commands are the repo's own; multi-task implementation section added |
| [verification-before-completion](./adapted-skills/verification-before-completion/SKILL.md) | Before saying "done", verify: exit codes, full output, fresh queries for remote state — evidence next to the claim | [obra/superpowers](https://github.com/obra/superpowers/blob/main/skills/verification-before-completion/SKILL.md) @22f0b46 (`skills/verification-before-completion`) | Core rules unchanged; "On your machine" section added (how to read exit codes and output) |

## 4. AGENTS.md: Agent Operating Principles

[AGENTS.md](./adapted-skills/AGENTS.md) is the operating manual I wrote for my own agents (harness v0.4 principles): think before coding, simplest first, surgical edits, done means verified online, claims carry evidence, and more. Reproduced verbatim, hosted for reference; the install script places it at the top level of the skills directory.

---

*Note: all upstreams are MIT-licensed; the adapted versions are shared the same way, with attribution and changes recorded in the comment at the top of each file. The doc-probe and skill-discovery-first upstream links point at the new names in muse-agent-harness (live once the rename PR merges).*
