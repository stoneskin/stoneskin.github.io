# Too Many Tools: Dynamic List, Allowlist Runner, or Code Mode

[← Back to index](index.html) · [中文版](./tool-list-vs-code-mode-note.md)

Personal notes after reading Cloudflare's "Code Mode" and Anthropic's "Code execution with MCP" (learning list #108). Conclusion first: no approach is universally right; pick what fits your needs. These two posts will not change what I do — not because they are bad, but because I already route around the problem they solve.

## Two problems, not one

Shrinking many MCP servers and tools into little context and token cost is the shared goal. Split apart, it is two problems:

- **Too many definitions**: thousands of endpoint definitions stuffed into context before any work happens.
- **Too much intermediate data**: one tool call at a time, every result passing through the model, many round trips.

Code Mode has the model write code that calls APIs, executed in a sandbox in bulk, returning only results. That is fine in principle — writing code to drive an API is something I like and have done. But generating a throwaway program per task is unnecessary: generation itself burns tokens, plus sandbox isolation and debugging, and it is not exactly real-time. When data volume is small, it costs more than it saves. I do not lean toward Code Mode, mainly on cost.

## My answer one: a dynamic list instead of a fixed list

Too many definitions has a simple fix: do not define that many. Use query and search to get the MCP list or tool list relevant to the need before use, inject that into context, and let the model choose which to call.

A fixed full list becomes an on-demand retrieved list; context only ever holds the few tools relevant right now. Plenty of people are doing this.

## My answer two: an allowlist runner, narrowed at the source

PingPilot defines an action runner. My list is not long, and for production safety I never reached the point of giving the AI everything. The AI only needs to know one list; everything safety-related is isolated behind it, and I expose only what I want it to use.

This runs opposite to the other two: Code Mode and dynamic lists compress after exposing a lot; a runner never exposes it in the first place. Narrow the surface and the context problem shrinks on its own, with credentials and write approvals behind the runner, never near the model.

## When MCP is worth writing

If something of mine becomes an MCP server, it must serve many consumers, ideally public — otherwise there is no reason to expose it and maintain another protocol layer. Calling someone else's public MCP is the reverse: free ecosystem.

## One line

Every problem has a solution. Choose by three things: how large the tool surface is, how much intermediate data flows, and whether the exposed surface can be narrowed first. The first two pick the compression scheme; the third decides whether you need one.
