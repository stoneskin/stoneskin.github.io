# What My Agent System Looks Like

[← Back to home](../index.md)

*2026-12-31 · [中文版](./my-agent-system-map-zh.md)*

Build enough things and they scatter first; then you govern the scatter. I split my AI system into three classes, because each follows a different principle and mixing them is where the mess starts.

## 1. Portable: concentrate into repos

Products and tools that can be public or handed to someone else all live in repos, go through branch plus draft PR, and count as delivered only once pushed. This class includes a local-first memory layer for coding agents, an agentic SDLC loop (easy-helix), a public shelf of agent skills, a multi-model deliberation tool, and a screenshot-driven eval harness. The common thread: the mechanism is portable. Change the person or the project and the shape still holds.

## 2. Mine only: never in a public repo

Rules, memory, learning state, personal judgment — these belong scattered locally; forcing them together would leak them. They are found through an index, not loaded wholesale. The principle: files are the source of truth, memory keeps only pointers; teach-backs and personal insights land in files the same turn, never as chat-only orphans.

## 3. Process: strung together by scheduling

Scheduled checks, a nightly two-item learning push, adoption revisits, a weekly rule-retirement sweep. One entry point, every output leaves a trace. The value of process is not any single run; it is the repetition. The process never ends; progress comes from cycling.

## Known gaps

Listed honestly: mining my own correction history (rejected answers are the best labeled data, and I have not systematized it), memory visualization, offline consolidation, and judge calibration. Writing the gaps down is how you know where to build next.

In one line: concentrate the portable, index the private, schedule the process. Scatter is not the disease. Having no map is.
