# Gate 管项目，exam 管 Gate

[← 返回首页](../index.md)

*2026-12-31 · [English Version](./gate-governs-projects-exam-governs-the-gate-en.md)*

我的 agentic SDLC loop（easy-helix）有两个 Gate：Gate 1 定方向，Gate 2 阶段验收，中间 agent 自行推进、人随时纠偏。Gate 管的是项目质量。

但 Gate 本身是一份 skill 文本，改着改着会变差：规则越加越多，context 成本涨，效果却没人量得清。以前协议写了"过不了冻结 eval 不保留"，却没有执行工具，等于纸面 gate。

现在补了 exam runner：17 道冻结考题，每题三臂——现行版、改版、无 skill 对照。每臂跑多次，考生只看题面，judge 看评分标准加匿名答案打分，arm 名永不进 judge prompt。改版的 median 必须超过现行版、且差值大于现行版的 IQR，才算真提升。防的是噪声冒充进步：同文件两臂小样本分数能差出满格。

影响三层。防退化：skill 改坏数字立刻暴露。防臃肿：每条规则要证明值回 context 成本，无提升就删。间接效应：loop 本身越准，跑的项目返工越少。

触发分三档：现在手动，改 skill 时提议跑、人点头；下一档 CI 半自动，PR 动了 skill 文件就自动跑、verdict 贴 PR，谁改都一样；终局是 agent 自我进化时 exam 当刹车，过不了自动回滚。先手动，因为 judge 本身还没校准——裁判可信之前，不把刹车交给自动化。

一句话：Gate 管项目，exam 管 Gate。
