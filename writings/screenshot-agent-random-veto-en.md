# Building a Screenshot-Only Game Agent

*An eval harness experiment — board-reading accuracy across 17 models, and an agent that plays chess*

[← Home](../index.md)

*2026-12-26 · [Chinese Version](./screenshot-agent-random-veto-zh.md)*

![Chess eval change against a weak engine, from negative in Phase 5 to positive in Phase 6](./screenshot-agent-chess-phase6-eval.png)

The owner built an agent that plays games from screenshots
only, to measure harness engineering: what the model sees,
how it is asked to think, and which model it is — three axes,
one variable changed at a time. Two days, six phases, and
two games later, the conclusions are clearer than expected:
**board reading is a model-generation problem, legality is a
structure problem, and strategy posture is not a model-size
problem.** Random moves won for two days. What finally
flipped the score was a deterministic veto, a legal-move
list, and a current mid-tier model that reads the board
perfectly for 0.19 cents a step.

The full report and raw data live in a private repo. Numbers
here follow the same protocol: 2048 from a fixed start,
50 steps, N=10 per cell, the game's own oracle score; chess
from 6 fixed positions, 30-ply cap, depth-2 engine eval
change in centipawns (capped at ±1000). Decisions see
screenshots only; DOM and engine are used only at the bench
ends, to set up positions and to judge. Uncertainty is a
bootstrap 95% confidence interval on the mean.

## Lesson one: random beat every LLM configuration

In the first 50 steps of 2048 the board is sparse, almost
any direction moves tiles and often merges them, and the
score only goes up. Seeded random play explores broadly,
wastes no step, and never misreads the board. The model
lives in two directions — big tile in the top-left corner,
so it keeps pressing up and left, into the wall: 23% of its
steps are no-ops. Random averaged 276.4 [246, 310]; the
best LLM cell at the time managed 214.8, intervals apart.

Axis by axis: **input won.** Cropping the screenshot to the
board region raised the mean 182.4 → 214.8 and cut
inconsistent board reads to about a quarter (0.376 → 0.098).
**The strategy prompt backfired:** asking the model to
evaluate all four directions first made 8 of 10 runs fail to
produce parseable JSON, mean 104.0 — on a small model,
prompt complexity and output-format reliability compete for
the same capacity. **Scaling the model did nothing:** a
rented 235B online model (30x the local 8B) via
[OpenRouter](https://openrouter.ai/) read the board almost
perfectly (inconsistent reads 9.8% → 1.2%) and still averaged
200.0, losing to random; at 200 steps random scored 1443
against its 886, and it reported itself stuck early in three
of five runs. The bottleneck was not perception and not
model size. It was strategy posture.

![Oracle mean and 95% CI per variant](./screenshot-agent-effect-size.png)

## The veto: what prompts cannot persuade, structure can block

The guardrail simulates all four directions from the model's
own board read (never the DOM truth). When the chosen move
changes nothing on that read, the code says so and asks the
model to re-choose among legal moves — at most twice per
step, and the code never picks. It intercepted 18% of steps,
the model re-chose legally 96% of the time, executed no-ops
collapsed from 0.231 to 0.004, and the mean reached 302.0 —
the first LLM cell above random on mean. The control, a
short prompt plus one explicit corner-strategy sentence,
reached only 228.8 with the no-op rate unmoved. Knowing and
doing-it-every-step are different things: prompts govern the
first, guardrails the second.

Honest accounting: the pre-registered bar was mean above
random **and** a non-overlapping CI. The second half was not
met, even after a confirmation batch (guardrail pooled N=30:
330.7 [309, 353]; fresh random N=30: 296.7 [274, 319]).
"Beats random" in 2048 is a mean statement, not yet a CI
statement.

## A game random cannot win, and a harder crash

2048 has a flaw as a testbed: random makes progress there.
Chess does not. The second scenario: a self-built board
page, mouse-click output, a built-in weak engine (depth 1,
25% seeded blunders), 6 fixed positions. The smoke test
broke the premise first: the local 8B read 0.37 of squares
correctly, the online 235B 0.51, and both hallucinated the
starting position onto real boards. Reading 2048 is reading
16 numbers; reading chess is identifying 64 squares times
12 piece types. The perception difficulty is not the same
order.

Pure-screenshot chess (memory-off) scored -712cp of eval
change, worse than random legal moves (-619cp): in 14.1 of
its 15 moves per game it exhausted re-choices and fell back
to a random legal move — random with extra steps. Adding a
state tracker (exact position rebuilt from setup plus move
history) raised it to -575cp, but the model still proposed
23.6 illegal moves per game. Knowing the rules and executing
them are different things.

## Measure reading on its own first

So reading was split out and benchmarked alone: 3 positions,
the same screenshots, FEN output only, 17 models from
flagship to cheapest tier.

![Chess board-reading accuracy vs cost per read](./screenshot-agent-reading-accuracy-cost.png)

Current flagship and mid-tier models read perfectly (6/6
boards exact); the price floor is gpt-6.2-sol at $0.0019 per
read. No cheap tier was exact, but their failures were
mostly **output reliability** — empty completions from token
caps, FEN rows off by one square — not perception: two cheap
models were exact 5/6, perfect whenever the format survived.
The old 0.37/0.51 numbers came from a different protocol
(board plus move plus plan in one output); the same 235B
reading FEN only scores 0.823, 0/6 exact. Part of the old gap
was multi-task output burden; the generation gap is real.
Caveat: letter discs with coordinate labels are a friendly
rendering. Real piece glyphs, no labels, and smaller boards
are untested.

## Split the stack: one model reads, another reasons

Perception fixed on the perfect mid-tier reader, reasoning
given the FEN plus the legal-move list, 8 models compared:
5 were legal 12/12, and every failure was output truncation,
not an illegal choice. Move quality (regret against the
oracle's best legal move) ran 54.5–107.5cp, far below random
legal moves at 158.7cp. A single model going straight from
screenshot to move tied the split (regret 73.3 vs 73.8):
**the split buys independently replaceable layers, not
accuracy** — and replaceability is what lets each layer be
measured and chosen on its own.

Assembled into full games — perception reading real
screenshots every ply, two reasoning candidates, 18 games
each against the same weak engine — eval change flipped from
about -600cp in Phase 5 to +723cp [491, 929] for qwen4-max
and +816cp [613, 987] for gpt-6.3-astra, far past the
pre-registered line (CI clear of random). Perception was
exact on all 457 reads across 36 games. The two reasoning
models are within noise of each other on strength and far
apart operationally: astra is 8.5x faster, 2.4x cheaper, and
never truncated, about $0.10 a game.

Honest accounting: the opponent is a deliberately weak
beginner engine and the oracle caps at ±1000cp. This proves
the stack plays coherent, legal chess that beats a weak
engine. It does not prove strong chess. The rendering is
still letter discs with coordinate labels.

## Five conclusions

1. **Reading is a model-generation problem.** Old and small
   models score 0.37–0.82; a current mid-tier model is exact
   at $0.0019 a read. Waiting for better models has already
   worked at the perception layer.
2. **Legality is a structure problem.** Vetoing provable
   waste and handing over the legal-move list are the same
   move in two games; what prompts cannot persuade, structure
   can block.
3. **Strategy posture is not a model-size problem.** The
   235B lost to random the same way the 8B did; deleting
   provable waste is where the points were.
4. **The split buys replaceability.** Perception and
   reasoning measured and swapped separately; the split
   itself adds about zero.
5. **Cheap-tier failure is output reliability.** Truncation
   is the new bottleneck signature, from the reading layer
   through to reasoning.

Untested boundaries: real piece glyphs and no coordinate
labels, stronger engine tiers to find where the stack breaks,
the local-model route (the 0.37 reader is still there; how
much can structure cover?), and the 2048 veto ladder above
the first rung. Where the boundary sits is worth measuring
rung by rung — that is what an eval harness is for: not
proving the agent can play, but pricing each layer.

Method notes: 2048 at [classic.play2048.co](https://classic.play2048.co/);
the local model runs via [Ollama](https://ollama.com/) on a
16GB GPU; online models via [OpenRouter](https://openrouter.ai/).
Failures — parse errors, empty reads, truncations, self-reported
stuck — are recorded, never cleaned up. Cost and wall-clock
time per phase are in the report.
