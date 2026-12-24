# Praveen Neppalli《From AI-Assisted to an AI-Native Company: Uber's 2026 Journey》导读

[← 返回学习清单目录](./index.md)

> **原文**：Praveen Neppalli（Uber 工程负责人），2026-12-23 X Article，[原帖](https://x.com/praveenTweets/status/2135804411939373299)
> **分级**：【对照正文】——Software Factory、ADR 安全、Agentic Pods 三节值得对着原文读；开头回顾和 2027 展望摘要即可，本页已写到能独立成立
> **编号**：第 105 份（组三 Harness 与课程）
> **口径提醒**：全文数字均为 Uber 公司自报，无第三方审计；作定位引用时注明「Uber 自述」。

## 导读层

### 一句话结论

Uber 2026 年走完的路是：agent 先从工程师的个人工具变成全公司 90%+ PR 的生产方式，然后成本、安全、知识、业务流程、全员建工具五个问题依次爆出来、依次被当成工程问题解掉——AI-native 不是买工具，是这五道坎一道一道过。

### 为什么值得看

这篇是目前清单里少有的「企业尺度一手全景」：不是框架论述，是一个大公司工程负责人报自己的账。它和 Stone 的五条线一一对上，读它等于拿 Uber 的实测校准自己的判断：

1. **eval**：Software Factory 的积木里明写 Uber 自有 SWE benchmarks——企业不靠公开榜单、自己造考题，和 #102 的冻结考题、PingPilot 的 ticket 造题同一判断。
2. **agents-skills**：7,000+ skills、月调用 130 万次，是「skill 货架」模式的企业尺度实证；Stone 的 15 件货架是同一模式的个人版。
3. **PingPilot / 安全边界**：ADR 的核心教训「workflow 是安全单位，不是单个 tool call」，直接支撑 runner 预定义 API、确定性边界的设计；也接 Katelyn Lesse 的平台身份问题（清单外借鉴点）。
4. **easy-helix**：Software Factory 是 agent 参与全 SDLC（设计/实现/测试/部署/维护），easy-helix 是同一环的轻量版；Uber 的积木清单（managed agents、benchmarks、context graphs、skills、高效推理）可以当 easy-helix 缺口对照表。
5. **FDE**：Agentic Pods（最会用 AI 的工程师 + 业务专家、两周重构一个流程）就是企业内 FDE；教训「加速有限、从头重想流程才有大收益」是 FDE 定位的一手背书，接 #87。

三个先想清楚的问题（精读层逐条对答案）：

1. 成本烧爆之后，Uber 为什么不收缩采用、反而把成本当工程问题？账是怎么算平的？
2. 「workflow 是安全单位」具体改变了什么？为什么 tool call 级别的安全不够？
3. Agentic Pods 和普通「给业务部门上 AI 工具」差在哪？

### 叙事主线

故事线是一条「问题接力」链：年初全力推 agentic coding，采用靠工程师自发实验而非领导强制 → 用量涨太快，4 月烧爆 AI 预算 → 把成本当工程问题解，11 月账算平（用量涨 30 倍、总支出稳住）→ 发现这已经不是 coding 工具、是 Software Factory，90%+ PR 来自 agent → agent 规模上来，传统安全工具看不见它们，建 ADR 并开源 → skills 爆发，机构知识变机构智能 → 把这套打法推向业务部门（Agentic Pods）→ 再推向全员（Vibe 自助建 app）→ 年末结论：年初改变的是工程师怎么建软件，年末重想的是整个公司怎么运转。

注意这条链的顺序：每一节都是上一节成功之后爆出来的新问题。原文开头就点明了——「每解决一个问题，就打开一整套新的工程挑战」。这正是它对 FDE/SA 工作的价值：客户问「上了 agent 之后会怎样」，这篇给的是按顺序排好的问题清单。

### 怎么读

对照正文读三节：Software Factory 节（积木清单）、ADR 安全节（workflow 安全单位）、Agentic Pods 节（两周重构的打法和教训）。成本节数字看本页精读层即可，原文没有更多机制细节；skills 节和 Vibe 节摘要即可；开头实验采用、2026 回顾、2027 展望跳读。

补充材料 Nomad 短帖（「架构即多 Agent 并发边界」）是这篇的中文观点提炼：解耦分层从降人际沟通成本、转为给并发 agent 定边界——核心极简、契约接口先定死、业务按独立插件拆、每插件自带测试与验收。读完原文回头看这句，能对上 Software Factory 的积木为什么长那样。

## 精读层

### 1. 实验到大规模采用：自发，不是强制

年初 Uber 全力投入 agentic coding。作者特别强调采用的来源：不是领导层下指标，是工程师自己实验、分享什么管用、把边界往外推。

这一句对企业落地是反直觉但重要的：90%+ PR 来自 agent 的公司，起点不是自上而下的 mandate。给客户讲推广路径时，这是「先让一线尝到甜头、再建平台承接」的实证，和 Agentic Pods 用「最会用 AI 的工程师」带业务是同一逻辑——先有自发采用的人，再有组织化放大。

### 2. Tokenmaxxing 到工程效率：成本账怎么算平

4 月，Uber 烧爆了 AI 预算，并公开谈这件事，引发行业大讨论。关键决策：不收缩采用，把成本当工程问题解——作者的信条是「约束驱动创新」，Uber 本来就擅长理解复杂系统的经济学。

到 11 月的账（均为 Uber 自报）：

| 指标 | 变化 |
|---|---|
| 周活跃用户 | 9.6 倍增长 |
| 周 agentic 请求 | 30 倍增长 |
| 给定模型单 session 成本 | 降 52% |
| 总 AI 支出 | 自 4 月起基本稳住 |

读这张表的方法：用量涨 30 倍、总支出不涨，靠的是单 session 成本腰斩——模型路由、缓存、上下文优化这一类工程（原文没展开细节，只说公开分享过工程做法）。他们把这叫「tokenmaxxing 时代结束」：早期比谁烧 token 多，后期比谁的单位产出成本低。

对 Stone 的对照：thinktank 的成本纪律（估算先行、费用熔断）和 DMT 的成本一等指标是同一判断的个人版；给客户讲 agent 成本时，这张表是「成本可控但要当工程问题解、不是靠限额」的引用件。

### 3. Software Factory：90%+ PR 来自 agent

原文最硬的一句：今天 Uber 90% 以上的 pull request 来自 local 或 cloud agent。

他们在建的叫 Software Factory（软件工厂）：agent 参与整个 SDLC——设计、实现、测试、部署、维护。积木五件：

- **managed agents**：托管式 agent，不是每人自己拼。
- **Uber 自有 SWE benchmarks**：自己的考题，不靠公开榜单——eval 主线的企业实证。
- **context graphs**：上下文图谱，让 agent 拿到结构化的公司上下文。
- **reusable skills**：可复用 skills（下一节展开）。
- **efficient inference**：高效推理，成本节的延续。

作者的判断：工程师角色在变，软件的经济学也在变。这节值得对照原文读，积木清单就是 easy-helix 的缺口对照表——easy-helix 有流程环和冻结考题闸口，没有 managed agents 和 context graphs 这一层平台件；个人尺度不需要，但给客户讲企业版时要知道全图长什么样。

### 4. ADR：workflow 是安全单位，不是 tool call

agent 规模上来后撞上安全问题：传统安全工具根本看不见 agent。Uber 每天跑 15 万+ agent session，他们建了 ADR（Agentic Detection and Response，agent 检测与响应），围绕整个 agentic workflow、而不是单个动作重新思考安全，并且开源了。

核心教训一句话：**the workflow is the unit of security, not the individual tool call**（workflow 是安全单位，不是单个 tool call）。

为什么 tool call 级别不够：单个调用看都合法（读个文件、发个请求），危险的是整条链的组合和意图——被注入的指令、跨 agent 传递的污染、一步步逼近敏感操作的序列，单点检查全放行。所以安全要看整条 workflow 的形状。

对 PingPilot 的直接支撑：runner 预定义 API、agent 不直连 Ping API、不持凭证，本质就是把安全边界画在 workflow 层而不是调用层；ADR 是这个判断在 Uber 尺度的同构设计。面试或客户对话里，Katelyn Lesse 说身份/授权「much more wide open」、Uber 说 workflow 是安全单位，两句拼起来就是完整的 agent 安全定位。

### 5. 7,000+ skills：机构知识变机构智能

2025 年 10 月 Uber 建了第一个 agent skill；到写文时 7,000+ skills、数千员工参与建、每月调用 130 万次以上。

作者的定义值得背：skills 把团队知道的东西，变成 agent 能跑、任何人能复用、人人能持续改进的东西。数千员工在教 AI「Uber 如何运转」，人和 agent 互相学习、共同改进工作方式——这叫从 institutional knowledge（机构知识）到 institutional intelligence（机构智能）。

对照 agents-skills 货架：模式完全同构，差别只在规模和治理。Uber 的数字回答了货架模式最常被问的问题——「skill 这东西真有人用吗」：130 万次/月。Stone 的定位话术可以借：个人货架是同一机制的最小可行版。

### 6. Agentic Pods：企业内 FDE，两周重构一个流程

工程转型之后是业务转型。打法叫 Agentic Pods：把最会用 AI 的工程师和业务领域专家配成小组，给两周时间理解、重构、自动化一个业务流程。

两个案例数字（Uber 自报）：Mobility 150 个城市的资本配置，15 小时 → 30 分钟；财务 pacing 报告，2 天 → 10 分钟。

教训比数字重要：加速现有流程收益有限；最大的收益来自深刻理解工作实际如何运转、然后从头重想流程。这正是 FDE 和「给业务部门发 AI 工具」的区别——Pods 不是培训、不是上工具，是派人进业务、重构流程本身。接 #87 的 FDE 条目和 Thilon 的协调层：Pods 是执行层，协调层定边界和验收，两层拼起来是完整的企业打法。

### 7. Vibe：全员建 app，34,000+

最后一步是把建造能力给所有人：Vibe 是内部平台，任何人描述想要的工具，agent 建成可用 app，用本人权限连公司数据。已建 34,000+ apps。

注意权限设计：用本人权限（own permissions）连数据——不是给 agent 开超级账号，是 agent 在用户自己的权限边界内干活。这和 least privilege、PingPilot 的 agent 自有服务身份是同一组取舍的不同落点：全员自助场景用本人权限，生产自动化场景用受限服务身份。

### 8. 回顾与展望：年初改建软件，年末改公司运转

2026 回顾的总结句：年初改变工程师如何建软件，年末重想整个公司如何运转。贯穿全年的原则四条：保持好奇、贴近工作、把约束当创新机会、分享所学。

2027 展望两点：公开分享的只是冰山一角，幕后建了多套基础平台支撑 Uber 尺度企业变 AI-native，2027 会分享更多；如果这些问题是每个大企业都要解的，平台可能产品化、帮其他公司变 AI-native——Uber 可能从使用者变成卖铲子的人。这节摘要即可，知道方向就行。

### 9. 与 Stone 五条线的对照小结

| Uber 的做法 | Stone 的对应 | 读法 |
|---|---|---|
| 自有 SWE benchmarks | eval 冻结考题（#102、PingPilot Eval Loop） | 企业不靠公开榜单，自己造题 |
| 7,000+ skills、月调用 130 万 | agents-skills 货架 15 件 | 同一模式，个人版最小可行 |
| ADR：workflow 是安全单位 | PingPilot runner 边界、agent 不持凭证 | 安全边界画在 workflow 层 |
| Software Factory 全 SDLC | easy-helix 环 | 积木清单当缺口对照表 |
| Agentic Pods 两周重构 | FDE 定位（#87） | 重构流程，不是发工具 |
| 成本当工程问题、单位成本腰斩 | thinktank 成本纪律 | 成本可控靠工程不靠限额 |

职业启示一条：这篇是 AI Solutions Architect 对话里的全景弹药——客户问「agent 落地到底会遇到什么」，答案就是这条问题接力链：采用 → 成本 → 工厂化 → 安全 → 知识 → 业务重构 → 全员建造，每道坎 Uber 的解法和数字都在手边。引用时注明 Uber 自报口径。

### 10. 术语台账

| 原文词 | 一句白话 |
|---|---|
| tokenmaxxing | 早期比谁烧 token 多的阶段，Uber 宣布其结束 |
| Software Factory | agent 参与全 SDLC 的生产方式 |
| managed agents | 平台托管的 agent，非个人拼装 |
| context graphs | 给 agent 的结构化公司上下文图谱 |
| ADR | Agentic Detection and Response，agent 检测与响应（已开源） |
| institutional intelligence | 机构智能：知识变成 agent 能跑、持续改进的形态 |
| Agentic Pods | 工程师 + 业务专家小组，两周重构一个流程 |
| Vibe | 全员自助建 app 的内部平台，用本人权限连数据 |

### 11. 细读指引

- 必读：Software Factory 节（积木五件）、ADR 安全节（workflow 安全单位）、Agentic Pods 节（打法 + 教训）。
- 选读：成本节（数字本页已全，原文无更多机制）、skills 节（定义句值得看原文措辞）。
- 跳读：开头实验采用、2026 回顾、2027 展望。

读完讲回三层：原理（为什么问题是接力出现的、顺序为什么是这样）、实现（五件积木 + ADR + Pods 怎么落到 PingPilot/easy-helix/FDE 定位）、trade-off（自报数字的可信度、Uber 尺度做法哪些不能直接搬到中小企业）。
