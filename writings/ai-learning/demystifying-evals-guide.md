# Anthropic《Demystifying evals for AI agents》导读

[← 返回学习清单目录](./index.md)

> **原文**：Anthropic，2026-01-09 发布（2026-10-18 更新），[anthropic.com/research/demystifying-evals-for-ai-agents](https://www.anthropic.com/research/demystifying-evals-for-ai-agents)
> **分级**：【对照正文】——评分器设计、裁判校准、非确定性三节值得对着原文读；四类 agent 的例子和工具附录摘要即可，本页已写到能独立成立
> **编号**：第 102 份（组三 Harness 与课程；文集 #98 重点单收）

## 导读层

### 一句话结论

Eval 不是上线前的一次性考试，是 agent 的方向盘：没有 eval，团队只能在生产里被动灭火——修一个失败、冒出另一个，分不清真回归和噪声；有 eval，失败变考题、考题防回归、指标代替猜测，价值随 agent 生命周期复利。

### 为什么值得看

evals 是深度押注三处之一，这篇是那套机制的官方方法论出处，直接咬合三处已有设计：PingPilot 的 Eval Loop（ticket 造冻结考题）、easy-helix Retrospective 的冻结考题闸口、verify-independent（验收不自评）。读它的用处不是学新概念，是校准：我们借的机制（冻结、毕业、裁判独立）在 Anthropic 自己的口径里长什么样、哪些细节我们还没写死。

三个先想清楚的问题（推送时留的三问，精读层逐条对答案）：

1. outcome（终态对不对）vs transcript（过程对不对）怎么分工评分？
2. capability eval 怎么毕业成 regression eval？
3. pass@k vs pass^k，PingPilot 要哪个？

### 叙事主线

Anthropic 的故事线是：agent 多轮调工具、改状态、边走边适应，错误会传播和叠加，所以单轮问答式评测不够用。Claude Code 自己也是先靠员工和用户反馈快速迭代，用户量上来后才补 eval——先是简洁、文件编辑这类窄行为，后是过度工程化这类复杂行为。Descript 从人工评分演进到 LLM 裁判 + 定期人工校准，现在跑质量基准和回归两套 suite；Bolt 是 agent 已经有大量用户后才补的，3 个月建成静态分析 + 浏览器 agent 实测 + LLM 裁判的组合。结论：早建晚建都行，但越晚越难——等太久，就得从活系统里逆向工程成功标准。

### 怎么读

对照正文读三节：Types of graders（评分器分工）、How to think about non-determinism（pass@k/pass^k）、Going from zero to one 的 Step 2/5/6（任务无歧义、评分器设计、读 transcript）。四类 agent（coding/conversational/research/computer use）的例子挑 coding 和 conversational 看，research/computer use 跳读；附录工具清单（Harbor/Braintrust/LangSmith/Langfuse/Arize）摘要即可，原文自己的态度也是工具次要、考题和评分器才是本体。

另外对着勾：清单本条已并入 akshay_pachaar 的 15 项 agent eval 速查（见[学习清单第 102 份条目](./ai-learning-resources.html)），核心一条——agent 永不自评，裁判换模型、fresh context、只看任务 + rubric + 最终结果。

## 精读层

### 1. 先把词说清：task / trial / grader / transcript / outcome

原文的定义层是全篇的地基，后面所有判断都挂在这几个词上：

- **task**：一道题，输入和成功标准都定死。
- **trial**：一次作答。模型输出有随机性，所以同一道题跑多次 trial 才有稳定结论。
- **grader**：评分逻辑，一道题可挂多个 grader，每个含多个 assertion（check）。
- **transcript**（trace/trajectory）：一次 trial 的完整记录——输出、工具调用、推理、中间结果。
- **outcome**：trial 结束时环境的最终状态。订机票 agent 在 transcript 里说"订好了"不算，outcome 是数据库里到底有没有那条预订记录。
- **evaluation harness** vs **agent harness**：前者是跑 eval 的基础设施，后者是让模型能当 agent 的脚手架。评"一个 agent"，评的是 harness + 模型这个组合，不是模型 alone。
- **evaluation suite**：一组测同一类能力/行为的 task。

这层对冻结考题的直接含义：考题集冻结的不只是题目，是 task 定义 + grader + 环境初始状态三件套；换 harness 或换模型，分数变化里有一部分是 harness 的账，不能全记模型头上。

### 2. 三问之一：outcome vs transcript 怎么分工

原文的口径：三类 grader——code-based（确定性）、model-based（LLM 裁判）、human（人工）——每类评的不是 transcript 就是 outcome，设计 eval 的核心功夫是给每道题选对 grader。打分可加权（总分过阈值）、全过才算过、或混合。

分工原则（Step 5 写得最直白）：能用确定性 grader 就不用 LLM 裁判，LLM 裁判只在必要或需要灵活性时上，人工只作抽查校准。还有一条反直觉的：别查 agent 走了哪条路——规定"工具调用必须按这个顺序"是过拟合到出题人的想象，agent 经常找到出题人没想到的合法路径；评它产出了什么，不评它走了哪条路。多组件任务给部分分：客服 agent 找对问题、验完身份、但没办成退款，明显好过一上来就失败的，二值打分会把这个梯度抹掉。

LLM 裁判的校准纪律：跟人工专家标注对齐到分歧足够小才敢信；给裁判留"Unknown"出口防幻觉；每个维度一个结构化 rubric、一个隔离的裁判，不让一个裁判评所有维度；系统稳了之后人工只偶尔抽查。research agent 那节补一句：主观质量类 rubric 要频繁拿专家判断校准。

对照 verify-independent：原文没明说"agent 永不自评"，但它的整套校准链（裁判对人工标注、人工抽查、读 transcript 验 grader）就是同一个判断的工程版——评分者必须站在被评者之外，且评分者本身也要被验。akshay 清单把这条说死了：自评带同一盲区，裁判换模型、fresh context。

### 3. 三问之二：capability 毕业成 regression

两种 eval 问的是两个问题：

- **Capability / quality evals**：「这个 agent 能做什么？」从低通过率起步，专挑它做不好的题，给团队一座要爬的山。
- **Regression evals**：「它以前会做的还都会吗？」通过率应接近 100%，分数一掉就是有东西坏了。

毕业机制：agent 上线并优化后，通过率变高的 capability 题"毕业"成 regression suite 持续跑，测的不再是"能不能做到"，是"还能不能可靠做到"。爬 capability 山的同时必须跑 regression，防按下葫芦浮起瓢。

这正是冻结考题集缺的那条生命周期规则：考题不是冻住就不动，是分两池——能力池测上限、允许低分，回归池守底线、接近满分；毕业有门槛（通过率稳定高位），毕业后转入持续运行。冻结的是单题的定义和评分标准，不是题目的池子归属。

还有一个配套概念 **eval saturation**（Step 7）：eval 到 100% 就只剩防回归、没有改进信号了。SWE-bench Verified 今年从 30% 起步、前沿模型已逼近饱和（>80%；另一处口径：一年内从 40% 涨到 >80%）。接近饱和时大能力进步只显成小分数涨幅，会误导判断——Qodo 起初对 Opus 4.5 无感，就是因为他们的一次性 coding eval 测不出长任务上的进步，后来重做了 agentic eval 框架。

### 4. 三问之三：pass@k vs pass^k

agent 行为有随机性，同一道题这次过、下次挂，所以要测的是成功率不是单次成败。两个指标方向相反：

先说人话版。两个指标都是在说：同一个任务让 AI 跑 k 次，怎么算"过"。

- **pass@k**：k 次里至少成功 1 次就算过。测的是能力上限——这件事它到底做不做得到。适合探索型任务：写代码、解题、生成方案，人会挑最好的那个用，失败的几次扔掉就行。
- **pass^k**（读作 pass-hat-k）：k 次全部成功才算过。测的是可靠性——这件事它能不能次次都做对。适合生产场景：没人帮你挑，错一次就是一次事故。

数字感受一下：单次成功率 75%、跑 3 次，pass@3 = 1 − (0.25)³ ≈ 98.4%，看起来很漂亮；pass^3 = (0.75)³ ≈ 42%，一半都不到。同一套系统，报 pass@k 像 98 分，报 pass^k 只有 42 分。卖 demo 的爱报前者，上生产的必须看后者——你要的不是"它能做对"，是"它不会做错"。

- **pass@k**：k 次尝试里至少成一次的概率。k 越大分越高。50% pass@1 = 一半的题一次做对。适合"提一堆方案、一个能用就行"的工具场景；coding 里最常看 pass@1（一次写对）。
- **pass^k**：k 次全成的概率。k 越大分越低。单次成功率 75%、跑 3 次，全成概率 (0.75)³ ≈ 42%。适合面向客户、每次都要可靠的 agent。

PingPilot 是生产工单系统，工单没有"提十个方案一个能用"的奢侈，要的是每次都对——pass^k 一侧。easy-helix 的冻结考题同理：skill 改动要过闸口，量的是多次运行的稳定通过，不是偶尔跑通一次。这也解释了 Eval Loop 里"改进要超过运行方差才保留"为什么必须多 run 取中位数——单 run 分数在非确定性系统里没有意义。

### 5. 从零到一：八步里最硬的四步

原文 roadmap 共 Step 0–8，挑对我们最有约束力的四步：

- **Step 0/1 早起步、从真实失败取题**：不用等几百道题，20–50 道来自真实失败的简单题就是好起点；早期每次改动影响大，小样本够用。已有手动检查、bug tracker、支持队列就是题源，按用户影响排优先级。对应 ticket 造题：真实工单的失败样本天然满足这条。
- **Step 2 任务无歧义 + 参考解**：好题的标准是两个领域专家独立判同一道题、结论一致，且专家自己能做对。规格含糊 = 指标噪声。Terminal-Bench 审计发现过：题目让写脚本但没说路径、测试却假设了路径，agent 输得冤。前沿模型在某题上 0% 通过率（0% pass@100），多半是题坏了不是 agent 不行。每道题配一个已知能过全部 grader 的参考解，证明题可解、grader 配对了。
- **Step 4 harness 环境稳定、trial 隔离**：每次 trial 从干净环境起，共享状态（残留文件、缓存、资源耗尽）会造相关性失败，也会虚高分数——原文实测过 Claude 在内部 eval 里翻前几次 trial 的 git 历史占便宜。冻结考题的"回退到改动前状态、藏起解法"就是这条的实例。
- **Step 6 读 transcript**：不读 transcript 就不知道 grader 在不在干活。失败要"输得公平"——看得出 agent 错在哪、为什么错；分数不涨时，要有信心是 agent 的问题不是 eval 的问题。原文的原话态度：不读 transcript 的 eval 分数不作数。

Step 3（正反例平衡，防单侧优化——只测"该搜时搜不搜"会训出什么都搜的 agent）和 Step 8（suite 是活物，要有 owner；eval-driven development：先写 eval 定义目标能力，再迭代到 agent 做到；新模型发布时跑一遍就知道哪些押注兑现了）也值得记，但约束力不如上面四步。

### 6. 数字台账（都标了原文位置）

- SWE-bench Verified：LLM 一年内从 40% 涨到 >80%（Evaluating coding agents 节）；另一处：今年从 30% 起步、前沿模型逼近饱和 >80%（Step 7）。两处口径略有出入（起点 40% vs 30%），引用时用">80%、近饱和"这个结论，别咬起点数字。
- Bolt：3 个月建成 eval 系统（Why build evaluations 节）。
- 起步题量：20–50 道真实失败题（Step 0）。
- pass^k 算例：单次 75% × 3 次 ≈ 42%（non-determinism 节）。
- CORE-Bench：Opus 4.5 初测 42%，修掉评分 bug（"96.12"被判错、正确答案要 96.124991…）、含糊规格、不可复现的随机题、放宽 scaffold 后跳到 95%（Step 5）。这是全篇最有说服力的一个数字：分数低先怀疑 eval 本身。
- 对话 agent 多维成功算例：工单解决（状态检查）+ <10 轮完成（transcript 约束）+ 语气合适（LLM rubric）（Evaluating conversational agents 节）。

### 7. 增量：相比已读材料，新的是哪一点

- 对 #62 Who Verifies the Verifier：#62 讲没有标准答案时评分器怎么进化，这篇讲有标准答案时怎么把评分器配对、校准、维护——互补，一个管裁判的进化，一个管裁判的工程纪律。
- 对 #71 评测工具全景：#71 是工具箱，这篇是方法论；原文附录的态度正好压住工具选型冲动——框架再好也只配得上你跑的考题质量，先快速选一个，把精力投进考题和 grader。
- 对 Eval Loop 借来的机制：这篇补了三块我们没写死的——毕业规则（capability→regression 两池）、参考解（每题证明可解）、读 transcript 作为分数可信的前提。冻结、藏解法、超方差才保留，原文都有对应（Step 4 隔离、Step 8 持续维护），方向一致。

### 8. 证据不支持什么

- 全文是 Anthropic 的经验总结，不是受控实验：Descript、Bolt、Claude Code 的案例都没有对照组，"eval 让开发加速"的因果靠叙事支撑，不靠数据。数字台账里除了 CORE-Bench 的 42%→95% 是可核的个案，其余多是量级示意。
- SWE-bench 起点数字两处不一致（40% vs 30%），说明这篇是多轮更新拼出来的（2026-01-09 发、10-18 更新），引用具体数字前要回原文对位置。
- 原文默认团队有专职 eval 维护人力（Step 8 建议 dedicated evals teams + 领域专家供题）。单人/小团队场景下这套维护成本怎么摊，原文没答——对我们这种一个人维护冻结考题集的形态，题量和校准频率要自己打折。
- pass^k 的算例假设各 trial 独立同分布；真实系统里失败常相关（同一环境因素），42% 这类数字是下限示意不是预测。

### 9. 小沐的分析与判断

这篇的定位是"校准件"不是"新大陆"：机制我们已经借了（Eval Loop 进了 PingPilot 和 easy-helix），读它是为了把借来的机制对齐官方口径，并补上三个缺口。按重要性排：

1. **毕业规则该写进冻结考题设计**。现在的设计只说冻结和防改题刷分，没说题目的生命周期。两池制（能力池低分爬山、回归池近满分守线、通过率稳定后毕业）直接可用，PingPilot 的 ticket 考题和 easy-helix 的 skill 考题都适用。
2. **参考解是便宜的防呆**。每道冻结题配一个已知能过的解，入库时跑一遍——题坏了、grader 配错了当场暴露。CORE-Bench 42%→95% 说明这类 bug 不是小概率事件，是常态。
3. **pass^k 要写进闸口标准**。easy-helix 冻结考题闸口现在量的是"改进超方差"，还没定 k 和通过口径。按这篇的框架：生产型 agent 用 pass^k，k 取 3 起步，单次成功率 75% 的系统 pass^3 只有约 42%——这个换算应该摆在闸口设计桌上，让人直观看到"偶尔跑通"和"可靠"的距离。

职业启示一条：这篇是 AI Solutions Architect 面试和客户对话里的高频弹药——"你们怎么证明 agent 改好了"这个问题，标准答案就是这套：真实失败取题、确定性 grader 优先、裁判对人工校准、capability/regression 两池、pass^k 量可靠性。能把 CORE-Bench 的例子讲出来，比背框架名管用。

### 10. 术语台账

| 原文词 | 一句白话 |
|---|---|
| task / trial | 一道题 / 一次作答，多次 trial 才有稳定结论 |
| grader | 评分逻辑，一题可挂多个，分代码/模型/人工三类 |
| transcript | 一次作答的完整记录（输出、工具调用、推理） |
| outcome | 环境最终状态，数据库里到底有没有那条记录 |
| capability eval | 测上限的题，低分起步、给团队爬山 |
| regression eval | 守底线的题，接近满分、掉分即报警 |
| pass@k / pass^k | k 次至少成一次 / k 次全成，方向相反 |
| eval saturation | 题被做满了，只剩防回归、没有改进信号 |
| evaluation harness | 跑 eval 的基础设施，区别于 agent harness（脚手架） |

### 11. 细读指引

- 必读：Types of graders + Capability vs. regression evals（两节连着，评分分工和两池制都在这）；non-determinism 节（pass@k/pass^k 全文最短也最该背下来）；Step 2、5、6。
- 选读：Evaluating coding agents（SWE-bench/Terminal-Bench 口径）、conversational agents（多维成功 + 用户模拟，对 PingPilot 工单场景最像）。
- 跳读：research/computer use 两节的例子、附录工具清单（知道名字即可，选型时再回来查）。

读完讲回三层：原理（为什么 eval 是方向盘不是考试）、实现（grader 分工 + 两池毕业 + pass^k 怎么落到 PingPilot/easy-helix）、trade-off（维护成本、裁判校准成本、题量与信号的交换）。
