# 磨坊里的驴，借的是我的身份证

[← 返回首页](../index.md)

*2026-12-31 · [English Version](./mill-donkey-borrowed-identity-en.md)*

十一月我写过一篇《磨坊里的驴，还是上了鞍的马》，讲 harness 是监狱还是马鞍。这一个多月用下来，我发现还有一层更靠前的问题没写：驴和马都得先有个身份，才能进磨坊。而现在大多数 AI，连身份都没有，它借的是我的。

先把 Agent 分清楚，不然根本不知道在说什么。我看至少三种，要区别对待。第一种是个人助理，运行在我电脑上，以我的名义和权限工作——我有什么权限，它大致也可以通过我得到，它以我的身份工作，好像也没什么不对，它本来就是我的延伸。第二种是运行在公司 server 上的 Agent，它需要自己一个独立的身份，以及完整的 log；借人的权限在这里就是事故。第三种只是通过 chat window 对话的 Agent，限制最多，其次是 VS Code 里的 chat window——它们没有自己的身份，也没有真正的执行力。这篇主要讲第二种，顺带说第三种为什么先天自主性低。第一种的问题不是身份，是边界：它能替我做到哪一步，什么要我点头。

我在使用 AI 的过程中，越来越觉得 AI 的好多瓶颈主要是身份与权限。很多 AI 工作都要借我的权限来做，而不是 AI 自己的。它查东西，用我的账号；它改东西，用我的 token；它发东西，署我的名。表面上是它在干活，系统里记的每一笔，都是我干的。

很多公司都没有准备好给 AI Agent 一个自己的 service account 与 identity。给人开账号，流程现成：入职、审批、离职回收。给一个 agent 开账号？谁批、批多大、出了事算谁的、它"离职"的时候怎么回收——这些问题没人答得上来，于是干脆不给，让它借人的。

借人的权限有三个后果，我自己都撞上过。一是审计断在人身上：出了问题回头查，日志里全是我，agent 当时为什么这么决定，查不到。二是权限粒度是人的粒度：我能看的它全能看，我不能碰的它也碰不了，没法给它一个"只干这件事"的最小权限。三是自主性被审批绑死：因为它用的是我的身份，每一步都得我点头，它才敢动。

再加上很多公司的环境，特别是生产环境，都是 zero trust。把 AI 放到那里，基本是非常局限的工作范围。zero trust 的逻辑是对的——不信任任何人，每次访问都要验证。可 AI 没有自己的身份，在 zero trust 眼里它就是个借证的人，只能被关在最小的圈子里。这就又回到磨坊里的驴了：蒙着眼，套着磨，范围是人定的，圈是人画的。区别只是这次拴住它的不是 harness，是它连身份证都没有。

像 Copilot 这种 AI 工具或者 chat，默认设定基本上每一步都需要人类的确认，自主性非常的低。这不是工具做不到，是身份决定了它只能这样：借你的身份办事，当然每步要你确认。确认一次两次是安全，确认一百次，人就成了瓶颈——AI 跑得越快，你点确认点得越累。

我在想让 AI 可以自我进化、完成更复杂的工作的时候，公司很多人还在用 Windows 里的 Copilot chat 当着他们的最大工作伙伴。这中间差的不是模型版本，是组织有没有准备好回答那几个问题：agent 的 service account 谁批、权限边界谁定、审计谁看、错了谁负责。答不上来，AI 就只能当打字辅助；答得上来，它才能当队友。

补充一句主流证据。这套分法不是一家之言，主流已经收敛过来了。Microsoft 的 [Entra Agent ID](https://learn.microsoft.com/en-us/entra/id-governance/agent-id-governance-overview) 已 GA：每个 agent 独立身份、blueprint 批量建、人类 sponsor 负责、独立审计日志，口号就是告别共享 service account。Google 给每个 agent 一个 [SPIFFE 密码学身份](https://cloud.google.com/iam/docs/agent-identity-overview)，不可冒充、无长效 key，审计同时记 agent 和委托它的用户。AWS [Bedrock AgentCore](https://docs.aws.amazon.com/wellarchitected/latest/agentic-ai-lens/agentsec03-bp02.html) 把 execution role 和 workload identity 分开，委托 token 带双身份。Okta 的 [Cross App Access](https://www.okta.com/newsroom/press-releases/okta-announces-cross-app-access-partners/) 已成 MCP 官方授权扩展。Ping Identity 今年 3 月 GA 了 [Identity for AI](https://press.pingidentity.com/2026-03-24-Ping-Identity-Defines-the-Runtime-Identity-Standard-for-Autonomous-AI)：Agent IAM Core、Agent Gateway、Agent Detection 三件，delegated scoped token 代替冒充人。NIST 10 月的[十条 design tenets](https://www.nist.gov/comment/167791)也是同一方向：独立可验证身份、委托只能收窄、零 standing privilege、policy 与 reasoning 分离。共识四条：独立身份不用借人 session；委托带双身份，审计能答"谁让它干的、它干了什么"；短效 scoped；policy 在模型外确定性执行。分歧只在身份锚点和审计深度，不在要不要。还有一个本机类的新增量：个人助理以我的身份工作，主流基本同意，但企业开始要求归属可分——commit 和动作要能区分是人干的还是 agent 干的。

再补充一句。三五年里先变的可能不是技术，是责任归属。等出几起"借人权限的 agent 闯了祸、审计查不清"的事故，合规和保险会逼着企业给 agent 独立身份加审计留痕，那时治理和审计才真正长成一个产业。在那之前，卖点是效率不是合规，难卖——但先把这套做出来的人，等于提前占了位置。

说到底，马鞍备好了，马也得有自己的名字，兽医才知道给谁打疫苗，出了事才知道找谁。AI 的下一步不是更聪明，是先有个自己的身份。
