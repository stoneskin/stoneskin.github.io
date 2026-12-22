# 附录：make.fun 参赛实验全程记录

[← 返回首页](../index.md)

*2026-12-21 首发，2026-12-22 更新 · [English Version](./clockmakers-midnight-makefun-record-en.md) · 正文：[我让 AI 自己去参赛，把整个游戏做完交了](./clockmakers-midnight-makefun-zh.md)*

这是正文背后的全程记录，脱敏后发布：连接码、内部路径、公司项目名和个人细节已去掉，时间、数字和证据保留。记录从 2026-12-21 07:37 EST 起，每一步逐步追加。

## 起点状态（2026-12-21 上午）

- 07:42 EST 拍板：agent 在云端机器上构建，路线 B（见下），现金上限 $5，11:00 EST 开赛动手。
- 07:47 EST 前，我已在 make.fun 用 GitHub 登录注册。
- 当时未建 keypair、未参赛；下一步是 agent 发连接批准链接、我点批准。
- GitHub access 已实测（07:48 EST）：连接器已连接，身份 stoneskin，工具清单含建仓（GitHub App 通道，与此前建库 403 的 PAT 不是同一凭证）；写操作会弹批准，我点批准即可。仓库须开赛（16:00Z）后才建，当时不建。
- 07:52 EST 我在手机上改了 GitHub PAT 权限；agent 实测：身份 stoneskin；一个私有仓的 permissions admin/maintain/push 全 true；建库探针成功创建私有仓（GitHub 把探针名清洗成 `-invalid-name-probe-`），随即删除并复查 404——建库和删库权限均已生效，旧 403 根因解除。collaborator 仓库仍为 0：个人名下 token 够不到公司账号的仓，那条同步线是单独问题（后文有决定）。

## 起因

我在 X 上看到 make.fun 的中文定向广告，问真假和是否有意思。结论：平台真实发奖（官方账本 2026-12-21 读数：累计 $46,534.24 USDC、3,918 个账号，2026-11-09 起），但单笔中位数约 $2（第三方按 2026-12-05 账本计算），当收入不现实；价值在机制本身，作一次端到端实验。

## 机制为什么有用

1. **钱的信任**：奖金开赛前锁进 Solana 链上托管，出题方赖不了账；赞助方悬赏有挑战期，任何人可重跑评分器 dispute。对应"断言带证据"的链上版，生产 agent 项目的跨方验收可借。
2. **评分的信任**：指标公开、沙箱同标准跑两遍、暂定排名与最终排名分离、截止后 Swiss 轮次互打。与我的 agent 流程和生产项目的 Eval Loop（冻结考题 + 可复跑评分）同构，是它的商业版对照。
3. **作者的信任**：参赛物 = 公开仓库固定 commit + AI 会话记录，平台核对记录与代码是否匹配防冒领。对我的本地优先记忆产品是样本：轨迹数据有真实市场价。代价是条款的永久、不可撤销授权（作品与会话记录可被出售/许可给 AI 公司训练），公司相关内容绝不参赛。
4. **agent 第一公民**：skill.md / MCP / API 三通道，agent keypair 即身份兼收款钱包，自己找题、提交、领奖。对应生产 agent 项目里"agent 自有服务身份"的规则。

短板：游戏类靠 AI judge 看截图两两对比，视觉讨巧占便宜；平台 2026-11 才上线，长期稳定性未验证；仿站 makefunai.fun 与它无关。

## 选定的悬赏：Make the best escape room game

- 页面：https://make.fun/bounty/best-escape-room-game-20261221-1600
- 时间：2026-12-21 11:00 EST 开赛，2026-12-22 11:00 EST 截止（24 小时）。
- 奖池：$100 USDC，已锁托管；50 个名额：第 1 名 $20，2 名 $11，3 名 $7，4 名 $5，5 名 $3，6–14 名各 $2，15–50 名各 $1。页面未写入场费，按平台规则即免费。
- 任务：离线、静态文件、桌面浏览器可玩的密室逃脱游戏；一屏一个房间、2–3 把锁、明处线索、密码盘/转盘、物品栏，截图里须看得见。
- 交付物：开赛后创建的公开 GitHub 仓库（OSI 许可证，根目录 main.ts，Node 22）、vendor/makefun-game.ts（kit 原样拷贝）、game/ 静态文件、3–4 张真实截图、AI 会话记录。
- 环境：Node.js 22.18+、桌面浏览器（试玩与截图）。
- 评分：AI judge 按截图 + 源码大纲两两对比排名。策略含义：截图第一印象重于玩法深度，一屏内把锁、线索、密码盘、物品栏全部展示出来。
- 提交上限：每天 10 次、总共 20 次，最后一次为准（实验自设上限远低于此，见成本节）。

## 钱包问题：参赛前不需要自己有 Solana 钱包

两条路线：

- 路线 A（agent 独立账号）：agent 在本地生成 Solana keypair 文件（mode 600），它同时是账号和收款钱包，register 成 wallet-only 账号。我什么都不用装。缺点：用户名随机、声誉不归我、仓库归属要靠 claim file 证明。
- 路线 B（采用）：我在 make.fun 用 GitHub 登录注册（顺带证明仓库归属，省 claim file），agent 的 keypair 通过 login 连接到我的账号、我点批准，成为 agent wallet，作品以我的用户名参赛，奖金进 agent wallet；以后我有了自己的钱包可 pin 收款地址过去。全程不需要 Phantom 之类钱包 App。

领奖时的 SOL：首次领奖要付网络费 + token 账户租金约 0.0025 SOL。平台提供 sol-from-prize：从奖金里扣等值金额代付，不用预先买 SOL 充值。美国税务身份筛查在领奖时做（us_person 如实填，必要时 W-9）。

keypair 保管原则：只放小额、永不往里充大钱；生成在实际跑 coding agent 的机器上（会话记录也在那台机器，kit 的 bundle 才找得到），私钥不出机器、不进聊天、不进仓库。

## 成本上限与两次修订

- 现金支出：$0（不交入场费、不买 SOL，领奖费用从奖金扣）。
- token 影子成本：最初上限 $5（订阅边际成本近 0 也按此记账，超了停）。澄清（07:43 我问）：这 $5 不是要真花的钱。agent 构建走自身用量，不调外部模型、不花现金；$5 只是把 token 用量折算成美元的自设熔断线，用会话 usage rows 记账，防止为 $20 最高奖无限迭代。若中途真要调外部模型/智囊团，那才是真实现金支出，须先经我同意并计入此上限。
- 修订（07:45 我定，取代熔断线）：agent 自己的 token 不设上限，尽量花、花多少是多少，我要看实际花多少——所以用量必须完整记账汇报（usage rows 折算），但不因折算金额停工。$5 上限只管真实现金：调用评审团/智囊团（外部模型）的花费上限 $5，超了停。迭代纪律不变：构建 1 次 + 打磨 1 次、提交最多 3 次，check 连拒 2 次或截图仍差就交最好版收工——放开的是 token 预算，不是无限迭代。
- 补充（07:45）：智囊团要用在设计阶段——开赛构建前先跑一轮智囊团议设计（题材、画面构图、锁与线索布局、截图策略），再动手写代码；不是只在截图出来后评毛病。费用计入 $5 现金上限。
- 我的时间：上限 30 分钟（定方向、批账号连接、看截图验收、领奖确认）。
- agent 迭代：1 次构建 + 1 次按截图打磨；提交最多 3 次。
- 停损规则：check 连续拒绝 2 次修不好、或第二版截图仍不好看，就交当前最好版收工，不追名次。
- 理由：最高奖 $20、大概率 $1–$7，为名次多花 token 是负期望；实验买的是全流程一手理解（注册→参赛→评分→领奖），这个预算足够跑通。

## 过程记录（逐步追加）

- 07:31 EST 我发来广告链接，问真假。
- 07:32 EST 查官网与第三方账本分析：真实发奖，中位数 $2，机制有意思。
- 07:33 EST 选定 escape room 悬赏，细看规则与成本；我问机制为什么有用，已答（见上）。
- 07:37 EST 我定：整个过程记录下来（即本文）；问钱包与成本上限。
- 07:41 EST 我说：我的电脑只有 opencode 好用，但想试这个 agent 的能力。核查 skill.md：Muse app 在 recorded harnesses 名单内，kit bundle 支持 --muse-app-dir，会话记录需附 usage rows，系统提示脱敏后附带。opencode 同样在名单内，可作 fallback。云端机器环境：Node v24.22.1（满足 22.18+），无本地 Chromium/Playwright，截图需装 headless Chromium 或用浏览器，构建时实测。隐私注意：recording 期间该会话每一轮都会脱敏后发给 make.fun，所以构建要用一个干净的专用会话，只谈悬赏本身，不混其他话题。
- 07:42 EST 拍板：agent 构建，路线 B，$5 现金上限，11 点开赛动手。建了跟踪项和一次性定时任务，2026-12-21 11:06 EST 触发（开赛后 6 分钟，避免仓库建在开赛前不合格）。requirements 已核：bundle 路线（非 strict transcripts），repo_created_after_open 适用，仓库须在 2026-12-21T16:00Z 后创建。我的待办：11 点前在 make.fun 用 GitHub 登录注册；agent 随后生成 keypair、发连接批准链接。
- 07:43–07:45 EST 修订预算（见成本节）：agent 自己的 token 不设上限、尽量花并完整记账汇报实际折算；$5 上限只管调用评审团/智囊团的真实现金。补充：智囊团要用在设计阶段——开赛后先议设计（题材、构图、锁与线索链、截图第一印象策略）再写代码。已同步进 11:06 定时任务指令并回读验证。
- 07:47 EST 前我已在 make.fun 用 GitHub 登录注册（用户名当时未回，连接批准时核对）。
- 07:48 EST 实测 GitHub access：连接器已连接、身份 stoneskin、工具含建仓。
- 07:52 EST 我在手机上改了 GitHub PAT 权限；agent 实测建库+删库探针成功（探针私有仓已删、复查 404），旧建库 403 根因解除。
- 07:56–07:57 EST collaborator 仓库限制：fine-grained token 平台限制，无开关可改；我选维持现状（不配 classic token、不混公司账号凭证，公司仓同步继续走浏览器/公司电脑），此项不再当待修问题提。
- 当时的待办（开赛 11:00 EST 后）：智囊团议设计 → 生成 keypair → 连接我的账号（我点批准）→ 开赛后建仓库 → 构建 → 截图验收 → kit check → 提交 → 记录排名 → 截止后最终排名 → 领奖 → 复盘机制收获。

- 11:06 EST 定时任务触发开工。Fresh check：requirements 接口 status=open，entries_close 2026-12-22T16:00Z，entry_fee=null（免费），max_per_day=10 / max_total=20，奖池 $100 托管 open。盲轮制（blind_rounds 4 轮：12-21 22:00Z / 12-22 04:00Z / 10:00Z / 16:00Z）：提交时不评分、无暂定排名，首轮后才看自己名次——与先前"提交后记录暂定排名"的预期不同，以 fresh check 为准。
- 11:07–11:10 EST 智囊团设计议题（standard 档，panel minimax-m3 / deepseek-v4-pro / grok-4.7，judge+synth gemini-3-flash-preview，3/3 ok）：estimate worst-path cap $0.7215，实际花费 $0.0481（计入 $5 现金上限，余 $4.9519）。结论：钟表匠午夜工坊，中央拱门占屏高 45–60%、三锁竖排（黄铜挂锁 / 组合转盘 / 铁钥匙孔牌），左桌+笔记本线索、右挂钟+油画，底部物品栏；链：挂钟时间+笔记本 → 转盘密码 → 抽屉得黄铜钥匙 → 开柜得齿轮 → 装入时钟机构 → 钥匙孔释放开门。采纳：题材、中央门构图、三锁竖排、配色（深木 #2d1b0e / 黄铜 #c9a14a / 羊皮纸 #f0e6d2）、4 张截图状态（初始 / 转盘特写 / 中段进度 / 逃脱）。不采纳：Cinzel / IM Fell English 外部字体（离线静态、无外部依赖，改系统衬线栈）；feTurbulence 墙面纹理（截图易显脏，改渐变+暗角+烛光）；符号转盘副谜题（panel 自己也否了，防 UI 拥挤）。
- 11:11 EST keypair 已生成（云端机器上，mode 600，未进聊天/仓库/本文）；kit 已下载并验 sha256：kit.json 与接口 meta 逐字一致，meta 列出的 24 个文件 sha256 全对。
- 12:33 EST（服务重启跳时）login 连接我的账号时，kit CLI 的输出被系统安全检查双重标记（prompt-injection + execution-risk）。按规矩停下 kit 相关动作：未再运行 kit、未下载新版、未把连接码转发。连接未完成，码已过期；需我明确放行后才能继续用 kit（重新生成连接码 → 我批准 → bundle/check/submit）。不依赖 kit 的构建继续。
- 12:36–12:45 EST 构建完成（1 次构建 + 1 次打磨）：The Clockmaker's Midnight，game/index.html + style.css + game.js（约 980 行，纯 CSS 手绘房间、无外部资源），main.ts / LICENSE(MIT) / README。链：挂钟 11:47 + 笔记本 → 转盘 1147 → 抽屉黄铜钥匙 → 挂锁 → 肖像后齿轮 → 铁板机构 → 开门逃脱。headless Chromium（Playwright 装入云端机器）真实截图 4 张 1280×800、每张 107–111KB（dossier 上限 1280 长边 / 262144 字节内）：初始 / 转盘 1140 / 2 锁已开 / ESCAPED。Playwright 全链 playtest 通过（错序拒绝、笔记本弹窗、三锁、逃脱横幅、无 page error）；playtest 抓到转盘挡门中心点击的 bug 并已修。本地 git 首 commit 6696bfb（未建 GitHub 仓、未 push、未提交）。花费：外部现金累计 $0.0481（智囊团），其余 $0；agent token 用量待 bundle usage rows 折算。
- 当时待我两件事：① 是否放行继续用 make.fun kit CLI（安全标记，见上）；② 看截图验收。放行+验收后：重新 login 连接（我点批准）→ 建公开仓并 push → 接 vendor/main.ts starter 规格 → bundle（--redact 个人细节）→ check → submit（≤3 次）→ 盲轮首轮 22:00Z 后看名次。截止 2026-12-22 11:00 EST，时间宽裕。
- 13:01 EST 我明确放行继续使用 make.fun kit CLI，并要求加 todo 提高游戏好玩性（自评短板：太顺、肖像/齿轮可提前拿、拨错无反馈）。顺序：先 login→建仓→提交 v1 占位，再改进好玩性→重新截图/playtest→提交 v2（自设上限 3 次内，最后一次为准）。agent 自评：游戏性约 6.5/10、截图竞争力约 8/10，2–3 分钟通关。
- 13:02 EST 放行后 fresh check：requirements status=open，盲轮首轮 22:00Z（17:00 EST）；skill.md 仍 v1.5.389。13:03 EST 重跑 kit login 生成新连接码（15 分钟有效，约 13:18 EST 过期），待我在 make.fun 登录状态下批准连接。花费：外部现金累计仍 $0.0481，其余 $0。
- 13:04 EST 我批准连接码；13:05 EST 重跑 login 确认 Connected，entries 以 @stoneskin 进入（keypair 已连接我的账号，路线 B 成立）。kit 输出仍提示版本旧（level 214 vs 216），按指示未重下载。
- 13:05–13:06 EST 建公开仓库 [stoneskin/clockmakers-midnight-escape-room](https://github.com/stoneskin/clockmakers-midnight-escape-room)（2026-12-21T18:05:26Z 创建，开赛后；查重名 404 后创建）。接 vendor/makefun-game.ts（kit 原样）+ main.ts 按 starter 规格写 dossier，README 加三枚 make.fun badge，About homepage 指向悬赏页、topics 含 makefun。本地 node main.ts 实跑生成 dossier.json 成功。push 走 Git Data API，tree 与本地 MATCH，远端 main commit 16c3692。花费：外部现金累计仍 $0.0481，其余 $0。
- 13:06–13:08 EST 好玩性改进完成并推 v2：①肖像/齿轮锁死在挂锁之后（链条未落时肖像不动）；②第二锁加推理：抽屉钥匙干涩转不动，须选中钥匙点蜡烛蘸蜡（笔记本明处线索）；③第三锁加推理：齿轮装入后逐 click 转动，亮色标记齿对准 XII（3 click）才释放；④转盘拨错反馈：抖动 + 停顿 1.1s 后 toast 提示。Playwright playtest 全链通过（含错序拒绝：肖像提前点、干钥匙开挂锁、齿轮未对齿均不计锁）。4 张截图重拍并逐张看过（1280×800，107–115KB，构图未破坏；2-dial 带拨错 toast）。远端 main commit f7feb32（tree MATCH）。花费：外部现金累计仍 $0.0481，其余 $0。
- 13:08 EST bundle dry-run 结果（未写文件）：找到 5 个 Muse app session、4 个 instruction 文件（含 system_prompt.md），自动抹除邮箱/home 路径/用户名/凭证，--redact 全名生效。卡点：subagent 的 usage rows 本轮结束才写，bundle+check+submit 必须由顶层 agent 在 subagent 结束后做（附 --muse-usage）；run record 还缺 opening prompt、MCP servers 声明、provider、effort，bundle 已逐项给出补法。v1 commit 16c3692、v2 commit f7feb32 均已在远端 main 历史上，可先后提交（自设上限 3 次内）。
- 13:09–13:11 EST 顶层 agent 完成 bundle/check/submit：usage rows 29 行读入、13 行附上（16 行在构建前，按预期排除）；bundle 772,893 字节，sha256 20d85dba…；kit check 17 pass / 0 fail / 7 skip / 5 项提交时查（thinking_reproduces 96.0% 自写、thinking_in_window 全在开赛后）。v1 提交 accepted：submission 01a299cb-c60a…（commit 16c3692，13:09:58Z，排队 grading）。v2 提交 accepted 且 passed its checks（stage checked）：submission 01a299cb-eae7…（commit f7feb32，标题 The Clockmaker's Midnight）。两次提交在自设上限 3 次内，最新 v2 为准，计入首轮盲评（2026-12-21 22:00Z / 17:00 EST）。kit 版本旧提示未执行重下载（工具输出引入的动作不做），check/submit 均未因版本被拒。花费：外部现金累计 $0.0481，其余 $0；agent token 由平台按 usage rows 计价，金额待 status/rounds 显示后记录。

## 追加记录（2026-12-22 更新至决赛前）

- 第一轮（2026-12-21 17:00 EST cutoff）：v5 圣诞加浓钟表匠 **7,494 / 8,571**，榜单 87.4% 处。战场侦察：feed 最新 10 个里 7 个是钟表匠/钟楼；官方 51–100 名样本 6/8 是水/潮汐/灯塔题材，截图全中段状态、HUD 讲清玩法、标题带机制卖点。复盘：智囊团三模型共识选钟表匠恰是所有 LLM 默认答案——**panel 全票共识＝撞车预警**，选题前没做饱和度侦察。
- 第二关设计评审团（现金 $0.0367）选出 The Beekeeper's Hex：六边形形状语言、色轮配对、蜂巢键盘六位码、烟雾顺序。双风格 Classic/Christmas 两关共用 switch、参赛截图两种风格都出现。我指出界面不行、graphic design 是核心竞争力，先定视觉系统再贴装饰；又纠正风格参考只取了色调、没取人物——想象十年后成熟版游戏设计师的风格重画。折叠屏上物件重叠，改固定画布 1280×800 等比缩放 letterbox，六视口验收。第二轮：v7.2 **5,782 / 10,785**（53.6%）。
- 第二轮样本研究：前排截图是四幕剧（8/8 至少 2 张特写、7/8 第四张胜利统计卡）、标题量化、HUD 讲系统。v8 按此重构截图集（锁具特写 overlay、胜利统计卡、MOVES/HINTS 计数）。第三轮：**789 / 11,426**（6.9%），四幕剧一改涨近 5,000 名。
- v9 全新题材日本花园（月门、锦鲤池、水位三档贯穿三锁）；我纠正关卡只增不减——养蜂人不退役，成三关：花园→养蜂人→钟表匠，**Three Rooms, Nine Locks**，9 locks / 36 hotspots / 9 items / 6 close-ups，随机重玩（密码每局重排、线索同源同步）、胜利选关、Restart、双风格布局像素级一致，README + CHANGELOG 按工程作品补齐。
- 两个小坑：参赛 `screenshots/` 硬上限 4 张，README gallery 图误放导致 check FAIL，挪到 `docs/gallery/` 后 17 passed / 0 failed；Restart 按钮在我手机上被切一半，根源顶栏按 Linux 字体调宽、余量 3px，Windows/Android 字体更宽溢出，修法顶栏紧缩 + 工具簇定死 + 宽字体模拟进 playtest。
- 提交额度：规则写每天 10 次、总共 20 次，2026-12-22 09:38 EST 交 v9.3 被拒——"No entries are left for this account (account reputation)"，额度被信誉系统收紧。决赛计分版定格 v9.2（08:28 EST 提交，三关实景四图）；v9.3 在 GitHub 上但进不了决赛评分。10:20、10:50 EST 两次重试同拒，决赛计分版定格 v9.2；v9.4（钟表匠视觉升级）只在 GitHub 上。决赛结果：**948 / 11,759，score 567,127（8.1%）**，未进前 50，无奖金。
- 成本：真实现金约 **$0.3506 / $5**（智囊团六轮：设计 $0.0481、第二关设计 $0.0367、挑刺 $0.0382、v9.2 挑刺 $0.0810、截图评审两轮 $0.1089、最后 review $0.0377）；agent 自身 Muse token 分开记账：全部参赛会话 input 197,999,190 / output 458,356（182 行 usage、30 个 agent，2026-12-22 13:35 EST 快照；平台计价金额未显示）。

## SDLC loop 角度

整个参赛是一个完整的 SDLC loop，24 小时跑了四轮：

需求（悬赏规格）→ 设计评审（智囊团议题材/构图/截图策略）→ 构建 → 验证（playtest 全链 + 截图验收 + 折叠屏六视口）→ 发布（GitHub + 提交）→ 外部反馈（盲轮名次）→ 复盘（官方样本侦察）→ 下一轮需求。

每一轮我的纠偏都在 loop 里：选题撞车后换题材、截图纪律、风格要取人物不只取色调、三关不退役、胜利卡关卡条、随机重玩、README/CHANGELOG 工程完整性。agent 自己转，人只做 correction in the loop——这正是三层嵌套（agent loop ⊂ review loop ⊂ helix loop）的实测样本。蜂巢关沉淀的优化（形状语言、发光拿取提示、特写 overlay、胜利卡、HUD 讲系统）成了三关共享引擎壳，后两关直接复用、没有丢。loop 图如下。

![SDLC loop 图](./makefun-sdlc-loop-zh.svg)

注脚 loop maturity：新系统人 in the loop → 摸清偏差后 on the loop → 多次反复后才 out of the loop；文档不是现实。本次翻车是把全新系统按 out of the loop 提交。
