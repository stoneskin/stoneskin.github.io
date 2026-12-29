# Skills Will Shrink and Code Mode Will Filter — Control and Audit Are Not Optional

[← Back to index](index.html) · [中文版](./skills-shrink-code-mode-audit-note.md)

Two judgments from 2026-12-29, written down. The triggers: a video arguing that by 2027 you will only need 3 skills, and opencode 2.70 moving web fetching and API calls into Code Mode. Both point the same way — let the model handle it — and my reservation is the same for both: only if the model is smart enough, and the intermediate process must stay visible.

## 1. Skills will shrink, but only under a condition

The video is "Lauren Tan: By 2027, You May Only Need These 3 Skills" ([source](https://youtu.be/HsOU7uK2wXE), read through a Gemini Notebook summary, so secondhand). It calls installing dozens or hundreds of skills hoarding behavior and false security; by 2027, keep only three kinds: personal data interfaces, proprietary toolchains, and zero-tolerance multi-step workflows. Its deletion test: if you skip the skill and just tell the strongest model in plain words and it does as well, delete it; delete what you cannot remember or whose maintenance cost exceeds what it saves; delete what pollutes context. The evidence cited is an Anthropic blog line: the more instructions you give, the dumber it gets.

My view: skills shrinking requires the model to be smart enough first — otherwise you lose control. I do agree that unnecessary skills should be removable, but it is not that absolute.

[Assistant's supplement] The video actually concedes his premise — the whole argument rests on "the model is already smart enough." The disagreement is over control: the video equates control with babysitting-style step-by-step instructions, hence "more control, dumber model." But one class of skill is not a capability patch; it is a behavior constraint and an audit surface — gates, confirm-before-running, locks on irreversible actions. However smart the model gets, deterministic process, compliance boundaries, and team consistency still need an explicit carrier. So the sharper split is: capability skills (teaching the model how to do things) depreciate as models improve; constraint skills (setting boundaries, leaving an audit trail) do not — they get more valuable. The video's three-way split misses the constraint class, or folds it into "zero-tolerance workflows" in passing. Enough for a solo creator; not enough for enterprise deployment. easy-helix's value sits exactly in the constraint class.

## 2. Code Mode filters and returns only a summary — what worries me is not seeing the middle

Two opencode 2.70 changes: scripts can call allowlisted OpenCode API routes with fetch inside Code Mode (new opencode_api permission), and the standalone webfetch tool is gone, replaced by fetch() inside Code Mode, still gated by the webfetch permission, with execute enabled on explore by default.

First, a distinction: Code Mode does not replace MCP. Code Mode replaces the calling style — from one tool call per turn to writing code that batch-calls tools in a sandbox. MCP is the supply side: external servers expose tools. They sit on different layers, and what the script calls can still be tools an MCP server provides. open-memex's shape as an opencode plugin plus MCP server does not change; what changes is that callers may now batch-call or loop-call its tools from scripts.

On too many tools eating context, Code Mode solves half. What it saves is intermediate results staying out of context — the script fetches ten pages, filters, and returns only a summary, so the raw pages never enter context; multi-step calls collapse into one round. What it does not solve is the tool definitions themselves: before writing code, the model must know which tools exist and their signatures. That catalog still has to enter context, or be injected on demand via a dynamic list (my take from #108; see [Too Many Tools](./tool-list-vs-code-mode-note-en.html)). Catalog on demand plus batched code calls is the complete answer; opencode 2.70 built only the second half.

What actually worries me is the filtering step. The script fetches pages, calls APIs, loops, filters, aggregates, and returns only the result. The filter logic is code the model just wrote; if it is wrong, the summary is wrong, and the intermediate process is invisible — when the summary says "no anomalies," you have no way to know what it skipped. In a personal tool, a bad filter means rerunning; in an enterprise, it is an incident.

[Assistant's supplement] The fix is not to avoid Code Mode but to give it an audit surface: log the script itself (what code ran, which APIs it called), attach source pointers to the summary, and keep raw responses in logs. The intermediate process may stay out of context, but it must land in logs — the same rule as run-logs. opencode 2.70's allowlist plus permission gate governs "what may be called," not "how to check afterwards"; the latter is the open space, and PingPilot's allowlist runner design fills exactly that: narrow the exposed surface first, leave traces behind the runner, and never trade the audit surface for saved tokens.

## One line

I agree with both directions halfway: skills should shrink and Code Mode should be used — provided the model is smart enough, and the carriers of control and audit are not shrunk away with them. What gets cut is the capability patch, not the boundary.
