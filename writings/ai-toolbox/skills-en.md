# AI Skills

[← Home](../../index.md)

*2026-11-15 · Updated 2026-12-18 · [中文版](./skills.md)*

Agent Skills are capability packs for AI: a prompt + scripts + reference docs, loaded on demand, costing no context when unused. Only skills I actually use, have seriously evaluated, or that are popular enough to be worth knowing. **Usage and rating are scored separately**: usage is how much I actually use a skill; rating is my recommendation — for skills I haven't used, the rating is based on reputation and public material, not hands-on testing. ★★★★★ highly recommended, ★★★★☆ worth using/trying, ★★★☆☆ worth a look, ★★☆☆☆ evaluated, not adopted. At most 5 full entries per category; overflow goes in an "Others" line with names only. Tools are on the other page: [AI Toolbox](./index-en.md).

Adapted versions have their own page: [Adapted AI Skills](./skills-adapted-en.md) — the popular skills marked "want to absorb" above, rewritten against their upstreams. Since 2026-12-16 the maintained versions live on the public shelf [stoneskin/agents-skills](https://github.com/stoneskin/agents-skills) ([rendered docs](https://stoneskin.github.io/agents-skills/), 15 skills, including the homegrown easy-helix, jira, todo and github-issues); the 13 copies on this site are the 2026-11-29 snapshot.

## 1. Skills I Use

| Skill | Usage | Rating | Comment |
|---|---|---|---|
| [diagram-design](https://github.com/cathrynlavery/diagram-design) | Regular use | ★★★★★ | Diagram skill: 45 diagram types, self-contained HTML + inline SVG, zero external dependencies; drew the Pi architecture diagrams (static + animated loop versions); deletion is the highest-quality move — every node earns its place. |
| [easy-helix](https://github.com/stoneskin/agents-skills/blob/main/skills/easy-helix/SKILL.md) | Regular use · in trials | ★★★★★ | Homegrown agentic SDLC loop replacing the team harness grill: ticket to merged PR in one loop, the agent does the homework and the human decides (start, two grading gates, merge approval, final acceptance), options-first with no open-ended interrogation; changing the skill itself must pass a frozen exam set. A continuing project, real-ticket trials in progress. |
| [agents-skills](https://github.com/stoneskin/agents-skills) | Regular use | ★★★★★ | My public skill shelf: 15 skills published while they evolve, installable on any PC via install.py or npx; heavy-process skills stay visible to the model, guarded by confirm-before-running. |
| [thinktank seed skills](https://github.com/stoneskin/muse-thinktank) | Regular use | ★★★★☆ | Three thinktank seed skills: writing (bilingual writing context), stock-analysis (technicals into shared context before the jury), code-review (the standing pre-review step); all output feeds shared context. |
| [doc-probe](https://github.com/stoneskin/agents-skills/blob/main/skills/doc-probe/SKILL.md) | Regular use | ★★★★☆ | Homegrown questioning method (formerly local-questioning): auto-triggers for learning check-ins and for clarifying requirements before building, each question carrying a recommended answer — learning until principle/implementation/trade-offs are all clear, requirements until there is nothing left to guess, so review does not surface a wrong build; never uses the word "grill". |

## 2. Popular Skills: Discovery, Questioning & Handoff

*From Ethan's Oct 21, 2026 X post "The 10 most popular AI Skills worldwide" ([original post](https://x.com/UPing123zzz/status/2112843303330738503)); install counts are the post's figures; 7 of the 10 come from mattpocock/skills.*

| Skill | Usage | Rating | Comment |
|---|---|---|---|
| [find-skills](https://github.com/vercel-labs/skills/blob/main/skills/find-skills/SKILL.md) | Not used — equivalent in place | ★★★★☆ | ~3.8M installs, #1: lets AI discover installable Skills on its own; my local-skill-discovery-first does the same job, and its leaderboard-first approach is what I learned from this one. |
| [grill-me](https://github.com/mattpocock/skills/blob/main/skills/productivity/grill-me/SKILL.md) | Not used — idea already landed | ★★★☆☆ | ~1.3M installs: AI keeps asking until a fuzzy request is clear; the idea already lives in my premise-first mode and local-questioning — but I don't use the word "grill". |
| [grill-with-docs](https://github.com/mattpocock/skills/blob/main/skills/engineering/grill-with-docs/SKILL.md) | Not used — want to absorb | ★★★★☆ | ~1.1M installs: deep questioning grounded in project docs, unifying terms and recording decisions on the spot; the one I most want to absorb — it flows naturally into doc-impact-checklist and future-goes-to-doc. |
| [handoff](https://github.com/mattpocock/skills/blob/main/skills/productivity/handoff/SKILL.md) | Not used — want to absorb | ★★★★☆ | ~954K installs: turns current progress and context into a Markdown handoff doc; useful for long sessions and cross-device continuation, and naming the next session's skills in the handoff is a good design. |
| [agent-browser](https://github.com/vercel-labs/agent-browser) | Not used — equivalent in place | ★★★☆☆ | ~1.1M installs: AI drives a browser (open pages, click, fill forms, read pages); my delegated browser work is the managed equivalent, with login state. |

## 3. Popular Skills: Engineering Practice

| Skill | Usage | Rating | Comment |
|---|---|---|---|
| [tdd](https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md) | Not used — half-absorbed | ★★★☆☆ | ~1.1M installs: test-driven, failing test first, then implementation; the full doctrine may not fit — I only want "write the acceptance script before the feature" plus seams confirmation and the anti-tautology check. |
| [improve-codebase-architecture](https://github.com/mattpocock/skills/blob/main/skills/engineering/improve-codebase-architecture/SKILL.md) | Not used — want to absorb | ★★★★☆ | ~1.1M installs: inspects codebase architecture for modules worth improving; both repos are now big enough to need regular architecture checkups, and the Deletion test (remove it — is complexity concentrated or just moved?) is a good question. |
| [setup-matt-pocock-skills](https://github.com/mattpocock/skills/blob/main/skills/engineering/setup-matt-pocock-skills/SKILL.md) | Not used — not adopting | ★★☆☆☆ | ~974K installs: initializes the whole Matt Pocock engineering workflow; I already have my own AGENTS system and won't be taken over — skip. |
| [frontend-design](https://github.com/anthropics/skills/blob/main/skills/frontend-design/SKILL.md) | Not used — no landing point yet | ★★★☆☆ | ~969K installs: Anthropic's official frontend-design skill, less templated UI; solid quality, but the site is a Markdown static site and diagrams already have diagram-design — no landing point yet, keep on file. |
| [triage](https://github.com/mattpocock/skills/blob/main/skills/engineering/triage/SKILL.md) | Not used — waiting for volume | ★★★☆☆ | ~917K installs: auto-classifies GitHub Issues; email triage is already in use, issue triage waits until open-memex issue volume grows. |

## 4. Popular Skills: Development Workflow & Principles

*From @DtDt666's Nov 8, 2026 X post "Top 20 must-install Skills worldwide" ([original post](https://x.com/DtDt666/status/2119422431689687253)); star counts are the post's figures; 3 of the 20 are already on this page (diagram-design, the mattpocock/skills collection, the anthropics/skills collection), 5 added here.*

| Skill | Usage | Rating | Comment |
|---|---|---|---|
| [superpowers](https://github.com/obra/superpowers) | Not used — want to absorb | ★★★★☆ | ~302K stars, #1: splits development into four steps — brainstorm, plan, test-driven, code review; same line as my think-before-code, unit-tests and review discipline; worth installing before a medium-to-large feature. |
| [andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) | Not used — idea already landed | ★★★★☆ | ~221K stars: one project-rules file — AI thinks before acting, only changes what needs changing; the reference for my four coding principles (same content as the forrestchang version cited in my AGENTS.md); the principles have landed, the repo itself hasn't been installed. |
| [ponytail](https://github.com/DietrichGebert/ponytail) | Not used — want to absorb | ★★★★☆ | ~168K stars: makes AI think like the laziest senior dev in the room — no abstraction that isn't needed; the execution layer of simplest-first and surgical-edits, a pass after coding to catch over-design and tech debt. |
| [agent-skills](https://github.com/addyosmani/agent-skills) | Not used — want to absorb | ★★★★☆ | ~109K stars: Addy Osmani's engineering standards, covering interface design, context management and quality checks; unifies how a team writes a project together. |
| [graphify](https://github.com/Graphify-Labs/graphify) | Not used — idea already in use | ★★★☆☆ | ~129K stars: turns code, docs and database structure into a queryable knowledge graph; build the graph first when taking over an unfamiliar project, then ask "who calls this function". It is the same graphifyy that runs inside my thinktank — there it runs via git hooks in AST-only mode (0 tokens, no key), without the semantic pass. |

## 5. Popular Skills: UI & Visual Design

*From the same @DtDt666 Nov 8, 2026 X post; UI and visual skills listed separately — I might use them, and can recommend them to Annabelle (game art; useful for her portfolio site). Star counts are the post's figures.*

| Skill | Usage | Rating | Comment |
|---|---|---|---|
| [ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Not used — might use | ★★★☆☆ | ~138K stars: full color, typography and interaction specs in one place; install before a landing page, admin panel or app UI and the page looks designer-made. Also useful for Annabelle's portfolio site. (Added Nov 15, 2026: ~150K stars, ~452K installs; one install pulls in 6 sibling skills, plus a paid Premium tier; a third-party audit once rated it high-risk — fixed in PR #417, merged Jul 10, 2026.) |
| [taste-skill](https://github.com/LeonxLnx/taste-skill) | Not used — to recommend to Annabelle | ★★★☆☆ | ~99K stars: gives AI taste — layout, reference images, motion; use for a homepage or portfolio so the page stops looking templated. Annabelle's game-art background makes her portfolio site a fit. |
| [impeccable](https://github.com/pbakaus/impeccable) | Not used — to recommend to Annabelle | ★★★☆☆ | ~83K stars: lifts AI design quality, checking spacing, hierarchy and details; have it review a finished page before polishing. |

## 6. Others: Worth a Mention

*Listed by name only: [caveman](https://github.com/JuliusBrussee/caveman) (terse answers, saves tokens; the author admits it saves only ~3% more output tokens at the median than a plain "Answer concisely." — while the rules cost ~1,160 input tokens per call; clashes with my detailed-reporting preference, not promoted), [ego-browser](https://github.com/citrolabs/ego-lite) (logged-in Chromium for local desktop agents, same slot as agent-browser; the app itself is closed source and a third-party trust audit failed it), [capcut-edit](https://github.com/renezander030/capcut-cli) (edits CapCut/JianYing draft JSON directly; ToS note: synced content grants ByteDance a perpetual license — NDA material stays local-only), [awesome-claude-skills](https://github.com/ComposioHQ/awesome-claude-skills) (800+ collection), [last30days-skill](https://github.com/mvanhorn/last30days-skill) (last-30-days buzz summary), [i-have-adhd](https://github.com/ayghri/i-have-adhd) (conclusion first), [Understand-Anything](https://github.com/Egonex-AI/Understand-Anything) (interactive code graph, once considered for open-memex).*

## 7. Popular Skills: Research & Distillation

*Added Nov 15, 2026: three skills on one line — distilling outside knowledge into callable skills. deep-research gates source quality, Cangjie distills books, Nuwa distills people.*

| Skill | Usage | Rating | Comment |
|---|---|---|---|
| [deep-research](https://github.com/robertnowell/deep-research) | Not used — worth trying | ★★★★☆ | Six-phase research pipeline with source quality gates: every claim must cite a source, sources tiered into four levels, no fabricated URLs; same discipline as my data-before-draft and primary-source-first. The local wide-research skill covers parallel search, not source quality — it can't fill this gap. |
| [cangjie-skill](https://github.com/kangarooking/cangjie-skill) | Not used — worth trying | ★★★★☆ | Distills books, long videos and podcasts into callable atomic skills (RIA-TV++: whole-text understanding, five parallel extractors, triple verification), with ready-made packs like the Buffett letters; the automated version of my "compile knowledge" principle. Caveats: the license is reported inconsistently — check the repo LICENSE before installing; one distillation run costs a lot of tokens, so it fits books and long-form material only. |
| [nuwa-skill](https://github.com/alchaincyf/nuwa-skill) | Not used — worth trying | ★★★★☆ | ~34K stars: give it a name and six parallel agents research, triple-verify and dual-refine it into a perspective skill (mental models, decision heuristics, voice DNA); over a dozen figures distilled (Jobs, Munger, Feynman, Musk, Karpathy and more). The sibling of Cangjie — Cangjie distills books, Nuwa distills people; add the darwin skill for iteration and the three form a pipeline. The author's own honest boundary: it can't distill intuition, it's a snapshot as of research time, and public statements are not real thoughts. |

---

*Admission rule: I decide what enters and leaves this list; borrow, don't install verbatim — absorb and rewrite for self-maintenance (Oct 14, 2026 principle); entries are hands-on notes, not vendor copy. List figures are the posts' figures (Ethan's install counts, Oct 21, 2026; DtDt666's star counts, Nov 8, 2026), not live numbers.*
