# Anthropic《Building effective agents》导读

［← 返回学习清单目录］(./index.md)

> **原文**：Anthropic，2024-12-19，[Building effective agents](https://www.anthropic.com/research/building-effective-agents)
> **分级**：［对照正文］——workflow/agent 定义、何时不用 agent、五种 workflow 模式、Agents 一节、结尾三原则值得对着原文读；框架选型与两个附录摘要即可，本页已写到能独立成立
> **编号**：第 99 份（组三 Harness 与课程）
> **口径提醒**：原文 2024 年 12 月发布，页面顶部已有更新注记——工具格局自那以后变化很大，Anthropic 现在的路线看 Managed Agents（清单 #101）。本文的价值不在工具推荐，在模式分界：这套 workflow/agent 切分后来被整个行业当共同语言用。

## 导读层

### 一句话结论

Anthropic 和几十个团队做 agent 的经验是：最成功的实现不用复杂框架、不用专门库，用的是简单、可组合的模式；复杂度只在能证明带来收益时才加——先优化单次 LLM 调用，再上 workflow，最后才上自主 agent。

### 为什么值得看

这是清单此前一直缺的地基文，后面几篇都挂在它上面：

1. **分界定义**：workflow（LLM 和工具按预定代码路径编排）vs agent（LLM 动态决定自己的流程和工具使用）。这条线是 #100 Code execution with MCP、#101 Managed Agents、#103 auto mode 的共同前提，也是面试和客户对话里「你们说的 agent 到底指什么」的标准答案。
2. **PingPilot 的官方出处版**：Analyzer 只读分析、Action Runner 确定性执行，本质就是把能预定的部分做成 workflow、把必须动态判断的部分留给模型。#95 只读探索与写流水线分开，同样是这篇框架的落地。
3. **easy-helix 的模式对照**：Gate 是 prompt chaining 里的 programmatic gate，thinktank 多模型投票是 parallelization 的 voting，评审-修订循环是 evaluator-optimizer——Stone 已经在用的东西，这篇给了名字和适用条件。
4. **反框架立场**：先直接用 LLM API、框架的抽象层会遮住 prompt 难调试。这和 easy-helix「lean、big-changes-only」、open-memex 本地优先是同一判断的官方版。

三个先想清楚的问题（精读层逐条对答案）：

1. 什么时候不该上 agent？「先找最简解」具体怎么判断最简够不够？
2. 五种 workflow 模式各解决什么？orchestrator-workers 和 parallelization 长得像，差别在哪、为什么这条差别重要？
3. 真 agent 靠什么不跑偏？自主的代价是什么、用什么对冲？

### 叙事主线

全文是一条「复杂度阶梯」：先给定义（workflow vs agent 都是 agentic systems）→ 先劝退（很多应用优化单次调用就够）→ 框架选型（先 API、后框架）→ 积木（augmented LLM：检索 + 工具 + 记忆）→ 五种 workflow 模式按自主程度递增排开（chaining → routing → parallelization → orchestrator-workers → evaluator-optimizer）→ 真 agent（模型在环境反馈里循环）→ 组合与定制（模式不是处方）→ 三原则收尾（简单、透明、认真做 ACI）→ 附录两个落地领域（客服、coding）和工具 prompt engineering。

注意阶梯的读法：每一级不是「更高级」，是「自主程度更高、代价也更高」。原文反复出现的同一句判断是：加复杂度只在它可证明地改善结果时。读的时候每上一级都问一句：这一级多买了什么、多付了什么？

### 怎么读

对照正文读五处：开头定义与「何时不用 agent」、五种模式的适用条件（每节的 When to use this workflow）、Agents 一节的 ground truth 与停止条件、组合定制一节、结尾三原则。框架选型一段摘要即可（结论本页已全）；附录 1 两个应用扫一眼，客服那个和 PingPilot 同类；附录 2 工具设计这次可以跳，等学 #100 时一起看，但其中「绝对路径」那个例子值得先知道（精读层第 9 节）。

## 精读层

### 1. 定义：workflow 与 agent 都是 agentic systems

「Agent」一词有两种用法：有人指完全自主、长时间独立运行、用各种工具完成复杂任务的系统；有人指按预定 workflow 走的处方式实现。Anthropic 把这些变体统称 **agentic systems**，但在架构上划一条重要的线：

- **Workflows**：LLM 和工具通过**预定代码路径**编排。
- **Agents**：LLM **动态决定**自己的流程和工具使用，自己掌控如何完成任务。

这条线的判据是「谁决定下一步」：代码决定 = workflow，模型决定 = agent。它和系统看起来多智能无关，只和控制流归属有关。后面所有模式都是在这条线的两侧排队，orchestrator-workers 是最靠近线、但仍在线的 workflow 一侧的那个。

### 2. 何时用、何时不用：先找最简解

原文的推荐顺序很明确：找**最简单的可行解**，只在需要时增加复杂度——这可能意味着根本不建 agentic system。理由是账：agentic systems 本质是**拿延迟和成本换任务表现**，要先想清楚这笔交换划不划算。

需要更多复杂度时再分：任务定义明确、要可预测和一致性，用 workflow；需要灵活性、需要模型驱动的决策且规模大，用 agent。但对很多应用，**优化单次 LLM 调用（检索 + 上下文示例）通常就够了**。

对 PingPilot 的对照：确定性 action 免模型、能预定的路径不让模型决定，就是这条的落地——agent 自主只花在真正需要动态判断的地方（读 ticket、判断类型），执行层保持 workflow 的可预测性。给客户讲方案时，这节是「为什么我们不全上 agent」的官方背书。

### 3. 框架选型：先 API，后框架 ［摘要即可］

框架（原文列了 Claude Agent SDK、AWS Strands、Rivet、Vellum 等，名单已随时间更新）的好处是简化低层杂活：调 LLM、定义和解析工具、串联调用。代价有两条：抽象层会**遮住底下的 prompt 和响应**，难调试；还会诱使人加不必要的复杂度。

Anthropic 的建议：开发者先直接用 LLM API——很多模式几行代码就能实现；用框架也要确保懂它底下在干什么，「对黑盒的错误假设是客户出错的常见来源」。这节知道结论即可，不必对照原文。

### 4. 积木：augmented LLM

所有模式的底座是**增强型 LLM**：LLM 加上检索、工具、记忆三类增强。现在的模型能主动使用这些能力——自己生成搜索查询、选工具、决定保留什么信息。

实现上抓两点：增强能力按具体场景裁剪；给 LLM 的接口要易用、文档齐全。原文举的接入方式是 MCP（Model Context Protocol），用简单 client 接入第三方工具生态。全文后面默认每次 LLM 调用都有这些增强能力。

对照 open-memex：记忆是积木三件之一、且「决定保留什么」被写成模型的主动能力——open-memex 的 capture 准入判断（什么值得记）正是这一格的工程化，只是把判断从模型自觉变成了显式规则加人工确认。

### 5. 五种 workflow 模式

#### 5.1 Prompt chaining（提示链）

把任务拆成一串步骤，每次 LLM 调用处理上一次的输出；中间可以加**程序化检查（gate）**，确认流程还在轨道上。

- **何时用**：任务能干净地拆成固定子任务时。核心交换是**拿延迟换准确率**——每一步调用都变简单。
- **例子**：先生成营销文案再翻译；先写大纲、检查大纲是否达标、再按大纲写正文。

对照 easy-helix：Gate 1/Gate 2 就是 chaining 里的 gate，只是检查者是人；「先 spec 再 plan 再 implement」是固定子任务串联。区别只在 gate 的实现（程序化 vs 人工确认），结构同构。

#### 5.2 Routing（路由）

先分类输入，再分发到专门的后续任务。好处是关注点分离、每类可以有专门的 prompt；没有路由时，为一类输入优化会伤害另一类。

- **何时用**：任务复杂、有 distinct 类别且分开处理更好，且分类能做准——分类器可以是 LLM，也可以是传统分类模型/算法。
- **例子**：客服问题分流（一般问题/退款/技术支持）到不同流程、prompt 和工具；简单常见问题路由给小而便宜的模型、难的给强模型，优化性价比。

对照 thinktank：模型分级路由（便宜模型先行、难的升级）就是 routing 的第二种用法；PingPilot 的 ticket 分类后走不同处理路径也是。

#### 5.3 Parallelization（并行化）

LLM 同时处理、输出程序化聚合，两种变体：

- **Sectioning（分段）**：任务拆成独立子任务并行跑。
- **Voting（投票）**：同一任务跑多次，拿多样输出。

- **何时用**：子任务可并行求速度时；或需要多个视角/多次尝试求更高置信时。复杂任务有多个考量面时，每个考量面单独一次调用、专注处理，通常比一次调用全顾更好。
- **例子**：sectioning——一个模型处理用户查询、另一个同时筛不当内容（guardrail 分开比同一调用兼做两件事效果好）；eval 自动化，每次调用评一个方面。voting——多个 prompt 审查代码漏洞、任一发现就标记；内容审核多 prompt 评不同方面或设投票阈值平衡误报漏报。

对照 thinktank：多模型 panel + judge 就是 voting 的工程版；#102 eval 里每个 grader 评一个方面是 sectioning。注意 guardrail 那个例子：安全检查和主任务分开调用，是「检查者独立于执行者」原则的最小形态，和 verify-independent 同源。

#### 5.4 Orchestrator-workers（编排器-工人）

中央 LLM **动态**拆解任务、分派给 worker LLM、再合成结果。

- **何时用**：复杂任务、子任务事先预测不了时——比如 coding 里要改几个文件、每个文件改什么，取决于任务本身。它和 parallelization 拓扑相似，**关键差别在灵活性：子任务不是预定的，是编排器根据具体输入定的**。
- **例子**：对多文件做复杂修改的 coding 产品；从多来源收集分析信息的搜索任务。

这条差别为什么重要：子任务由模型定，意味着控制流已经部分交给模型——这是 workflow 往 agent 过渡的那条缝。判断一个系统是 workflow 还是 agent，看的正是子任务清单是写死在代码里、还是运行时由模型生成。对照小沐自己的工作方式：主 agent 派 subagent 并行干活、再合成，就是 orchestrator-workers；easy-helix 的 plan 阶段定任务清单，则是把动态拆解收回到 gate 之后。

#### 5.5 Evaluator-optimizer（评估器-优化器）

一次 LLM 调用生成响应，另一次评估并反馈，循环往复。

- **何时用**：有**明确评价标准**、且迭代改进能带来可测量的价值时。两个适配信号：一是人把反馈说清楚时，LLM 的响应能 demonstrably 变好；二是 LLM 自己能给出这种反馈。类比人类写作者打磨文稿的迭代过程。
- **例子**：文学翻译，译者 LLM 第一遍抓不住的 nuance，评估器 LLM 能挑出来；复杂搜索，评估器决定要不要继续搜。

对照：评审-修订循环、thinktank judge、#102 的 grader 都是这个模式；它的前提「评价标准明确」正是 eval 冻结考题要先行的原因——标准不明确，循环只会空转或越改越偏（互审设上限 review-round-cap 防的就是这个）。

#### 五种模式对照表

| 模式 | 控制流归谁 | 解决什么 | 付什么代价 | 适配信号 |
|---|---|---|---|---|
| Prompt chaining | 代码（固定步骤 + gate） | 单步太难、准确率不够 | 延迟（串行多步） | 任务能干净拆成固定子任务 |
| Routing | 代码（分类后分发） | 一类优化伤害另一类 | 分类错误全盘错 | 类别 distinct 且分类可做准 |
| Parallelization | 代码（预定并行 + 聚合） | 速度、多视角置信 | 成本（多次调用） | 子任务独立，或需多次尝试 |
| Orchestrator-workers | 模型定子任务、代码管框架 | 子任务事先预测不了 | 可预测性下降 | 拆解方式取决于输入 |
| Evaluator-optimizer | 代码（循环 + 停止条件） | 第一遍质量不够 | 延迟 + 成本（多轮） | 评价标准明确、反馈能改进 |

### 6. Agents：模型在环境反馈里循环

Agent 在生产中出现的前提是模型能力成熟：理解复杂输入、推理规划、可靠用工具、从错误中恢复。工作方式：从人的指令或交互讨论开始，任务明确后独立规划执行，必要时回来向人要信息或判断。执行中关键一条：**每一步从环境拿 ground truth**（工具调用结果、代码执行结果）校准进度；可以在 checkpoint 或卡住时停下来找人；任务常在完成时终止，但通常也要有**停止条件**（如最大迭代数）保持控制。

实现上 agent 往往并不复杂——就是 LLM 用工具、看环境反馈、循环。所以工具集和工具文档的设计至关重要（附录 2 展开）。

- **何时用**：开放问题、步数难以或不可能预测、没法硬编码固定路径时。模型可能跑很多轮，你必须对它的决策有一定信任；自主性使它适合在**可信环境**里规模化任务。
- **代价**：成本更高，错误会**复合**（compounding errors）。对策：沙箱环境里充分测试 + 适当的 guardrails。
- **原文例子**：解 SWE-bench 任务的 coding agent；computer use 参考实现。

和 #102 的关系：ground truth 校准 + 停止条件 + 沙箱测试，和 pass^k（可靠性）是同一件事的两面——agent 跑很多轮，单步成功率会连乘衰减，所以要靠环境反馈纠偏、靠停止条件封顶、靠 eval 量可靠性。对照 screenshot-agent：截图就是 ground truth，步数预算就是停止条件，模型自报 done 不算完成、要独立 oracle——正是这一节的逐条落地。

### 7. 组合与定制：模式不是处方

这些积木不是规定动作，是开发者按场景塑造组合的常见模式。成功的关键是**测量表现、迭代实现**。原文把那句判断再说一遍：加复杂度只在它可证明地改善结果时。

这一节短，但它是全文的方法论收口：模式清单的价值不在照抄，在给组合提供词汇；选哪种组合由测量决定，不由时髦决定。接 #102：没有 eval，就没有「可证明地改善」，复杂度阶梯就无从判断该停在哪一级。

### 8. 总结与三原则

LLM 领域的成功不是建最复杂的系统，是建**对的系统**：从简单 prompt 开始，用全面 eval 优化，简单解不够时才加多步 agentic 系统。

实现 agent 时 Anthropic 遵循三条核心原则：

1. **简单**：保持 agent 设计简单。
2. **透明**：显式展示 agent 的规划步骤。
3. **认真做 ACI**（agent-computer interface）：通过 thorough 的工具文档和测试，打磨 agent 与计算机的接口。

框架可以帮快速起步，但往生产走时不要犹豫削减抽象层、用基本组件自己建。做到这三条，agent 才既强大又可靠、可维护、被用户信任。

对照 Stone 的规矩：简单 = simplest-first + lean；透明 = 报告详细、尊重知情权、规划步骤可见；ACI = 工具接口认真设计（PingPilot runner 预定义 API、easy-helix 的 skill description 当 context pointer 写）。三原则可以当 AI SA 方案评审的检查表用。

### 9. 附录 ［摘要即可］

**附录 1 两个落地领域**：客服与 coding。共同点是 agent 价值最大的任务形状：需要**对话 + 行动**、成功标准明确、能形成反馈循环、能嵌入有意义的人工监督。客服：对话流自然、工具拉客户数据/订单/知识库、退款/更新工单等动作可程序化执行、成功可用用户定义的 resolution 衡量——已有公司用按成功解决收费的定价模式，显示对效果的信心。这和 PingPilot 同类：ticket 对话 + 程序化动作 + 可测成功。Coding：代码解可由自动化测试验证、agent 能用测试结果迭代、问题空间定义明确结构化、产出质量可客观衡量；但原文强调，自动化测试验功能，**人工 review 仍关键**，保证解法符合更广的系统要求——这正是 easy-helix 把 merge 审批留给人的理由。

**附录 2 工具 prompt engineering**：工具定义应得到和整体 prompt 同等的 prompt engineering 投入。同一个动作有多种规格写法（diff vs 整文件重写、markdown vs JSON 里放代码），对人是 cosmetic 的差别，对 LLM 难度差别很大：写 diff 要预先知道 chunk 头里改几行，JSON 里写代码要转义换行和引号。选格式三条：给模型足够 token 先「想」再写、别让它写进死角；格式贴近模型在互联网文本里自然见过的样子；不制造格式开销（数千行计数、字符串转义）。经验法则：HCI 投入多少努力，ACI 就投入多少——站在模型角度看工具是否一目了然（好定义含示例用法、边界情况、输入格式要求、与其他工具的清晰边界）；参数名和描述当给初级工程师的 docstring 写；用很多示例输入测模型怎么用工具、看它犯什么错、迭代；**poka-yoke（防呆）**工具，改参数让犯错更难。原文的实证：建 SWE-bench agent 时，优化工具花的时间比优化整体 prompt 还多——模型用相对路径工具老出错（agent 移出根目录后），改成强制绝对路径后用得 flawless。这节等 #100 一起细读，但「工具设计投入 > prompt 投入」这个比例先记住。

### 10. 与 Stone 主线的对照小结

| 原文判断 | Stone 的对应 | 读法 |
|---|---|---|
| workflow vs agent 看控制流归属 | PingPilot Analyzer 只读 / Runner 确定性 | 能预定的做 workflow，动态判断才给模型 |
| 先最简解、单次调用优化常够 | easy-helix lean、big-changes-only | 复杂度要证明收益，不默认上 agent |
| chaining 的 gate | easy-helix Gate 1/Gate 2 | 检查点结构同构，检查者是人 |
| voting / sectioning | thinktank panel、eval 分方面 grader | 检查者独立于执行者 |
| orchestrator 动态定子任务 | 主 agent 派 subagent | workflow 向 agent 过渡的缝 |
| evaluator-optimizer 要标准明确 | eval 冻结考题、互审上限 | 标准不冻结，循环空转 |
| ground truth + 停止条件 + 沙箱 | screenshot-agent oracle/步数预算、#102 pass^k | 自主的代价靠反馈和封顶对冲 |
| ACI 投入 = HCI 投入 | runner 预定义 API、skill description | 工具接口是设计对象，不是附属品 |

职业启示一条：这篇是 AI Solutions Architect 对话的共同语言底座——客户说「我们要上 agent」，先用 workflow/agent 分界把需求翻译成控制流问题，再用复杂度阶梯排方案顺序，最后用三原则评审。引用时注意年份：模式判断仍然成立，工具名单已过时，Anthropic 现行路线看 #101。

### 11. 术语台账

| 原文词 | 一句白话 |
|---|---|
| agentic systems | workflow 与 agent 的统称 |
| workflow | LLM 与工具按预定代码路径编排 |
| agent | LLM 动态决定流程与工具使用 |
| augmented LLM | LLM + 检索 + 工具 + 记忆的积木 |
| gate | chaining 中间的程序化检查点 |
| sectioning / voting | 并行化的两种变体：分段 / 投票 |
| orchestrator-workers | 中央模型动态拆任务派给 worker |
| evaluator-optimizer | 生成—评估反馈循环 |
| ground truth | 环境给的真实反馈（工具结果、执行结果） |
| compounding errors | 错误在多轮中复合放大 |
| ACI | agent-computer interface，agent 与计算机的接口 |
| poka-yoke | 防呆设计：改参数让犯错更难 |

### 12. 细读指引

- 必读：定义与何时不用 agent、五种模式的 When to use、Agents 一节、组合定制、结尾三原则。
- 选读：附录 1 客服节（与 PingPilot 同类，对照读）、附录 2 的绝对路径例子。
- 跳读：框架名单、附录 2 其余细节（等 #100 一起看）。

读完讲回三层：原理（控制流归属为什么是分界、复杂度阶梯每级多买什么多付什么）、实现（五种模式在 PingPilot/easy-helix/thinktank 里各落在哪、orchestrator 与 parallelization 的缝怎么判断）、trade-off（自主的成本与错误复合用什么对冲、什么时候该停在 workflow 不上 agent）。

### Stone 的讲回判断（2026-12-25，据记录转述）

讲回清账时 Stone 的判断：这篇写于 2024 年，agent 的定义到今天已经变宽——当年分开的 workflow，现在只是简单 agent 的一种；模型变强，就不断剥掉多余的 harness。读这篇要带着时间差：模式名单仍有用，定义边界已过时。
