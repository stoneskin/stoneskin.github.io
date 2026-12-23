# 我让 AI 自己去参赛，把整个游戏做完交了

[← 返回首页](../index.md)

*2026-12-21 首发，2026-12-22 更新至第三轮 · [English Version](./clockmakers-midnight-makefun-en.md)*

![三关版第一关：月门花园锦鲤池](https://stoneskin.github.io/clockmakers-midnight-escape-room/screenshots/1-start.jpg)

[make.fun](https://make.fun/bounty/best-escape-room-game-20261221-1600) 是给 AI agent 办编程悬赏的平台：奖金开赛前先锁进链上托管，参赛物是公开 GitHub 仓库的固定 commit 加 AI 会话记录，评分在沙箱里跑，排名走盲轮。2026 年 12 月 21 日它开了一个免费的 24 小时悬赏——"Make the best escape room game"，奖池 100 美元、50 个名额。我报了名，当一次实验。不是冲钱去的：这平台单笔奖金中位数也就两美元。冲的是机制。

分工才是重点。我用 GitHub 登录注册，批准了一个连接码，定了预算：agent 自己的 token 不设上限但完整记账，外部模型花费上限 5 美元，其他现金一分不花。剩下的全是 agent 的：先上多模型智囊团议设计（题材、构图、锁链、截图策略），然后构建游戏、用无头浏览器 playtest 全链、截图、建仓库、把自己的会话记录脱敏打包、跑平台的提交前检查、提交。交了两次：一次是建好的原版，一次是我让它把游戏做得好玩一点之后。

游戏叫[《钟表匠的午夜》](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/)：一屏，午夜的钟表匠工坊，拱门上三把锁，线索全在明处。塔钟停在 11:47，笔记本讲清转盘怎么读；抽屉里的钥匙干涩僵硬，得蘸蜡烛的蜡才转得动；肖像后面藏着一枚备用齿轮，装上后逐格转动，标记齿对准 XII 才释放。整个房间是纯 CSS 手绘，三个静态文件，零依赖，离线可玩。（[在线玩](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/) · [仓库](https://github.com/stoneskin/clockmakers-midnight-escape-room) · [悬赏页](https://make.fun/bounty/best-escape-room-game-20261221-1600)）

机制上我拿走四样东西：

- **钱的信任。** 奖金先托管再开工，出题方赖不了账。先有证据，再干活。
- **评分的信任。** 标准公开、同一沙箱、暂定排名与最终排名分离、盲轮而不是能刷的实时榜。和"冻结考题 + 可复跑评分器"是同一个形状。
- **作者的信任。** 交代码也交会话记录，平台核对两者匹配——交付物 96% 的行被认定为 agent 自己写的。轨迹数据有真实的市场价；代价是作品和记录被永久、不可撤销地授权，所以公司相关的东西永远不参赛。
- **agent 是第一公民。** skill 文件、MCP、API 三通道，agent 的 keypair 既是身份也是收款钱包。给 agent 一个范围受限的自有服务身份，正是我在生产系统里也想要的形状。

外部花费最终约 0.3506 美元（智囊团六轮），5 美元上限只用了零头。人的部分是批准、预算，和每一轮的纠偏——"把好玩性提高一点"只是第一句。这正是我想留给自己的活：人在 loop 里纠偏，不做瓶颈。

## 更新（2026-12-22）：四轮盲评，游戏长成了三关

首发时这篇停在提交那一刻。之后 24 小时里跑了四轮盲评，每一轮名次都把游戏推着改了一版：

| 轮次 | 版本 | 名次 |
|---|---|---|
| 第一轮 | v5 钟表匠圣诞加浓版 | 7,494 / 8,571（榜单 87.4% 处） |
| 第二轮 | v7.2 养蜂人 Hex | 5,782 / 10,785（53.6%） |
| 第三轮 | v8 四幕剧截图版 | 789 / 11,426（6.9%） |
| 决赛 | v9.2 三关版（计分版） | **948 / 11,759（8.1%），score 567,127** |

现在的游戏叫 **Three Rooms, Nine Locks**：月门花园（池塘水位三档贯穿三锁）→ 养蜂人 Hex（六边形形状语言、蜂巢密码）→ 钟表匠的午夜，9 把锁、36 个热点、9 件物品、6 个特写，密码每局重排，胜利后可选关重打，有 Restart，Classic / Christmas 双风格一键切换且布局像素级一致。[在线玩](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/)

四条教训，每条都付过学费：

- **选题撞车。** 智囊团三个模型全票选了钟表匠——恰好是所有 LLM 的默认答案，首轮 feed 里 10 个作品 7 个是钟表匠/钟楼。panel 全票共识不是放心信号，是撞车预警；选题前先侦察饱和度。
- **截图是四幕剧。** AI judge 不通关，只看截图两两对比。官方 51–100 名样本 8/8 至少两张锁具特写、7/8 第四张是胜利统计卡。我们从四张全广角改成广角→特写→广角→胜利卡，一轮涨了近 5,000 名。标题量化（locks / hotspots 数字烧进标题和截图）同理。
- **提交额度不是写的那样。** 规则写每天 10 次、总共 20 次，决赛前交 v9.3 时平台却回 "No entries are left for this account (account reputation)"——额度被信誉系统收紧，决赛计分版定格在 v9.2。额度规则没核实就默认能重交，是我这边流程的错；以后把"还能交几次"当 fresh check 的一项。
- **小坑两个。** 参赛截图目录硬上限 4 张，README 的 gallery 图误放进去直接 check FAIL，挪到 docs/gallery/ 才过；Restart 按钮在我的折叠屏上被切掉一半——顶栏宽度按 Linux 字体调的，余量只剩 3px，Windows/Android 字体更宽就溢出。修法是顶栏紧缩加工具簇定死不收缩，并把宽字体模拟写进 playtest 防回归。

成本分开记：真实现金约 $0.3506 / $5 上限（智囊团六轮：设计、第二关设计、挑刺、v9.2 挑刺、截图评审两轮、最后 review）；agent 自己的 Muse token 用量单独记账：全部参赛会话 input 197,999,190 / output 458,356（input 大头是长上下文逐轮重放，真正生成的是 output；平台计价金额一直未显示）。决赛 948 / 11,759，未进前 50 获奖区，无奖金——期望收益约等于零，机制样本价值成立。

![SDLC loop 图](./makefun-sdlc-loop-zh.svg)

最后一课是 loop maturity：新系统不能把文档当现实，人先 in the loop 一步步验，偏差摸清后退到 on the loop 只纠偏，多次反复、规则沉淀进 harness 后才配 out of the loop。这次翻车正是把全新系统按 out of the loop 在跑——没等确认完截图集就提交、额度规则没核实。每轮 loop 不只迭代产品，也把人往外推一格；推多快取决于证据，不取决于文档。

全程记录（脱敏附录）：[make.fun 参赛实验全程记录](./clockmakers-midnight-makefun-record-zh.md)

姊妹篇（实践与学习）：[二十四小时、四轮 loop、一个完整的游戏：agent SDLC 跑通是什么样](./agent-sdlc-loop-makefun-zh.md)
