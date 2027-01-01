# Two Kinds of Harness Complexity: Capability Patches Depreciate, Responsibility Locks Do Not

[← Back to home](../index.md)

*2027-01-01 · [中文版](./two-kinds-of-harness-complexity-zh.md)*

## The owner's judgment

After reading a post on whether harness engineering is still worth building (Miles Ma, via Ethan), the owner's words, in substance:

> This post makes one thing clear: harness complexity comes in two kinds. One kind strengthens the model's ability to solve problems and has little to do with the specific work. The other kind exists to handle a specific matter, or a specific line of work. But in practice it is often hard to tell which is which. This should help our easy-helix and the other skills.

## [Assistant analysis] The two kinds, defined precisely

The first kind compensates for model capability: summaries because the model cannot remember, flow templates because its planning is weak, tool-usage layers because it does not know the tools. It patches a current model weakness, is unrelated to the specific work, and is needed on any task. Its signature: it depreciates the moment the model improves, and can turn into a burden — forcing a model that can plan on its own through template steps is putting a weak model's shackles on a strong one. The "strip the extra harness as models improve" point from an earlier teach-back is about exactly this kind.

The second kind encodes the work itself: permission boundaries, audit trails, acceptance criteria, business rules. It addresses the responsibility and risk of the matter at hand, independent of model strength — however strong the model gets, who approves and who is accountable when something goes wrong do not disappear. Its signature: it does not depreciate, because it locks responsibility, not capability.

## [Assistant analysis] Why they are hard to tell apart in practice

Because a single mechanism usually mixes both. Three examples at hand:

easy-helix Gate 1: clarifying the goal and constraints compensates for capability — the model tends to run off on its own assumptions, and Gate 1 pulls it back. But the part of Gate 1 requiring human approval for irreversible actions is task complexity — push, merge, and send carry an accountability assignment no model should grant itself. One gate contains both kinds; it cannot be judged as a block, only rule by rule.

Skill text: teaching the model how an API works is capability compensation — once the model knows it, the paragraph is dead weight. Hard-coded confirmation flows and prohibitions are task rules. Both kinds of paragraph alternate inside a single SKILL.md.

open-memex capture thresholds: deciding what is worth remembering is partly compensating for model judgment, and partly the user's privacy and value trade-offs — the latter is task complexity, and the model should never decide it on the user's behalf.

The root cause of the confusion: capability patches usually live inside a task shell, because they only take effect embedded in a real workflow; conversely, task mechanisms are executed by the model, so they look like teaching the model how to work.

## [Assistant analysis] A workable test: three questions

Applied per rule, not per mechanism:

One: if the model were ten times stronger, would this still be needed? If not, it is the first kind; if yes, the second. Gate 1 asking the goal will depreciate — a stronger model infers most of it. Approval for irreversible actions is needed at any strength.

Two: if the task changed completely, would it still hold? If yes, it is a general capability patch; if no, it is task-specific. Tool documentation dies with the task — task kind. Summary compression survives the task change — capability kind.

Three: if deleted, what kind of failure follows? Worse quality and more rework means capability; overreach, data loss, or unclear responsibility means task. This question is the sharpest, because it looks directly at the type of consequence.

## [Assistant analysis] What this does for easy-helix and the skills

First, retirement criteria get a theoretical base. The weekly rule/skill retirement sweep and the exam runner A/B previously ran on feel and scores. Now each rule can be tagged: capability rules carry a shelf life by default and are re-reviewed first on model upgrades; task rules are long-lived by default and reviewed only when the business changes. The exam runner A/B measures exactly the first kind — delete a capability rule and the score holds, the model has internalized it, and the rule can retire.

Second, Gate 2 downgrading gets a criterion. Minimizing Gate 2 is a sign of maturity, but how far it can go, and which parts, was a matter of feel. By this split: the quality-checking part of Gate 2 (is it done right) is capability compensation and can be downgraded gradually on exam-score and miss-rate evidence; the responsibility-checking part (should it be done, who approved it) is task complexity and does not downgrade. The planned third verify/evaluator loop splits the same way: an evaluator checking quality can be automated; the responsibility layer keeps the human.

Third, skill authoring gets layers. Write the two kinds separately: capability paragraphs light, expecting deletion; task paragraphs hard, with the why attached. Review them separately too — an expired capability paragraph is normal wear, a changed task paragraph is a big deal. This extends the 2026-12-29 judgment that capability skills will shrink while constraint skills will not; this note adds the taxonomy under that judgment.

## Landing status

The three-question test has entered the easy-helix TODO candidates and the skill-writing checklist (2027-01-01, confirmed by the owner), to be discussed together with the third verify loop and steps-first candidates at design time. Candidate, not committed.
