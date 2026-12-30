# Anthropic《The components of agent memory》导读

[← 返回学习清单](./index.html)

> **原文**：Anthropic Research，[The components of agent memory](https://www.anthropic.com/research/components-of-agent-memory)（2026-11-06 发布）
> **分级**：［对照正文］——记忆即预测、steering 的分寸、dreaming 五件事值得对着原文读；实验细节（宝可梦、wiki 数字）摘要即可，本页已写到能独立成立
> **编号**：第 94 份
> **口径提醒**：这是 Anthropic 自家研究博客，实验是内部评测（CL-Bench 1.0、宝可梦红、Stainless 语料、Harvey LAB），模型名含未公开代际（Opus 5/5.5、Sonnet 5/5.5、Fable 5），数字不可外推到别家模型；结论的方向性（强模型自判 salience、规则害强模型）有对照实验支撑，量级只作参考。

## 导读层

### 一句话结论

Agent 记忆不是一个存储问题，是一个分工问题：会话内由模型自己判断什么值得记（记忆是对未来需求的预测），会话外靠 dreaming 离线整理——对照原始 transcript 纠错、编译 wiki 知识地图、把少数笔记提升到每会话注入的顶层；给强模型写死记录规则反而有害，告诉它记忆的用途、把判断留给它，才是现在的最优解。

### 为什么值得看

1. **open-memex 的官方对照系**：四层（transcripts → memory notes → representations → injected context）几乎逐层对应你的原始日志 → capture 池 → long memory/Knowledge → wake note 注入。Anthropic 用实验验证了你「只有 long memory 才有价值」的判断，也指出了你还没做的那一半：dreaming ≈ slice-4 organizer 的完整形态（纠错、编译、提升、塑形、补链五件事）。
2. **capture 阈值的直接输入**：你正处 0.15.0 观察期、要定阈值。这篇的核心实验说：规则定太死是在替强模型做它自己做得更好的判断——「只记失败」一条规则就吃掉 Opus 大部分记忆增益。capture 规则该是护栏和兜底，不是判断本身。
3. **注入预算的现成口径**：顶层注入必须小，Claude Code auto memory 只载 MEMORY.md 前 200 行/25KB 当索引，细节留链接。你的 wake note 注入预算可以直接对这个数。
4. **职业谈资**：记忆是 AI SA 面试的高频题，这篇给了可讲的框架（四层 + dreaming + 三个开放问题），且是 Anthropic 一手口径。

三个先想清楚的问题（精读层逐条对答案）：

1. 记什么由谁判？为什么给强模型写死规则反而掉分，弱模型却受益？
2. dreaming 到底做哪五件事？哪件对 open-memex 最先有用？
3. 注入层为什么必须小？小到什么程度、细节放哪？

### 叙事主线

从人脑的海马体离线巩固讲起 → 划清 agent memory 的定义（跨会话、以后能读出，不含权重/in-context learning/compaction）→ 记忆即预测：CL-Bench 上模型代际从散乱猜测到闭环学习 → 宝可梦实验看 salience 判断的代际差（413 文件 vs 9 文件）→ steering 的分寸：告诉用途、不规定写法 → dreaming 五件事（纠错、编译 wiki、提升注入、按目标塑形、补断链）→ 三个开放问题收尾（何时记、何时更新、表征腐烂）。

读法：每节问一句「这一步谁在做判断、判断错了谁纠、纠错的依据在哪」。全文的账都在这三问里。

### 怎么读

对照正文读四节：Memory can be a prediction、Steering Claude to write memory、Dreaming can correct memory、Dreaming can promote notes up the memory hierarchy。宝可梦与 wiki 的实验细节摘要即可，数字与结论本页已全；开放问题一节（Thinking backward）值得读原文，它是 dreaming 成本与 cadence 的诚实账。

## 精读层

### 1. 定义与四层［对照正文］

Agent memory = 从经验（用户交互、被派的任务）获得、跨会话保留、存成以后能读的 context 的知识。明确排除三样：权重变化、in-context learning（单会话内学到）、compaction（摘要替换旧轮次续跑）。

四层分工：

| 层 | 是什么 | open-memex 对照 |
|---|---|---|
| transcripts | 会话日志/原始记录，可检索 | 原始日志（provenance 层） |
| memory notes | 会话内模型判断 salient 后写下的笔记 | capture 池 |
| representations | dreaming 编译的知识地图（wiki） | long memory / Knowledge |
| injected context | 每会话预载的顶层索引 | wake note 注入 |

dreaming 是层间的离线搬运工：对照 transcript 纠错、编译 representation、提升笔记到注入层、按目标塑形、跨会话补断链。类比人脑睡眠期海马体重放巩固；Letta/UC Berkeley 的 sleep-time compute 是同源想法（原文引 arXiv）。

### 2. 记忆即预测，强模型已会判 salience［对照正文］

写下一条规则 = 预测这个模式以后还会相关；写下已验证事实 = 预测未来 session 会想直接靠它、不复核。判断质量随代际跃迁，两个实验：

**CL-Bench 1.0**（数据库问答，答错后给正确答案、可写记忆帮未来题；每题新 session，只共享 memory 目录）：Sonnet 4.6 只生成未验证猜测、散落多文件；Opus 4.7 整合为单文档并标已确认/未确认；Sonnet 5 逐条标 confirmed、答错写更正；Opus 5 第一个闭环——条目含规则 + 规则依据 + 旧题答案 + 陷阱警告。Opus 5.5/Sonnet 5.5 同样闭环，有记忆时与 Opus 5 同分、无记忆基线略高。

**宝可梦红**（约 10,000 步时对照记忆文件夹）：Sonnet 3.7 无差别全记——413 个文件/225 个文件夹、1 枚徽章，记的多是屏幕上每回合能现读的状态（钱数、位置），转眼过期，还要花时间翻自己的记忆（第 10,000 步附近连开第四个 master 文件夹，17 步里建 6 删 9、游戏里一步没走）。Fable 5 只记游戏不告诉它的东西——策略、计划、验证过的规则——9 个文件 + global.md（当前目标 + 攻馆计划 + 自己的记忆使用规则），4 枚徽章。Opus 5.5 同路子，小文件夹边打边改写，通关。

要点：值得记的是「不写下来就消失」的东西（推导出的策略、验证过的规则），不是「现读就有」的状态。

### 3. Steering：告诉用途，不规定写法［对照正文］

- 只告诉模型「有 memory 文件夹可用」，Opus 4.7/5 就用得很好、增益明显。
- 加一条写死规则「只记失败」：Opus 5 与 4.7 都丢掉大部分记忆增益。强模型自判 salience 优于预设规则，规则会削弱表现。
- 显式 steering 只帮弱模型：Sonnet 4.6 常不读自己的记忆、不验证理论，提示它先读记忆再答 + 显式验证理论，得分近乎翻倍；Sonnet 5 已自发九成先查记忆（4.6 不到一半）。
- Anthropic 现行做法：简单指引——人要求记、或明显值得记时建笔记，判断留给模型。

对 capture 的含义：阈值与规则是护栏（防污染、防失控），不是判断替代品；模型越强，规则越该退到边界层。这与 skill 减少那条线同构——能力型约束随模型变强贬值。

### 4. Dreaming 五件事

**① 对照 transcript 纠错**［对照正文］：Mt. Moon 例子——Claude 把 PokéCenter 位置记反（东侧），据此判断「Mt Moon 已过」，实际跌下单向崖回原路，还自我解释成「overshot far west」；未纠正版连跌三次、最后放弃。dreaming 拿笔记对 session transcript 核对、改对，之后直通 Cerulean City。transcript 是 ground truth，provenance 不是装饰，是纠错前提。

**② 编译 wiki 知识地图**［摘要即可，数字在此独立成立］：Stainless 内部语料约 35 万文件、约 4.2 亿 token，25 道评测题。dreaming 从 2 个 session 扩到 128 个（Opus 5 agents 探索、写/改链接页、合并重复、对源核查，共享日志协调），wiki 单用得分 13%→48%；wiki+搜索 54%→61%，纯搜索 53%；wiki+搜索每题省约 20,000 token。Harvey LAB 并购文档 24 题（过半需跨文档、多需判断或计算）：wiki 87% 对搜索 73%。边界同样清楚：单文档可查的题 wiki 无增益；有任务 wiki 长得比原文还大——Borges 地图风险，抽象了个寂寞。结论：wiki 赢在综合、不赢在查单点，且要与搜索并用。

**③ 提升笔记到注入层**［对照正文］：dreaming 把少数笔记浮到顶层、harness 每会话预载，模型不用搜、甚至不用知道有东西可搜。代价三条：占 token；错笔记污染每个 session；长指令文件降低 adherence（遵循度）。所以顶层必须小，dreaming 的活一半是把细节降层、只留链接。Claude Code auto memory 同理：只载 MEMORY.md 前 200 行或 25KB 作索引。

**④ 按目标塑形**［摘要即可］：LAB 收购合同任务，初始指令没说合同条款最重要，多 agent 并发写共享条款表互相覆盖，简报只含 57 个事实中的 41 个（72%）；反思失败 → 改建 wiki 指令 → 每份合同独立成页、单 agent 写、条款逐字引用不摘要，100% 达标。记忆的组织方式由目标决定，指令里要写清什么最重要、什么不许摘要。

**⑤ 跨会话补断链**［摘要即可］：建 wiki 时链到未建页面，第二轮 dreaming 补：9 条指向缺失页的链接重指到已有页，新增 3 页含索引。单会话视角的缺口，离线跨会话才看得见。

### 5. 三个开放问题［对照正文］

1. **何时记**：实时记抓 salience 于源头、立即可用，但分散主任务注意力；dreaming 后台记不打扰，但产出当前会话用不上。
2. **何时更新**：记错与环境漂移都会让记忆失效；dreaming 能修但要算力，全量持续核查不现实——按易变性或访问频次触发、调 cadence。
3. **表征腐烂**：wiki+搜索最好，但 representation 要持续维护防错误与幻觉累积；transcript 搜索可作地基，抽象层是持续成本不是一次性工程。

### 6. 增量与证据不支持什么

增量（相对清单已有材料）：#77 meow 九部分是设计蓝图、#27 LLM Wiki 是编译思想、#111 compaction 是可恢复性——这篇是厂商一手实验把「判断归模型、整理归离线」做成可测结论，尤其 steering 实验（规则害强模型）是此前没有的对照证据。

证据不支持：①「记忆问题已解决」——开放问题三条全是未解，dreaming 成本/cadence 无数字；②跨模型外推——实验全是 Claude 自家代际，弱模型结论（steering 翻倍）与强模型结论方向相反，套到别家要重测；③wiki 普适——单文档题无增益、地图风险有实证，综合型任务才赢。

### 7. 小沐的分析与判断

- open-memex 的位置：capture 池 + provenance + wake note 已对上四层中的三层，缺的是 dreaming 的完整形态。slice-4 organizer 做的是 ⑤补链与部分 ②编译，①对照 transcript 纠错是最该先补的——你已有原始层，纠错闭环的边际成本最低、收益最直接（错记忆跨会话污染是记忆系统最贵的失败）。
- 阈值校准的方向：观察期数据若显示 class-1 accept 率高，不要急着把规则写死成 auto-save 的判断层；按这篇的证据，auto-save 的门该卡在「明显值得记 + 人可审计」，判断继续留给模型，规则只守边界（来源、去重、过期）。
- 注入预算对表：wake note 顶层对 200 行/25KB 索引口径自查，超了就降层留链接——这条可直接进 observation protocol 的快照表。

### 8. 术语台账

| 原文词 | 一句白话 |
|---|---|
| salience | 显著性——什么值得记的判断 |
| dreaming | 离线整理：纠错、编译、提升、塑形、补链 |
| representation / wiki | 知识地图层，帮检索定位而非存原文 |
| context injection | 每会话预载顶层笔记 |
| adherence | 指令遵循度，长文件会降低它 |
| transcript | 会话原始日志，纠错的 ground truth |

### 9. 职业启示

企业记忆落地的讲法：先分层（原始层不可变、笔记层模型判断、知识层离线编译、注入层小而精），再谈工具；客户问「要不要给 agent 定记录规则」，答案是分模型档位——强模型给用途和边界，弱模型才给显式流程。这套话术 PingPilot 与 open-memex 都能直接用。

读完讲回三层：原理（记忆即预测 + 判断/整理分工）、实现（四层 + dreaming 五件事）、trade-off（规则 vs 自判、实时记 vs 后台记、注入大小）。

## Stone 讲回（2026-12-29）

Stone 原文与摘要都读了一遍，定为已读。他的讲回：

- 唯一印象深刻的是 dreaming 是离线整理。
- 首先想到的是 Agent / OpenCode / GitHub CI 如何能实现离线整理。
- open-memex 现在没有离线整理功能；想在 session 后或者 session 前做一些事情，觉得稳定性不够。

［小沐补充］

- 触发器不可靠是根因：session 前、session 后都不是稳定可靠的触发点，离线整理挂在这种触发器上就会时有时无。
- 三个落点：GitHub CI、本地 daemon（opencode 2.70 的 `persistent:true`）、session 前懒整理作降级兜底；推荐 daemon 为主、懒整理兜底。
- 前提缺口：dreaming 对照纠错要 transcript 全量可回查（provenance）；open-memex 现在只存提炼条目，这一前提还没齐。

Stone 已拍板：把离线整理方案写进 open-memex backlog（另行落，不在本导读展开）。

## 对照阅读：Amit Shekhar《The Complete Guide to Agent Memory》（2026-12-30 并入，不占新号）

> **来源**：Amit Shekhar（@amitiitbhu）2026-12-29 X 长文，[原文链接](https://x.com/amitiitbhu/status/2137892584437829668)。入门教程口径，数字均为转引（Mem0、Reflexion、LongMemEval 等各论文/厂商公开口径），无一手新测量；并入本条作对照阅读，#94 状态不变。

叙事结构是 remember / forget / learn 三分：working / session / long-term 三层（长期再分 semantic / episodic / procedural，老化方式不同）；写入带 user / source / conversation / importance / valid_from / valid_until 字段，任务中 tool 写 + 任务后后台抽；遗忘四法（compaction、decay、replacement、deletion 级联删派生物）；学习三法（reflection、Reflexion 式失败 lesson、Voyager 式 skill 库）；多 agent 共享记忆的谁写 / 谁读 / 谁改三规则；失败模式与 LongMemEval 五能力测试收尾。

与本条及 open-memex 对照：

- **dreaming 印证**：文中「任务后后台抽笔记 + reflection 每日 job」正是本条 dreaming 离线整理、也是 Stone 讲回里点出的缺口——两篇独立指向同一结论：整理不该挂在 session 前后，离线跑。
- **provenance 印证**：写入字段里的 conversation（回原文指针）与 deletion 必须级联删原文 / 摘要 / embedding / 派生 lesson，正是本条「transcript 是纠错 ground truth」的前提缺口——没有 provenance，纠错和删除都做不干净。
- **分工差异**：本条是厂商一手实验（判断归模型、整理归离线，有对照数据）；Amit 这篇是教学拼图（Generative Agents / MemGPT / Reflexion / Voyager 串联），价值在 remember / forget / learn 的对外讲解顺序，不在新机制。#77 架构蓝图 + 本条实验 + 这篇叙事，三者对照读即可，不必单独占号。

## 对照阅读：Nova《Personal Agent 的长期记忆该如何设计？》（2026-12-30 并入，不占新号）

> **来源**：Nova（@yang_unplugged，前字节 AI 产品经理）2026-12-30 X 长文，[原文链接](https://x.com/yang_unplugged/status/2138170802310922482)。产品实践经验沉淀，启发式而非测量；开头「原子记忆准确率与召回率均达 90%+」无样本、无方法、无基线，属自报数字，不能引用。范围是生活型 Personal Agent（含主动推荐场景），与 open-memex 的工作 / 编码 agent 记忆有错位，推荐场景那部分不迁移；并入本条作对照阅读，#94 状态不变。

7 个问题要点：①分类颗粒度——别建人工分类树 / 聚类，让模型按「目标 / 项目」生成话题组（跑步 + 跑鞋 + 饮食合并为「半马备赛」，不拆三组）；②存储层与活跃层拆开——存储不限量记一生，注入只挑风格类 + 近 2–3 个月话题，分清「老但一直在用」和「老且不用了」；③冲突处理——负反馈单独列出让模型容易看到，活跃层记录前后变化，冲突分三类（见下）；④不要过度推断——忠实记录表达，推断属性做推荐不如直接用原始信息，错推伤害极大；⑤更新时回读全部历史再决定删 / 复写 / 新增；⑥更新频率防抖降噪——别每天更新，攒几天跨日合并；⑦让模型自己设计记忆流程当前不靠谱（引 DejaVuBench，见 #102 池）。

与本条及 open-memex 对照——框架层与本条、#77、Amit 对照重叠（存储 vs 注入拆开 ≈ zones + 注入预算，不过度推断与敏感属性不推断同向），真增量两条机制，Amit 与本条都没写细：

- **负反馈一等公民 + 冲突三分类**：「别再推了」单独成层，且区分伪兴趣证伪 / 审美与认知升级 / 阶段性暂停与约束。open-memex 现在处理「用户否定旧记忆」没有显式分类，阶段性暂停（「最近三个月别推 X」）和永久证伪混在一起会误杀。capture 与 dreaming 都用得上，已抽进 open-memex 设计候选。
- **dreaming 节奏的防抖 + 防漂移**：跨日复现才算真关注，单日噪音沉底；LLM 重写是有损压缩，每天重压一个月细节磨糊（drift），重写次数本身是损耗。这补上 Stone 讲回里 dreaming 条目缺的 cadence 设计，与 VOI 两问是同一把尺子的时间维度版，已抽进 open-memex 设计候选。
