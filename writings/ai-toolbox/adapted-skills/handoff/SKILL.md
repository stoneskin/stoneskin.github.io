---
name: handoff
description: "交接：把当前会话压缩成交接文档，让下一个会话、另一个 agent 或另一台机器接得上。用户说“交接 / handoff / 换个会话继续 / 收工写个交接”时使用。Compact the current conversation into a handoff document for a fresh agent: state with evidence, decisions, open questions, next step, and which skills and rules to load next."
argument-hint: "下一个会话要做什么？ / What will the next session be used for?"
disable-model-invocation: true
---

<!-- 吸收重写自 mattpocock/skills@bbadaa6 (skills/productivity/handoff, MIT, Copyright (c) 2026 Matt Pocock)。保留其三个核心设计：存到工作区之外、末尾点名下一个 skill、不复述已有产物并脱敏；其余按 Stone 的规矩重写。 -->

# handoff（交接）

把当前会话写成一份交接文档，下一个会话读它就能接着干，不用重新猜该加载什么、哪些做完了、哪些没验证。

## 步骤

1. **先查现状，再下笔**（`fresh-check-first`）：当前分支、`git status`、未推送的提交、相关 PR 的状态，现查，不凭记忆。会话里提过但没核对的，写成“未核实”。
2. **写文档，按这个顺序：**
   - **一句话**：任务是什么、为什么做。
   - **现状**：做完了什么、卡在哪。凡写“做完 / 验证过 / 已核对”，同一处附证据（命令输出、文件路径、PR 链接、commit）；没证据的写成“未验证”，并写明还差什么（`evidence-with-claim`、`done-means-verified`）。
   - **决定**：一条一行，带理由；被否决的做法也写，免得下个会话重新走一遍。
   - **未决问题**：由 Stone 定的事，列成问题；下个会话不许自作主张（`ask-before-guess`）。
   - **下一步**：第一件事做什么，给确切的命令或文件。
   - **相关产物**：只写路径、链接、PR、commit，不复述内容。已在 spec、计划、ADR、issue、commit、diff 里的东西，引用即可。
   - **建议加载的 skill 与规矩**（必写，放在末尾）：只写名字，名字即调用接口，每个配一句为什么。
     - **skill**：点名前先确认它真的装在这台机器上（看用户级 skills 目录，以及仓库的 `.github/skills/`、`.agents/skills/`），没有的不写。例如 `doc-probe`（需求有歧义时先问）。
     - **规矩**：规矩名不是 skill，接手方可能没有加载这条规矩，所以每个名字后面都附一句话说明含义，不要只丢一个名字。例如 `surgical-edits`（只动相关的行，不顺手重构）。
3. **脱敏**：API key、密码、token、个人信息一律不写。按“这份文档会被别人读到”来写。
4. **保存位置：**
   - 完整文档放系统临时目录（`$TMPDIR`，否则 `/tmp`；Windows 用 `%TEMP%`），**不放工作区**，免得被提交。文件名 `handoff-<日期>-<主题>.md`。
   - 如果 open-memex 可用（有 `memory_workingstate` 工具），再写一条简版工作状态：任务摘要、打开的文件、最后的命令、现状、下一步，一屏以内，并在里面写上完整文档的路径。它是草稿性质，不进检索。
5. **参数**：用户给了参数，就当作下一个会话的重点，按它裁剪。有些客户端里 `/handoff` 后面的文字可能传不到，所以**没收到参数时不要停下追问**：按会话内容推断重点，写在开头那一句话里，并标明“重点未指定，按会话推断”。
6. **收尾**：告诉用户文档路径，并给一句下一个会话的开场白，格式是“读 `<路径>`，先加载 `<skills>`”。

## 不做

- 不把对话原样搬进去；交接是压缩，不是转录。
- 不替下一个会话做决定。
- 不把文档写进工作区、不提交、不推送。

## 完成标准

- [ ] 末尾有“建议加载的 skill 与规矩”；点名的 skill 都已确认装在本机，每个规矩名后面都附了一句话含义
- [ ] 每个“已验证”都带证据，其余标成“未验证”
- [ ] 未决问题单列，没有被写成既定事实
- [ ] 没有密钥或个人信息
- [ ] 文档在工作区之外，路径已告诉用户
