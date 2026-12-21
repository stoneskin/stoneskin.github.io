# Agent 机制词表

[← 返回学习清单目录](./index.md) · [English](./agent-mechanisms-glossary-en.md)

给命名机制留的参考页：外面流传的 agent 工程机制名字，逐条记下中英名、一句话、出处，并对上我自己的规矩或系统（有则写，无则标"暂无对应"）。用途是写作、跟人聊时有现成的词，也看清哪些机制自己已经在跑、哪些还没碰。

**首批 24 条**出自大神王（@dashen_wang）2026-12-13 的 X 帖。原帖：https://x.com/dashen_wang/status/2132111683413815587

## 迭代与评测

- **狗粮循环（Dogfooding Loop）** — 让 agent 自己开发、自己使用、自己找毛病、自己修，循环往复。对应：thinktank 自评审、open-memex 自用迭代。
- **盲测（Blind Testing）** — 另外开一群不知情的 agent 去体验产品，看能骂出多少问题。对应：学习清单 #90 Thorsten Ball 的 eval agentic knowledge（五只盲 agent 对照组/实验组测 AGENTS.md 和 skill 有没有被用）。
- **双生机制（Twin Agents）** — 一个负责干活，一个专门负责挑刺。对应：thinktank 陪审团、graded-review（互审按风险分级）。
- **影子运行（Shadow Mode）** — 新旧系统同时跑，偷偷观察新系统的表现，先别让它碰正式业务。对应：生产 agent 的 shadow mode 与 autonomy 分级（只读观察 → 抽查 → 放行）。
- **新鲜上下文（Fresh Context）** — 找一个什么都不知道的新 agent 进来，重新审视整个项目。对应：fresh-eyes（重要评审换眼睛）。
- **反例驱动（Counterexample-driven）** — 别证明你是对的，想尽办法证明你是错的。对应：red-team-opinions（先 steelman 对立面）、attack-the-premise（攻击前提）。
- **证据驱动验收（Evidence-based Acceptance）** — 少说做完了，日志、截图、测试结果拿出来。对应：evidence-with-claim、verify-independent、given-when-then（验收标准写死）。
- **任务重放（Task Replay）** — 把失败现场记录下来，反复重跑，研究到底是怎么翻车的。对应：incident-to-eval（失败变考题）、run-logs（运行留日志）。

## 可靠性与容错

- **看门狗（Watchdog）** — 专门盯着其他 agent，谁卡死了、谁摸鱼了、谁跑偏了，及时处理。对应：定时哨兵与版本过期哨兵（cron 检查、只报有变化）。
- **事件锁（Event Lock）** — 防止一群 agent 抢着干同一件事，最后互相把代码覆盖了。对应：暂无直接对应；多 agent 并发目前靠分支隔离 + stack-on-open-pr。
- **故障注入（Fault Injection）** — 故意断网、杀进程、弄挂 API，看系统能不能自己救回来。对应：部分对应生产 agent 的对抗评测集（红队）；真注入未做。
- **幂等性（Idempotency）** — 同一件事执行一百遍，也别产生一百份重复结果。对应：学习清单 #89 对照里的幂等键与重试幂等；推送工具的 tree MATCH 校验。
- **检查点恢复（Checkpoint Recovery）** — 机器重启、模型挂掉、额度用完，换个模型还能接着干。对应：open-memex 候选池与 session 持久化、TODO.md 跨会话状态。
- **无进展熔断（No-progress Circuit Breaker）** — 连续几轮毫无进展，赶紧换人、换模型、换思路，别硬烧 token。对应：token-circuit-breaker（空转熔断）、review-round-cap（互审不超 3 轮）。
- **确定性门禁（Deterministic Gate）** — 有些规矩直接写死在程序里，不跟大模型商量。对应：约束下沉（能进 Lint/类型/钩子的不进 MD）；生产 agent 的 Action Runner 确定性执行、Analyzer 只读。

## 能力与协作

- **能力发现（Capability Discovery）** — 干活之前先看看家里有什么工具，别天天发明轮子。对应：skill-discovery-first（先搜 skill 目录）、simplest-first（先找类似的借鉴）。
- **能力沉淀（Capability Accumulation）** — 解决过的问题尽量封装成 Skill、MCP、API，下次直接调用。对应：custom skill 体系、one-sentence-to-lint（反复的坑一句话进 Lint）。
- **异构协作（Heterogeneous Collaboration）** — 聪明的、便宜的、跑得快的模型混在一起，各干各的。对应：thinktank 多模型分工（cheap 档 panel + judge）、opencode-fuse。
- **图谱的图谱（Graph of Graphs）** — 让知识图谱参与管理自身的开发和迭代。对应：暂无直接对应；graphify 是确定性图层，未做到自管理。

- **循环待办（Loop Backlog）** — 把 agent loop 从代码变成数据：当前 instruction（in progress）与已完成清单（done，带结果）存在 backlog 里，每条走 Start→Run→Finish，Start 与 Run 之间的间隙供人批准改写、别的 agent 接管、进程重启恢复。对应：easy-helix Gate（批准间隙）、生产 agent 审批分级、断点反馈、handoff 交接；代价是一致性义务——同时一条 in progress、started 未 finished 的恢复、多方写同一 loop 的协调。出处：Mijuraaa《Loop Backlog – Design Patterns for AI Agents》2026-12-20 https://x.com/Mijuraaa/status/2134754860369076294 （原名 Loop Breakpoint，相关 pattern：HITL、Loop Handoff）。

## 组织与治理

- **组织即代码（Organization as Code）** — 把岗位、职责、权限和协作关系写成可执行的代码。对应：AGENTS.md 规矩集 + easy-helix kit（rules/skills 可安装）。
- **组织宪章（Organizational Constitution）** — 给一群 agent 搞一部自己的宪法。对应：AGENTS.md 原则索引、生产 agent 的信任层设计。
- **权力分离（Separation of Powers）** — 开发、监督、审批、验收分别交给不同的 agent。对应：生产 agent 的 Analyzer（只读）/ Action Runner（确定性）/ Verifier 分离；driver-owns-it（谁 drive 谁负责）。
- **组织涌现（Organizational Emergence）** — 不提前安排所有岗位，看 agent 群能不能自己形成有效的组织结构。对应：未做，观察项。
- **经济闭环（Economic Feedback Loop）** — 给 agent 一笔启动预算，研究它能不能挣回自己的 token 钱。对应：部分对应交易模拟盘实验（固定名义本金、先验证再实盘）；真经济闭环未做。

## 概念分法

- **Harness 三义（时间 / 空间 / 交互 Scalability）** — 同一个 harness engineering，三家讲的不是同一件事：Anthropic 讲运行时纠偏，一个 agent 连跑几小时不跑偏不掉质量（时间 scalability，学习清单 #59）；Cursor 讲协调架构，几百个 agent 并行分工收敛（空间 scalability）；OpenAI 讲环境设计，让人最少介入 steer 大量 agent（交互 scalability，学习清单 #58）。读 harness 文章先问它在解决时间、空间还是交互的问题，一篇归位一篇。四条共识：人的核心工作变成设计 agent 的工作环境；知识版本化放 repo，agent 看不到的知识等于不存在；约束比指令有效；完美主义是吞吐量的敌人。对应：约束下沉、知识放 repo 已在执行；三分法用作读文章的归位地图。出处：7K船长 2026-12-14 X 帖 https://x.com/77moscrol/status/2132303494803870137 （对应关系为作者据原文整理，非三家官方划分）。

## 变更记录

- **2026-12-21**：加「循环待办（Loop Backlog）」一条（Mijuraaa 2026-12-20 pattern 文章），归能力与协作组。
- **2026-12-14**：建页上站，首批 24 条（大神王 2026-12-13 X 帖）+ 概念分法 Harness 三义一条（7K船长 2026-12-14 X 帖）。按迭代与评测 / 可靠性与容错 / 能力与协作 / 组织与治理四组排，每条对上我自己的规矩或系统，无对应者标明。
