# Cloudflare《Code Mode》+ Anthropic《Code execution with MCP》导读

[← 返回学习清单](./index.html)

> **原文**：Cloudflare，2026-02-20，[Code Mode: give agents an entire API in 1,000 tokens](https://blog.cloudflare.com/code-mode-mcp/)；Anthropic，2025-11-04，[Code execution with MCP: Building more efficient agents](https://www.anthropic.com/research/code-execution-with-mcp)（清单 #100 已收，本条配对读）
> **分级**：［对照正文］——Cloudflare 的 search/execute 机制与 Anthropic 的渐进披露、隐私 tokenize 两处值得对着原文读；token 数字与营销口径、Get started 配置段摘要即可，本页已写到能独立成立
> **编号**：第 108 份
> **口径提醒**：两篇都是厂商讲自家方案的一手账。Cloudflare 的 99.9% 对的是假想基线（见精读层第 5 节），Anthropic 的 98.7% 是示例场景；数字看机制不看百分比。两家独立收敛到同一解法，这一点本身比任何单个数字更可信。

## 导读层

### 一句话结论

MCP 逐个 tool call 有两个结构性浪费——工具定义全量预载进 context、中间结果逐个穿过模型——解法不是把 tool 做小，而是换编排的载体：让模型写代码调 API，代码是 compact plan，循环/分页/过滤在执行环境里做完、只回必要结果；工具面从"随 API 增长"变成固定 footprint。

### 为什么值得看

1. **PingPilot 设计的两极对照**：runner 预定义 API（确定性、可审计、模型只选不写）与 Code Mode（模型写代码调 API）是同一光谱的两端。这篇逼出设计里该写明的问题：为什么 PingPilot 不选后者——凭证、写操作审批、确定性。写明了，runner 边界就不是保守，是取舍。
2. **#101 的同构下文**：#101 讲接口对形状表态、执行下沉给手；Code Mode 是这条原则在工具层的一次落地——search/execute 两个 tool 是形状，2,500 个 endpoint 是形状后面的实现。
3. **open-memex 的反例校准**：tool 面小的时候这套不划算。知道边界在哪，才知道 capture/recall 接口该借哪一半（search 先行、渐进披露）而不借哪一半（代码执行）。
4. **多方收敛是强信号**：Cloudflare、Anthropic 独立得出同一结论，Goose 与 Claude SDK 的 programmatic tool calling 已产品化——这不是一家之言，是正在成型的默认做法。

三个先想清楚的问题（精读层逐条对答案）：

1. 省的到底是什么？99.9% 和 98.7% 两个数字的基线分别是什么，真实收益该怎么表述？
2. 中间数据不回 context，省的是 token 还是别的？代价转移到了哪里？
3. 什么时候不该用 Code Mode？判据是 API 规模、写操作风险，还是别的？

### 叙事主线

两篇是同一条线：先立两个痛点（定义膨胀、中间结果穿模型）→ 给解法形状（API 变代码：Cloudflare 是 search/execute 两 tool，Anthropic 是文件树渐进披露）→ 展开红利（过滤在执行环境、控制流下沉、隐私 tokenize、状态与 skills 沉淀）→ 各自交代代价（sandbox、限额、监控）→ Cloudflare 多一节横向对比（client-side Code Mode、CLI、dynamic tool search）与展望（多 server 网关）。

读法：每节问一句"这一步把什么从 context 里搬出去了、搬到了谁身上"。全文的账都在搬运方向里。

### 怎么读

对照正文读三处：Cloudflare 的 Server-side Code Mode 全节（search/execute 机制骨架）、Anthropic 的 Progressive disclosure 与 Privacy-preserving operations（渐进披露和 tokenize 是它独有的两块）、Anthropic 结尾代价段（厂商难得明说）。Cloudflare 的 DDoS 示例细节、Get started 配置、Looking forward 摘要即可，结论本页已全。

## 精读层

### 1. 两个痛点：定义膨胀与中间结果穿模型

Anthropic 把账拆成两笔，Cloudflare 只算第一笔：

- **工具定义预载**：多数 MCP client 把全部 tool 定义一次性塞进 context。连几十个 server、成千上万 tool 时，模型读请求之前先处理几十万 token。Cloudflare 的极端样本：自家 API 2,500+ endpoint，每个做成一个 tool 就是约 1.17M token（tiktoken 实测口径），超过多数模型窗口。
- **中间结果穿模型**：每个 tool 结果必须回到模型再推理下一步。Anthropic 的例子：把 2 小时会议纪要从 Google Drive 贴到 Salesforce，全文穿 context 两遍，约 50,000 token；大文档直接爆窗口，且模型在 tool 之间复制数据容易出错。

第二笔是 Anthropic 独有的洞察，也是两篇分工的起点：Cloudflare 解"定义怎么不进 context"，Anthropic 还解"数据怎么不进 context"。

### 2. Cloudflare 解法：search / execute 两 tool［对照正文］

server-side Code Mode：MCP server 只导出两个 tool，模型 context 里只有这两份定义，约 1,000 token，footprint 固定、不随 API 增长。

- **search(code)**：模型写 JavaScript 查预解析的 OpenAPI spec（所有 $ref 已内联展开）。spec 本身永不进 context，模型只能通过代码与它交互——按 product/path/tags 过滤，把几千 endpoint 缩到需要的几个，还能钻进单个 endpoint 的 schema 看枚举值。DDoS 示例里四次 tool call 走完搜 endpoint、查 schema、列现有 ruleset、拉配置全程。
- **execute(code)**：模型写 JavaScript 调带认证的 `cloudflare.request()`，分页、响应检查、多步链式调用在一次执行里做完，只回结果。
- **隔离**：两 tool 的生成代码都跑在 Dynamic Worker V8 isolate 里——无文件系统、无环境变量（prompt injection 无处读）、外连默认禁用，需要时用 outbound fetch handler 显式放行。OAuth 2.1 downscope：连接时用户批准哪些权限，agent 只有那些，token 不进 sandbox。

新产品上线不用新 tool 定义、不用新 MCP server，同一对 search/execute 自动发现并调用——这是"固定 footprint"的运营含义，不只是省 token。

### 3. Anthropic 解法：文件树渐进披露［对照正文］

client-side 形状：把 MCP server 暴露为 TypeScript 文件树，每个 tool 一个文件。agent 先 ls `./servers/` 看有哪些 server，再只读当前任务需要的 tool 文件（如 `getDocument.ts`）理解接口。定义按需加载，示例从 150,000 token 降到 2,000（-98.7%）。

变体是 `search_tools` tool：搜关键词只加载相关定义，还可带 detail level 参数（只要名字 / 名字+描述 / 全 schema），模型自己控制披露粒度。核心句：模型擅长导航文件系统，就别让它背工具目录。

与 Cloudflare 的差别在落点：Anthropic 是 agent 侧把 server 变成代码 API，Cloudflare 是 server 侧只导出两 tool、agent 侧零改造。同一洞察，部署位置不同——这决定了谁承担 sandbox 成本。

### 4. 红利展开：过滤、控制流、隐私、沉淀

- **结果先过滤**：10,000 行表格在执行环境里筛完，模型只看 5 行。聚合、多源 join、抽字段同理，不胀 context。
- **控制流下沉**：循环、条件、错误处理、轮询等待用代码写，不再 tool call 与 sleep 交替过 agent loop；条件树一次写出还省 TTFT——不用等模型逐个评估 if。
- **隐私 tokenize**［对照正文］：中间结果默认留在执行环境，模型只看显式 log/return 的。更进一步 harness 可自动 tokenize 敏感数据：客户邮箱电话从 Sheets 流向 Salesforce，MCP client 拦截换成占位符、另一端再还原，真实 PII 永不进模型 context；还可由此定义确定性数据流规则（什么数据能流向哪）。
- **状态与 skills 沉淀**：中间结果写文件跨操作续跑；agent 把写好的代码存成可复用函数，加 SKILL.md 就成 skill——工具箱随使用自进化。这节把 Code Mode 和 Skills 接上了：代码执行不只是省 token，是能力沉淀的载体。

### 5. token 数字口径：两个百分比都不能直引

- **Cloudflare 99.9%**：基线约 1.17M token 是"每个 endpoint 做一个 tool"的假想部署——没人真这么干（真干了窗口先爆）。对稻草人基线的百分比没有决策价值。真实收益表述：tool 定义 footprint 约 1,000 token 且固定，API 从 2,500 涨到 5,000 endpoint 也不变；新产品零新增定义。
- **Anthropic 98.7%**：150,000→2,000 是示例场景（连了多少 server、多少 tool 未给全），机制真实、数字不可迁移到别的部署。
- 两家共同的诚实点：Cloudflare 明说 footprint 固定是卖点；Anthropic 明说代价（下节）。引用时引机制和固定性，不引百分比。

### 6. 代价与边界：两文轻描淡写处

Anthropic 明说的：运行模型生成的代码需要安全执行环境——sandboxing、资源限额、监控，运营开销和安全面是 direct tool call 没有的；收益要和实现成本称。

两文都没展开的：

- **调试与错误恢复**：生成代码写错，整段 workflow 失败；单步 tool call 失败粒度细、模型可逐步纠偏。失败粒度变粗是 Code Mode 的结构性代价。
- **写操作审批与审计**：execute 里是带认证的 API client，PATCH/POST 在代码里连环执行，逐动作审批怎么插、审计日志记代码还是记每个实际调用，两文都没讲。OAuth downscope 只管权限范围，不管单次动作。
- **适用边界**：大 API 面（几千 endpoint）收益最大；小 tool 集（十几个）传统逐个调用更简单可控，sandbox 成本不值。判据先看 tool 面规模，再看写操作不可逆程度——后者高时即使 API 面大也要慎用或加审批层。

Cloudflare 横向对比一节值得扫：client-side Code Mode 要 agent 自带 sandbox；CLI 方案要 shell、攻击面大得多；dynamic tool search 要维护搜索函数且命中的 tool 仍占 token。server-side 的卖点是四者兼得：固定成本、agent 零改造、渐进披露内置、isolate 隔离。

### 7. 对照表：三种编排形状

| 形状 | 模型做什么 | 定义进 context | 中间数据 | 失败粒度 | 典型 |
|---|---|---|---|---|---|
| 逐个 tool call | 选 tool、填参、看结果、再选 | 全部预载 | 全穿模型 | 单步 | 传统 MCP client |
| Code Mode | 写代码调 API | 固定约 1,000 token / 按需加载 | 留在执行环境 | 整段 workflow | Cloudflare、Anthropic 本篇 |
| 预定义 runner | 选预定动作、填参 | 动作清单（小而固定） | runner 内部 | 单动作、可审计 | PingPilot Action Runner |

### 8. 与 Stone 主线的对照小结

- **PingPilot**：runner 与 Code Mode 两极。Ping 写操作不可逆、要审计、凭证绝不近模型——runner 的确定性是需求不是保守。设计文档应写明为何不选 Code Mode（凭证、写操作审批、确定性），这篇是现成的对照材料；反过来，只读查询面若 endpoint 膨胀，search 先行那一半可借。
- **#101 脑手分离**：同构。search/execute 是对形状表态，2,500 endpoint 是形状后面的实现；isolate 无环境变量、token 不进 sandbox，就是 #101 第三刀凭证结构隔离在工具层的实例。
- **open-memex**：tool 面小，痛点不在定义膨胀，不上代码执行；借 search 先行/渐进披露——capture/recall 接口先给目录与摘要、细节按需展开，和 wake note 分层同一思路。
- **easy-helix / agents-skills**：Anthropic 的"代码存成函数+SKILL.md 成 skill"与货架同构；区别在谁验收——agent 自沉淀的 skill 没过 Gate 就进工具箱，是 #102 eval 该管的口子。

### 9. 术语台账

- **Code Mode**：模型写代码调 API 代替逐个 tool call，代码作 compact plan 在 sandbox 执行。
- **progressive disclosure（渐进披露）**：定义/能力按需展开，先目录后细节，模型控制粒度。
- **V8 isolate**：Cloudflare Dynamic Worker 的轻量沙箱，无文件系统/环境变量、外连默认禁。
- **downscope**：OAuth token 按用户批准的权限收窄，agent 只得显式授予的能力。
- **tokenize（PII）**：harness 把敏感数据换占位符再进模型、另一端还原，真实数据不穿 context。

### 10. 细读指引

对照正文抠三处：Cloudflare "The footprint stays fixed, no matter how many API endpoints exist"——卖点是固定性不是百分比；Anthropic "LLMs are adept at writing code" 一句——全部论证的地基，模型写代码能力就是编排载体的选型依据；Anthropic 结尾代价段——厂商明说 sandbox/限额/监控是实现成本。讲回时能讲清三问（省什么、代价转移到哪、何时不用）加一处 PingPilot 两极对照，即算过关。

个人判断见学习笔记：[工具太多怎么办：动态 list、白名单 runner，还是 Code Mode](../learning-notes/tool-list-vs-code-mode-note.html)。
