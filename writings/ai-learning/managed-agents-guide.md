# Anthropic《Scaling Managed Agents: Decoupling the brain from the hands》导读

［← 返回学习清单目录］(./index.md)

> **原文**：Anthropic，2026-04-08，[Scaling Managed Agents: Decoupling the brain from the hands](https://www.anthropic.com/research/managed-agents)
> **分级**：［对照正文］——开头 harness 假设过期、"Decouple the brain from the hands"、"The session is not Claude's context window" 三处值得对着原文读；"Don't adopt a pet" 与 "Many brains, many hands" 摘要即可，本页已写到能独立成立
> **编号**：第 101 份（组三 Harness 与课程）
> **口径提醒**：这是 Anthropic 讲自家托管服务 Managed Agents 架构的一手账，不是中立选型报告；TTFT 降幅等数字为 Anthropic 自报、无第三方复现。价值在接口划分的推理过程，不在"用不用他家服务"。

## 导读层

### 一句话结论

harness 里编码的每条假设都会随模型变强而过期，所以托管 agent 的正确形状不是把 session、harness、sandbox 塞进一个容器，而是把三者虚拟化成稳定接口——session 是 append-only 事件日志、harness 是无状态的调用循环、sandbox 是可随时重建的执行环境——接口对形状表态、对实现不表态，各自独立失败、独立替换。

### 为什么值得看

1. **PingPilot 部署形态的官方对照**：hub 放 QA 还是 UAT、runner 只调预定 API 不持凭证，这些未定/已定的事，这篇给了 Anthropic 版的答案和理由——尤其是凭证结构性够不着 sandbox 那一节，几乎是 PingPilot runner 边界的理论版。
2. **easy-helix 假设分界**：Gate、检查清单里哪些是"假设模型做不到"、哪些是"假设人需要拍板"？前者随模型升级过期，后者不会。这条分界就是 easy-helix 2.0 三种 autonomy 模式、Gate 2 随成熟衰减的依据，原文用 context anxiety 给了实证。
3. **#99 的下文**：#99 讲模式怎么选（workflow vs agent），这篇讲选定的 agent 怎么托管、怎么随模型迭代而不推倒重来。#99 页面顶部的更新注记直接指向这里。
4. **操作系统类比可迁移**：process/file 抽象活过硬件换代，靠的是接口只承诺形状。给客户讲"为什么接口要这样划、实现可以换"，这是现成的叙事。

三个先想清楚的问题（精读层逐条对答案）：

1. harness 编码的假设为什么必然过期？怎么区分该拆的补丁和不该拆的安全墙？
2. session / harness / sandbox 三个接口各自保证什么、不保证什么？为什么"不保证"和"保证"一样重要？
3. 凭证为什么必须结构性地够不着 sandbox？窄 scope 为什么不够？

### 叙事主线

全文是一条"耦合的账单"：先立命题（harness 假设过期，context anxiety 例子）→ 给解法形状（虚拟化三组件，操作系统类比）→ 回顾旧设计为什么痛（单容器养宠物：故障丢 session、没法调试、连客户 VPC 爆假设）→ 解耦三刀（harness 离开容器、harness 崩溃恢复、凭证安全边界）→ session 与 context window 分家（日志持久、上下文组织推给 harness）→ 解耦的红利（多脑多手、TTFT 大降、手可以互传）→ 结论（meta-harness：对接口有主见，对具体 harness 无主见）。

读法：每节都问一句"这条接口承诺了什么、拒绝承诺什么"。全文的工程判断几乎全在拒绝承诺的那一半里。

### 怎么读

对照正文读三处：开头两段（假设过期 + context anxiety）、"Decouple the brain from the hands" 全节（解耦三刀，骨架所在）、"The session is not Claude's context window"（session 保证边界）。"Don't adopt a pet" 和 "Many brains, many hands" 摘要即可，结论本页已全；结论节 meta-harness 一段值得扫原文原句。

## 精读层

### 1. 命题：harness 编码的假设会过期

工程博客的贯穿线：harness 编码了"Claude 自己做不到什么"的假设，而这些假设随模型进步会过期（原文引 Sutton 的 bitter lesson 一脉，"go stale"）。

实证例子：Sonnet 4.5 感知到上下文上限临近时会提前收尾任务，俗称 **context anxiety（上下文焦虑）**；他们在 harness 里加了 context reset 对付它。同一套 harness 换到 Opus 4.5，行为消失，reset 成了纯死重（dead weight）。

推论：harness 必然持续演化，所以 Managed Agents 的设计目标是"一组能活过任何具体实现的接口——包括我们今天跑的这套"。

对照 easy-helix：这就是 Gate 2 衰减的机制版。补丁分两类——假设模型能力的（会过期，要定期拆，如 context reset、prompt 手把手）与假设人需要拍板/安全边界的（不过期，如不可逆动作审批、runner 边界）。拆错类的代价：把安全墙当补丁拆了出事，把死重当安全墙留着拖慢系统。#99 讲回时 Stone 的判断"模型变强就剥掉多余 harness"，这篇补了"剥什么、留什么"的判据。

### 2. 解法形状：虚拟化三组件［对照正文］

老问题：为"尚未想到的程序"设计系统。操作系统几十年前解过：把硬件虚拟化成 process、file 抽象，`read()` 不管对面是 1970 年代磁盘包还是现代 SSD，抽象稳定、实现自由换。

Managed Agents 同构，虚拟化 agent 的三组件：

- **session**：发生过的一切的 append-only 日志；
- **harness**：调用 Claude、把工具调用路由到基础设施的循环；
- **sandbox**：Claude 跑代码、改文件的执行环境。

关键句：**对接口的形状有主见，对接口后面跑什么没主见**（opinionated about the shape, not about what runs behind them）。任一组件可换实现而不惊动另外两个。

### 3. 旧设计为什么痛：别养宠物［摘要即可］

起点是单容器：session、harness、sandbox 同住一个容器。好处真实——文件编辑是直接 syscall、不用设计服务边界。

痛处是基础设施老问题 pets vs cattle：宠物有名有姓、精心照料、丢不起；牛可互换。单容器里服务器成了宠物：

- 容器挂了，session 就丢了；容器无响应，要把它"护理"回来。
- 护理 = 调试卡死的 session。唯一窗口是 WebSocket 事件流，但它分不清故障在哪——harness bug、事件流丢包、容器下线，长得一模一样。工程师只能进容器开 shell，而容器里常有用户数据，等于没法调试。
- harness 假设 Claude 干活的东西就在容器里。客户要连自己的 VPC 时，只能网络对等（peer）或把 harness 跑进客户环境——一个烘进 harness 的假设，换基础设施就爆。

一句话：耦合的代价不在性能，在故障定位、安全边界、部署形态三处同时被锁死。

### 4. 解耦三刀［对照正文］

解法：把"大脑"（Claude + harness）与"手"（sandbox 与执行动作的工具）、"session"（事件日志）解耦。每个成为对彼此少做假设的接口，各自独立失败、独立替换。

**第一刀：harness 离开容器。** harness 不再住容器里，它像调任何工具一样调容器：`execute(name, input) → string`。容器变 cattle：死了，harness 把失败当 tool-call error 抛回给 Claude；Claude 决定重试，就用标准配方重建一个：`provision({resources})`。不用再护理死容器。

**第二刀：harness 故障恢复。** harness 也变 cattle。session 日志在 harness 之外，harness 里没有任何东西需要活过崩溃：挂了，新 harness 用 `wake(sessionId)` 启动、`getSession(id)` 拿回事件日志、从最后一个事件续跑；循环中用 `emitEvent(id, event)` 往 session 写持久记录。无状态 + 日志外置 = 崩溃只是重启，不是丢进度。

**第三刀：安全边界。** 耦合设计里，Claude 生成的不可信代码与凭证同容器运行——prompt injection 只需说服 Claude 读自己的环境变量，拿到 token 后还能开新的、无限制的 session 扩散。窄 scope 是 obvious 的缓解，但它编码了"Claude 用不好有限 token"的假设，而 Claude 越来越聪明。**结构修法：token 永不让 sandbox 够得着。** 两种模式：

- 凭证与资源绑定：Git 用仓库 access token 在 sandbox 初始化时 clone 并织进本地 git remote，sandbox 内 push/pull 正常工作，agent 从不经手 token 本身；
- 凭证存 vault：自定义工具走 MCP，OAuth token 存安全 vault，Claude 经专用 proxy 调 MCP 工具，proxy 按 session 取凭证代发外部调用。**harness 本身也永远不知道凭证。**

对照 PingPilot：这正是"agent 只调 runner 预定 API、永不持凭证、永不直连 Ping API"的官方理论版。差别在落点：Anthropic 把凭证藏在 proxy/vault 后，PingPilot 把整个执行面收进确定性 Action Runner——后者更严，因为 Ping 的写操作不可逆程度更高。给客户/面试讲 runner 边界时，这节是背书：不是我们保守，是结构上 token 就不该在模型够得着的地方，窄 scope 只是把假设写小、不是消除假设。

### 5. session 不是 context window［对照正文］

长任务超 context window，标准解法全是不可逆取舍：compaction（摘要后丢原文）、memory tool（写文件跨 session 学习）、context trimming（删旧工具结果/思考块）。问题：没人知道未来轮次需要哪些 token，压掉的可能正是要用的；compaction 变换过的消息从窗口移除后，存没存决定了能不能找回。

Managed Agents 的分工：session 是活在 context window 之外的 context 对象，但不存 sandbox/REPL 里，而是持久存进 session 日志。接口 `getEvents()` 让大脑按位置切片 interrogate（盘问）上下文：从上次读到的地方续读、倒回某时刻前几条看前因、行动前重读相关段落。

取出的事件进窗口前可在 harness 里任意变换：为 prompt cache 命中率组织上下文、做各种 context engineering。**分离的理由**：没人能预测未来模型需要什么 context engineering，所以接口把上下文管理推给 harness，**只保证 session 持久、可盘问**。

这就是三接口"保证/不保证"的样板：session 保证 durability + interrogability，不保证组织方式；组织方式是 harness 的自由，也是 harness 随模型演化的空间。对照 open-memex：原始日志层（transcript/session log）与注入层（compaction 摘要/wake note）分家、原文永不删，正是同一判断；#94 记忆四层里 transcripts 是可检索事件日志，与这里 session 定位一致。

### 6. 解耦的红利：多脑多手［摘要即可］

**多脑。** 客户连自己 VPC 的诉求，解耦后假设自动消失。性能红利：耦合时每脑一容器，容器 provision 完才能推理，每个 session 预付全额启动成本（clone 仓库、起进程、拉事件），连永不碰 sandbox 的 session 也要等。死时间体现在 TTFT（time-to-first-token，接活到吐第一个 token 的等待，用户最能感知的延迟）。解耦后容器按需经工具调用 provision，不需要容器的 session 不等；编排层从 session 日志拉到待处理事件即可开始推理。Anthropic 自报：**p50 TTFT 降约 60%，p95 降 90% 以上**（自报口径，无独立复现）。扩多脑 = 起多个无状态 harness，需要时才连手。

**多手。** 每脑连多手，意味着 Claude 要推理多个执行环境、决定活派给谁——比单 shell 难的认知任务。早期模型做不到，所以从单容器起步；智能涨上来后单容器反成限制（容器一挂，它伸向的每只手状态全丢）。解耦后每只手统一成工具 `execute(name, input) → string`：支持任意自定义工具、任意 MCP server、自家工具；harness 不知道对面是容器、手机还是宝可梦模拟器；手不绑脑，脑之间可以互传手。

代价写明了：派活决策的认知负担转移到模型身上。解耦不是免费的，是把复杂度从基础设施搬进模型推理——模型够强才划算，这正是假设过期命题的另一面：今天搬不动的，模型升级后搬得动。

### 7. 结论：meta-harness

Managed Agents 是 meta-harness：对"Claude 未来需要什么具体 harness"无主见，提供能容纳许多 harness 的通用接口——Claude Code 是现成的好 harness，任务专用 harness 在窄域更强，都能装进来随智能匹配。对接口有主见的只有三件：Claude 需要操纵状态（session）、需要计算（sandbox）、需要扩到多脑多手；接口保证这三件能可靠、安全、长时运行，但对脑和手的数量与位置不做假设。

### 8. 接口保证边界表

| 接口 | 保证什么 | 不保证什么（推给谁） | 失败形态 |
|---|---|---|---|
| session | append-only 事件日志持久；`getEvents()` 按位置切片盘问；`emitEvent` 写入 | 上下文怎么组织、压缩、保 cache 命中（推给 harness） | 日志在 harness 外，harness 崩不丢 |
| harness | 调用循环 + 工具路由；无状态，`wake(sessionId)` 续跑 | 凭证（永远不知道）；执行环境细节 | cattle，崩了重启重读日志 |
| sandbox / 手 | `execute(name, input) → string` 统一形状；`provision({resources})` 标准重建 | token 可达性（结构性够不着）；对面是什么设备 | cattle，死了当 tool error 抛回模型 |
| 凭证 | 织进资源（git remote）或存 vault 经 proxy 代发 | —（不进 sandbox、不进 harness） | injection 读环境变量也拿不到 |

### 9. 与 Stone 主线的对照小结

- **PingPilot**：runner 边界 = 第三刀的加强版；Case Engine + session 持久化若已是"日志外置、执行器无状态"形状，与本文同构，值得对着第 4、5 节逐条核哪一层还耦合着（hub 放 QA/UAT 之争，本质是"手"的位置问题，接口划对了位置可换）。
- **easy-helix**：假设分界——假设模型的补丁定期拆（Gate 2 衰减、三种模式），假设人拍板与安全边界的不过期。context anxiety 是"补丁过期"的标准样本，incident-to-eval 时可引用。
- **open-memex**：session 日志 vs context window 分家 = 原始层永不删、注入层可重算；#94 四层记忆与本文 session 定位互证。
- **#99 / #102 / #106**：#99 选模式、#101 托管形状、#102 用 eval 证明 harness 改动真变好、#106 梯子讲每层修什么破什么。四篇连读是 Anthropic harness 世界观的完整链：选型 → 部署 → 验证 → 分层。
- **screenshot-agent**：Driver/Model/Memory 三层解耦与脑/手/session 同构；oracle 在 bench 两端、决策纯截图，等于凭证够不着 sandbox 的同款结构隔离。

### 10. 术语台账

- **harness**：模型之外的调用循环与脚手架；编码"模型做不到什么"的假设。
- **context anxiety**：模型感知上下文上限临近而提前收尾的行为（Sonnet 4.5 样本，Opus 4.5 消失）。
- **pets vs cattle**：宠物有名、丢不起、要护理；牛可互换、死了重建。解耦目标是让 harness 与 sandbox 都变 cattle。
- **session**：append-only 事件日志，活在 context window 之外，可按位置切片盘问。
- **meta-harness**：容纳许多具体 harness 的通用接口层；对接口有主见、对具体 harness 无主见。
- **TTFT**：time-to-first-token，接活到第一个响应 token 的等待。

### 11. 细读指引

对照正文时重点抠三处原句：开头 "harnesses encode assumptions about what Claude can't do on its own" 与 context anxiety 例子；第三刀 "make sure the tokens are never reachable from the sandbox" 及窄 scope 为什么不够的推理；第 5 节 "only guarantee that the session is durable and available for interrogation"——保证清单越短，接口活得越久。讲回时能讲清三问（假设过期判据、三接口保证边界、凭证结构隔离）加一处 PingPilot 对照，即算过关。

### Stone 的讲回判断（2026-12-26，据记录转述）

讲回清账时 Stone 的判断：brain/hands 解耦靠 session/harness/sandbox 三个接口，凭证绑资源与 vault、不进 sandbox，session 是日志不是 context。这套形状是他给 PingPilot 定 runner 边界与 easy-helix Gate 2 衰减的参照。
