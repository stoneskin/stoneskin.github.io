# Naman Pandey《9 个 FDE 用的 GenAI 模式》导读

[返回 AI 学习资料目录](./index.md)

> 清单第 75 份（组七 FDE 深挖，Stone 2026-11-28 批入）［摘要即可］
>
> 原文：Naman Pandey《9 GenAI Patterns Every Forward Deployed Engineer Should Know!》，LinkedIn 帖子，2026-11-25（[原文](https://lnkd.in/p/eCqAYEpk)）。441 likes、83 条评论。作者在 Cushman & Wakefield 做企业 AI。

## 导读层

### 价值判断

值得读。这是 FDE 的部署清单，不是理论——9 个模式就是 FDE 到客户现场真正会搭的东西，而且每一个都能对上 Stone 手头的工作：PingPilot 就是模式 3、5、6、7 的组合，WorkBuddy 是模式 3、4，open-memex 是模式 1，智囊团的周六轻扫是模式 8。读它不是学新概念，是拿一张清单反过来检自己手里的系统缺了哪块。

### 一句话结论

FDE 的价值不在接 LLM，在把 9 种模式拼成可靠的业务结果——RAG、抽文档、接业务系统、嵌 Copilot、人工复核、评测 harness、Guardrails、批量推理、微调，缺哪块都可能在生产里翻车。

### 为什么值得看

- **直接对上职业方向**：清单的重心就是 FDE 落地方法，这篇是 FDE 部署模式的整张地图，不是单点技巧。
- **有图有清单**：原图是 9 格信息图，每个模式给了适用场景和小流程图，比正文多一层信息（见精读层）。
- **评论区有好问题**：有人追问 9 个模式同时跑时谁来管它们之间的相互作用、谁来验证集体结果、失败了谁来调和——这个问题本身比帖子正文更值得想。

### 叙事主线

先立 premise：企业 AI 不是接个 LLM 就完事，FDE 的工作是选对架构模式解决真实业务问题。然后 9 个模式一字排开：RAG 答问题 → 抽文档变结构化数据 → agent 接业务系统干活 → Copilot 嵌进现有工具 → 人工复核高风险输出 → 评测 harness 卡发布 → Guardrails 挡敏感与越狱 → 批量推理摊薄成本 → 微调补领域短板。收尾一句话：FDE 的真正价值是把 AI 能力变成可靠的业务结果。

### 怎么读

只看下面的 9 个模式表就够了，重点看每格的"适用场景"——那是判断"这模式该用在哪"的唯一依据。读完顺手对一下自己的系统：PingPilot、WorkBuddy、open-memex 各缺哪几个模式，缺的记下来，以后深挖按这个顺序来。

## 精读层

![Naman Pandey 原图：Top 9 GenAI Patterns FDEs Ship，每个模式附适用场景与小流程图](./naman-genai-patterns-fde-original.gif)

*Naman 原图（已存本地，GIF 动图）：9 个模式每格都有"Best Suited for"适用场景和小流程图，信息比正文多。正文把模式 4 叫 Embedded Copilots，图里叫 Copilot in Existing Tool，是同一个东西。*

### 1. RAG over Internal Documents（内部文档 RAG）

- **正文**：检索企业知识，生成有依据、带上下文的回答。
- **图里补的**：适用场景是政策与知识问答、Support agent assist；流程是 Query → Retriever（top-k）→ LLM → 带引用的答案，文档先 embed 进 Vector DB。

### 2. Document Extraction（文档抽取）

- **正文**：把非结构化的 PDF、邮件、表单变成验证过的结构化数据。
- **图里补的**：适用场景是发票与理赔处理、KYC 与合同审阅；流程是 PDF/Email → Parse/OCR → LLM → 字段，带 Schema Check 与重试，输出进 ERP。

### 3. Agents on Systems of Record（接业务系统的 Agent）

- **正文**：把 AI agent 接到 CRM、ERP、工单系统，执行真实业务任务。
- **图里补的**：适用场景是 IT/HR 工单处理、订单与账户更新；Agent 通过 tool calls 读写 CRM、ERP、Ticketing，带 audit log。

### 4. Embedded Copilots / Copilot in Existing Tool（嵌进现有工具的 Copilot）

- **正文**：把 AI 助手直接嵌进企业已有的应用里。
- **图里补的**：适用场景是 CRM 与邮件起草、Service desk 侧边栏；现有应用里开 Copilot 面板，LLM 拿 context、ground、suggestion 三路输入。

### 5. Human-in-the-Loop Review（人工复核）

- **正文**：不确定或高风险的 AI 输出转给人工审。
- **图里补的**：适用场景是信贷与理赔决策、受监管的工作流；按置信度分流：高置信度自动批准，低置信度进人工复核，复核结果回流成 feedback。

### 6. Evaluation Harness（评测 Harness）

- **正文**：每次发布前，用 golden 数据集衡量 AI 输出质量。
- **图里补的**：适用场景是 pilot 的 go/no-go 签字、提示词与模型回归测试；Golden Set → 你的应用 → LLM Judge + Rule Checks → Go/No-go。

### 7. Guardrails Layer（Guardrails 层）

- **正文**：筛输入输出里的敏感数据、越狱与违规内容。
- **图里补的**：适用场景是面向客户的聊天机器人、PII 重的行业；输入 Guard → LLM → 输出 Guard，不安全的走 Block/Redact。

### 8. Batch Inference Pipeline（批量推理管线）

- **正文**：把大批量数据走定时离线 LLM 任务处理。
- **图里补的**：适用场景是 backlog 打标与分类、夜间报告摘要；Data Lake → Scheduler（夜间）→ LLM Workers → Warehouse。评论区有人补了一句：批量推理是让另外八个模式在规模上负担得起的那一个。

### 9. Fine-Tuned Domain Models（微调领域模型）

- **正文**：在领域任务与业务需求上微调基座模型。
- **图里补的**：适用场景是领域术语与输出格式、大批量低延迟任务；Base Model + Domain Data → Fine-tune → Evals → Endpoint，带 Iterate 循环。

### 小沐的分析与判断

- **对号入座（Stone 手头的系统）**：PingPilot = 模式 3（Jira/Ping 系统）+ 模式 5（L0–L3 人工确认，human on the loop）+ 模式 6（eval 方法论 + golden set + Verifier 一致率）+ 模式 7（Tier 1 确定性检查）；WorkBuddy = 模式 3（Jira/Outlook）+ 模式 4（Copilot CLI）；open-memex = 模式 1（记忆即内部知识库）；智囊团周六轻扫 = 模式 8（批量跑模型评测）。9 个模式里 Stone 已经在用 8 个的思路，只差模式 9——他不做微调，本地小模型走的是指针头路线（DMT 的 Decider 2B），不是 fine-tune。
- **评论区那个追问值得留着**：9 个模式各跑各的都没问题，合在一起还可能产出错误或未授权的业务结果——谁来管模式之间的相互作用、谁来独立验证集体结果、失败了谁来调和？这是 #70 九层架构 + #74 治理词都没有正面回答的问题，也是 PingPilot 做到 L3 之后迟早要碰的（Monitor 扩责方向，PR #26 只写了方向）。
- **这篇的上限**：它是清单不是设计——每个模式一句话定义 + 一张小图，没有实现细节、没有数字、没有失败案例。真要落深，得顺着模式名去找各自的一手资料（比如模式 6 去 #71 的 20 个评测工具，模式 7 去 #74 的治理词）。

### 证据不支持什么

- 9 个模式的"最佳实践"地位没有证据：帖子没给任何案例、数字或引用，模式清单是作者的经验总结，不是评测结果。
- 原图里的小流程图是示意，不是架构——连线与组件名不能直接当设计依据。
- 83 条评论没有全读，只看了置顶的两条（并发治理追问 + 批量推理摊成本）；评论区可能有补充和反驳，没核。

---

- 原文全文来自 LinkedIn og:description（完整，1386 字），原图已读（1080×1350 GIF，9 格信息图）；441 likes、83 条评论，发布于 2026-11-25。
