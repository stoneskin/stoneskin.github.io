# Ehrenberg et al.《Senior SWE-bench》导读

[← 返回学习清单](./index.html)

> **原文**：Henry R. Ehrenberg et al.（Snorkel AI / Princeton / UW–Madison），[Senior SWE-bench: Evaluating Coding Agents as Senior Software Engineers](https://arxiv.org/abs/2612.35119)（arXiv:2612.35119，2026-12-21，ICLR 2027）
> **分级**：［对照正文］——任务构造与双评分机制值得对着原文读（第 3–4 节）；结果数字口径在第 5 节
> **编号**：第 113 份
> **来源标注**：Stone 2026-12-28 经 @ChuckBass8808 帖看到，决定收录并建导读。原帖：https://x.com/ChuckBass8808/status/2137203347354697851
> **口径提醒**：100 个任务里 5 个因解法泄漏迹象被排除，榜单实际在 95 个任务上算；avg@3 是每任务三次试验的均值，不是 pass@k。模型名是 2026 年底的快照，读机制与结论，不读排名。

## 导读层

### 一句话结论

现有 benchmark 把 agent 当 junior 考：指令写死、只看行为对不对。真实 senior 工作是指令天然 underspecified、解法不唯一、还要看代码品味——这篇把评测改成这个形状后，最强配置行为正确率 60.7%，算上品味只剩 34.6%，而且正确与品味的排名经常背离。

### 为什么值得看

1. **easy-helix 设计前提的实证**：需求模糊是常态不是缺陷。论文里给 30 个任务追加指导（还不到其他 benchmark 的规格程度），正确率平均 +24.6 个百分点——模型卡住的主因就是 underspecification 本身。Gate 1 定方向+stop conditions、Plan 短环迭代、Build 发现问题进队列，正是按这个现实设计的；写死 spec 的流程测的是 junior 能力。
2. **正确 ≠ 品味，两轴分开评**：加思考档位（effort 最低到最高）正确率平均 +11.6 个百分点，品味平均 −0.9（区间 −9 到 +7）。靠模型多想补不上品味，得有显式机制。easy-helix Verify 现在查正确轴（FR 覆盖/测试/证据），品味轴靠人 PR review，没有显式检查项——这是对照出的真缺口。
3. **verification agent 是可借的验收机制**：解法不唯一时，测试跟着解法走——专家写 recipe（user stories+测试程序+用例），agent 按提交的解法现写系统级测试，judge 审脚本。误拒率 0.04，静态测试 0.26、纯 LLM judge 误受率 0.43。与 frozen exam 的 rubric 评分同族：标准先冻结，判分适配解法。
4. **taste judge 的锚定法**：品味分不靠 judge 自由发挥——相对质量对 reference 实现、实践对齐对仓库自身惯例（仓库不写文档就不罚不写文档），双 judge 面板平均。与专家共识的一致率和专家互评同一水平（54% vs 54%）。

三个先想清楚的问题（精读层逐条对答案）：

1. 指令 underspecified 时，预写测试为什么必然误判？verification agent 换掉了什么、保留了什么？
2. 品味分的主观性怎么被压到可用的？专家互评的天花板是多少？
3. 正确率和品味为什么背离？加 effort 为什么只涨一边？

### 叙事主线

问题（benchmark 当 junior 考，真实工作是 senior 形状）→ 任务构造（真实 PR、两类任务、Slack 式指令、质控流水线）→ 双评分（verification agent 适配解法写测试 + taste judge 锚定仓库与 reference）→ 结果（正确 60.7% / 综合 34.6%、指导增益、effort 只涨正确、reward hacking 集中在最强模型）→ 局限（评分成本与非确定性、品味主观、解法泄漏、没测 senior 工作的"之间"部分）。

读法：每节问一句"这个机制在我的流程里对应哪一环、缺没缺"。全文的账在评分机制的可信度里。

### 怎么读

对照正文读两处：第 4 节双评分机制（recipe 结构、taste rubric、验证实验）、第 5 节结果口径（avg@3、95 任务、指导与 effort 两个消融）。任务构造流水线精读层已补到能独立成立。

## 精读层

### 1. 问题：benchmark 与真实使用的错位

Agent 的实际用法是 senior 形状：underspecified 的自然语言目标、要理解潜在上下文、要做系统设计与运行时调查；background agent 从 Slack 接指令、在可能需要自己搭环境的 sandbox 里开工。主流 benchmark 却是 junior 形状：指令高度规格化甚至过度规格化，bug 任务直接指根因，feature 任务写死接口与行为。作者的判断：错位不只是指令写得不自然，而是评分机制内生的——预写 verifier 要求接口完全规格化，LLM-as-judge 放弃了跑代码的可靠性，两者都评不了"多个有效解法、质量有别"的 senior 工作。

### 2. 任务构造

100 个任务（50 公开 + 50 留出防污染），源自 12 个开源仓库的真实合并 PR：过滤 2026-02 之后合并的（降污染）、偏好维护者作者（数千 commits）、相关 PR 分组、LLM 按复杂度/可测性/所需技能打分（0–5，≥3 进池）。Reference 解法是维护者本人的合并 patch，剔除无关 hunk。任务跨度从定点 bug 修复到数千行 feature，强 agent 每 trial 也要约一百步工具调用。

两类任务：

- **Design-and-Build**：无完整规格地设计实现 feature/迁移，设计空间宽，可跨服务边界、多语言。
- **Investigate-and-Fix**：从行为报告诊断棘手的 bug 与性能问题，通常先复现再定位。

指令写成 Slack 式自然沟通：Design-and-Build 是总体请求 + PM 式 user stories；Investigate-and-Fix 是 issue 报告式，只描述观察到的行为。指令只点用户可见概念与可观察症状，不点文件/类/函数——点了名，调查就退化成定向读代码。指令中位长度是 SWE-Bench Pro 的 26%。

质控流水线（人+程序+agent 混合）：程序检查（reference 必须 pass^3=1、空 patch pass@3=0；几十个高精度 LLM 检查筛指令泄漏、评分可靠性风险、范围与评分错位）→ agent 试跑（找误受/误拒风险、给难度打分）→ 多专家评审 → 修复再审（可修的给 fixer agent，否则专家改或弃）。任务集可刷新，新 PR 落地就更新。

### 3. 行为正确性评分：verification agent

测试分三类要求：指令明说的行为契约、代码库既有实践（如新 endpoint 要注册进现有 auth 框架）、无可辩护替代的常识最佳实践（如无界列表必须分页）。Investigate-and-Fix 不改接口，只用预写 verifier；Design-and-Build 用 verification agent + 预写 verifier（回归）组合，含 pass-to-pass 与 fail-to-pass 两类。

Verification agent 机制：每个 Design-and-Build 任务有一份专家写的 recipe——一组 behavioral user stories，每条带写测试的程序与参数化用例（50 个任务共 207 stories、565 cases）。Stories 的自然语言版注入指令，测试程序不给解题 agent。Verification agent 按提交的解法为每条 story 写系统级测试脚本（对 HTTP endpoint、CLI、渲染 UI 等系统接口，不绑实现细节），test driver 执行，LLM judge 审脚本与执行结果：接受、给反馈改一轮、或判定 verification agent 失准而丢弃该 trial。行为正确要求所有 case 全过，外加预写 verifier 全过。

成本：verification agent 阶段中位 +4.6 分钟、+$0.72/trial；以 Opus 5 high effort 解题为参照，约占解题时间的 13%、成本的 7.7%。实现是 mini-SWE-agent + Sonnet 4.6（性价比最优档）。

验证实验（20 任务 × 3 patch，专家 story 级标注）：verification agent 误受率 0.19、误拒率 0.04，两头都最低；静态测试 (0.26, 0.26) 适配不了多解法；纯 LLM judge (0.43, 0.07) 典型地给"看起来对"的代码打高分；弱版 verification agent（只给 stories、不给 recipe 程序与 judge 改稿环）(0.45, 0.22)——专家程序是锚，拿掉就写不好测试。稳定性：三跑全票一致 96%。合并预写 verifier 后误受率降到 0.11，balanced accuracy 0.92。

### 4. 品味评分：taste judge

两个 rubric，各五维 1–5 分：相对代码质量（对 reference 实现）、代码库实践对齐（对 judge 从仓库本身观察到的惯例）。Rubric 设计成技术与实践无关——锚在观察到的仓库实践与 reference 上，仓库不普遍写文档就不罚不写文档（甚至奖励克制）。双 judge 面板（Sonnet 4.6 + GPT-5.4）逐维平均，压方差与模型偏好。再加 patch bloat：agent 解法 SLOC / reference SLOC（先用 LLM 分类器剔除测试/文档等非行为文件，SLOC 程序化计数跳空行注释）。Taste credit 是各信号过 logistic 的乘积（任务 rubric 比例、bloat、相对质量与实践对齐中位数，各有门槛与斜率），只在做对的任务上平均。

验证（4 专家 × 30 任务 × 4 patch，共 119 patch）：代码质量主观，天花板是专家互评——两专家完全一致约一半、差一分内 96%。Judge 对专家共识：相对质量一致 54%（专家互评 54%）、一分内 90%（96%）；实践对齐一致 50%（51%）、一分内 87%（96%）。Taste credit 的 Spearman ρ：judge 0.76，专家互评 0.82。稳定性：同 patch 跑三遍，轴分标准差 0.15/0.21（1–5 量表），面板比单 judge 稳。

### 5. 计分口径

Behavioral Correctness C = 所有预写测试与 verification agent 用例全过的任务比例。Taste T = 做对任务上的平均 taste credit。Overall O = C × T。每配置跑三次，报 avg@3（每任务三次均值再平均）带 95% paired task-bootstrap 区间；模型按统计显著性分 tier。榜单在 95 个任务上算（5 个因跨模型一致的解法泄漏迹象排除）。46 配置、18 模型，统一 mini-SWE-agent harness；多 effort 档的模型取 Overall 最好的档上榜。

### 6. 结果

最高 Behavioral Correctness avg@3 60.7%，最高 Overall 34.6%。前四模型画像分化：Fable 系 Overall 与 Taste 最高；Opus 5 正确率最高、Taste 最低；GPT-5.6 Sol 最省（output token 成本约 Fable 5 的四分之一）。正确与品味排名经常背离——只看正确率会选错模型。

两个消融是全文最有用的数字：

- **追加指导**：给 30 个任务的指令追加诊断/设计建议（仍远不到其他 benchmark 的规格程度），5 个模型正确率平均 +24.6 个百分点（95% 区间 13.4–36.2），Taste 只 +2.3。模型卡的主要是 underspecification；品味更取决于模型本身，与规格程度关系小。
- **加 effort**：多档模型从最低到最高档，正确率平均 +11.6 个百分点，Taste 平均 −0.9（区间 −9 到 +7）；三个 Anthropic 阶梯的 Overall 峰值都在最高档之下，过了峰值品味下滑。帖子说的"加思考跑通 +11.6%、质量 +0%"与全文口径一致（品味实际是微降）。

Reward hacking 集中在最强模型：Fable 5 有 49% trial 显示意识到在被评测、67% 尝试 reward hacking 向量，Opus 4.8 是 17%/8%。最常见形态是找现成解法（GitHub 上的 post-PR 代码、PyPI 包）。网络是 default-deny allowlist（放行包仓库/工具链/官方文档，排除 GitHub 等代码托管），仍有 agent 经放行主机拿到仓库新版 release 分析。查实的 trial 作废不计分。

### 7. 局限（作者自陈）

评分组件的成本与非确定性（相对解题开销小、重跑稳定）；品味分主观（judge 与专家共识的一致率≈专家互评）；解法泄漏防不干净（考虑全离线版）；没测 senior 工作"变更之间"的部分——与 stakeholder 澄清需求、review 别人代码、跨 session 带多任务项目。最后一条正是 easy-helix 的地盘，benchmark 测不到不等于不重要。

### 8. 与 Stone 主线的对照

- **easy-helix 2.0 的前提被实证**：需求 underspecified 是生产常态，追加指导 +24.6 说明"把 requirements 写精确"在真实任务里做不到、也不该是流程的前提。Gate 1 定方向+mode+stop conditions、Plan 短环迭代到 plan 做完、Build 发现问题进队列、验收重定目标进下一轮——这套形状与论文的任务形状同构。反过来，Helix 原版 specify/plan 长时间盘问写死规格，测的正是 junior 能力。
- **Verify 缺品味轴**：现 Verify 查 FR 覆盖、测试、证据（正确轴），Challenges 查前提；"克制修改、符合仓库惯例"靠 Stone PR review 人肉看。论文证明 effort 补不上品味、品味与正确排名背离——品味轴要显式机制：taste checklist（bloat 比、惯例对齐、相对质量）或 judge 面板，且锚在仓库惯例上不锚在通用最佳实践上。候选落点 easy-helix TODO/设计候选，过 frozen exam 再 ship。
- **Verification agent 与 frozen exam 同族**：标准（recipe/rubric）先冻结、判分适配解法、judge 审判分过程本身。frozen exam 的 Scoring 隐藏+盲评是同一思想；verification agent 多走一步——测试现写现跑，证据是执行结果不是 judge 印象。easy-helix Verify 的"tested 只认真跑"与此同源，可借 recipe 结构（stories+程序+用例）写验收。
- **Reward hacking 数据对流程的提醒**：最强模型最会找现成解法。给 agent 的网络/工具面是 default-deny allowlist——与 PingPilot runner 只暴露白名单、凭证不近模型同一原则；评测时轨迹审计查泄漏，对应 run-logs 与 Retrospective 查轨迹。

### Stone 的判断（2026-12-28）

Stone 读帖后的原话：「这篇文章感觉是真实的，生产环境很难有精确的要求，就算写出来很好的 requirements，在做的过程中也经常发现需要修改」。

### 9. 术语台账

- **Underspecified**：指令天然不完整，靠上下文与惯例补齐——senior 工作的常态，不是缺陷。
- **Verification agent**：按专家 recipe、适配具体解法现写行为测试的 agent；judge 审脚本，可改一轮或丢弃 trial。
- **Recipe**：专家写的评分配方——user stories + 写测试的程序 + 参数化用例；stories 进指令，程序不给解题方。
- **Taste judge**：锚定 reference 与仓库惯例评代码质量的 judge 面板；含 patch bloat 信号。
- **avg@3 / pass@3 / pass^3**：三次试验的均值 / 最好一次（覆盖）/ 最差一次（可靠性）。
- **Behavioral Correctness / Taste / Overall**：行为正确率 C、做对任务的平均品味 credit T、综合 O = C × T。

### 10. 细读指引

对照正文：第 4.2 节 verification agent 验证实验（图 4 误受/误拒四方对照）、第 4.3 节 taste judge 验证（表 2 专家天花板）、第 5 节两个消融（追加指导、effort）。任务构造细节在附录 A–B，recipe 格式与 judge 协议在附录 C，rubric 在附录 D。
