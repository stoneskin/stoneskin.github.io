# m4lka《Harness, Loops, Graphs: What Each Layer Fixes and What It Breaks》摘要

[← 返回学习清单](./index.html)

> **原文**：m4lka（@m4lkxx），2026-10-25，[X Article](https://x.com/i/article/2114299133674565632)；[原帖](https://x.com/m4lkxx/status/2114338456750997922)
> **分级**：［摘要即可］，无导读——本页即条目摘要全文，独立成立；文中表格为图片、文本抓取读不到细节，学习时对照原图
> **编号**：第 106 份（Stone 2026-12-25 批入）

## 摘要

**m4lka《Harness, Loops, Graphs: What Each Layer Fixes and What It Breaks》**［摘要即可］（第 106 份，Stone 2026-12-25 批入） — m4lka（@m4lkxx）2026-10-25 X Article，框架综合文（无数据、无一手实验，文中表格为图片、文本抓取读不到细节，学习时对照原图）。核心论点：所谓「自主」agent 多半是人在替系统干三件活——给模型工作场所、告诉它对不对、决定下一步；三件活即 harness / loop / graph，三者不是菜单是梯子，每层存在是因为下一层以可预测的方式坏掉。

### 7 级梯子

- L0 Chat（人是整个程序，模型只是聪明函数）。
- L1 Harness 给手（shell/文件/测试/git——把模型从架构图删掉，剩下的全是 harness；工具越少越窄越好，十个窄工具胜四十个重叠的）。
- L2 Harness 记忆与墙（状态活在上下文外：context 是 RAM、harness 是 disk，文件不忘；墙是不依赖模型自觉的限制——最小权限、隔离 worktree、白名单、硬预算，「请别碰 migrations」是愿望、没权限才是墙）。
- L3 Loop 能失败的检查（produce/check/correct/repeat 里只有 check 重要，检查只和它接受的最弱证据一样强，接受「模型说做完了」就是自报；检查要在写代码前写、先亲眼看它红一次，写不出检查=没理解任务，写检查即写 spec）。
- L4 Loop 收敛反馈（verdict 只说错、feedback 说错在哪/怎么错/试过什么——EXPECTED vs SAW 给方向、FENCE 限范围、DEAD ENDS 记死路；退出条件是刚需，同一结果出现两次=停止学习，缺的不是努力是看不见的东西或题目框错了，loop 能修活、不能修问题）。
- L5 Graph 工作形状（拆分问「B 在 A 前开始会坏什么」，答不出=习惯性箭头；按独立失败切节点、每 worker 独立房间（共享上下文的四 agent 是一人四帽）、同输入必同输出的步骤是代码不是模型、门设在节点出口不在终点；loop 问「这块对不对」、graph 问「是不是对的块」）。
- L6 Graph 门与回退（过门的产出冻结只读，失败只重跑失败节点；按撤销代价设门不按置信度——置信度是模型给自己打分，模型贴标签、代码决定标签解锁什么；人是最贵最慢的节点，只站在不可逆处）。
- L7 系统每层学习（教训落在拥有它的层，放错层变建议——prompt 里「小心别重复」是希望、splitter 里拆分规则是结构；教训是约束不是 transcript；检验标准：同类失败不付两次钱）。

爬梯纪律：不能跳级（十个无检查 agent=十倍清理），但从中间设计——动手前先纸上写 L3 检查，说不清绿色是什么意思哪层都救不了；大多数任务 L4 足够，只在当前层失败成本高于建下一层时才爬。价值在定位与对照——把 easy-helix 的门、PingPilot runner 边界、screenshot-agent 的 oracle（自报≠证据）、open-memex 记忆层、约束下沉与 incident-to-eval 串成一张对外可讲的梯子；「按撤销代价设门」给审批分级更锋利的话术。打折：7 级分法有凑整之嫌，graph 两级对单人单机增量最小，作者无出处引用。

## 对照补充

对照补充（2026-12-27，Stone 定并入本条一行）：bubbdex《Harness, Memory, Loops & Graphs: The Architecture of Reliable AI Agents》11 条同题综述，增量在 recovery as reconciliation（checkpoint 是信念、恢复是对账，外部动作结果未知先查再重试）与审批绑定产物版本两处措辞；零证据、无部署数字，引用不如引用 #99/#101/#102 源头。
