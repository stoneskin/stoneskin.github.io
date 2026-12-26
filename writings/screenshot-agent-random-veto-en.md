# Random Kept Winning, Until I Gave the Code a Veto

[← Back to home](../index.md)

*2026-12-26 · [Chinese Version](./screenshot-agent-random-veto-zh.md)*

![Mean oracle score per variant with 95% confidence intervals](./screenshot-agent-effect-size.png)

I built an agent that plays 2048 from screenshots only. The point
was never the game — it was measuring harness engineering: what
the model sees, how we ask it to think, and which model it is,
one variable at a time. The first lesson stung: **seeded random
moves beat every LLM configuration**. Then I rented a model 30x
bigger online. It lost too. What finally worked was not a bigger
model or a better prompt, but a dumb piece of structure: a
code-level veto on provably useless moves, asking the model to
choose again.

This is the guided version of four experiment phases. The full
report and raw data live in a private repo; the numbers here use
one consistent protocol: fixed start board, 50 steps, N=10 runs
per cell, score read from the game itself at the end of each run
(the oracle — decisions see screenshots only), uncertainty as a
bootstrap 95% confidence interval on the mean.

## Why random wins

In the first 50 steps of 2048 the board is sparse: almost any
direction moves tiles and often merges them, and the score only
goes up. Random presses all four directions, explores broadly,
wastes no steps, and never misreads the board. The model lives
in two directions — big tile in the top-left, so it keeps
pressing Up and Left, even into the wall. In the clip
configuration, 500 moves split Up 330, Left 103, Right 57,
Down 10; 23% of steps were no-ops: pressed, board unchanged.
Weak strategy plus reading errors plus wasted steps loses, at a
short horizon, to no strategy and no reading at all. Random
averaged 276.4 [246, 310]; the best LLM cell at the time was
214.8, intervals disjoint.

## Three axes, measured one at a time

**The input axis won.** Cropping the screenshot from the full
page to the board region raised the mean from 182.4 to 214.8
(+18%, intervals touching at the edges, so the score effect is
suggestive). The process metrics are the strong evidence:
inconsistent board reads fell to about a quarter (0.376 to
0.098), empty reads went 6 to 1, variance shrank a lot. Fix what
the model sees before fixing how it thinks — the cheapest change
was the only one that helped, and it helped by making the model
read the board correctly, not by making it smarter.

**The strategy prompt backfired.** Asking the model to evaluate
all four directions before moving produced unparseable JSON in 8
of 10 runs, doubled the runtime, and scored 104.0. On a small
model, prompt complexity and output-format reliability compete
for the same limited capacity.

**A weaker model hurt badly; a bigger one did not help.**
Swapping down to `qwen2.5vl:7b` left 32.0, with 7 of 10 runs
declaring themselves stuck early. Scaling up does not fit a
16GB GPU, so I rented the same family's 235B model via
[OpenRouter](https://openrouter.ai/) — the local 8B scaled
30x — same prompt, same crop, same start. Board reading became
near-perfect (inconsistent reads 9.8% to 1.2%) and the mean was
200.0: still below random, no better than the local 8B. The
long-horizon hypothesis got its test too, at 200 steps: random
1443, online model 886, with the model declaring itself stuck
early in three of five runs. The bottleneck is not perception
and not model size; it is strategy posture — left-leaning,
no-op rate 0.22-0.37, giving up early. The whole phase cost
$0.41.

![Process metrics per variant: no-op rate, inconsistent reads, empty reads, runtime](./screenshot-agent-process-metrics.png)

## The veto: what prompts cannot talk the model out of, structure can block

Phase 4 tested strategy structure. The guardrail simulates all
four directions from the model's own board read — never DOM
truth. When the chosen move changes nothing on that read, the
code says so and asks the model to re-choose from the legal
moves (cap two re-choices per step; the code never picks).

| Cell | Mean | 95% CI | No-op rate |
|---|---:|---|---:|
| guardrail | 302.0 | [278, 328] | 0.004 |
| guardrail-stuck | 346.4 | [302, 386] | 0.006 |
| corner-prompt | 228.8 | [210, 248] | 0.247 |
| clip (Phase 2) | 214.8 | [196, 235] | 0.231 |
| random (Phase 2) | 276.4 | [246, 310] | -- |

It intercepted 18% of steps, the model re-chose legally 96% of
the time, and the executed no-op rate collapsed from 0.231 to
0.004. The mean rose 41% over clip — the first LLM cells in
four phases to outscore random on mean. The control,
corner-prompt (a short prompt plus one explicit corner-strategy
sentence), reached only 228.8 with the no-op rate unmoved:
knowing and doing-every-step are different things. Prompts
govern the first; guardrails govern the second.

Honest accounting: the pre-registered bar was mean above random
**and** disjoint confidence intervals. The second half was not
met — both guardrail intervals still overlap random's, including
after a confirmation batch (pooled guardrail N=30: 330.7
[309, 353]; fresh random N=30: 296.7 [274, 319]). "Beats random"
is a mean statement today, not yet a CI statement. And
guardrail-stuck never fired (the local model never declares
stuck within 50 steps), so that cell is a replicate of
guardrail; the 44-point gap between the two cells is a handy
calibration of how wide N=10 noise really is.

## Where this lesson travels

The model is a probabilistic proposer; the guardrail is a
deterministic veto. Proposing can rely on intelligence. Vetoing
provably wrong actions should rely on structure — it does not
need to know which move is best, only to prove this one is
useless. With 18% of steps intercepted and every executed move
still model-chosen, this is code vetoing, not code playing; the
score gained per interception is the price of the model's
posture, made visible.

Next candidates: a corner-breaking veto (the next class of
provable waste), larger N to settle the CI question, and a
second game for generalization. Climbing the veto ladder further
— ranking moves by an evaluation function, then code picking
outright — would raise the score again, but at some rung it
stops measuring an agent. Where that boundary sits is worth
measuring one rung at a time.

Method notes: the game is
[classic.play2048.co](https://classic.play2048.co/); the local
model is `qwen3-vl:8b-instruct` served by
[Ollama](https://ollama.com/) on a 16GB GPU; the fixed start is
injected via localStorage, the oracle reads the DOM only at the
bench ends, and the decision path is screenshots only; failures
(parse errors, empty reads, self-declared stuck) are recorded,
not cleaned away.
