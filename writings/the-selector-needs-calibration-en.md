# The Selector Needs Calibration Too

[← Back to home](../index.md)

*2026-12-31 · [中文版](./the-selector-needs-calibration-zh.md)*

Recording every AI decision is not governance. Evidence piled into a mountain that nobody reads and nobody can act on is archiving.

A governance chain needs all four links: decision behavior, evidence, a risk signal, selective review, and finally an authorized action — the reviewer can accept, return, correct, or escalate. A system where the reviewer can only click approve is not governance. It is a rubber stamp.

Hidden in that chain is a role that is easy to miss: the selector that decides which item gets checked and which gets stopped. The selector is itself a judge. Leave it uncalibrated and more evidence plus stricter gates only hide the misses better.

How do you calibrate it? The same way as any judge: hold out a set of expert-labeled real cases and compute TPR and TNR, not agreement. When failures are rare, a selector that waves everything through still shows beautiful agreement while catching nothing it should have stopped. Missed escalations and false escalations must be measured separately — one is risk, the other is cost, and blending them into a single accuracy number hides both.

Metrics also need four states: captured (entered the system), selected (picked by a signal), assessed (actually reviewed), acted-on (an authorized action happened). The drops between those states are the real water level of governance; total evidence volume is not. Periodically sample the low-risk auto-passed cases and re-review them to see whether the selector systematically misses a whole class — that is error analysis at the selector layer.

The floor, meanwhile, does not go in configuration: locks on irreversible actions are hard-coded in deterministic code, ahead of every config and mode, and denied always beats allowed. The model gets zero adjudication authority, permissions are least-needed by role, and checks sit only at the most critical place.

In one line: recording is not governance, and neither is a gate. Governance is a calibrated selector, a measurable miss rate, and a reviewer who can actually dispose of the case.
