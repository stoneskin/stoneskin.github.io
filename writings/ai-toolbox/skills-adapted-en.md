# Adapted AI Skills

[← Home](../../index.md)

*2026-11-29 · [中文版](./skills-adapted.md)*

These are adapted versions of the popular skills marked "want to absorb" on my [AI Skills](./skills-en.md) page. My rule is **borrow, don't install verbatim — absorb and rewrite for self-maintenance**: each one was rewritten against its upstream, keeping only what fits; what changed is recorded in the comment at the top of each file. 13 skills plus one AGENTS.md, all hosted under this page, ready to install.

## One-line install

```bash
curl -fsSL https://raw.githubusercontent.com/stoneskin/stoneskin.github.io/master/writings/ai-toolbox/adapted-skills/install.sh | bash
```

Installs all 13 skills plus AGENTS.md into your auto-detected skills directory (checked in order: Claude Code `~/.claude/skills`, Copilot `~/.copilot/skills`, Codex `~/.codex/skills`; if none exists it defaults to Claude Code and says so). Existing same-name skill directories are skipped, not overwritten — add `--force` to overwrite, `--dry-run` to preview. The script never uses sudo.

To install elsewhere:

```bash
bash install.sh --dir <path>
```

Prefer not to pipe curl into bash? Install manually: clone this site's repo (`https://github.com/stoneskin/stoneskin.github.io`) and copy the skill directories under `writings/ai-toolbox/adapted-skills/` into your skills directory — or download each skill's `SKILL.md` and its reference files individually.

## 1. Adapted Skills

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

## 2. AGENTS.md: Agent Operating Principles

[AGENTS.md](./adapted-skills/AGENTS.md) is the operating manual I wrote for my own agents (harness v0.4 principles): think before coding, simplest first, surgical edits, done means verified online, claims carry evidence, and more. Reproduced verbatim, hosted for reference; the install script places it at the top level of the skills directory.

---

*Note: all upstreams are MIT-licensed; the adapted versions are shared the same way, with attribution and changes recorded in the comment at the top of each file. The doc-probe and skill-discovery-first upstream links point at the new names in muse-agent-harness (live once the rename PR merges).*
