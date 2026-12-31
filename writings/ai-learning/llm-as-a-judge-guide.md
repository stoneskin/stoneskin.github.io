# Hamel Husain《Using LLM-as-a-Judge For Evaluation: A Complete Guide》导读

[← 返回学习清单](./index.html)

> **原文**：Hamel Husain，[Using LLM-as-a-Judge For Evaluation: A Complete Guide](https://hamel.dev/blog/posts/llm-judge/)（2024-10-29 发布，2026-09-01 更新）
> **分级**：［对照正文］——Step 3 二值判定、Step 5 迭代收敛、FAQ 的 train/dev/test 验证法对照原文读；数据集构建、error analysis、FAQ 其余摘要即可，本页已写到能独立成立
> **编号**：第 115 份（2026-12-27 先并入 #102 作补充材料，2026-12-30 Stone 定单独立号）
> **口径提醒**：帮 30+ 家公司搭评测系统的咨询实账，不是论文；Honeycomb 三轮迭代 >90% agreement 是单案例自报，数据集约 50% 失败、类别均衡。收的是流程与验证口径，不收数字的普适性。

## 导读层

### 一句话结论

LLM-as-a-judge 不是买一个评分器，是把领域专家的判断「影子化」进一个可复跑的流程：专家先对真实数据做二值 Pass/Fail 加详细 critique，judge prompt 用这些 critique 当 few-shot 迭代到与专家收敛，最后用 held-out 人工标注算 TPR/TNR 证明裁判本身可信——证明不了，judge 的分数一文不值。

### 为什么值得看

1. **正对你的两个未校准裁判**：thinktank 的 judge 从没拿你的历史裁决算过 TPR/TNR；easy-helix exam runner 今天刚建成、盲判打分就等选模型跑全电池。两处缺同一块：怎么证明裁判可信。这篇给的是完整可执行答案，不是概念。
2. **二值判定是对 1–5 分的正面宣战**：3 分和 4 分差在哪没人说得清、不可行动、与专家判断不相关。你 exam 的 0..1 打分、thinktank 的综合裁决都该拿这条照一遍。
3. **agreement 会骗人，TPR/TNR 不会**：失败率 5% 时全 Pass 的 judge 也有 95% agreement，却一个错误都抓不到。凡是「judge 与人一致率 90%」的汇报，先问类别分布。
4. **critique 才是资产，judge 只是副产品**：作者明说建 judge 是「骗人认真看数据」的 hack，真正价值在看数据时发现的产品洞察与标准澄清（criteria drift）。与你的 teach-to-learn、看中间过程同构。

三个关键问题（精读层逐条对答案，附推荐理解）：

1. 为什么 agreement 在失败稀有时会骗人，TPR/TNR 各量什么？——推荐理解：agreement 被多数类灌水；TPR 量「真失败被抓到的比例」（漏报的反面），TNR 量「真通过被放行的比例」（误报的反面）。裁判的价值在抓错，TPR 低 agreement 再高也没用。
2. 为什么一 judge 一 failure mode，而不是一个 judge 打综合分？——综合分把多种失败搅成一个数，修哪儿不知道；专职 judge 只盯一种失败（如引用错误），可单独验证、单独迭代，根因分布直接指向修复优先级。先跑通通用 critique shadowing，再按 error analysis 结果拆专职 judge，不要一上来就拆。
3. 拿 thinktank 落地，held-out 标注集从哪来、谁是 principal domain expert？——专家就是你本人；标注集是你的历史裁决（采纳/否决 panel 结论的记录），攒 30–50 个已裁决案例切 train/dev/test，judge prompt 迭代只许看 dev，test 冻结后只跑一次。

### 叙事主线

团队淹没在指标里（太多指标、任意量表、不请领域专家、指标未验证）→ Critique Shadowing 七步：找 principal domain expert → 建数据集（feature×scenario×persona 覆盖）→ 专家二值判定加 critique → 先修明显错误 → 用 critique 做 few-shot 建 judge、迭代到与专家收敛 → error analysis 按维度算失败率、手工分类根因 → 按需拆专职 judge → 流程周期性重跑，永不真正结束。收尾一句：价值不在 judge，在被迫看数据。

读法：每步问一句「这一步的判断是谁的、拿什么验证」。全篇的账都在这一问里。

### 怎么读

对照正文读三处：Step 3（为什么二值、critique 怎么写）、Step 5（迭代收敛与 agreement 警告框）、FAQ「How do you validate an LLM judge against human labels?」（train/dev/test 切分与 TPR/TNR）。Step 1、2、4、6、7 与 FAQ 其余摘要即可，要点本页已全。Honeycomb prompt 示例扫结构即可，不必逐行读。

## 精读层

### 1. 四个常见病与 Critique Shadowing 总览［摘要即可］

团队用 LLM 评测时的四病：指标太多管不过来；1–5 分任意量表，3 和 4 的区别没人说得清、不同评测人理解不同；不请真正懂业务的领域专家；指标从未验证是否反映用户/业务在乎的东西。结果是仪表盘上一排 1–5 分，没人信任、没人能用。解法叫 Critique Shadowing：让 judge 影子跟随专家的判断过程——专家先判，judge 学专家的 critique，学到收敛才上岗。

### 2. Step 1–2：找专家、建数据集［摘要即可］

**Principal domain expert**：组织里一两个人，其判断决定产品成败（心理健康 AI 的心理学家、法律 AI 的律师、客服机器人的客服总监）。作用四件：定标准、挖出说不出口的隐含期望、保证判断一致、给专家 ownership。独立开发者就是自己，但要诚实；开发者拿上级当代理是灾难配方——标准只有一个人的算数。专家时间不用多，后面流程会把效率做出来。

**数据集**：覆盖生产中会遇到的输入。按维度组织，B2C 常用 feature（功能）× scenario（多结果/无结果/歧义/非法数据/系统错误/信息不全/不支持功能）× persona（新手/专家/非母语/忙碌/怕技术/老年）；维度按场景自定，不必照搬。数据来源真实交互采样加 LLM 合成用户输入（只合成输入，不合成系统响应），喂进现系统跑出响应，连同元数据全量记录。量：约 30 个起步，生成到不再出现新 failure mode 为止；但验证自动 judge 需要更大标注集——每 failure mode 约 100 例、Pass/Fail 都够量，低于 60 例置信区间宽到撑不起结论。

### 3. Step 3：二值 Pass/Fail 加 critique［对照正文］

专家只答一个问题：「AI 达成想要的结果了吗？」Pass 或 Fail，外加一段 critique 说明理由。为什么二值：清晰聚焦（逼所有人想清真正重要的是什么）、可行动（「因为 X 通过/因为 Y 失败」）、逼专家把隐含期望说出口、高效。critique 补深度：Pass 但有严重问题（如取消航班没先确认）照样 Pass，critique 记下该改进处；Fail 写清没达成什么。**critique 的质量标准：详细到能直接进 judge 的 few-shot prompt、新员工看得懂**——太简略是最常见错误。此时不做根因分析，先看整体行为。

反 1–5 分的理由两条：不可行动（3 分该干什么？）；与专家判断不相关（作者每次分析专家标注，这类指标都不相关）。现成评测框架自带指标最容易把人带偏。业务方说「8 个维度都重要都要测」——作者原话：那说明他们不知道自己在找什么，在猜。让专家二值判定加 critique，什么重要自然浮现，立场要站稳。

给专家减负：评审界面一屏呈现全部上下文（用户元数据、系统状态、可核查的资源），电子表格或简单 web app 都行，摩擦清零。例数启发式：约 30 起步、到不再学到新东西为止（发现 failure mode 与写 rubric 用）；验证 judge 另算，见上。

### 4. Step 4–5：先修错，再建 judge 迭代收敛［对照正文］

**Step 4**：看数据发现明显错误先修，别急着建 judge——judge 的目的就是找这些错，提前找到是好事。修完回 Step 3 迭代到系统稳定。

**Step 5**：没看过数据写不出好 judge prompt。引 Shankar et al.《Who Validates the Validators?》的 criteria drift：人需要标准才能打分，打分过程又在定义标准，标准不可能在人工判定前完全定死。做法：专家 critique 作 few-shot 示例进 prompt（Honeycomb Query Assistant 案例：NLQ 加生成 query 加 critique 加 outcome 的三元组示例，要求 judge 先写 critique 再给判定）；给专家一张表（输入/输出/critique/判定），专家填自己的版本，据此迭代 prompt，跟踪 agreement 随轮次收敛。Honeycomb 三轮到 >90% agreement（单案例、类别约 50% 失败）。

**agreement 警告框（本篇最重要的一格）**：该案例能用 agreement 是因为类别均衡。类别不均衡时 raw agreement 误导——把人工标注当 ground truth，分别报 TPR 与 TNR。失败率 5% 时全 Pass 的 judge agreement 95%、错误检出为零。

prompt 优化作者手调为主，DSPy 类优化器没什么好运气；Eugene Yan 的 ALIGN Eval 与 continual in-context learning（按待判样本动态选示例）可试。微调 judge 一般不做，力气花在微调主模型上（guardrail 类小分类器例外）。

人的收获常比 judge 本身大：Honeycomb 专家 Phillip 看 LLM 的 critique 后发现自己对边界案例的判定不一致——建 judge 的过程把评测标准本身标准化了。复评节奏：定期加重大变更时（如换模型）重跑；前两轮后从随机采样转向盯错误（找到一类错误就搜更多同类触发样本），但保留少量随机采样。

失败模式三类：AI 范围过大（什么都能干的聊天机器人）、流程没走对（不用 principal expert、critique 写得烂）、对齐期望不现实。处理是治根因不是硬凑对齐；实在对不齐就多靠人工标注，但流程走完至少知道 judge 能信几分。judge prompt 常见错误全在示例：没 critique、critique 太简略、示例缺外部上下文、示例不多样。

### 5. Step 6–7：error analysis 与专职 judge［摘要即可］

judge 与专家 agreement 可接受后，跑真实或合成交互，**只在未见数据上**按维度（feature/scenario/persona）算失败率，定位错误集中在哪。逐条手工分类 trace 的根因（如 Missing User Education），算根因分布，修复优先级一目了然；15 分钟就能走很远，可用 LLM 辅助分类但结果要验证。每修一个错误写一个测试用例——有时是断言，有时是专职 judge。

**专职 judge（一 judge 一 failure mode）**：error analysis 显示某类失败突出（如引用来源总错）才为它建专职评测；有些错误根本不用 judge，代码断言就够。关键纪律：不要跳过 critique shadowing 直接上专职 judge——先走通用流程，才知道钱该投在哪。

收尾两句：流程永不真正结束，定期或重大变更时重跑；「建 judge 是骗人认真看数据的 hack，真正的商业价值在看数据」。独立开发者加现成测试数据加看数据便宜时可抄近路直接 error analysis，但看数据这步永远不能省。

### 6. FAQ 要点：验证法与选型［对照正文读验证一问］

**验证 judge（对照正文）**：把 judge 当二值分类器。专家标注后切三份——train（少量清晰 Pass/Fail，可进 prompt 作 few-shot）、dev（跑 judge 对比人工、看错误改 prompt、迭代；dev 例绝不进 prompt）、test（藏到 prompt 冻结后只跑一次，作最终性能估计）。典型切分 train 10–20%、dev 与 test 各 40–45%；dev/test 各尽量凑 30–50 个每类标签。性能报 TPR/TNR，不报 agreement（5% 失败率全 Pass 也有 95% agreement）。

其余 FAQ 摘要：judge 常用比被评系统更大模型或更多算力（长 prompt、CoT）；最强模型不贵不慢时，力气改投专职 judge、代码断言、A/B 测试，但看数据 critique 这步照走。现成 judge 本身没错，是容易把人带偏；有纪律地在自己数据上验证它有没有用。选型原则做最简单能用的，LLM API 当分类器常比训模型部署省事。小模型 judge 可能行，拿与专家 agreement 的数据说话。换模型一致性：流程重跑、重新量。人力退出：不用专家判每条，代表性采样即可；人不能完全退出——LLM 总要对齐到某个东西，通常是人；评测系统越好，人力自然越少。guardrail 是另一话题（防有害输出），本篇管与业务目标对齐的 judge。

### 7. 与 thinktank / exam runner 对照［小沐分析］

**thinktank judge 校准**：现状是 panel 多模型独立结论、答案对 judge 匿名、双 judge 交叉，但 judge 从未拿你的裁决验证过——按本篇口径，它现在是个未验证指标。落地形状现成：principal expert 是你；标注集从历史裁决攒（你采纳/否决/修改 panel 结论的记录即 Pass/Fail 加 critique 原材料）；切 train/dev/test，judge prompt 迭代只看 dev；报 TPR（真该否的抓到几成）与 TNR（真该采的放行几成）。注意类别分布：你否决的比例若低，agreement 会灌水，TPR 才是命门。样本量按本篇：每类 30–50 是目标，低于 60 总量结论要打折——先攒、先量、带置信区间汇报，不假装精确。

**easy-helix exam runner**：三臂盲判、median 超 IQR 的 verdict 机制已建，但 judge 打 0..1 分正是本篇反对的任意量表，且 judge 本身未校准。可借两条：① 评分改二值或至少锚定到 Pass/Fail 语义（rubric 已有锚点，下一步是让 judge 先写 critique 再判定，critique 落 run log 供你抽查）；② 全电池跑之前先拿一小批你亲自判过的 case 验 judge 的 TPR/TNR，judge 不可信时全电池数字不作数。17 例考卷对「验证 judge」远远不够（本篇口径每 failure mode 约 100），但对「发现 judge 明显不可信」够用——定位是烟雾测试，不是校准证书。

**一 judge 一 failure mode 对两处都成立**：thinktank 现在是一个 judge 综合裁决，拆成「前提错误」「证据不足」「与已定纪律冲突」等专职检查，各自可验；exam 的 rubric 多维打分同理。拆的前提是先有 error analysis 数据知道哪类失败最突出，不要凭想象拆。

### 证据不支持什么

- 30+ 家公司、Honeycomb 三轮 >90% 都是作者自报，无对照、无公开数据集；流程有效性是经验主张，不是实验结论。
- Honeycomb 数据类别均衡（约 50% 失败），agreement 口径不可移植到失败稀有的场景——作者自己警告了，引用时别丢这个前提。
- 样本量数字（30 起步、每 mode 约 100、低于 60 置信区间太宽）是启发式，不是功效分析推导；你的场景该用多少要按想要的区间宽度算。
- 场景以单轮问答/生成为主：多轮 agent 轨迹、工具调用、终态验证不在本篇范围，那是 #102 的地盘；本篇补的是 judge 本身怎么验证，两篇拼起来才完整。
- criteria drift 引的是 Shankar et al. 论文结论，本篇未展开；标准漂移时 held-out 标注会过期，多久重标本篇只说定期加重大变更时。

### 职业启示

- AI SA 叙事现成一句：judge 上线前先证明裁判——held-out 标注、TPR/TNR、test 只跑一次。客户拿「LLM 评分 4.2 分」汇报时，三个问题筛掉大多数假评测：谁标的 ground truth、失败率多少、TPR 是多少。
- 评测交付的顺序纪律：先专家二值判定看数据，再建 judge，再拆专职——跳步直接买现成指标是最贵的弯路。FDE 进场先问 principal domain expert 是谁，找不到这个人，评测无从谈起。
- critique 是可沉淀资产：专家的 critique 同时是 judge 的 few-shot、团队的标注意见库、标准漂移的留痕——与你的万事留痕、stone-voice-to-repo 同一条线。

### 细读指引

精读 Step 3、Step 5 的 agreement 警告框、FAQ 验证一问；其余本页摘要已独立成立。读完讲回三层：原理（为什么二值加 critique、agreement 为什么骗人）、实现（train/dev/test 怎么切、TPR/TNR 怎么算、迭代怎么收敛）、trade-off（通用 judge vs 专职 judge、agreement vs TPR/TNR、人工标注成本 vs judge 可信度，各自代价）。

### Stone 讲回（2026-12-30，读原文后）

文章稍微有点长，但是叙事其实挺简单。第一步就是找专家建数据集——程序员并不一定是专家。对我来说 PingPilot 是写给自己用的，我既是专家也是程序员；但是如果给别的 team 做其他的 project，还是要根据用户找到真正的专家，并按照他们的要求和实际情况来建数据集。

他提到一点：模拟的数据集或者拼装的数据集其实也非常有效。让我想到我们要建的黄金数据集——让专家来评审，然后再修，迭代收敛。

导读主要提到了 thinktank 与 exam runner，但是我心里想的却是 PingPilot：我现在正在建 PingPilot work on tickets 的实际工作 case，这将是我的黄金数据集。

他的步骤 6 还进行了误差分析，这种分析可以让你更明白修改和改进的方向。总之，这种过程永远不会结束，我们会不断地周期性重复来不断进步。

［小沐注：讲回落点与导读对照节不同——Stone 把方法的第一落点放在 PingPilot 的 ticket case 黄金数据集上，thinktank/exam runner 是次位。］
