# 别让 AI 记错地方：记忆、指令、文档怎么分家

[← 返回首页](../index.md)

*2026-12-02 · [English Version](./dont-let-ai-remember-wrong-place-en.md)*

前几天 OpenCode 干了一件让我烦心的事。

我让它回消息永远用中文，即使我写英文——因为我有时候打不了中文。这条规则存在它的记忆里。结果一个长会话跑下来，它中途自动 compact 了一下，回来就变了：我说英文它回英文，我说中文它回中文。我问它是不是忘了语言设定，它回答说是压缩的时候搞错了。

这不是它笨。这是 compact 的机制：旧对话被换成一份摘要，摘要是有损的。而指令文件（AGENTS.md）不一样，compact 之后 OpenCode 会从磁盘重读最新版，原样当作会话的基线。官方文档[3]自己写着："Compaction is lossy"——压缩是有损的。

所以问题不是"它怎么忘了"，而是"我把这条规则放错了地方"。

## 东西放哪，要问三问题

这件事让我认真想了一个问题：记忆到底该放什么？规则、偏好、事实、决定、任务状态——各住哪？是指令文件、长期记忆、文档、spec、TODO、数据库，还是 RAG？

查了一圈，答案其实就三件事：

1. **要不要每次原样出现**——过不过 compact？过，规则就得住在 compact 压不掉的地方。
2. **谁读**——人读、agent 读，还是都读？人读的东西要写成人能读的样子。
3. **会不会变**——新版本要不要赢旧版本？会变的东西得有作废机制，不然旧的永远阴魂不散。

按这三个标准，要存的东西可以有七个家。

## 七个家

**指令文件（AGENTS.md / CLAUDE.md）：住常驻规则。** 这是唯一 compact 后原样回来的地方。只放短的、耐用的、每个任务都要的规则和事实——"永远用中文回"、"提交前先跑测试"、"别动 /etc"。放多了反而坏事：文件一长，agent 反而更不遵守。Claude Code 的官方建议[1]是每个文件 200 行以内。放不下的，写成 skill、按需加载。

**长期记忆：住关于人的事实和偏好。** 你是谁、做什么、喜欢什么、讨厌什么——跨会话、得留着、还得能改。关键是"能改"：偏好变了，新的必须赢旧的。Zep 有个经典例子[5]：用户爱 Adidas，鞋穿坏了换 Puma，问"该买什么鞋"，纯 RAG 会把"爱 Adidas"那条旧事实捞回来，因为它语义最像，完全不管偏好已经变了。所以记忆必须有作废机制：一条事实被纠正时，旧的要标记失效，不能只追加。

**文档：住决定和理由。** "我们选 SQLite 是因为……"这种决定加理由，人和 agent 都要读，但不需要每回合都读。写进设计文档，指令文件里留一行指针就行。理由写进指令文件，是最常见的 bloat——agent 反而更不遵守。

**Spec / plan / tasks：住一个功能的 what、how 和状态。** spec 写造什么、为什么；plan 写怎么造；tasks 写拆成哪些小步、做到哪了。状态在磁盘上的文件里，不在对话里——下个会话重读文件就接得上。

**TODO：住正在做的事。** TODO 是工作记忆外化到磁盘：当前状态，不是什么 durable 的知识。决定、理由、偏好塞进 TODO，勾掉就丢了；反过来，任务状态塞进指令文件或记忆，它第二天就过期了，还占着每次加载的位置。

**结构化数据库 / 系统记录：住活的单一真相。** 订单状态、余额、权限、名额——现查现用，绝不进记忆，也不进 RAG。记忆和 RAG 都回答不了"现在是什么"，它们回答的是"以前记了什么"。

**RAG：住共享的、慢慢变的知识。** 政策、手册、文档、代码——同一份给所有人，变了就重建索引。RAG 不是记忆：它不知道你是谁，也不知道哪条是新的。

## 几个数字

有两组数字值得注意。

第一组来自一篇 2026 年的 arXiv文章[8]（未经同行评审、作者自行公开的论文），测的是 OpenCode 的 compact：第一次 compact 就丢掉约三分之一的防作弊类规则，而且"怎么做"类指令被丢的概率，是"造什么"类规格的约 6 倍。丢掉的规则不会再回来——因为每份摘要都是照着上一份摘要写的。

第二组来自另一篇 2026 年的 arXiv文章[9]：把长期规则从检索笔记里提出来，放到上下文顶部一个带标签的块里，规则执行率从 52.6% 升到 94.7%。这就是我那条语言规则该待的地方——不是记忆里的一条，而是文件顶部的一个块。

## Memory 和 RAG 怎么分

有个简单的五问[6]：

1. 答案对每个用户都一样吗？是 → RAG。
2. 取决于这个用户以前说过/做过什么吗？是 → 记忆。
3. 会变吗？新事实要赢旧事实吗？是 → 带更新机制的记忆。
4. 是实时业务状态吗？是 → 查系统记录，别用记忆也别用 RAG。
5. 要活过这次会话吗？是 → 记忆；不是 → 对话历史就够了。

还有四个检验，测你的 RAG 是不是其实已经覆盖了记忆：改一句偏好，新的赢不赢？新开会话，还记不记得？换个用户问，事实会不会漏过去？让它忘掉，还忘得掉吗？过不了纠正和隔离这两关，就得有个记忆层。

## 放错家的几种死法

- **规则丢给 compact**：就是我这次踩的。只存在对话/记忆里的规则，compact 一来就只剩摘要里的改写，改写再丢就没了。
- **记忆臃肿**：什么都往记忆里塞，或者指令文件写到几百行，最后 agent 反而什么都不遵守。Anthropic 的说法[1]是 context rot：token 越多，准确回忆越差。
- **过期记忆中毒**：用户从 Python 3.10 升到 3.12，agent 还按 3.10 生成代码——记忆没错过，只是旧了，还带着自信。
- **TODO 当记忆用**：决定和偏好塞进 TODO，勾掉就丢了。
- **把指令当 enforcement**：文件里写"绝不做 X"，agent 照样可能做——指令是上下文，不是强制配置。非做不可的约束得用 hook、权限检查、代码去拦。

## 对 open-memex 意味着什么

open-memex 是我的本地记忆层。这套分家规则落到它头上，是三条：

**第一，记忆是抓取层，不是终点。** 记忆 → 文档 → 知识库是一条路：记忆里抓到的东西，提炼成文档，分享出去，变成知识库。open-memex 既是存的地方，也是通向文档和 RAG 的过渡点。但升级有门槛：只有能泛化、核实过、打算分享的才往上走；文档要链回它是从哪几条记忆来的；升级由人定，不是自动的。

**第二，记忆要有准入清单。** Mem0 列了六条[4]，拿来就能用：以后会不会再用到？多久过期？是用户说的还是模型猜的？敏不敏感？留多久？要不要活过这次会话？答不上来"以后哪次用得上"的，就别存。

**第三，导入要汇总，不要一条一存。** 从 Obsidian 导笔记进来的时候，不要一条笔记存一条记忆——每条记忆都很短，存一堆碎条，检索时十条差不多的把真正那条挤掉。应该按主题汇总成结构化的文件，导入时去重、解矛盾、过滤。导入本身就是一次"抓 → 理"。

## 一句话验收

写东西的时候问自己一句：**如果这条被删掉，agent 会不会在某个地方出错，而且没法靠重读一个文件找回来？**

- 是，而且是规则 → 指令文件。
- 是，而且是关于人的事实 → 记忆。
- 能靠重读文件找回来 → 它已经住在那个文件里了，只需要一个指针。
- 只对这次任务成立 → 住在任务的文件里，任务结束就死。

东西放对地方，agent 才能在该记得的时候记得，该忘的时候忘，该查的时候去查。放错了，记得越牢，错得越自信。

---

**来源**

1. Anthropic《[Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)》
2. Anthropic《[Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents)》
3. OpenCode《[Compaction](https://opencode.ai/docs/compaction)》
4. Mem0《[Types of AI Agent Memory](https://mem0.ai/library/agent-memory/how-memory-shapes-us-a-deep-dive-into-the-types-of-memory)》
5. Zep《[Stop Using RAG for Agent Memory](https://www.getzep.com/blog/stop-using-rag-for-agent-memory/)》
6. Supermemory《[RAG vs agent memory](https://SuperMemory.ai/blog/rag-vs-agent-memory/)》
7. Maximem《[Agent Memory vs RAG](https://www.maximem.ai/blog/agent-memory-vs-rag)》
8. Salle et al.《[Benchmarks Are Surprisingly Compaction-Friendly](https://arxiv.org/abs/2610.31778)》(arXiv:2610.31778)
9. Liu et al.《[RAG in a Trenchcoat](https://arxiv.org/abs/2611.22179)》(arXiv:2611.22179)
10. Palatekit《[Skills or instruction files](https://palatekit.com/en/learn/skills-vs-instructions)》

其中"七个家"的总表是按多家来源综合的，不是某一家原文。
