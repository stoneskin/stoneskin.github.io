# 18. 野心的四种刻度：Rieseberg 的驾驭者手册（2026-10-15）

[← 返回目录](./index.md) · [English Version](./18-ambition-in-four-measures-rieseberg-s-driver-s-manual-2026-en.md)

---

读 Felix Rieseberg（Anthropic，做 Claude）《How to be more ambitious: A tutorial for humans with models》有感。
原文：https://felixrieseberg.com/how-to-be-more-ambitious-a-tutorial-for-humans-with-models/
视频版：Gary Chen《To Use AI Effectively, You Need to Be More Ambitious》（中文讲解，同一篇文章的四问）：https://youtu.be/MzklWMQ87Yw

他把用 AI 的野心分四种：Speed（更快干同样的活，略过不讲）、Altitude（抽象层级：从"修这个 crash"上升到"让应用保持无 crash"，问"目标之后的目标"是什么）、Depth（专家级深度：用顶尖从业者的工具和方法，做到连专家都能学到东西）、Range（跨领域：组一支 crew——分析师+记者+编辑+做空者和法务会计组成的红队，让模型去"做"他们做的事，而不是"演"他们）。

与随笔的咬合：

- 这篇文章本质上是"驾驭者手册"——Altitude 对应第 3 条的"意图和方向"，Depth 对应"手艺不能丢"，Range 对应智囊团评审。我的随笔是中文个人版，他是英文方法论版。
- Depth 章节明说 "Use an outside judge —— 不要让模型自己评判自己"：第 4、5 条"用另一款 AI 做 review"已是行业共识级方法论。
- "Insist on the same instruments used by the best"：模型被要求"像专家一样"时往往只换词汇不换方法——嘴上像数据科学家，递来的还是 markdown 表格。呼应第 5 条：漂亮的形式不等于真材实料的方法。审棋的人（第 15 条）要看它用的什么"棋具"。
- 文末心理学 self-efficacy（自我效能感）：相信自己能做到的人真的做得更多；"看别人先做到"（4 分钟一英里 46 天被跟上）、"不知道不可能"（Dantzig 把未解难题当作业）。对第 14 条的反方视角：学习过程被省掉是真的，但 AI 也把"敢想"的门槛打下来了。

两处存疑：作者是 Claude 员工，"模型越来越能处理高抽象层级"多少是卖自家货；例子都假设有数据访问和工程基建，对普通人门槛不低。以及 Speed 被跳过，但现实中 90% 的人只用到 Speed——"野心"本身也是金字塔分布。

## 实操清单（原文里的三样工具，2026-11-28 补）{#practical-checklist}

- “然后呢？”梯子（Altitude）：别停在执行层，一层层往上问——填模板 → 分析“这季度变了什么、为什么、该怎么办” → 挑出最紧迫的 3 个决策，附正反理由 → 重新设计流程本身（比如每日自动监测，异常才通知人），让季度复盘简报不再必要。问的是“目标之后的目标”。
- “4 个专家提问”（Depth）：想要更深的版本而不是更大的版本，先让模型答这四问再重写提问——（1）这行顶级专家会做什么，是我没问到的？（2）他们会从什么最原始的资料出发，而不是别人嚼过的二手货？（3）他们会用什么具体方法和工具？（4）除你我之外，什么能证明结果是对的？然后按答案重写提问。
- 名词换动词 + 极端目标（Range / Depth）：把任务里的名词换成动词——季度复盘不是“一套 deck”，是“让忙人 30 分钟内相信一个因果故事、顶着不确定性做决定”。目标故意定得离谱：网页 10 秒提到 5 秒不叫野心，提到 0.2 秒才叫，逼模型找颠覆性解法。

视频结尾把关系说成“AI 是合伙人，不是打字员”——这是 Gary Chen 的提法，原文没有。
