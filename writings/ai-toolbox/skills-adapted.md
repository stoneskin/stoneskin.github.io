# 改编版 AI Skills

[← 返回首页](../../index.md)

*2026-11-29 · [English Version](./skills-adapted-en.md)*

这是 [AI Skills](./skills.md) 里“想吸收”的那批热门 skill 的改编版：按我的规矩——**参考不直装，吸收重写自维护**——对照上游重写过，只留合身的部分，改了什么写在每个文件顶部的注释里。13 个 skill + 一份 AGENTS.md，全都托管在本页下面，装上就能用。

## 一键安装

```bash
curl -fsSL https://raw.githubusercontent.com/stoneskin/stoneskin.github.io/master/writings/ai-toolbox/adapted-skills/install.sh | bash
```

装 13 个 skill + AGENTS.md 到自动识别的 skills 目录（依次找 Claude Code `~/.claude/skills`、Copilot `~/.copilot/skills`、Codex `~/.codex/skills`；三个都没有就默认 Claude Code 并打印说明）。已有的同名 skill 目录默认跳过不覆盖，想覆盖加 `--force`；只想看看会装什么，加 `--dry-run`。脚本绝不用 sudo。

换位置：

```bash
bash install.sh --dir <路径>
```

不想 `curl | bash`，手动装也行：clone 本站仓库（`https://github.com/stoneskin/stoneskin.github.io`），把 `writings/ai-toolbox/adapted-skills/` 下的 skill 目录拷到你的 skills 目录；或者逐个下载每个 skill 的 `SKILL.md` 与同目录的参考文件。

## 一、改编版 Skills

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

## 二、AGENTS.md：Agent 操作原则

[AGENTS.md](./adapted-skills/AGENTS.md) 是我给自己的 agent 写的操作手册（harness v0.3 原则集）：先想再写、简单优先、手术刀修改、做完等于在线验证通过、断言带证据，等等。原文照录，仅作托管；一键安装脚本会把它装到 skills 目录顶层当参考文件。

---

*说明：上游全部是 MIT 许可，改编版同样按 MIT 方式共享，归属与改动见每个文件顶部的注释。doc-probe 与 skill-discovery-first 的上游链接指向 muse-agent-harness 里的新名字（改名 PR 合并后生效）。*
