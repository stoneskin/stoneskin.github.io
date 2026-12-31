# The Gate Governs Projects; the Exam Governs the Gate

[← Back to home](../index.md)

*2026-12-31 · [中文版](./gate-governs-projects-exam-governs-the-gate-zh.md)*

My agentic SDLC loop (easy-helix) has two gates: Gate 1 sets direction, Gate 2 reviews at stage boundaries, and in between the agent pushes on its own while the human corrects whenever needed. The gates govern project quality.

But a gate is itself a skill text, and skill texts degrade as you edit them: rules accumulate, context cost rises, and nobody can measure whether the effect improved. The protocol already said a change that fails the frozen eval is not kept — but with no execution tool, that was a paper gate.

Now there is an exam runner: 17 frozen cases, three arms per case — current version, changed version, and a no-skill control. Each arm runs multiple times; the examinee sees only the prompt, the judge sees the scoring rubric plus anonymized answers, and arm names never enter the judge prompt. The changed arm's median must beat the current arm's median by more than the current arm's IQR to count as a real improvement. That guards against noise impersonating progress: with small samples, two identical arms can differ by a full point.

Three effects. Anti-degradation: a bad skill edit shows up in numbers immediately. Anti-bloat: every rule must prove it earns back its context cost, or it gets deleted. Indirect effect: the more accurate the loop itself, the less rework in the projects it runs.

Triggering comes in three tiers. Manual now: propose a run when editing the skill, human nods. Next, semi-automatic CI: any PR touching skill files runs the exam and posts the verdict on the PR, no matter who or what made the edit. The endgame is the exam as the brake on agent self-evolution: fail the frozen set and the change rolls back automatically. Manual first, because the judge itself is not yet calibrated — until the referee is trustworthy, do not hand the brake to automation.

In one line: the gate governs projects; the exam governs the gate.
