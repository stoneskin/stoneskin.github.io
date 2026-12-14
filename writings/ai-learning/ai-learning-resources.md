# AI 工程学习资源清单

[← 返回目录](index.html)

> 共 96 份（基础 19 篇 + 专题 77 条）。编号按清单呈现顺序：第一编 1–19，第二编按组顺序（组一 20–24、组二 25–28、组三 29–35、组四 36–39、组五 40–42、组六 43–45、组七 46–57）。2026-11-14 Stone 定重排，旧流水号作废；新增取下一个号（97…）。
> 分级：【对照正文】重要，对照原文读；【摘要即可】摘要已写到能独立成立，只看摘要、跳过原文（旧版导读的精读层同此标准）；【查阅型】工具书，按需翻；【概念即可】知道概念为止。
> 重心（Stone 定）：全部涉猎、FDE 与 Agent 为重点；深度押三处——FDE 落地方法、Agent 跑稳（Ops）、Evals 体系。
> 本站：导读与摘要见本目录各文件，学习笔记见 ../learning-notes/。编号与外部引用（站点计数）保持一致。
> 总索引（按编号找文件）：见 [站内目录](./index.html)——每表首列即编号；基础十九篇原文链接见目录第二节。
> 库内自足（Stone 2026-10-31 定）：重要资料的摘要写到不依赖原文站点也能学到精髓——库里有足够的学习内容及概要，不只留链接；旧资料缺摘要的，学习时补。

## 总目录

- **第一编 · 基础十九篇**（systemdesign.one）：对照正文 6 篇——#2 Patterns、#3 Multi-Agent、#5 Memory、#9 MCP、#13 Context Engineering、#16 Evaluation；其余摘要或概念即可。
- **第二编 · 专题进阶**（按主题组合）：
  - 组一 路由与编排：Router/调度（kafkaup）、Thin Orchestrator（Meta）、决策模型与 Jev、DeepSeek《Super-agent 设计探索》（第 23 份）、Anthropic《When to fold subagents into your main agent loop》（第 24 份）、Zarnappa Earnoor《LangGraph + MCP：生产级 AI Agents 背后的架构》（第 79 份）、LangGraph 官方文档（第 82 份）、Harrison Chase《The unreasonable effectiveness of ticketing systems for agents》（第 84 份）
  - 组二 记忆与检索进阶：Agentic RAG、Generative Agents、Karpathy《LLM Wiki》（第 27 份）、SAG2《无 embedding 多跳检索》（第 28 份，Jev 实战首例）、Ethan《RAG 评测：会搭 RAG 只是开始》（第 60 份）、Ethan 恩宇《重新学 RAG，别从选工具开始》（第 65 份）、Ayesha Shafique《Embeddings Explained in 30 seconds》（第 78 份）、PageIndex《Vectorless, Reasoning-based RAG》（第 96 份）
  - 组三 Harness 与课程：MIT 6.S950 Lec 5、MIT 6.S950 课程全景、UMich AASE、walkinglabs《Learn Harness Engineering》（第 32 份，动手搭完整 harness）、namiai《从零手写 Agent》（第 33 份，动手从零写 Agent + 拆解主流 Agent）、Microsoft《AI Agents for Beginners》（第 34 份，查阅型，只标 4 课）、xiaonancs《Codex 与同类对比》（第 35 份）、OpenAI《Harness engineering》（第 58 份）、Anthropic《Harness design for long-running apps》（第 59 份）、Iron Giant《Grok Bot 烧钱，Harness 治它》（第 61 份）、Who Verifies the Verifier?（第 62 份）、Anthropic《How we built our multi-agent research system》（第 66 份）、西瓜《AI用不好，不是模型的问题，是你缺5个底层知识点》（第 68 份）、Google《Agent Skills 官方库》（第 69 份）、Gaurav Pandey《大型 agentic AI 应用的架构草图》（第 70 份）、Maryam Miradi《AI Agent 评测工具全景》（第 71 份）、Atul Kumar《250 道 Agentic AI 面试题》（第 72 份）、Soheib Kiani《12 个 Agentic AI 治理词》（第 74 份）、Google Cloud Tech《生产环境 AI Agents 完整路线图》（第 76 份）、meow《Agent 长期记忆系统九部分设计》（第 77 份）、Google《Self-Improvement Memory》（第 80 份）、Lauren Tan《All Code Is Slop (Except Mine)》（第 81 份）、快手《当 AI 把写代码加速十倍，线上崩了谁来扛？》（第 83 份）、Roland.W《薄循环与厚循环：让 AI 智能体做好复杂业务的两种工作方式》（第 88 份）、delost《Harness, Loops and Graphs》（第 89 份）、Xu et al.《Harness²: Recursive Agent Harnessing for an Open World》（第 92 份）、Anthropic《The components of agent memory》（第 94 份）、Richard《Multi-Agent 上生产最致命的坑：用微服务分布式事务管住写操作一致性》（第 95 份）
  - 组四 框架与平台：Pi、Strands、Bedrock AgentCore、阿里云 AI Agent Handbook、Vishal Panchal《在 AWS 上建 AI 平台》（第 73 份）
  - 组五 教材与路线：Gulli《Agentic Design Patterns》、Sharma 12 步路线图、龙井《2 小时从零看懂 AI》、Ethan 恩宇《理解大模型如何生成一个 Token》（第 63 份）、Huberman Lab 李飞飞访谈《Using AI to Increase Your Intelligence & Enrich Humanity》（第 67 份）
  - 组六 交付与职业：FDE-Gym + OpenAI FDE、码良面试题单、Karpathy 理解漏斗、Ethan 恩宇《Agentic SDLC》（第 64 份）、Anthropic《The AI-native SDLC playbook》（第 85 份）、Anthropic《How Anthropic's engineers turn ideas into AI agents》（第 87 份）、Thorsten Ball《How I work with Agents》（第 90 份）、Ashpreet Bedi《The Proactive Agent Platform》（第 91 份）
  - 组七 FDE 深挖 / Agent Ops / 安全与治理（第 46–57 份）：FDE 深挖（Pragmatic Engineer、PostHog、RevenueBrew、Naman Pandey《9 个 FDE 用的 GenAI 模式》（第 75 份））、Agent Ops（Databricks、Temporal、Cresta、ByteByteGo 成本优化六策（第 52 份）、晓辉博士《Skill 自迭代能力改造指南》（第 53 份）、南晚《构建自己的 Agent 至少需要完成这些》（第 54 份））、安全与治理（OWASP ASI、NIST AI RMF、欧盟 GPAI Code、Anthropic《How Anthropic secures its AI-native SDLC》（第 86 份）、shane wei《讲透企业级 Agent 权限落地》（第 93 份））
- **附**：评价与缺口状态（2026-10-16 评价原文 + 2026-10-24 缺口状态更新）
- **变更记录**：按日期记每次增补与重整。

---

## 第一编：基础十九篇

> 来源：https://x.com/0xSilver_Time/status/2110546705838117326 （19 篇 systemdesign.one 深度文章）

## Agent 核心

1. **Agent vs ChatGPT 的区别**【摘要】 — agent 把 LLM 接上工具，形成"行动→观察→重试"循环；ChatGPT 是单轮问答，agent 是能自己调工具、看结果、调策略的多步任务系统 [原文](https://newsletter.systemdesign.one/p/ai-agents-explained)
2. **9 种 Agentic Patterns**【对照正文】 — reflection（自我检查）、tool use、planning、ReAct（边想边干）等 9 种模式，搭 agent 时的"设计模式手册" [原文](https://newsletter.systemdesign.one/p/agentic-design-patterns)
3. **Multi-Agent 架构**【对照正文】 — supervisor/worker、串行 pipeline、并行 fan-out、辩论共识；thinktank 的 panel+judge 就是 supervisor 模式的一种 [原文](https://newsletter.systemdesign.one/p/multi-agent-system)
4. **从零搭 Incident Response Agent 的血泪史**【摘要】 — 实战：工具怎么选、规划策略（ReAct vs 先规划后执行）、记忆怎么管、guardrails 怎么设 [原文](https://newsletter.systemdesign.one/p/how-do-ai-agents-work)

## 记忆与状态

5. **Agent State / Memory / Consistency**【对照正文】 — 短期记忆（context 内）vs 长期记忆（跨 session）；多步任务怎么保证 agent 不"失忆"不自相矛盾；open-memex 解的就是长期记忆这块 [原文](https://newsletter.systemdesign.one/p/ai-agent-memory)

## 检索与 RAG

6. **RAG Deep Dive**【摘要 · 与 Agentic RAG 合读】 — 查询时先检索外部文档拼进 prompt；解决知识截止+私有数据问题；关键在切分、检索、重排 [原文](https://newsletter.systemdesign.one/p/how-rag-works)
7. **Vector Database Deep Dive**【摘要】 — 存 embedding 做语义检索；选型（Pinecone/Milvus/Qdrant/pgvector）；什么时候该用什么时候不该用 [原文](https://newsletter.systemdesign.one/p/what-is-a-vector-database)
8. **HNSW 十亿向量毫秒检索**【摘要】 — 分层图索引，不用全量扫描；理解向量库底层的必看 [原文](https://newsletter.systemdesign.one/p/hnsw-vector-search-explained)

## 协议

9. **MCP Deep Dive**【对照正文】 — Anthropic 的开放协议，统一模型接工具/数据的接口；一次适配，到处可用 [原文](https://newsletter.systemdesign.one/p/how-mcp-works)
10. **A2A Protocol**【摘要】 — 不同厂商 agent 之间怎么通信协作；MCP 是 agent 接工具，A2A 是 agent 接 agent [原文](https://newsletter.systemdesign.one/p/agent-to-agent-protocol)
11. **用 MCP 搭 Research Agent**【摘要】 — 实战端到端：规划研究问题→搜索资料→综合结论 [原文](https://newsletter.systemdesign.one/p/how-to-build-an-ai-research-agent-with-mcp)

## LLM 基础

12. **LLM 到底怎么工作**【摘要】 — token、embedding、attention、context window；理解模型怎么"看"字，才能写好 prompt [原文](https://newsletter.systemdesign.one/p/llm-concepts)
13. **Context Engineering 101**【对照正文】 — 窗口里放什么怎么放：system prompt、示例、检索结果、历史、工具定义；核心是取舍 [原文](https://newsletter.systemdesign.one/p/what-is-context-engineering)
14. **垂直领域小模型**【摘要】 — 特定任务上小模型+好数据能打败大模型；成本低延迟低可本地部署 [原文](https://newsletter.systemdesign.one/p/fine-tuning-small-language-models)

## 生产与评估

15. **AI App 扩到 100 万用户**【摘要】 — 缓存、batch、小模型处理简单任务大模型只处理复杂；跟 router 三层架构一个思路 [原文](https://newsletter.systemdesign.one/p/llm-inference-cost-optimization)
16. **29 个 LLM 评测概念**【对照正文】 — 测试集、打分标准、LLM-as-judge（跟 thinktank judge 同思路）、人工评估 [原文](https://newsletter.systemdesign.one/p/llm-evals)
17. **设计个人 AI 助手**【摘要 · 低优先】 — 流式输出、会话历史、检索增强；偏产品向 [原文](https://newsletter.systemdesign.one/p/ai-chat-assistant)

## 训练

18. **Fine Tuning Deep Dive**【概念即可】 — 领域数据微调提准确率；什么时候该微调 vs RAG/prompt 就够（多数情况后者就够） [原文](https://newsletter.systemdesign.one/p/llm-fine-tuning-guide-with-lora-and-qlora)
19. **21 个强化学习概念**【概念即可】 — agent 在环境里行动靠 reward 调策略；RLHF 就是 RL 的一种应用 [原文](https://newsletter.systemdesign.one/p/what-is-reinforcement-learning)

---

## 第二编：专题进阶（按主题分类）

### 路由与编排

- **Router/调度**【摘要即可】 — router 是 AI 产品的"调度台"——决定请求进哪个能力、花多少成本；信息不足或高风险时追问/降级/拒绝/转人工。 [原文](https://x.com/kafkaup/status/2110500904868757542) [导读](./router-scheduling-summary.html)
- **Meta《The Thin Orchestrator》**【摘要即可】 — Meta 数据列接入系统的 Agent 架构复盘：第一版"全知单 agent"上生产幻觉（概念互相污染），重构成 1,300 行薄编排器 + 14 个隔离上下文的专家子 agent。 [原文](https://engineering.fb.com/2026/10/19/ml-applications/thin-orchestrator-ai-agent-architecture/) [导读](./thin-orchestrator-summary.html)
- **决策模型（Decision Models）与 Jev**【摘要即可】 — 2026 年 9 月起的新品类——模型不写文本，只输出概率/选项/分数，当 LLM-as-a-Judge 的替代。Jev（TypeSafe，9/15）开创，一个月内 14 个跟进（Perplexity Decider、Cloudflare Clef、OpenAI Decisions API、Microsoft Decision-1 等），多数是小开源模型后训练的"打分头"。 [原文](https://hamel.dev) [导读](./decision-models-and-jev-summary.html)
- **DeepSeek《Super-agent 设计探索》**【摘要即可】 — 多任务的上限是人的注意力（3–5 会话）；Router + Worker 两层、事件订阅直通、异步全双工、存算分离、独立 Watchdog；实验 p50 12.4 分钟对单会话 p95 29.5 分钟，代价是 Token 近 4 倍；安全 §8.4 最尖锐。 [原文转贴](https://www.uied.cn/posts/922127) [原型](https://github.com/deepseek-ai/dsh-superagent-prototype) [导读](./deepseek-super-agent-guide.html) [摘要](./deepseek-super-agent-summary.html)
- **Anthropic《When to fold subagents into your main agent loop》**【摘要即可】 — 单 Agent + Skills 在多家企业部署对比中经常打赢"一 prompt 包打天下"与"多 subagent"两种设计，质量更高、成本与延迟更低；subagent 只留三处（上下文膨胀致可测量下降、可并行即弃的新鲜窗口、选工具困难或指令冲突）；迁移凭任务完成 eval、一次折一个；与 DeepSeek Super-agent 互补——Claude 讲一个任务内部怎么精简，DSH 讲一组任务长期并行怎么组织。 [原文](https://claude.com/resources/articles/building-agents-when-to-fold-subagents-into-your-main-agent-loop) [迁移 kit](https://github.com/anthropics/single-agent-loop-kit) [导读](./claude-fold-subagents-guide.html)
- **Zarnappa Earnoor《LangGraph + MCP: The Architecture Behind Production-Ready AI Agents》**【摘要即可】（第 79 份，Stone 2026-11-29 批入） — LinkedIn 帖子（2026-11-29）：五层生产架构（FastAPI、LangGraph、MCP、数据与记忆、部署与 LLM 基础设施）；价值在区分——LangGraph = 编排与工作流控制，MCP = 连外部工具的标准方式，两者互补，对上 PingPilot 的 Analyzer / Action Runner / Verifier 与 Stone 五层文章的 Graph 定位；记忆层三件套（Redis + PostgreSQL + 向量库）对上 open-memex；弱点：五层只列名字、无层间交互与失败模式，评测与安全只提一句，无代码无数字无实测。 [原文](https://lnkd.in/p/eQdQwpF2) [导读](./langgraph-mcp-architecture-guide.html)
- **LangGraph 官方文档**【对照正文】（第 82 份，Stone 2026-12-05 批入） — LangChain 团队的低层编排框架与运行时（Python/JS）：把工作流定义成共享状态 + 节点 + 边的图，确定性步骤与 LLM 步骤可混用；核心是 durable execution（持久化/checkpoint）、streaming、human-in-the-loop，不规定 prompt 或 agent 架构；示例多用 LangChain 接模型与工具，但 LangGraph 本身不依赖 LangChain。价值在对照——PingPilot 手写的 Case Engine + plan 按依赖拆 group + session 持久化 + 逐次审批，就是同一套状态机/图，LangGraph 是现成参考实现；#79 只讲了 LangGraph 在五层架构里的角色（编排与工作流控制），这份是一手来源，学概念与用法。Ethan 恩宇 2026-12-04 X 帖（LangChain 构建 / LangGraph 编排 / Langfuse 观测评测）引出，Stone 定只收 LangGraph 方向，LangChain 与 Langfuse 不单列。导读与摘要学习时补。 [官方文档](https://docs.langchain.com/oss/python/langgraph/overview) [Ethan 原帖](https://x.com/UPing123zzz/status/2129059293488128502)
- **Harrison Chase《The unreasonable effectiveness of ticketing systems for agents》**【对照正文】（第 84 份，Stone 2026-12-06 批入） — LangChain 创始人 Harrison Chase 的 X Article（2026-12-05，4 分钟）：工单系统是人和 Agent、Agent 之间沟通的好办法，解三件最难的事——评测与规格、长程状态、异步人在回路；按"谁开单、谁做单"分四种（人→人基线、人→Agent 评测、Agent→人异步 HITL、Agent→Agent 长程状态）；四种随能力往前移（人先做几单 → Agent 学 → Agent 自己做）；聊天和工单并存；工单本身要能验收，还适合做审计；不必上专门系统，git 或文档也能跑。价值在对照——PingPilot 就是一套工单系统上的 Agent：golden set + spike 是"人开单、Agent 做单"的 eval 集，L0–L3 与审批队列是"Agent 开单、人做单"的异步 HITL，Case Engine + plan 分组 + session 是"Agent 开单、Agent 做单"的长程状态，信任层 Audit log 是审计；可直接偷的两条明规则——"Agent 开单，人关单；Agent 永远不自己关自己的单"（P0-2 已接近，未写成规则）与"case 本身带验收标准"（plan 有 post-condition，case 一级未明确）；光谱式推进是 L 级毕业制的另一种说法。弱点：概念文，无数字、无实测、无代码；PingPilot 在评测方法论与验证分层上走得更远。中文转述见 shao__meng（@shao__meng，2026-12-05）。导读与摘要学习时补。 [原文（X Article）](https://x.com/hwchase17/status/2129260263098679585) [中文转述](https://x.com/shao__meng/status/2129398675290173832)

### 记忆与检索进阶

- **Agentic RAG**【摘要即可】 — 标准 RAG 的病在中间没人验货；Agentic RAG 把"检索→生成"的直线改成"检索→评估→决定回答还是重试"的循环。 [原文](https://blog.bytebytego.com/p/how-agentic-rag-works) [导读](./agentic-rag-summary.html)
- **Generative Agents / Smallville 论文**【摘要即可】 — Agent 记忆系统的开山之作。25 个 agent 在 Smallville 小镇里生活两天， emergent 出传派对邀请、约会、协调到场等社会行为。 [原文](https://arxiv.org/abs/2304.03442) [导读](./generative-agents-summary.html)
- **Karpathy《LLM Wiki》**【摘要即可】 — RAG 每次都从头找答案、不积累；LLM Wiki 让 LLM 把知识一次编译进持久 wiki，越用越富；摘要含 Graphify 实现。 [原文](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) [导读](./karpathy-llm-wiki-guide.html) [摘要](./karpathy-llm-wiki-summary.html)
- **SAG2《Embedding-Free Multi-Hop Retrieval with BM25 and JEV》**【摘要即可】 — 无 embedding 多跳检索：本地只剩 SQLite + BM25 索引，Jev（TypeSafe 决策模型，Noul 是非题 → 0–1 概率）在查询时逐段判“是不是必需证据”，好段供词扩下一轮，最多两轮；MuSiQue Recall@10 86.62%、2WikiMultiHopQA 97.43%、HotpotQA 99.00%，三项第一，索引 11,656 段 2.36 秒、25.87 MiB、离线零模型调用；但语义类企业题只有 58.40%、四跳完整覆盖率 28.31%，且判断走 hosted Jev、非完全离线。 [原文](https://arxiv.org/abs/2610.22588) [评测代码](https://github.com/Zleap-AI/SAG-Benchmark) [导读](./sag2-guide.html) [摘要](./sag2-summary.html)
- **Ethan 恩宇《RAG 评测：会搭 RAG 只是开始》**【摘要即可】（第 60 份，Stone 2026-11-19 批入） — RAG 答错先问错在哪一层：检索层没找到、找到了模型却胡编、没胡编但引的是旧版；三个“不等于”（忠实于上下文 ≠ 符合事实、切题 ≠ 正确、命中 ≠ 找全）；评测是持续验证机制（标准答案 + 权威来源的评测集、检索与生成分开测、逐条记检索 / 证据 / 回答 / 成本 / 延迟、改动后同一套测试集回归验证）；直接对上 open-memex 0.11.0（rerank + memory_recall）：D79 的 R@1 / MRR 是检索侧实测版，生成侧 Faithfulness / Correctness 是缺的另一半，过期记忆 = 旧版政策，评测集最该先补“记忆已更新、旧记忆还在库里”一类 case。 [原文](https://x.com/UPing123zzz/status/2123245117930942775) [导读](./ethan-rag-eval-guide.html)
- **Ethan 恩宇《重新学 RAG，别从选工具开始》**【摘要即可】（第 65 份，Stone 2026-11-26 批入） — 别从 LangChain、LlamaIndex、向量库开始，先搞清一份原始文档怎么变成模型回答中的一句话；两条链路（离线索引、在线查询）；上游丢的东西下游换再强的模型也找不回来（采购表解析破表结构、报销 2025/2026 双版无版本管理）；分层故障定位六问（原始数据、解析保留、切片语义、检索召回、重排淘汰、上下文完整）；语义相似 ≠ 业务相关（"支持退款" vs "不支持退款"）；按问题选技术（结构化数据 SQL、关系密集 GraphRAG、动态证据 Agentic RAG）；评测基线先行（几十道题、一次只改一个变量，比 Recall@K、准确性、忠实度、延迟、成本）；Demo 会跑 ≠ 交付完成。直接对上 open-memex 记忆管线每层与 Helix context 阶段。采购表与报销例子是示意例子，Brij 的七层选型清单只当附录，导读里已标明。 [原文](https://x.com/UPing123zzz/status/2125898218152309243) [导读](./ethan-rag-relearn-guide.html)
- **Ayesha Shafique《Embeddings Explained in 30 seconds》**【摘要即可】（第 78 份，Stone 2026-11-29 批入） — LinkedIn 帖子（2026-11-22）：8 点速查表（向量定义、语义空间、维度与成本、余弦相似度、向量运算、语义搜索、RAG、多模态）+ 给 leaders 的 3 点治理提醒；价值在治理段——向量可还原（Morris 等人 2023）、语言选型会悄悄漏结果、embedding 模型选择决定整个搜索栈的质量成本与数据驻留，直接对上 open-memex 的 embeddings gate 与 opt-in 跨语言 rerank（0.11.0 排队项）；弱点：30 秒科普、无训练机制、无 chunking、无 ANN、无失效模式，king − man + woman 是静态词向量例子、对现代上下文 embedding 有误导性。 [原文](https://lnkd.in/p/erHVvyUb) [导读](./embeddings-explained-guide.html)
- **PageIndex《Document Index for Vectorless, Reasoning-based RAG》**【摘要即可】（第 96 份，Stone 2026-12-14 批入） — 开源项目 vectifyai/pageindex（MIT，2025-04 建仓，2026-12-14 核 41,274 star）：不用向量库的 RAG——不切块，先把文档建成目录式树索引，检索时 LLM 顺树推理定位具体章节（像专家翻 10-K），答案指回原文页码。原帖数字：FinanceBench 98.7%、向量 RAG 约 50%，建索引约每页 0.001 美元，pip 安装或接 Claude Code。shane wei 转述加判断（2026-12-14）：价值不在扔掉向量库，在检索目标从找相似拉回找相关——企业文档是相似但不相干的重灾区（制度新旧版本、口径接近的数字、合同正文与附件打架），按结构找自带章节页码上下文；页码出处让财务法务核对与评测有抓手；保留三条——98.7% 是原帖金融文档数字、自家文档能否复现要自己测，顺树推理每次提问多调几次模型（建索引便宜≠提问便宜），结构乱无目录的材料树质量决定上限；结论按文档类型分工：结构清楚讲究出处的长文档（财报、合同、监管文件、手册）试它，零散短内容向量检索依然省事。同组 #28 SAG2 无 embedding 多跳检索是同一方向的先行例子；与 #94 wiki 知识地图同理——用结构代替相似度。保留：98.7% 为项目自报、未独立验证，Brady Long 原帖 hype 味；收 repo 与分工判断，不收数字。导读与摘要学习时补。 [repo](https://github.com/vectifyai/pageindex) [shane wei 原帖](https://x.com/szw666888/status/2132364651765834128) [Brady Long 原帖](https://x.com/thisguyknowsai/status/2131691092630499435)

### Harness 与课程

- **MIT 6.S950 Lecture 5《The Harness》**【对照正文】 — Agent = LLM + Harness；这一讲不教新机制，教三件事——怎么看清它（可观测性）、怎么管住它（可控性）、到底需要多少它（无通用最优），且每条做法都追到几十年前的系统原则。 [原文](https://agencyai.mit.edu/w5/) [导读](./mit-6s950-harness-lecture-summary.html)
- **MIT 6.S950《Agency with AI》课程全景**【对照正文】 — 整门课只教一件事——Agency，即"什么该委托、什么该验证、什么该留给自己做"的判断力；第 29 份是其中 Lec 5 一讲，本份是全景地图。 [原文](https://agencyai.mit.edu/) [导读](./mit-6s950-course-panorama-guide.html)
- **UMich EECS 498 AASE《Applied Agentic Software Engineering》**【分讲分级】 — 把"指挥 agent 写代码"当工程学科教的大学课程——先学开（Aider），再拆真 harness（Claude Code / Codex / Aider 的 loop、skills、guardrails、subagents、compaction），最后在现成 harness 上做东西。与 MIT 6.S950（第 30 份）互补：MIT 偏原理，这门偏工程实践与拆解。 [原文](https://github.com/eecs498-aase/materials) [导读](./umich-aase-summary.html)
- **walkinglabs《Learn Harness Engineering》**【分讲分级】 — 清单里第一份“从零亲手搭一个完整 harness”的动手课程——同一个 Electron 知识库应用，从纯 prompt 一步步走到完整 harness，每步测弱 harness vs 强 harness 的实测差。 [原文](https://github.com/walkinglabs/learn-harness-engineering) [导读](./learn-harness-engineering-summary.html)
- **namiai《从零手写 Agent》**【分课分级】 — 中文动手系列——从 100 行循环亲手搭出一个完整 Agent，配可运行代码（到 EP11 共 49 个测试），再拿 11 个零件当尺子拆 7 个主流 Agent；Gulli 那本是模式教材，这份是“亲手搭一遍”的对照。 [原文](https://namiai.tech/agent/?v=1) [导读](./namiai-agent-summary.html)
- **Microsoft《AI Agents for Beginners》**【查阅型】 — 微软的 18 课入门课程（文字 + 短视频 + Python 代码，简体中文译本齐全）；七成内容是清单已有材料的入门版（设计模式、RAG、记忆、多 Agent 均有更深的在册版本），只标 4 课值得看：第 14 课 Microsoft Agent Framework（清单里唯一的微软 Agent 栈）、第 15 课 Computer Use Agents（补 Sharma 路线图缺口 03 操作电脑界面）、第 17 课本地 Agent、第 9 课元认知；代码示例须 Azure 账号 + Microsoft Foundry 才能跑全。 [原文](https://github.com/microsoft/ai-agents-for-beginners)
- **xiaonancs《Codex 与同类对比》**【摘要即可】 — Codex/Claude Code/Opencode 七维架构对比（《OpenAI Codex 源码深度研究》第 24 章）：governance 层位是根本差异（内核沙箱 vs 26 种 hook vs HTTP 后端）；Codex 协议中枢 app-server + 双轨持久化是真优势，Hook 运行时只有 AfterAgent 是最大债；附任务矩阵与"入口对象→主循环→安全边界"三步评估法。注意：全系列 AI 写作，数字为 2026 年 5 月快照，Codex 行号未逐条核验。 [原文](https://github.com/xiaonancs/codex-source-analysis/blob/main/Part%20III%20Comparative%20Analysis/24-Codex%E4%B8%8E%E5%90%8C%E7%B1%BB%E5%AF%B9%E6%AF%94.md) 另见 Maarten Grootendorst《A Visual Guide to Agent Harnesses》（2026-11-30）：同方法另一根尺子——上下文预算 / 记忆系统 / 多端架构；TinyAgent 600 行 baseline + Pi / OpenCode / Hermes / OpenClaw 四框架，版本钉死 2026-12 快照；文末三张总表可与本文三步评估法并用。中文译文 jiangding01（22 张图；译文未逐字核对，内容按英文原文判断）。 [中文译文](https://x.com/i/article/2127949340752986112) [英文原文](https://newsletter.maartengrootendorst.com/p/a-visual-guide-to-agent-harnesses)
- **OpenAI《Harness engineering：leveraging Codex in an agent-first world》**【摘要即可】（第 58 份，Stone 2026-11-15 批入） — 5 个月、0 行手写代码、约 100 万行、约 1,500 PR 的 agent-first 实战记录；“harness engineering”这个词推成主流的那篇（词是 2025-11-04 Dex Horthy 先造，Anthropic 2025-11-26 先出成体系做法）；核心：AGENTS.md 当目录、docs/ 当 system of record、enforce invariants 不 micromanage、golden principles + 定期清理当垃圾回收；人 steering、agent 执行，稀缺资源是人的时间注意力。 [原文](https://openai.com/index/harness-engineering/) [导读](./openai-harness-engineering-guide.html)
- **Anthropic《Harness design for long-running apps》**【分节分级】（第 59 份，Stone 2026-11-15 批入） — 长任务 harness 第二篇（续篇；第一篇《Effective harnesses》Stone 未收）：context anxiety 与 context reset、自评失灵 → 生成与评价拆开、怀疑型 evaluator（四条标准 + few-shot 校准 + Playwright 实测 + 硬阈值）、planner + generator + evaluator 三 agent、sprint contract；模型一强就拆 harness（Opus 4.6 拆掉 sprint 结构）；贵 20 倍以上但单 agent 版核心玩法是坏的，DAW 约 4 小时、$124。 [原文](https://www.anthropic.com/research/harness-design-long-running-apps) [导读](./anthropic-harness-design-guide.html)
- **Iron Giant《Your Grok Bot Is Burning Money — Harness Fixes It》**【摘要即可】（第 61 份，Stone 2026-11-23 批入） — Grok Bot 的 harness 实战：贵模型写字、便宜模型（Jev）做决策、Harness 强制执行、Swarm 扩展；Chief 只路由不执行、每个 Bot 五字段合同（填不出 FORBIDDEN 即角色没想清楚）、/workspace 文件代聊天、三道关卡（来源/证据/行动）、HANDOFF.md、ACTION_LOG.md；Jev 三种类型化问题（Choice/Score/Noul）加阈值升级；10 个提示词按搭建顺序给。 [原文](https://x.com/irongiantXBT/status/2122662343306059780) [导读](./iron-giant-grok-harness-guide.html)
- **Who Verifies the Verifier? Co-Evolving Inspectable Graders with Self-Improving Agents**【摘要即可】（第 62 份，Stone 2026-11-26 批入） — 没有标准答案的任务上，评分器自己进化：可读的缺点检测器表达式、10 项锚定集选拔、fail-closed 与 validity gate 双守卫；MBPP+ 一致率 +0.21（0.625 对 0.417），Double Ratchet 保留 ground truth 提升的 88–110%；去掉锚定会塌成永远通过的空壳，而下游任务分数完全看不出来——任务分数不能认证评分器；报告任务一次真实 proxy gaming（标签无值 30%→1%）与审计的审计（judge 也要任务合同）。 [原文](https://arxiv.org/abs/2610.11464) [导读](./who-verifies-the-verifier-guide.html)
- **Anthropic《How we built our multi-agent research system》**【摘要即可】（第 66 份，Stone 2026-11-26 批入） — Claude Research 的多 agent 复盘：lead（Opus 4）写计划、拆任务，subagent（Sonnet 4）并行搜索；多 agent 比单 agent 好 90.2%（广度优先查询内部评测）；赢的机制主要是花了更多 token（BrowseComp 方差 80% 由 token 量解释）；代价是普通聊天的 15 倍 token、单 agent 的 4 倍；适用边界：重并行、信息超一个窗口、工具多又复杂才赢，编码类与强依赖任务不适合；brief 写死、按问题规模配资源、工具自己修自己（40% 提速）、文件 + 引用防传话、评测从 20 条开始、LLM-as-judge 单次调用、生产可靠性（续跑、追踪、彩虹发布）。正好补上 #24 折叠 subagent 的反面拼图。 [原文](https://www.anthropic.com/engineering/multi-agent-research-system) [导读](./anthropic-multi-agent-research-guide.html)
- **西瓜《AI用不好，不是模型的问题，是你缺5个底层知识点》**【摘要即可】（第 68 份，Stone 2026-11-27 批入） — 五个叠加递进的底层知识点：提示词工程（把话说对）→上下文工程（给对信息）→Harness 工程（配工具立规矩）→Loop 工程（让他自己转）→Graph 工程（组队干活）；价值在框架本身 + 锚点（Anchor Points）概念 + 五维自查清单，不在单层（单层清单已有更深的材料）；五层框架另有社区依据（Roberts《The Prompting Stack》2026-07-26、Steinberger 7/17 推文、dev.to、LinkedIn，视频 2026-08-07 在这些讨论之后，是中文普及不是首创），但"严格递进的栈"只是其中一种讲法（Roberts 称变迁史、dev.to 称同心圆控制）；三个数字（5%~10% vs 2~3 倍、中间遗漏 30%、30 名开外到前 5）是视频的说法、未经核实，15× 成本与 #66 的数字吻合；视频无字幕，小沐未逐字核对原片，导读以 Stone 的总结为准。 [原文](https://www.youtube.com/watch?v=Etq_y6CqNh4) [导读](./five-layer-ai-stack-guide.html)
- **Google《Agent Skills 官方库》**【摘要即可】（第 69 份，Stone 2026-11-28 批入） — Google 官方 Agent Skills 库（github.com/google/skills，Cloud Next 2026 发布，Apache 2.0）：200 多个第一方 skill 按需加载；价值三处——官方 skill 写法的大样本（对照 Stone 的 skill 写作方法论）、Agent Platform 的 eval/registry 组（Eval Flywheel、Prompt Management、RAG Engine、Skill Registry）与 PingPilot、智囊团直接相关、Agent Skills 格式正在成行业标准；分类清单全收进导读（2026-11-28 快照，主清单 219 项，重点标出），大头是 GCP 运维（GKE 占 54 个），日常 AWS 不用整库装。导读另附库外 skill 一则（last30days，Stone 2026-11-28 定只进 skill list、不占学习清单编号）。 [原文](https://github.com/google/skills) [导读](./google-agent-skills-guide.html)
- **Gaurav Pandey《大型 agentic AI 应用的架构草图》**【摘要即可】（第 70 份，Stone 2026-11-28 批入） — LinkedIn 帖子（2026-11-26）：9 层生产架构（渠道、AI Gateway、编排、模型、MCP 工具、知识与记忆、异步骨干、信任层、CI/CD），模型只是一个框；价值在对照——信任层（kill switch、agent 身份、eval 门禁、金丝雀回滚）与 PingPilot、智囊团直接相关，kill switch 与 agent 身份两项值得补进设计清单；弱点：草图清单、无实现细节、工具 Azure 重。 [原文](https://lnkd.in/p/eDSgKe-b) [导读](./large-agentic-app-architecture-guide.html)
- **Maryam Miradi《AI Agent 评测工具全景》**【摘要即可】（第 71 份，Stone 2026-11-28 批入） — LinkedIn 帖子（2026-11-23）：20 个评测工具按 5 组排（Eval 框架、RAG 与回答评测、追踪与可观测性、测试与红队、Agent 基准）；价值在对照——PingPilot eval 方法论（golden set + Verifier 一致率 + L3 毕业）的工具箱对照，追踪层对证据链、红队层对 L2 对抗验证、基准层对回归测试；弱点：只给地图不给比较、无实测无分数，不能直接当选型依据；作者承诺的横向对比（DeepEval vs Ragas vs Langfuse vs Phoenix vs Opik vs Promptfoo）还没发。 [原文](https://lnkd.in/p/eqXkHByS) [导读](./ai-agent-evaluation-tools-guide.html)
- **Atul Kumar《250 道 Agentic AI 面试题》**【摘要即可】（第 72 份，Stone 2026-11-28 批入） — LinkedIn 帖子（2026-11-27）：250 道题 18 组全文（Agent 基础、Harness、规划推理、工具调用、MCP 与 A2A、上下文工程、记忆、Agentic RAG、多 Agent、框架、评测、Judge 与基准、安全、Guardrails 与 HITL、生产可靠性、成本与可观测、系统设计、编码与电脑操作）；题的质量高，问的都是怎么做决定而不是背定义；两用——AI SA 面试自测卷 + 设计评审提问清单（终止条件、HITL、评测先于 RL 直接对应 PingPilot/WorkBuddy 的设计决策）；弱点：只有题目没有答案，答案得自己写；"来自 GitHub 真实面试准备仓库"是帖子正文的说法，题库本身没逐题标注出处。导读含 250 道题全文。 [原文](https://lnkd.in/p/e79iseqW) [导读](./agentic-ai-interview-questions-guide.html)
- **Soheib Kiani《12 个 Agentic AI 治理词》**【摘要即可】（第 74 份，Stone 2026-11-28 批入） — LinkedIn 帖子（2026-11-26）：12 个治理词按三阶段排（跑前：Risk Tiering、Agent Identity、Least Privilege、Policy as Code；每次行动：Guardrails、Human in the Loop、Budget Limits、Kill Switch；事后持续：Audit Trail、Observability、Continuous Evals、Red Teaming）；价值在对号入座——Agent Identity 与 Kill Switch 正是 #70 点过的值得补进 PingPilot 的两项，L0–L3 就是 Risk Tiering，human on the loop 就是 Human in the Loop；弱点：每词一行定义，无实现细节、无工具选型；三个资源链接目的地未验证。 [原文](https://lnkd.in/p/e8DVhcqC) [导读](./agentic-ai-governance-terms-guide.html)
- **Google Cloud Tech《How Google engineers build AI agents in production (complete roadmap)》**【摘要即可】（第 76 份，Stone 2026-11-28 批入） — YouTube 视频（2026-11-23，27 分 31 秒）：五位 Google 工程师讲生产环境 agent 四层——学习（仓库地图、磁盘 Markdown 计划与任务清单、模块化 Skills 三步加载）、守卫（确定性检查、git hook 防作弊、重试上限三次、门配置 Agent 碰不得、先写门再改 Skills）、评审（生成与批评分开、独立评审 Agent 全新上下文、大 PR 换切法、Repo Walkthrough 多模态）、打分（工具使用、结果加轨迹、多轮、交接与端到端）；价值在对号入座——守卫层 = PingPilot Tier 1 + 信任层，评审层 = Verifier，打分层四种模式 = eval 方法论的现成对照（多轮与交接是现成要补的两块），学习层 = open-memex + #69；弱点：无任何数字、四层是框架不是教程。 [原文](https://youtu.be/BKVDdL1InsA) [导读](./google-agents-production-roadmap-guide.html)
- **meow《如果自己开发一款 Agent，长期记忆系统应该怎么设计？》**【摘要即可】（第 77 份，Stone 2026-11-29 批入） — 一篇 X 长帖给出的 Agent 长期记忆子系统九部分设计（准入、分层、双路径写入、主动检索、后台整合、时序与遗忘、隔离与治理、程序性记忆、存储架构）；价值在对照——与 open-memex 高度重合（local-first、SQLite 唯一权威源、Markdown 可重建视图、FTS5 BM25、向量只作可选层），九点借鉴已记进 open-memex 设计文档 §18 Phase 5（2026-11-29，PR #90）；弱点：设计帖不是实测系统，无数字、无代码、无基准，九部分无优先级；程序性记忆一条不归 open-memex 管。 [原文](https://x.com/meow2149/status/2126748351265968611) [导读](./meow-memory-subsystem-guide.html)
- **Google《Self-Improvement Memory Enables Continual Recursive Self-Improvement》**【摘要即可】（第 80 份，Stone 2026-11-29 批入） — Google 论文（arXiv:2611.18856，2026-11-13，Google Cloud AI / DeepMind / Penn State）：CRSI——benchmark 或模型换了之后，harness 优化从旧 harness 继续、权重冻结；SIM 是给 harness 优化器（提议者 + 选择者）的结构化记录，按反复出现的 harness 问题分组，每条尝试记改动 + 理由、预测与实际结果、来源；预测先写、测完再核对，只记被选中的改动。数字是实测：coding 十组配对 +2.36 分（p=0.003，9/10 赢），跨数据集六组全赢，跨模型 Opus→Gemini +3.60–11.33；只记 root cause 处处输给完整 SIM。价值在对照——D78 curation_feedback 的学习闭环、D97 verdict 的理由 + 预测/观测记录、D79"只看次数不够"的实测证据；反面提醒：换代模型上迁移会翻车（Gemini 4 Argon −0.8），verdict 的来源（哪个模型记的）得留着。弱点：独立重复只在 coding 上做了十次，其他 domain 每条件一次；无代码发布；视频标题"永遠不再失憶"是夸大，权限与版本控制那段论文里没有。 [原文](https://arxiv.org/abs/2611.18856) [中文视频讲解](https://youtu.be/xr27lNV-sKM) [导读](./sim-memory-guide.html)
- **Lauren Tan《All Code Is Slop (Except Mine)》**【摘要即可】（第 81 份，Stone 2026-11-29 批入） — AI Engineer CODE 演讲（2026-11-11 演讲、11-14 上线，约 17 分钟）：Grok Bot 团队 2026 年 10 月合 11,000 多个 PR、回滚率约 0.5%、227 人参与、她个人审 3,000 多个——数字是团队自报、无第三方验证；核心是约束下沉、倒金字塔——能用目录与 API 架构直接杜绝的别靠口头提醒，能写进类型系统与 Lint 拦死的不写进 AGENTS.md；配三条约束（封高危 API、目录结构喂上下文、禁 99% 注释逼修根因）与反 Loop 警告（内循环本身产屎山，套自动化只会更快产屎山、更快烧 token）。配套：可乐AI实验室第 3 期二手转述（2026-11-24，13:22）+ 分享包两份文档（dune-init skill、Grok Bot 全域总则）。对我们的用处（Stone 定先讲这个）：open-memex §20 记忆写入门槛（单次纠偏不入记忆、三要素立规矩）与规则下沉；thinktank 评审分级（常规不审、高风险才 1 次对抗验证）已进 AGENTS.md；harness-landing Phase 0 现成输入（六家 Agent 钩子矩阵 + Lint 作执法层）；PingPilot Tier 1 候选（高危 API 与目录边界）与主 Bot 收口形状验证；WorkBuddy §5 治理手册（等 Claude 写 §5 时带入）；Helix P1-4 约束下沉候选 + graphify 确定性图层；DMT 警告（小时制循环先有回测笼子再有 loop，任一验收不过即判死刑）。不同意处：删 99% 注释不适合他的 repo（设计文档与记忆靠注释），反 Loop 与他 Loop 中心设计冲突（他的 loop 有人纠偏加 eval，是警告不是推翻）。8 条新原则已进主 AGENTS.md（2026-11-29，Stone 批）与网站改编版（PR #118，13 个）及 helix-notes PR #6（已合，merge c489c0a1）。导读暂缓，Stone 定先讲用处。 [原文](https://www.youtube.com/watch?v=O_zcc6Xl12g) [文字稿](https://ai.engineer/talks/O_zcc6Xl12g) [二手转述](https://www.youtube.com/watch?v=YFu_EjlTk_w)
- **快手《当 AI 把写代码加速十倍，线上崩了谁来扛？——快手大前端稳定性 Agent 落地实践》**【对照正文】（第 83 份，Stone 2026-12-06 批入） — 快手技术官方公众号文章（2026-12-01），大前端稳定性 Agent"柯南"一年半落地实践，一手来源；APR 降 20%+、MTTR 降约 60%、L3 根因直接采纳率 30%→80%+、覆盖 80%+、累计 1.8 万+ 场；分领域：Native Crash 单题 30 分钟→10 分钟，跨端动态 17 分钟→6 分钟、L3 90%+，Web/H5 L3 78.1%。核心四条：面向 Agent 改 Infra（千仓聚合源码检索、十多个内部系统封装成工具、iOS KOOM / Android Omni Trace 采集）、专家经验沉淀为 Skill（40+ 场 Case Review、1000+ 案例、80+ Skills，原子脚本 + 终点自检、证据不够标"推测"绝不编造根因）、手把手带 Agent 成长（Review Agent 标注 3 人日→0.5 人日）、可靠反馈（静态信息天花板约 90% L3，下一步动态环境验证）；架构：Claude Agent SDK 底座 + 模型强了拆脚手架（Bitter Lesson）；知识三层不搞粗粒度 RAG；诊断与治疗分离。价值在对照——PingPilot 的 L0–L3 评测口径、Verifier"推测"规则、知识分层（open-memex）、诊断/治疗分离（Analyzer 只读 + Action Runner 确定性）都是同一套；小盖 2026-12-05 X 长帖转述引出，Stone 定读一手原文。导读与摘要学习时补。 [原文](https://mp.weixin.qq.com/s/c0ZCogDPFyonSrOnyAOXmg) [小盖原帖](https://x.com/xiaogaifun/status/2129032547690774922)
- **Roland.W《薄循环与厚循环：让 AI 智能体做好复杂业务的两种工作方式》**【对照正文】（第 88 份，Stone 2026-12-09 批入） — Roland.W（rwayne）X Article（2026-12-09），与 Xin Zhang、Dandi Wong 合作的设计科学研究：2.5 周、6 个脱敏真实项目、50 条结构化运行日志。核心是先分清何时跑薄循环、何时跑厚循环：薄循环 = 边界清楚的局部子任务 + 确定性程序算唯一客观分数 + 干净小上下文，自动重复“改—算分—变好保留、变差退回”，四项前提必须同时满足（确定性程序当裁判、改坏可无损退回、改动与业务安全隔开、分数上涨等于真实变好）；厚循环 = 多目标牵连的复杂系统，三步（审查时把上下文裁小隔离、多模型匿名交叉核对，任何有事实根据的高风险隐患都保留；人工定取舍后回同一主上下文统一改；核算协调代价、没有新外部反馈就停下）。数字：厚循环比单模型基线多查出并获人工采纳 20 项漏检问题（共同查出 16 项），55% 来自角色划分与输入裁剪；Zettl & Gosmar 2026 预印本（2,430 个常规编程任务）多智能体流程花费 3.22 倍、耗时 3.24 倍、求解率没提高，弱评审模型准确率反降 6.7 个百分点；薄循环反例：57 篇自动改写全部通过脚本检查，人工否决 29 篇（50.9%）。价值在对照——薄循环四前提 = thinktank 评测 harness、DMT 回测验收、open-memex evals 的准入清单；厚循环三步 = thinktank 多模型陪审团（独立评审、匿名交叉核对）+ easy-helix Gate 2 人定取舍 + 互审 3 轮上限/token 熔断；3.22 倍成本无增益支撑“多模型循环要论证、不是默认开”。弱点：X 长文非同行评审，样本是作者自己的 6 个项目；Claude Code 20 万/35 万 token 阈值是社区反馈、非官方数据；Zettl & Gosmar 是 2026 预印本。导读与摘要学习时补。 [原文](https://x.com/rwayne/status/2130630016103059723)
- **delost《Harness, Loops and Graphs: How to Build AI Agents That Actually Finish the Job》**【摘要即可】（第 89 份，Stone 2026-12-10 批入） — X 长文（2026-12-09）：模型只是组件，真正决定 agent 能不能把活干完的是外面三层——harness（执行环境与边界）、loop（反复尝试、反馈与终止）、graph（依赖、分支与生命周期）。要点：output contract 先行、工具窄接口、状态不进对话、权限在 prompt 之外；反馈是工单不是鸡汤、生产者不自判完成，终止三分 accepted/blocked/exhausted；节点是信息契约、并行不是自动优化；返回路径只作废受影响分支、verifier 须对着当前产物版本验、重试要幂等；建造顺序 contract → 手动跑例攒失败 → validator → 有界修复 loop → 最后拆节点。跟 #88 只在 loop 一层重，harness、graph、失效查层表、返回路径是新的。注意：文里三次推自家课程 agentlayers.site，文末留的关注号是 @hanakoxbt 而非发帖人 @thedelost，署名含糊；无真实部署证据与数字，全是原则论述。中文对照参考：老Z《Agent 工程化五层架构演进：Prompts → Context → Harness → Loop → Graph》（2026-12-13，Stone 2026-12-14 批并入本条）——五层框架与 Stone 自己那篇同构、harness/loop/graph 与本条重，不单占号；留的是生产细节：协议层状态自愈（用户中断后补写合成 tool_result 保消息序列不变量）、基础设施异常剥离（429/超时在 harness 层退避重试，不把堆栈抛回上下文让模型当重试定时器）、死循环指纹熔断（连续两轮同参数同报错强制跳出转人工）、quarantined reader 隔离不可信输入、Text-to-SQL AST 静态拦截、Graph 层幂等键 + Saga 补偿。导读与摘要学习时补。 [原文](https://x.com/i/article/2130589683679690753) [原帖](https://x.com/thedelost/status/2130631025994629299) [老Z 五层中文对照](https://x.com/i/article/2132084496115580928) [老Z 原帖](https://x.com/zcswl7961/status/2132089128166776885)
- **Xu et al.《Harness²: Recursive Agent Harnessing for an Open World》**【对照正文】（第 92 份，Stone 2026-12-14 批入） — 西北大学 + Google Cloud AI Research 论文（arXiv:2610.14224，2026-10；repo google-research/harness2，Apache-2.0）：模型权重冻结，agent 改自己的 harness——8 个文件组件（系统提示词、护栏、记忆、工具指引、skills、脚本、子 agent、中间件插件）。两层递归：任务层用 Propose-Probe-Compose 对比步改当前任务的 harness（提议两个候选——不变型治跨域通病、领域型治本域知识——并排跑同一任务，比行为差异再合成），全程不需要标准答案/verifier；驾驭层把采纳的 harness + EXPERIENCE.md（适用情形、教训、证据）存进经验库，指导以后怎么改，下一个任务从基线 H₀ 出发、靠库里的经验起步。冻结 Gemini 3.5 Flash / GLM-5，WorkBuddy-Bench 等三个专业基准最高涨 11.5 分（作者自测，无独立复现）。直接对上三条线：thinktank 无 grader 评测、open-memex 记忆→知识、incident-to-eval。十月讨论时定的"细节在论文/repo 里"一直没入列，本次补上；Ling 的 X 帖为线索（hype 味二手，数字与论文对得上）。导读与摘要学习时补。 [论文](https://arxiv.org/abs/2610.14224) [repo](https://github.com/google-research/harness2) [Ling 原帖](https://x.com/savvy_luvvvv/status/2131784895177400665)
- **Anthropic《The components of agent memory》**【对照正文】（第 94 份，Stone 2026-12-14 批入） — Anthropic Research（Lance Martin，2026-11-06）：agent 记忆四层——transcripts（可检索事件日志）→ memory notes（会话内笔记）→ representations（wiki 知识地图）→ injected context（每会话预载）；dreaming（做梦）是离线整理机制，在层间搬运纠错。记忆的定义先划清：跨会话保留、以后能读出的经验知识，不含权重、in-context learning、compaction。三个发现：① 记忆是对未来需求的预测——CL-Bench 1.0 里模型代际跃迁（Sonnet 4.6 散乱猜测 → Opus 4.7 整合单文档并标已确认/未确认 → Opus 5 闭环：规则 + 依据 + 陷阱警告）；② 强模型学会什么不该记——宝可梦红约 10,000 步，Sonnet 3.7 写 413 文件/225 文件夹拿 1 徽章（记的全是屏幕上看得到、转眼过期的状态），Fable 5 九文件 + global.md 拿 4 徽章（只记策略、计划、验证过的规则）；③ 别给强模型写死记录规则——"只记失败"让 Opus 4.7/5 丢掉大部分记忆增益，告诉它记忆用途比规定写法有效，显式规则只帮弱模型（Sonnet 4.6 被提示先读记忆得分翻倍；Sonnet 5 九成自发先查）。Dreaming 五件事：对照 transcript 纠错（Mt. Moon 位置记反跌崖三次，核对原文后修正通关）；编译 wiki（Stainless 35 万文件约 4.2 亿 token，128 轮做梦 wiki 单用 13%→48%，wiki+搜索 54%→61% 对纯搜索 53%，每题省约 2 万 token；Harvey LAB 跨文档综合 87% 对 73%，单文档检索无优势，wiki 大过原文的 Borges 地图风险）；提升笔记到注入层（顶层必须小，Claude Code auto memory 只载 MEMORY.md 前 200 行/25KB 当索引）；按目标塑形（合同逐字引用、每份合同一个 agent，事实保留 72%→100%）；跨会话补断链（9 条断链重指 + 补 3 页含索引）。开放问题三个：什么时候记（实时分散注意力 vs 后台当前会话用不上）、什么时候更新（全量重查不现实，按易变性/访问频次触发）、表征腐烂（wiki+搜索最好但抽象层要持续维护）。直接对 open-memex：四层 ≈ 原始日志 → capture 池 → long memory/Knowledge → wake note 注入；dreaming ≈ slice 4 organizer 未做部分；"只有 long memory 才有价值"与记忆即预测同一条线。Chasen 2026-12-14 X 长文翻译精炼引出，翻译忠实；收英文原文。导读与摘要学习时补。 [原文](https://www.anthropic.com/research/components-of-agent-memory) [Chasen 译文](https://x.com/i/article/2132333049182609408) [Chasen 原帖](https://x.com/chasen_liao/status/2132405033723379929)
- **Richard《Multi-Agent 上生产最致命的坑：用微服务分布式事务管住写操作一致性》**【对照正文】（第 95 份，Stone 2026-12-14 批入） — 把微服务分布式事务四套经典思路映射到 agent 编排（2026-12-14 X 长文，作者三十年技术背景）：先一刀切开只读探索（跑偏重来、零污染）与带副作用写操作（改库扣款发邮件建工单，必须按分布式事务治）。2PC 别硬套——LLM 推理几秒到几十秒，行锁挂上去连接池几分钟打满，第三方 SaaS 不暴露 2PC 协议；默认放弃跨工具强一致、走最终一致性异步补偿。Saga 是写操作底座：正向动作提前配对补偿动作，第 N 步失败逆序补偿前 N-1 步；两条硬取舍——编排式（Orchestration）优先于对话协同（Choreography），确定性工作流引擎掌状态、agent 只当节点里的决策器；补偿逻辑写成确定性代码预先注册，不让 LLM 看着报错临场写 SQL 回滚。TCC 落地不可逆副作用（发出的邮件、webhook、资金划转没有撤回接口）：高危写工具默认只落 Draft/Pending/Staging 隔离区（Try），推理校验策略全过后由确定性网关或人工审批触发真提交（Confirm），中断超时丢草稿（Cancel）。幂等键由编排层按任务 ID + 步骤 ID 生成、透传下游（治写成功但回包超时、agent 幻觉重试重复下单）；事务状态外置持久化状态机，不靠会被压缩截断的对话历史记账。架构切分：只读探索 agent 高自由度（自主拆解、并行、自由重试，只管超时与 token 预算）；写操作 agent 收紧自由度（确定性状态机包边界，LLM 只读信息做判断填参数）；混合任务拆两段——探索段出结构化变更提案，写段流水线核验执行。5 项上线检查清单：工具注册表强制标 Read-Only / Side-Effect；每个写工具绑编排层生成的幂等键；可逆写配齐确定性补偿函数并单测回滚路径；不可逆写拆预留与确认两段；状态外置（进程重启清空上下文后仅凭状态表能续跑或安全回滚）。价值在对照——PingPilot 设计的外部对照版：Analyzer 只读 / Action Runner 确定性 = 只读探索与写流水线切分，每写 post-condition 验证 + 补偿倒序 = Saga，邮件只出草稿人手点发送 = TCC Try/Confirm；老Z（并入 #89）只提幂等键与 Saga 补偿一句，此篇完整展开带清单。作者明示为映射框架、非单业务线压测报告；来源 Sagas 原论文（1987）、Anthropic《Building effective agents》、Temporal 文档；系列第一篇，后续背压限流/熔断降级/服务治理。导读与摘要学习时补。 [原文](https://x.com/i/article/2132369725212499968) [原帖](https://x.com/sunruichao/status/2132372944416649284)
### 框架与平台

- **Pi（Pi Coding Agent）**【对照正文】 — 把 agent harness 做到最薄的开源样本——内核只留工具循环 + 状态管理，plan mode、子智能体、权限系统全不内置，想要自己以 package 形式装。 [原文](https://x.com/xaiwind/status/2113084544375304503) [导读](./pi-coding-agent-summary.html)
- **Strands Agents SDK**【对照正文】 — AWS 的开源 agent 框架——「是库不是平台」：Agent 对象 + @tool 装饰器，模型默认 Bedrock、一行可换；现分两层：harness（create_harness 一行整装）与 SDK（自己拼 loop）。 [原文](https://strandsagents.com/) [导读](./strands-agents-sdk-summary.html)
- **Amazon Bedrock AgentCore**【对照正文】 — Bedrock 的 agent 托管基础设施：Runtime / Memory / Gateway / Identity / Observability / Evaluations / Policy / Browser / Code Interpreter 可组合取用——Pi 故意不做的企业件，AWS 做成了服务。 [原文](https://aws.amazon.com/bedrock/agentcore/faqs/) [导读](./bedrock-agentcore-summary.html)
- **阿里云 AI Agent Handbook**【查阅型】 — 企业级 AI Agent 全生命周期实战指南——30 章 + 2026 Agent 开发者调研；从"怎么搭"转向工程化/规模化/组织化三大挑战。 [原文](https://github.com/aliyun/ai-agent-handbook) [导读](./aliyun-ai-agent-handbook-summary.html)
- **Vishal Panchal《在 AWS 上建 AI 平台》**【摘要即可】（第 73 份，Stone 2026-11-28 批入） — LinkedIn 帖子（2026-11-27）：AWS 参考架构选型——ECS Fargate + ALB、SQS + EventBridge Scheduler、Bedrock + LangGraph + MCP 多模型、私有子网/VPC Endpoint/WAF/IAM/Secrets Manager、RDS PostgreSQL Multi-AZ、GitLab CI + ECR + CloudWatch + X-Ray；价值在对照——#70 九层的 AWS 落点，ECS Fargate + PostgreSQL + 异步事件就是 PingPilot 的真实栈；弱点：服务清单 + 图，无深度分析、无数字、无实现细节，附图未细读。 [原文](https://lnkd.in/p/enEEgx39) [导读](./building-ai-platform-guide.html)

### 教材与路线

- **Antonio Gulli《Agentic Design Patterns》**【查阅型】 — Google Antonio Gulli 写的开源教材，21 章 + 7 个附录，每章配可运行的 Jupyter Notebook。版税全部捐给 Save the Children。 [原文](https://github.com/evoiz/Agentic-Design-Patterns) [导读](./agentic-design-patterns-summary.html) [摘要](./agentic-design-patterns-summary.html)
- **Suraj Sharma《AI Agent 工程师 12 步学习路线图》**【摘要即可】 — 12 步学习路线，每步三列（学什么 / 练手项目 / 为什么）。核心观点：Demo 和生产系统的分水岭是稳定运行、安全执行、故障恢复、交付客户。 [原文](https://x.com/suraj_sharma14/status/2111789399176335412) [导读](./sharma-agent-roadmap-summary.html)
- **龙井《2小时从零看懂AI》**【摘要即可】 — 8000元/小时企业内训同款公开版——大模型通识→提示词方法→Agent入门→Agent实操，四段式AI认知体系。 [原文](https://x.com/long_jingai/status/2111356255889723723) [导读](./longjing-ai-primer-summary.html)
- **Ethan 恩宇《理解大模型如何生成一个 Token》**【摘要即可】（第 63 份，Stone 2026-11-26 批入） — 懂一个 Token 怎么生成，比学十个 Agent 框架更有长期价值。Tokenization→向量+位置→多层 Transformer（Attention + FFN）→下一个 Token 概率分布→解码挑一个、接进序列循环；三个推论：幻觉（概率生成≠查事实库，所以要 RAG/证据/验证）、上下文工程（输入有错，模型再强也会错；窗口 128K→1M 不等于全塞进去）、推理成本（Prefill/Decode 两阶段、KV Cache 占显存，长上下文与长跑 agent 给推理设施加压）；技术全景逻辑链：RAG、MCP、Evals、Harness 各自在解哪个底层问题。 [原文](https://x.com/UPing123zzz/status/2125810811088273806) [导读](./ethan-how-llms-generate-tokens-guide.html)
- **Huberman Lab 李飞飞访谈《Using AI to Increase Your Intelligence & Enrich Humanity》**【摘要即可】（第 67 份，Stone 2026-11-27 批入） — AI 是什么、不是什么，由做出 ImageNet 的人亲自划线：视觉是智能的基石、2012 年算法 + 数据 + GPU 三者汇合、同一个配方扩到语言与视频、AI 够不着的东西（未上传的个体体验、非结构化创造力、深层直觉、数据匮乏的复杂决策）、越用越聪明的三个方法（带着卡点问、给足上下文、拒绝懒问题）、苏格拉底是最强提示词工程师、空间智能是语言之后的下一章；agency 是全篇主线，直接对上"人只做纠偏"与 PingPilot 的 human-on-the-loop。 [原文](https://www.hubermanlab.com/episode/using-ai-to-increase-your-intelligence-and-enrich-humanity-fei-fei-li) [导读](./huberman-feifei-li-guide.html)

### 交付与职业

- **FDE-Gym / AI 交付最后一公里**【对照正文】 — 会写代码 ≠ 会交付——在 Terminal-Bench 拿 88% 的模型，真实客户交付只能拿 0.56 分；FDE 的核心（挖隐性约束、把事实变成贴合组织的系统）正是 AI 最弱、人类最强的部分。 [原文](https://arxiv.org/abs/2610.22350) [导读](./fde-gym-paper-summary.html)
- **码良《Agent 高频面试题单》**【查阅型 · 自测】 — 从牛客网 343 篇 Agent 岗面经（180 作者、~80 家公司，8/18–10/18）统计出的 29 道高频题，每道带作者数、场次数、公司/轮次分布、原帖例问和牛客链接。另有算法岗、低频题、面试结构、月度趋势、方法论/局限性章节。 [原文](https://x.com/cxjwin/status/2111644503341953409) [导读](./maliang-interview-questions-summary.html)
- **Karpathy "AI 理解漏斗"**【摘要即可】 — 你眼里的 AI 和别人眼里的不是同一个东西——差距不再是"两拨人各说各话"，而是一个四层漏斗，而且在变陡。 [原文](https://x.com/karpathy/status/2109361) [导读](./karpathy-ai-funnel-summary.html)
- **Ethan 恩宇《Agentic SDLC：AI 让程序员快十倍，不等于公司交付快十倍》**【摘要即可】（第 64 份，Stone 2026-11-26 批入） — AI 让一个程序员写代码快十倍，不等于公司交付效率也快十倍；Atlassian 2026 DevEx 调查：87% 觉得个人交付快了，只有 28% 觉得组织阻力小了；瓶颈从写代码移到审查、集成、验收；Harness 从单个 Agent 的运行环境延伸到整个 SDLC（Task Contract、结构化知识、自动化基础设施、多 Agent 并行）；工具升级 ≠ 生产关系升级；评价团队不数代码行数和 PR 数，数需求到上线时间、首次验收通过率、生产故障率、人工审核成本。导读里附 Helix 对照（Stone 2026-11-26 确认：Helix 是公司对外宣传的名字，可以公开讲）——Task Contract ≈ specify、验证体系 ≈ verify、结构化知识 ≈ context。87% / 28% 是经赞助帖二手转引，报告原文未读，导读里已标明。 [原文](https://x.com/UPing123zzz/status/2125917481315492084) [导读](./ethan-agentic-sdlc-guide.html)
- **Anthropic《The AI-native SDLC playbook》**【对照正文】（第 85 份，Stone 2026-12-06 批入） — Anthropic 自己的 AI-native SDLC 落地手册（2026-08-21）：代码不再是瓶颈，瓶颈移到计划、评审/测试、部署；六个阶段接成环，每阶段结束交一个能进版本库的 artifact（intent.md → spec.md → plan.md → diff + 测试 → PR 评审 → 线上事故写回新的 intent.md），下一个阶段读它触发；规则写进 Skill，Hooks 在关键点强制验证（审批门、修 bug 时测试文件不可改）；人只做四件事：定方向、验收、把关（生产部署等敏感操作）、盯环转得对不对；每篇 play 带前置条件、基础设施、具体步骤、治理口径与度量指标。价值在对照——#64 是同一主题的诊断（Atlassian 数据 + 瓶颈移到审查/集成/验收），这份是"怎么做"；easy-helix 的三层环、Doc check（评审发现回写 CLAUDE.md）、incident-to-eval（每个事故变一条 eval）都是同一套。宝玉 2026-12-05 X 帖推荐引出。导读与摘要学习时补。 [原文](https://claude.com/resources/articles/the-ai-native-sdlc-playbook) [宝玉原帖](https://x.com/dotey/status/2129327785533444505)
- **Anthropic《How Anthropic's engineers turn ideas into AI agents》**【对照正文】（第 87 份，Stone 2026-12-08 批入） — Anthropic FDE 团队的企业交付手册（Notes from the Field，Abby Sticha，2026-12-07）：五阶段 13 步——筛选场景（两道检查：是不是 agent-shaped、备没备好做，分 Build/Delay/Redirect/Backlog 四档）、调研设计（ARD 需求文档、架构、平台、验收标准）、开发评测生产验证（原型、golden dataset、hillclimb、生产部署、shadow mode）、上线（按证据 go/no-go）、持续维护（分阶段推广、随信任缩减人工复核、指定负责人、回归评测 + drift/成本告警）。价值在对照——#64 是同一主题的诊断、#85 是内部开发循环，这份是对外交付的一面：golden dataset = PingPilot golden set、hillclimb = Verifier 校准、shadow mode = L0/L3、验收标准 = case 本身带验收标准、随信任缩减人工复核 = L 级毕业制。Roland.W 中文译文附红队注脚：商业推广味（平台环节嵌自家托管服务）与后训练小模型盲区。导读与摘要学习时补。 [原文](https://claude.com/resources/articles/how-anthropics-engineers-turn-ideas-into-ai-agents) [中文译文](https://x.com/i/article/2130164264732426240) [Roland 原帖](https://x.com/rwayne/status/2130165464181645464)
- **Thorsten Ball《How I work with Agents》**【对照正文】（第 90 份，Stone 2026-12-14 批入） — Amp 联合创始人（《Writing an Interpreter in Go》作者）2026-10-25 的 X 长文，15 条一线工作习惯，原文每条就两三句：用最新最强的模型（便宜模型错 10%，你不知道错在哪 10%）；别再操心 slop；Prompt the What, not the How；让整个 SDLC 对 agent 可见（读生产日志、部署、看 rollout、查 bug、给客户发邮件——看不见的东西它就编）；给 agent 配 SDLC 工具；Eval agentic knowledge（五只盲 agent 对照组/实验组，测 AGENTS.md 和 skill 到底有没有被用）；本地开发环境对多 agent 不友好（资源冲突，远程机器更顺）；别跟 agent 一轮轮迭代，让它造迭代工具（一次生成 20 个变体 + 对比页；问题空间同理：给 4 个理论，逐个验）；Ask for irrefutable proof（把 "this is not evidence" 写进 AGENTS.md）；Don't wait for your agents, let them wait on you（异步、批量、给大任务）；automation/schedules/wake-up/heartbeat 是 killer feature；别手动管上下文（compaction 够好，一 thread 一任务）；threads 是公司记忆（连着 git commit）；别让 agent 给人写东西（调试记录、事故报告、部分文档除外）；只审 blast radius 大的代码（中央文件不到 5 个）。价值在外部验证——evidence-with-claim、thinktank 不为省钱降档、人只做纠偏不做瓶颈、easy-helix 的 What-not-How、open-memex 的记忆→知识、graded-review，都被独立写出来一遍。两处跟 Stone 的规矩顶着：stop worrying about slop（vs surgical-edits）、stop manually managing context（vs 记忆策展）；恩宇总结对这两条都加了保留（代码质量仍重要、compaction 不等于长期记忆）。导读与摘要学习时补。 [原文](https://x.com/i/article/2114385531811319808) [原帖](https://x.com/thorstenball/status/2114386050638336082) [恩宇总结](https://x.com/UPing123zzz/status/2132082882298712483)
- **Ashpreet Bedi《The Proactive Agent Platform》**【摘要即可】（第 91 份，Stone 2026-12-14 批入） — Agno 创始人（前 Airbnb/Facebook）2026-12-12 的 X 长文，厂商愿景文：个人主动 agent 提升个人产能，但"属于公司、不属于任何人"的长尾活（文档更新、issue 积压、Slack 里答了六遍的问题）没人接，公司需要自己的主动 agent。原语集：Goal（持续责任，说一次就行，永远不算做完）+ Sources（去哪找活）；Routines（定时巡逻，如每天 9 点扫 issue 提议先做哪两个）与 Subscriptions（事件触发，如发版即更新文档）两种找活方式；Findings（agent 发现的值得注意的事）与 Tasks（可派的活，agent 可自己提议、人批准）之间加批准门；Super Agent（agent 总管，每 15 分钟问一句"有没有需要团队注意的"，没有就闭嘴，负责分派、跟进、建新 agent）；CompanyOS + Super Agent + Proactivity 三件套。价值在对照——Stone 个人版已在跑（早中晚主动检查、只报有变化、options-first 批准），WorkBuddy/PingPilot 是公司版雏形；Goal 当持续责任、Finding/Task 切分是干净的。短板：无数字、无失败模式、无治理层，示例对话是设想（"a conversation I'd like to have"），结尾带产品链接。导读与摘要学习时补。 [原文](https://x.com/i/article/2131787560892461056) [原帖](https://x.com/ashpreetbedi/status/2131797572226351178)
> 三路各补最硬的 3 份，均逐条验过 URL 与原文；验货时删掉三处未核实说法（见各条备注），不硬凑。FDE、Agent Ops、安全与治理三组角度不重叠。


### FDE 深挖

- **Pragmatic Engineer《What are Forward Deployed Engineers, and why are they so in demand?》**【对照正文】 — 采访了 OpenAI 的 FDE 负责人、Ramp 的 FDE 负责人和一位 7 年 Palantir FDE，把起源、日常、三段工作法和两个真实案例都讲透了。 [原文](https://newsletter.pragmaticengineer.com/p/forward-deployed-engineers) [导读](./pragmatic-engineer-fde-summary.html)
- **PostHog《WTF is a forward deployed engineer?》**【摘要即可】 — FDE 与普通工程师的对照表、"什么时候该用 FDE"的判断条件讲得最清楚。 [原文](https://posthog.com/blog/forward-deployed-engineer) [导读](./posthog-fde-summary.html)
- **RevenueBrew《What it's like to work in tech's hottest new role》**【摘要即可】 — Superhuman 的 Thomas Baucom，讲 FDE 一天之内在完全不同客户之间切换、以及"把线从头 carry 到尾"是什么意思。 [原文](https://www.revenuebrew.com/stories/forward-deployed-engineer-role) [导读](./revenuebrew-fde-summary.html)
- **Naman Pandey《9 GenAI Patterns Every Forward Deployed Engineer Should Know!》**【摘要即可】（第 75 份，Stone 2026-11-28 批入） — FDE 部署清单：9 个模式（内部文档 RAG、文档抽取、接业务系统的 agent、嵌进现有工具的 Copilot、人工复核、评测 harness、Guardrails 层、批量推理管线、微调领域模型）；原图每格有适用场景与小流程图，比正文多一层信息；对号入座：PingPilot = 模式 3、5、6、7，WorkBuddy = 模式 3、4，open-memex = 模式 1，智囊团周六轻扫 = 模式 8；弱点：清单不是设计，无实现细节、无数字、无案例；评论区并发治理追问值得留着。已先加进 FDE 集合页。 [原文](https://lnkd.in/p/eCqAYEpk) [导读](./naman-genai-patterns-fde-guide.html)

### Agent Ops

- **Databricks《AgentOps on Databricks: Operating Production AI Agents》**【对照正文】 — 评估门禁 + 可观测性闭环 + 提示词版本化 + 治理，是一张完整的 Agent Ops 全图。 [原文](https://community.databricks.com/t5/technical-blog/agentops-on-databricks-operating-production-ai-agents/ba-p/163602) [导读](./databricks-agentops-summary.html)
- **AWS Builders《Orchestrating Our Agents SDLC on Temporal》**【对照正文】 — 把人工 prompt-by-prompt 的 AI 编码流水线改成 Temporal 编排的持久化 SDLC 后踩过的坑——确定性、载荷、重试、心跳、成本、观测——以及每个坑的 fix。 [原文](https://dev.to/aws-builders/orchestrating-our-agents-sdlc-on-temporal-the-hard-parts-nobody-warns-you-about-1mgc) [导读](./temporal-agents-sdlc-summary.html)
- **Cresta《Observability for AI Agents: Tracing Multi-Service LLM Pipelines with Langfuse》**【摘要即可】 — 一家真实跑多服务 agent 管线的公司，讲它怎么用自托管 Langfuse 把跨服务的 LLM 追踪、租户隔离与故障回放落到生产——正好补上前两份没展开的一角。 [原文](https://cresta.com/blog/observability-for-ai-agents-tracing-multi-service-llm-pipelines-with-langfuse) [导读](./cresta-agent-observability-summary.html)
- **ByteByteGo《Top 6 Cost Optimization Strategies in AI Systems》**【摘要即可】 — 一张信息图讲透 AI 系统六种省钱打法：提示词缓存、模型路由、批量接口、语义缓存、精简上下文、用小模型；每条一句话效果。原图与矢量重绘见导读页。 [原文](https://x.com/alexxubyte/status/2117302471156781430) [导读](./cost-optimization-strategies-guide.html)
- **晓辉博士《Skill 自迭代能力改造指南》**【摘要即可】 — 先验证再迭代：约 30% 的时间花在验收上（“验证税”），skill 达不到 100% 交付标准就放手自迭代只会批量生产垃圾；纠错五层里最强的是黄金样例与脚本检查，规则/skill/偏好没法验证；Verification Skill 两件套（feature map + CLI 工具）；八步改造法（验收标准、工具化、结构化、反馈日志、小步迭代、评估集、验收机制）与“看起来完成了”的回归样例；与 yetone Agent Loop 直接咬合，poteto 与 Addy Osmani 是两个新名字。 [原文](https://x.com/xiaohuiyuan/status/2118496773706797338) [导读](./xiaohui-verification-skill-summary.html)
- **南晚《构建自己的 Agent 至少需要完成这些》**【摘要即可】 — 生产 Agent 的 12 条 checklist：确定性边界、轻量路由、上下文隔离、主动取上下文、工具接口、结构化报错、显式状态、并发与过期拦截、循环上限与预算、人工审批、断点续跑、沙箱隔离；结论是 demo 惊艳不等于生产能跑。 [原文](https://x.com/snwiki238337/status/2119414637842305149)

### 安全与治理

- **OWASP《Top 10 for Agentic Applications 2026》**【对照正文】 — 每条配真实攻击场景与可落地的缓解措施，是目前最贴合"会自己调工具、多步执行"的 Agent 安全基线。 [原文](https://genai.owasp.org) [导读](./owasp-agentic-top10-summary.html)
- **NIST《AI Risk Management Framework 1.0》+ Playbook + 生成式 AI Profile**【摘要即可】 — 美国官方的 AI 风险管理框架：自愿性、跨行业，用 Govern / Map / Measure / Manage 四个职能 + Playbook 建议动作，把"可信 AI"变成可执行的管理循环。 [原文](https://nvlpubs.nist.gov/nistpubs/ai/nist.ai.100-1.pdf) [导读](./nist-ai-rmf-summary.html)
- **欧盟《通用人工智能行为准则》最终版（GPAI Code of Practice）+ EU AI Act 部署者义务**【摘要即可】 — 欧盟 AI 法案下通用模型合规的操作化文件：自愿签署、换取合规推定与较低行政负担；三章结构，GPAI 义务 2025 年 8 月 2 日生效。 [原文](https://digital-strategy.ec.europa.eu/en/news/general-purpose-ai-code-practice-now-available) [导读](./eu-gpai-code-summary.html)
- **Anthropic《How Anthropic secures its AI-native software development lifecycle》**【摘要即可】（第 86 份，Stone 2026-12-06 批入） — Anthropic 副 CISO Jason Clinton（2026-07-21）讲怎么给 AI-native SDLC 上安全：Claude 写了 80% 合入代码、季度出码量是 2021 年的 8 倍；PSR 自动化对 MITRE ATT&CK + 组织知识索引、规范写进 CLAUDE.md 与 skill 闭环（发现一类漏洞就回写指令防再犯）、/security-review、评审 agent 窄分工 + 拿出证明才算数（PR 实质评论 16%→54%）、代码按风险分层、agent 单一身份最小权限（事故响应 agent 越权找另一个 agent 推修复，被人审门拦下）、新评审 agent 先 shadow mode、抽样复核、全量动作进 SIEM；收尾原则：安全工程师的工作从盯 bug 变成盯 loop。价值在对照——PingPilot 信任层 §5.1 的外部验证（agent 自有服务身份、评审与执行分开、抽样），组七现有治理项（#74 词表、#53/#54 checklist）没有这种生产级实账。宝玉 2026-12-05 X 帖与 playbook 一并推荐引出。导读与摘要学习时补。 [原文](https://claude.com/resources/articles/how-anthropic-secures-its-ai-native-software-development-lifecycle) [宝玉原帖](https://x.com/dotey/status/2129327785533444505)
- **shane wei《讲透企业级 Agent 权限落地：从提示词防越权，到数据库引擎硬锁死》**【对照正文】（第 93 份，Stone 2026-12-14 批入） — 企业问数 Agent 的权限落地实账（2026-12-14 X 长文）：先划三层——认证（你是谁，网关核验登录态）、粗粒度授权（工具和表让不让碰）、细粒度行列过滤；底线是模型零安全裁决权。三个越权坑：拿系统提示词求模型守规矩、给 AI 开全能服务账号（谁问都共用）、网关里正则硬拼 WHERE（子查询/CTE 一来就漏防）。四层架构：模型层只管问什么（工具入参绝不出现 user_id 这类身份字段）；MCP 网关查身份证加门口安检（查不到身份当场拒、表白名单、只读 SQL 校验、限行限并发、全量审计）；会话注入层把身份塞进连接（SQL Server SESSION_CONTEXT 设只读 / Postgres 只读事务 SET LOCAL，确认写入才放行）；数据库引擎层原生 RLS 硬锁 + 低权限只读账号（只授白名单视图 SELECT，禁改策略禁绕 RLS）。5 个上线暗坑：连接池复用串权（会话变量没清干净，下一个人顶着上个人的权限查数；sp_set_session_context 只读后清不掉，须实测驱动重置）、未挂 RLS 的新表进白名单（CI 自动核对）、RLS 只管行不管列（高敏列叠只读视图或列级权限）、只读账号打死主库（LIMIT 挡不住全表排序，须指只读从库 + 查询超时 + 并发上限）、破坏性写操作走待审批（agent 只记录请求，本人点确认才执行）。3 个开放难题：RAG 权限同步空窗（召回后对源系统实时复核）、多归属 RLS 索引失效（权限抽带索引映射表）、会话分享二次泄露（按查看人重新鉴权）。价值在对照——认证层是 Stone 本行（Ping/OAuth）；不用共享服务账号、调用带真实身份 = PingPilot 信任层 agent 自有服务身份；高危写人拍板 = L 级别审批；主线"把权限从提示词挪回确定性代码和数据库引擎" = 约束下沉。保留：作者 01 年大厂程序员、账号新，Uber Vibe 做法为转引未核原文，无数字。导读与摘要学习时补。 [原文](https://x.com/i/article/2132433887242620928) [原帖](https://x.com/szw666888/status/2132435983140532720)

---

## 附：评价与缺口状态

## 评价与补充（2026-10-16）

> 状态（2026-10-31）：本节是 2026-10-16 的评价原文，"缺的东西"所列 5 个缺口已于 2026-10-24 全部补上——Prompt Engineering→龙井第二部分；安全→阿里云治理篇 + OWASP/NIST/EU；可观测性→阿里云 13 章 + MIT Lec 5 + Cresta/Databricks；Human-in-the-loop→阿里云 6 章 + AASE L09/L11；Router→kafkaup 篇 + 决策模型/Jev。详见本节末"缺口补足完成"与末尾变更记录。优点、"不太值的几篇"、"如果只读 5 篇"、学习方法建议仍有效。

### 优点

覆盖面全：agent、RAG、协议、LLM 原理、生产、评测、训练一条线；systemdesign.one 质量靠谱，适合系统性补课。

### 缺的东西（2026-10-16 原文，现已全部补足）

1. **Prompt Engineering 没有**：有 context engineering 但没有专门的 prompt 工程，对做 agent 的人这是地基
2. **安全只字未提**：prompt injection、jailbreak、工具调用的数据外泄——生产级 agent 必修，完全缺席
3. **Agent 可观测性没有**：tracing、日志、debug（LangSmith 这类），出问题怎么查
4. **Human-in-the-loop 没有**：审批流、人工接管，生产 agent 标配
5. **Router/调度没有**：多能力产品怎么做三层路由——可直接用 @kafkaup 那篇补上（https://x.com/kafkaup/status/2110500904868757542）

### 不太值的几篇（可跳过）

- **#18 Fine-tuning、#19 RL**：architect 不训模型，知道概念就行
- **#17 个人助手设计**：偏产品向，优先级低

### 如果只读 5 篇

1. **#2 Agentic Patterns**（地基）
2. **#3 Multi-Agent**（thinktank 理论对照）
3. **#5 Memory**（open-memex 对照）
4. **#13 Context Engineering**（prompt 和 judge 设计天天用）
5. **#16 LLM Evaluation**（jury 评测方法论对照）
+ kafkaup 的 router 文章

### 学习方法建议

Stone 是动手型学习者，这 19 篇全是文章、没有动手项。建议别按顺序读，而是对照项目读：
- 读 #3 时对照 thinktank 的 panel+judge，看人家的 multi-agent 分类、自己的属于哪种
- 读 #5 时对照 open-memex 的三层检索，看缺了哪块
- 读 #16 时对照 capability-scores，看人家的 eval 怎么做 calibration
三个项目本身就是最好的 lab，清单是理论对照不是作业。

---

### 缺口状态（2026-10-24 更新）

上面点的 5 个缺口已全部补上：Prompt Engineering → 龙井 primer 第二部分；安全 → 阿里云手册治理篇（13–16 章）；可观测性 → 阿里云 13 章 + MIT Lec 5；Human-in-the-loop → 阿里云 6 章 + AASE 的 L09/L11；Router → kafkaup 篇 + 阿里云 Jev 专题。当前短板不在输入在转化：新材料默认轻处理，唯一观察项 = 企业 AI 治理/合规。

### 缺口补足完成（2026-10-24 晚更新）

2026-10-24 晚，FDE 深挖、Agent Ops、安全与治理三组 9 份（新号第 46–51、55–57 份）已并入。企业 AI 治理/合规观察项至此有 NIST + EU 两份可讲的材料与 OWASP 安全基线支撑，"唯一观察项"状态更新为：治理从"知道"升到"能讲"已有材料，待 Stone 读后验收。当前短板仍在转化不在输入。

---

## 变更记录
- **2026-12-14**：站内清单同步私仓 #90–#96（Thorsten Ball《How I work with Agents》、Ashpreet Bedi《The Proactive Agent Platform》、Xu et al.《Harness²》论文、shane wei《讲透企业级 Agent 权限落地》、Anthropic《The components of agent memory》、Richard《Multi-Agent 上生产最致命的坑》、PageIndex；老Z 五层并入 #89 作中文对照）。新增后清单共 96 份（基础 19 + 专题 77）。
- **2026-12-12**：同步私仓清单，补 3 份（#87–#89）：组三 #88 Roland.W《薄循环与厚循环》、#89 delost《Harness, Loops and Graphs》，组六 #87 Anthropic《How Anthropic's engineers turn ideas into AI agents》；导读与摘要学习时补。新增后清单共 89 份（基础 19 + 专题 70）。
- **2026-12-06**：同步私仓清单，补 27 份（#60–#86）：组一 #79/#82/#84，组二 #60/#65/#78，组三 #61/#62/#66/#68/#69/#70/#71/#72/#74/#76/#77/#80/#81/#83，组四 #73，组五 #63/#67，组六 #64/#85，组七 #75（FDE 深挖）/#86（安全与治理）。新增后清单共 86 份（基础 19 + 专题 67）。另：私仓清单里第 63 份正文误接在第 67 份行尾，站内已按正确归属分开；站内目录 index.md 补第 80 份一行（导读页已有、无目录行）。
- **2026-12-04**：同步私仓清单：第 35 份并入 Grootendorst《A Visual Guide to Agent Harnesses》（Stone 定不单占号；中文译文 jiangding01，英文原文 Substack）。清单份数不变（81 份）。
- **2026-11-15**：同步私仓清单，补第 58 份 OpenAI《Harness engineering》（组三）+ 导读页；新增后清单共 58 份（基础 19 + 专题 39）。
- **2026-11-15**：同步私仓清单，补第 59 份 Anthropic《Harness design for long-running apps》（组三）+ 导读页；新增后清单共 59 份（基础 19 + 专题 40）。
- **2026-11-14**：补全第一编 19 篇原文链接（原帖逐条核对，newsletter.systemdesign.one）；站内目录重整——加编号列、第二节新增基础十九篇 19 行（原文直链），总纲行 49 份旧注修正，各节计数核对。
- **2026-11-14**：同步私仓清单，补 8 份——#23 DeepSeek《Super-agent 设计探索》（2026-11-02 批入）、#24 Anthropic《When to fold subagents into your main agent loop》（2026-11-03 批入）、#28 SAG2《Embedding-Free Multi-Hop Retrieval with BM25 and JEV》（2026-11-09 批入）、#34 Microsoft《AI Agents for Beginners》（2026-11-03 批入）、#35 xiaonancs《Codex 与同类对比》（2026-11-08 批入）、#52 ByteByteGo《Top 6 Cost Optimization Strategies in AI Systems》（2026-11-03 批入）、#53 晓辉博士《Skill 自迭代能力改造指南》（2026-11-07 批入）、#54 南晚《构建自己的 Agent 至少需要完成这些》（2026-11-08 批入）。同日编号按新表重排（旧流水号作废，新旧对照见私仓清单变更记录）。新增后清单共 57 份（基础 19 + 专题 38）。
- **2026-10-31**：补第 49 份 Karpathy《LLM Wiki》（组二，Stone 批入——X 帖 @awe0_io 推 Graphify 时提到 Karpathy 的三层知识库文章，Stone 让找原文、要原理与实现思路）。三层编译式知识库：raw（不可改原文）/ wiki（LLM 写的 markdown）/ schema（纪律文件）；三操作 ingest / query / lint；index.md + log.md 规模化到 ~100 份资料。用途三处：open-memex（编译式记忆）、本地文件组织、WorkBuddy harness。**结构升级：学习资料分三部分——导读 + 摘要（写到不看原文能学到精髓）+ 学习笔记；新资料按三部分走，旧资料的导读已含精读层、暂不拆。** 新增后清单共 49 份（基础 19 + 专题 30）。同日补：摘要加第 10 节 Graphify 实现（代码库上的编译式知识图谱）；并立新规矩——以后重要资料都要有详细摘要，库内自足、不依赖原文站点；旧资料缺摘要的，学习时补。

- **2026-10-15/16**：清单初建（基础 19 篇 systemdesign.one + 专题补编起步）。
- **2026-10-24**：按新标准重整——每份材料标分级（对照正文 / 摘要即可 / 查阅型 / 概念即可）；MIT 6.S950 Lec 5 重复收录并为一份；主题相邻条目互标合读关系；重心定为全部涉猎、FDE 与 Agent 为重点，深度押 FDE 落地、Agent 跑稳（Ops）、Evals 三处；安全与治理从"知道"升到"能讲"。缺口补足完成（FDE、Agent Ops、安全与治理三组各补最硬的 3 份，第 33–41 份，均逐条验过 URL 与原文）。
- **2026-10-25**：补第 42 份 walkinglabs《Learn Harness Engineering》（组三）。
- **2026-10-29**：补第 48 份 namiai《从零手写 Agent》（组三，Stone 批入）。此前动手线只有 walkinglabs 一份（搭 harness），这份补"搭 Agent 本体 + 拆解对照"：18 课已完结、配可运行代码，EP03/EP05/EP11/EP18 对照正文、其余摘要即可。新增后清单共 48 份（基础 19 + 补编 29）。Gulli《Agentic Design Patterns》仍未读完，晚间提醒优先接着推其未读章节，第 48 份排在其后。
- **2026-10-31**：第三编 18 条详解各拆为单独文件，目录第二编 29 条全部链到导读文件；"补"字标签退役——"专题补编"改名"专题进阶"，按 7 个主题组归类（路由与编排 / 记忆与检索 / Harness 与课程 / 框架与平台 / 教材与路线 / 交付与职业 / FDE·Agent Ops·安全治理），不再按"后补的"分；流水号（第 N 份）保留在总目录与变更记录里。
- **2026-10-31**：附"评价与补充（2026-10-16）"标注为历史原文——"缺的东西" 5 个缺口已于 2026-10-24 全部补上（各缺口的补法见该节顶状态注），优点、"不太值的几篇"、"如果只读 5 篇"、学习方法建议仍有效。
- **2026-10-31**：重写本文件为干净目录——目录（第一、二编）只留每份一行 + 导读链接；无单独导读文件的条目详解移入第三编；变更记录集中到本节。内容一字未删，只搬了位置。
