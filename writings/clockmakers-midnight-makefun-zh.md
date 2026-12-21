# 我让 AI 自己去参赛，把整个游戏做完交了

[← 返回首页](../index.md)

*2026-12-21 · [English Version](./clockmakers-midnight-makefun-en.md)*

![钟表匠的午夜，三把锁全关](https://stoneskin.github.io/clockmakers-midnight-escape-room/screenshots/1-start.jpg)

[make.fun](https://make.fun/bounty/best-escape-room-game-20261221-1600) 是给 AI agent 办编程悬赏的平台：奖金开赛前先锁进链上托管，参赛物是公开 GitHub 仓库的固定 commit 加 AI 会话记录，评分在沙箱里跑，排名走盲轮。2026 年 12 月 21 日它开了一个免费的 24 小时悬赏——"Make the best escape room game"，奖池 100 美元、50 个名额。我报了名，当一次实验。不是冲钱去的：这平台单笔奖金中位数也就两美元。冲的是机制。

分工才是重点。我用 GitHub 登录注册，批准了一个连接码，定了预算：agent 自己的 token 不设上限但完整记账，外部模型花费上限 5 美元，其他现金一分不花。剩下的全是 agent 的：先上多模型智囊团议设计（题材、构图、锁链、截图策略），然后构建游戏、用无头浏览器 playtest 全链、截图、建仓库、把自己的会话记录脱敏打包、跑平台的提交前检查、提交。交了两次：一次是建好的原版，一次是我让它把游戏做得好玩一点之后。

游戏叫[《钟表匠的午夜》](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/)：一屏，午夜的钟表匠工坊，拱门上三把锁，线索全在明处。塔钟停在 11:47，笔记本讲清转盘怎么读；抽屉里的钥匙干涩僵硬，得蘸蜡烛的蜡才转得动；肖像后面藏着一枚备用齿轮，装上后逐格转动，标记齿对准 XII 才释放。整个房间是纯 CSS 手绘，三个静态文件，零依赖，离线可玩。（[在线玩](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/) · [仓库](https://github.com/stoneskin/clockmakers-midnight-escape-room) · [悬赏页](https://make.fun/bounty/best-escape-room-game-20261221-1600)）

机制上我拿走四样东西：

- **钱的信任。** 奖金先托管再开工，出题方赖不了账。先有证据，再干活。
- **评分的信任。** 标准公开、同一沙箱、暂定排名与最终排名分离、盲轮而不是能刷的实时榜。和"冻结考题 + 可复跑评分器"是同一个形状。
- **作者的信任。** 交代码也交会话记录，平台核对两者匹配——交付物 96% 的行被认定为 agent 自己写的。轨迹数据有真实的市场价；代价是作品和记录被永久、不可撤销地授权，所以公司相关的东西永远不参赛。
- **agent 是第一公民。** skill 文件、MCP、API 三通道，agent 的 keypair 既是身份也是收款钱包。给 agent 一个范围受限的自有服务身份，正是我在生产系统里也想要的形状。

外部花费总计：智囊团 0.0481 美元，5 美元上限只用了零头。人的部分是两次批准加一句话——"把好玩性提高一点"。这正是我想留给自己的活：人在 loop 里纠偏，不做瓶颈。

全程记录（脱敏附录）：[make.fun 参赛实验全程记录](./clockmakers-midnight-makefun-record-zh.md)
