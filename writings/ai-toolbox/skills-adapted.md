# 改编版 AI Skills

[← 返回首页](../../index.md)

*2026-11-29 · 更新 2026-12-18 · [English Version](./skills-adapted-en.md)*

这是 [AI Skills](./skills.md) 里“想吸收”的那批热门 skill 的改编版：按我的规矩——**参考不直装，吸收重写自维护**——对照上游重写过，只留合身的部分，改了什么写在每个文件顶部的注释里。

2026-12-16 起，维护版搬到了公开货架 [stoneskin/agents-skills](https://github.com/stoneskin/agents-skills)（[在线文档](https://stoneskin.github.io/agents-skills/)）：15 个 skill，边演进边发布，修正和经验都落到货架版。本页下面托管的 13 份是 2026-11-29 的快照，其中 dune-init 与 grokbot-governance 只在本页，其余 11 个在货架上继续维护；货架另有本站没有的 easy-helix、jira、todo、github-issues。装新的去货架，装快照用本页的一键安装。

## 一、agents-skills 货架（维护版）

货架上的每个 skill 是一个带 `SKILL.md` 的目录，平时只有名字和 description 占上下文，任务对上才加载正文。挑需要的装，不需要的跳过。重流程 skill 不藏起来（模型看得见才想得起），靠正文开头的 confirm-before-running 防误触发；点名要求运行即视为已确认。

安装两条路，Windows / macOS / Linux 都通：

```bash
npx skills add stoneskin/agents-skills
```

或者 Python 安装器（纯标准库，Python 3.9+；Windows PowerShell 里要用 `curl.exe`，裸 `curl` 是 `Invoke-WebRequest` 别名、不认 `-O`）：

```bash
curl -fsSL https://raw.githubusercontent.com/stoneskin/agents-skills/main/install.py -o install.py
python3 install.py                  # 默认装 Copilot + Claude Code + OpenCode 三个宿主
python install.py --skill easy-helix  # 只装一个；--skill 可重复
```

安装器先显示货架最新 commit、skill 清单和每个落点，确认后才装；`--pin SHA` 钉版本，`--dry-run` 只看计划。各 OS 的完整命令见货架 [README](https://github.com/stoneskin/agents-skills#install)。

| Skill | 是干什么的 | 来源 |
|---|---|---|
| [easy-helix](https://github.com/stoneskin/agents-skills/blob/main/skills/easy-helix/SKILL.md) | agentic SDLC loop：ticket 到 merge 的 PR 一个循环（gather、confirm、spec、plan、implement、verify、CI、复盘）；agent 做作业，人做决定：启动、两个 Gate 批改、批准 merge、最后验收；只对大型结构性改动启用 | 自研 |
| [jira](https://github.com/stoneskin/agents-skills/blob/main/skills/jira/SKILL.md) | 经公开 REST API 读 Jira issue、加评论、流转状态、建单；自带 scripts，凭证走环境变量或 per-user 文件，token 不进 agent context | 自研 |
| [github-issues](https://github.com/stoneskin/agents-skills/blob/main/skills/github-issues/SKILL.md) | 同一 tracker 角色的 GitHub 版：读、评论、关/重开、建 issue | 自研 |
| [todo](https://github.com/stoneskin/agents-skills/blob/main/skills/todo/SKILL.md) | 两层 TODO.md（全局 + 每仓）作"下一步做什么"的单一真源 | 自研 |
| [skill-discovery-first](https://github.com/stoneskin/agents-skills/blob/main/skills/skill-discovery-first/SKILL.md) | 新任务先查有没有现成 skill：先查已装的，再到生态里找能改的，实在没有才从零写 | 自研 |
| [doc-probe](https://github.com/stoneskin/agents-skills/blob/main/skills/doc-probe/SKILL.md) | 追问到底：学习验收与需求澄清两处自动激发，每题附推荐理解，问到原理/实现/trade-off 三层讲清为止 | 改编自 mattpocock/skills |
| [handoff](https://github.com/stoneskin/agents-skills/blob/main/skills/handoff/SKILL.md) | 把当前进度整理成新会话能直接接手的交接文档：状态带证据、已定决定、未决问题、下一步该用的 skill | 改编自 mattpocock/skills |
| [verification-before-completion](https://github.com/stoneskin/agents-skills/blob/main/skills/verification-before-completion/SKILL.md) | 说"做完了"之前先验货：定证明命令、真跑、读全文输出，断言旁边写证据 | 改编自 obra/superpowers |
| [deep-research](https://github.com/stoneskin/agents-skills/blob/main/skills/deep-research/SKILL.md) | 多源网络研究带来源台账：每条结论引真正打开读过的来源 | 改编 |
| [improve-codebase-architecture](https://github.com/stoneskin/agents-skills/blob/main/skills/improve-codebase-architecture/SKILL.md) | 给代码库做架构体检，找出值得加深的模块，出可视化报告；只调查，不改代码 | 改编自 mattpocock/skills |
| [ponytail](https://github.com/stoneskin/agents-skills/blob/main/skills/ponytail/SKILL.md) | 像最懒的资深工程师一样思考：能不加的抽象就不加，改动最小、一次读懂 | 改编 |
| [ponytail-review](https://github.com/stoneskin/agents-skills/blob/main/skills/ponytail-review/SKILL.md) | 按 ponytail 的标准审一段改动：先核实再报告，只说有证据的 | 改编 |
| [ponytail-debt](https://github.com/stoneskin/agents-skills/blob/main/skills/ponytail-debt/SKILL.md) | 把代码里所有 `shortcut:` 注释收成一张技术债清单，带上限和升级触发条件 | 改编 |
| [requesting-code-review](https://github.com/stoneskin/agents-skills/blob/main/skills/requesting-code-review/SKILL.md) | 派一个全新上下文的评审子 agent，在合 PR 之前先审一遍；结论是建议，不是裁决 | 改编自 obra/superpowers |
| [test-driven-development](https://github.com/stoneskin/agents-skills/blob/main/skills/test-driven-development/SKILL.md) | 测试驱动：先写失败测试再实现；旧代码先放一边，不删 | 改编自 obra/superpowers |

### easy-helix 是什么

我放弃了团队 SDLC harness 的 grill 环节——它让我一题题回答显然有正确答案的问题，破坏了 AI 编程的感受。easy-helix 反过来：**AI 做作业，人做批改**。agent 自己读 ticket、仓库和上下文，给出带来源的结论；人做决定：启动、批准 merge、最后验收或打回，中途只在两个 Gate 批改：Gate 1 确认结论、答真正推不出来的问题（options-first，给选项加推荐，不开放式追问），Gate 2 核对 plan（决定、假设、影响面、FR 覆盖，外加三条自攻的 Challenges 和没选的 Options）。plan 没批，不写代码。之后 implement、verify（自查报告，断言带证据）、PR 后看 CI、最后 retrospective 把教训写回 skill——改 skill 本身要先过冻结考题集，证明改完真的变好而不是变差。只管大型结构性改动，小活直接做。tracker 可换：jira 和 github-issues 是同一角色的两个 adapter。

它是持续演进的项目，边演进边发布，真实 ticket 试跑进行中；不装任何私有仓依赖，任何 PC 都能装。

## 二、本页快照（2026-11-29）一键安装

```bash
curl -fsSL https://raw.githubusercontent.com/stoneskin/stoneskin.github.io/master/writings/ai-toolbox/adapted-skills/install.sh | bash
```

装 13 个 skill + AGENTS.md 到自动识别的 skills 目录（依次找 Claude Code `~/.claude/skills`、Copilot `~/.copilot/skills`、Codex `~/.codex/skills`；三个都没有就默认 Claude Code 并打印说明）。已有的同名 skill 目录默认跳过不覆盖，想覆盖加 `--force`；只想看看会装什么，加 `--dry-run`。脚本绝不用 sudo。

换位置：

```bash
bash install.sh --dir <路径>
```

不想 `curl | bash`，手动装也行：clone 本站仓库（`https://github.com/stoneskin/stoneskin.github.io`），把 `writings/ai-toolbox/adapted-skills/` 下的 skill 目录拷到你的 skills 目录；或者逐个下载每个 skill 的 `SKILL.md` 与同目录的参考文件。

## 三、改编版 Skills（快照）

| Skill | 是干什么的 | 上游来源 | 改了什么 |
|---|---|---|---|
| [deep-research](./adapted-skills/deep-research/SKILL.md) | 六阶段研究流水线，每条结论必须引源，来源分四档 | [robertnowell/deep-research](https://github.com/robertnowell/deep-research/blob/main/skills/deep-research/SKILL.md) @feb53f2 | 重写：门禁改成“自查清单”（上游自带的 validate.py 是空的，假来源也能通过）；来源台账只引打开读过的；加“开始前”一节与费用上限；报告存 `~/deep-research` |
| [doc-probe](./adapted-skills/doc-probe/SKILL.md) | 追问到底：学习验收与需求澄清两处自动激发，问到原理/实现/trade-off 三层讲清为止 | [stoneskin/muse-agent-harness](https://github.com/stoneskin/muse-agent-harness/blob/main/skills/doc-probe/SKILL.md) @3ff2667（`skills/doc-probe`，原名 local-questioning） | 自研 skill：补 YAML 头、改名；正文原样 |
| [dune-init](./adapted-skills/dune-init/SKILL.md) | 初始化笼子：只在用户点名时跑一次，用官方语法器按区间删注释并挂上检查；空项目再接 1 个官方 Lint | [可乐AI实验室《删掉注释！提升Vibe Coding效率，降低token消耗》](https://www.youtube.com/watch?v=YFu_EjlTk_w)（2026-11-24；skill 文件经 Drive 分享包取得） | 按 skill 写作清单重排成步骤 + 完成标准；删注释的保留区间、六家 Agent 钩子矩阵、高危 API 与目录边界原文保留；只人手触发 |
| [grokbot-governance](./adapted-skills/grokbot-governance/SKILL.md) | 多 Bot 团队的总则：主 Bot 收口派单、代码归口编码通道、互审按风险分级、四段式交付、两次打回就熔断 | [可乐AI实验室《删掉注释！提升Vibe Coding效率，降低token消耗》](https://www.youtube.com/watch?v=YFu_EjlTk_w)（2026-11-24；Grok Bot 团队全域总则经 Drive 分享包取得） | 治理文档改写成 skill；角色泛化（Cursor→编码通道，Grok Bot→主 Bot 团队）；事权边界、互审分级、四段式交付、三要素立规矩与熔断阈值原文保留 |
| [handoff](./adapted-skills/handoff/SKILL.md) | 把当前进度与上下文整理成 Markdown 交接文档，末尾点名下一个会话该用的 skill | [mattpocock/skills](https://github.com/mattpocock/skills/blob/main/skills/productivity/handoff/SKILL.md) @bbadaa6（`skills/productivity/handoff`） | 吸收重写：存到工作区之外、不复述已有产物并脱敏、未决问题不许下个会话自作主张 |
| [improve-codebase-architecture](./adapted-skills/improve-codebase-architecture/SKILL.md) | 给代码库做架构体检，找出值得加深的模块，出可视化报告；只调查，不改代码 | [mattpocock/skills](https://github.com/mattpocock/skills/blob/main/skills/engineering/improve-codebase-architecture/SKILL.md) @bbadaa6（`skills/engineering/improve-codebase-architecture`） | 上游的 codebase-design 折进本目录当参考文件；报告放仓库外；重构走仓库自己的流程 |
| [ponytail](./adapted-skills/ponytail/SKILL.md) | 像最懒的资深工程师一样思考：能不加的抽象就不加，改动最小、一次读懂 | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/blob/main/skills/ponytail/SKILL.md) @ebd8654（`skills/ponytail`） | 规则正文原样；description 改单行、“整个会话”改“本次对话内”、加优先级一节；没装 hooks、状态栏和统计 |
| [ponytail-debt](./adapted-skills/ponytail-debt/SKILL.md) | 把代码里所有 `shortcut:` 注释收成一张技术债清单，免得缓办悄悄变成永久 | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/blob/main/skills/ponytail-debt/SKILL.md) @ebd8654（`skills/ponytail-debt`） | description 改单行；只显式调用；清单默认落盘到仓库外 |
| [ponytail-review](./adapted-skills/ponytail-review/SKILL.md) | 按 ponytail 的标准审一段改动：先核实再报告，只说有证据的 | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail/blob/main/skills/ponytail-review/SKILL.md) @ebd8654（`skills/ponytail-review`） | 检查项与输出格式原样；description 改单行、只显式调用、输出语言跟随用户、加“When to use which” |
| [requesting-code-review](./adapted-skills/requesting-code-review/SKILL.md) | 派一个全新上下文的评审子 agent，在合 PR 之前先审一遍 | [obra/superpowers](https://github.com/obra/superpowers/blob/main/skills/requesting-code-review/SKILL.md) @22f0b46（`skills/requesting-code-review`） | 只显式调用；需求来源改成 spec 文档或 issue；评审结果只作建议；加“Independence”一节 |
| [skill-discovery-first](./adapted-skills/skill-discovery-first/SKILL.md) | 新任务先查有没有现成 skill：先查已装的，再到网上找能改的，实在没有才从零写 | [stoneskin/muse-agent-harness](https://github.com/stoneskin/muse-agent-harness/blob/main/skills/skill-discovery-first/SKILL.md) @3ff2667（`skills/skill-discovery-first`，原名 local-skill-discovery-first） | 自研 skill，去掉名字里的 local-；按通用环境重写；加“只装工作需要的”一条 |
| [test-driven-development](./adapted-skills/test-driven-development/SKILL.md) | 测试驱动：先写失败测试再实现，没见过它失败的测试什么也证明不了 | [obra/superpowers](https://github.com/obra/superpowers/blob/main/skills/test-driven-development/SKILL.md) @22f0b46（`skills/test-driven-development`） | 铁律用缓和版（先写测试看它失败，不删代码重来）；测试命令用仓库自己的；加多任务实现一节 |
| [verification-before-completion](./adapted-skills/verification-before-completion/SKILL.md) | 说“做完了”之前先验货：退出码、输出全文、远端状态现查，断言旁边写证据 | [obra/superpowers](https://github.com/obra/superpowers/blob/main/skills/verification-before-completion/SKILL.md) @22f0b46（`skills/verification-before-completion`） | 核心规则原样；加“On your machine”一节（退出码与输出的读法） |

## 四、AGENTS.md：Agent 操作原则

[AGENTS.md](./adapted-skills/AGENTS.md) 是我给自己的 agent 写的操作手册（harness v0.4 原则集）：先想再写、简单优先、手术刀修改、做完等于在线验证通过、断言带证据，等等。原文照录，仅作托管；一键安装脚本会把它装到 skills 目录顶层当参考文件。

---

*说明：上游全部是 MIT 许可，改编版同样按 MIT 方式共享，归属与改动见每个文件顶部的注释。doc-probe 与 skill-discovery-first 的上游链接指向 muse-agent-harness 里的新名字（改名 PR 合并后生效）。*
