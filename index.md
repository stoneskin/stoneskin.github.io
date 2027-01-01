# Mr. Sun

**AI Solutions Architect · Tech Lead · AWS Cloud Specialist**

Seasoned software architect and tech leader with **20+ years** of experience in .NET web development, system architecture, and cloud solutions. Currently **Expert Software Engineer (Tech Lead)** at iPipeline (a Roper Technologies company), leading AI platform work and still owning Ping identity services after leading their migration from on-prem to AWS (delivered Nov 2026). Creator of [open-memex](./open-memex/), a local-first memory layer for AI coding agents.

📧 stoneskin@gmail.com · 💻 [GitHub](https://github.com/stoneskin){:target="_blank"} · 🔗 [LinkedIn](https://www.linkedin.com/in/stoneskin/){:target="_blank"} · 📄 [Resume](./wsun/resume_c.md){:target="_blank"} ([PDF](./wsun/resume_c.pdf){:target="_blank"})

---

## Current Focus

- **AI platform & identity (iPipeline):** Tech Lead for AI platform work; still owns Ping identity services after leading their AWS migration (delivered Nov 2026) — PingAccess, PingFederate, PingDirectory and PingDelegatedAdmin lifted into a dedicated AWS account with CloudFormation IaC, GitHub Actions CI/CD with OIDC (no long-lived keys), blue/green zero-downtime cut-over, 500-concurrent-user load-test harness. Current project: PingPilot, an AI agent that triages identity service-desk requests with a human correcting in the loop (design/POC stage).
- **open-memex:** open-source, local-first memory layer for AI coding agents — Markdown as source of truth, SQLite FTS5 search, MCP server + CLI + editor integrations. Published on npm. ([project page](./open-memex/) · [repo](https://github.com/stoneskin/open-memex){:target="_blank"})
- **easy-helix & agents-skills:** an agentic SDLC loop for coding agents — ticket to merged PR in one loop (gather, confirm, spec, plan, implement, verify, CI, retrospective); the agent does the homework, the human decides: start, two grading gates, approve the merge, final acceptance — options-first instead of interrogation; large structural changes only — plus a public shelf of 15 on-demand agent skills, published while they evolve. ([shelf](https://github.com/stoneskin/agents-skills){:target="_blank"} · [docs](https://stoneskin.github.io/agents-skills/){:target="_blank"} · [write-up](./writings/ai-toolbox/skills-adapted-en.md))
- **iPipeline's Ping/OAuth identity expert** — go-to resource for PingFederate, PingAccess, PingDirectory and enterprise SSO (SAML/OAuth) integrations.

## Tech Stack

- **Languages:** C#, JavaScript/TypeScript, Python, Java, SQL
- **Web:** ASP.NET Core, React.js/Redux, HTML5/CSS, REST APIs
- **Cloud:** AWS (Lambda, EC2, S3, DynamoDB, SAM, CloudFormation, Fargate)
- **Data:** MS SQL Server, MongoDB, Redis, PostgreSQL, Oracle, MySQL
- **DevOps:** GitHub Actions, Jenkins, Docker, Terraform, CI/CD
- **Auth:** SAML, OAuth, PingFederate, PingAccess, PingDirectory
- **AI/ML:** LLM, NLP, RAG, MCP, AI Agents, OpenAI, HuggingFace

## Selected Projects

| Project | Description |
|---------|-------------|
| [open-memex](./open-memex/) | Local-first memory layer for AI coding agents (MCP server + CLI, published on npm) |
| [muse-thinktank](https://github.com/stoneskin/muse-thinktank){:target="_blank"} | Multi-model deliberation orchestrator — one question to N models in parallel, dual judges cross-validate, synth merges into a verdict (zero dependencies, Apache-2.0) |
| [agents-skills](https://github.com/stoneskin/agents-skills){:target="_blank"} | Public shelf of 15 on-demand agent skills (adapted + homegrown), published while they evolve; install on any PC via install.py or npx |
| [easy-helix](https://github.com/stoneskin/agents-skills/blob/main/skills/easy-helix/SKILL.md){:target="_blank"} | Agentic SDLC loop for coding agents: ticket to merged PR in one loop; agent does the homework, human decides at start, two grading gates, merge approval and final acceptance; options-first; changing the skill itself must pass a frozen exam set |
| [python-minecraft](https://github.com/stoneskin/python-minecraft){:target="_blank"} | Learn Python through Minecraft — tutorials & code samples (★41) |
| [mcpi-e](https://github.com/stoneskin/mcpi-e){:target="_blank"} | Python API for Minecraft: Pi Edition / RaspberryJuicy plugin (★15) |
| [ChineseCharactersRecognitionApp](https://github.com/MlcccCodingClass/ChineseCharactersRecognitionApp){:target="_blank"} | Chinese character recognition web app, donated to Main Line Chinese Culture Center; mentored student contributors |
| [AirForce](https://github.com/stoneskin/AirForce){:target="_blank"} | Simple Python/PyGame game demonstrating OOP |
| [GetStartPhp](https://github.com/stoneskin/GetStartPhp){:target="_blank"} | Teaching site for MySQL & PHP |
| [minecraft_python_mcpi_plugin](https://github.com/stoneskin/minecraft_python_mcpi_plugin){:target="_blank"} | Spigot MCPI plugin — control Minecraft with Python |
| [StockPredictor](https://github.com/stoneskin/StockPredictor){:target="_blank"} | Stock price prediction experiments with machine learning |

## Agent Experiments

**[Three Rooms, Nine Locks](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/){:target="_blank"}** — an escape room game built end to end by my AI agent for a [make.fun](https://make.fun/bounty/best-escape-room-game-20261221-1600){:target="_blank"} bounty ("Make the best escape room game", Dec 21–22, 2026), iterated through four blind rounds: 7,494/8,571 → 5,782/10,785 → 789/11,426, final pending. It grew from one clockmaker room into three — Moon Gate Garden, Beekeeper's Hex, Clockmaker's Midnight — 9 locks, 36 hotspots, codes reshuffle every replay, Classic/Christmas skins. A multi-model panel debated each design; the agent built, playtested, screenshotted and submitted. I approved the account connection, set the budget ($5 cash cap; actual external spend about $0.3506, agent tokens accounted separately), and corrected course each round. The point was the mechanism, not the prize: escrowed rewards, sandbox grading, blind-round ranking, transcript proof — plus the lessons: topic collision, four-act screenshots, and a submission quota tightened by account reputation. ([play](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/){:target="_blank"} · [repo](https://github.com/stoneskin/clockmakers-midnight-escape-room){:target="_blank"} · [bounty](https://make.fun/bounty/best-escape-room-game-20261221-1600){:target="_blank"} · [write-up](./writings/clockmakers-midnight-makefun-en.md))

**[Three Rooms, Nine Locks（三间房，九把锁）](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/){:target="_blank"}** — 为 [make.fun](https://make.fun/bounty/best-escape-room-game-20261221-1600){:target="_blank"} 悬赏（"Make the best escape room game"，2026-12-21 至 22 日）由我的 AI agent 端到端做完、经四轮盲评迭代的密室逃脱：7,494/8,571 → 5,782/10,785 → 789/11,426，决赛待出。从一间钟表匠工坊长成三关——月门花园、养蜂人 Hex、钟表匠的午夜——9 把锁、36 个热点、密码每局重排、Classic/Christmas 双风格。每轮设计先上多模型智囊团，agent 构建、playtest、截图、提交；我批账号连接、定预算（现金上限 $5，实际外部花费约 $0.3506，agent token 分开记账），每轮纠偏。看重的是机制不是奖金：奖金托管、沙箱评分、盲轮排名、会话记录自证——外加三条教训：选题撞车、截图四幕剧、提交额度被 account reputation 收紧。（[在线玩](https://stoneskin.github.io/clockmakers-midnight-escape-room/game/){:target="_blank"} · [仓库](https://github.com/stoneskin/clockmakers-midnight-escape-room){:target="_blank"} · [悬赏页](https://make.fun/bounty/best-escape-room-game-20261221-1600){:target="_blank"} · [记录](./writings/clockmakers-midnight-makefun-zh.md)）

**[threejs-playground](https://stoneskin.github.io/threejs-playground/){:target="_blank"}** — small interactive three.js experiments, one repo with many demos. It started from a video comparing three.js and Blender for AI-generated 3D: AI writes code either way, three.js is the live-performance half (interactive, in the browser, 60+ fps), Blender the film-set half (ray-traced, minutes per frame). Demo 01 is the glass cup from that comparison — lathe-turned profile, physical transmission refraction, drag to rotate, sliders for roughness, liquid color and light angle; verified at 120 fps on a phone. The first real lesson: transmissive objects do not enter each other's refraction buffer, so the liquid had to be a plain colored transparent material or its body vanished behind the cup wall. ([play](https://stoneskin.github.io/threejs-playground/glass-cup.html){:target="_blank"} · [repo](https://github.com/stoneskin/threejs-playground){:target="_blank"})

**[threejs-playground（three.js 实验场）](https://stoneskin.github.io/threejs-playground/){:target="_blank"}** — three.js 小实验集，一个仓装多个能拖能调的 3D demo。起因是一期对比 three.js 与 Blender 的视频：AI 做 3D 全是写代码，three.js 是现场演出那一半（能互动、浏览器里跑、60 帧以上），Blender 是电影片场那一半（光线慢慢算、一帧几分钟）。第一个 demo 就是视频里对比的那只玻璃杯——旋出杯壁剖面、物理透射折射、拖动旋转、滑杆调粗糙度/液体颜色/灯光角度，手机实测 120 fps。第一个真教训：透射物体彼此不进对方的折射缓冲，液体若也用透射材质，杯身中间就只剩透明——得用带颜色的普通透明材质。（[在线玩](https://stoneskin.github.io/threejs-playground/glass-cup.html){:target="_blank"} · [仓库](https://github.com/stoneskin/threejs-playground){:target="_blank"}）

## Writings

| Article | Description |
|---------|-------------|
| [Two Kinds of Harness Complexity: Capability Patches Depreciate, Responsibility Locks Do Not](./writings/two-kinds-of-harness-complexity-en.md) / [Harness 复杂度分两种：补模型的会贬值，锁责任的不会](./writings/two-kinds-of-harness-complexity-zh.md) | Capability-compensating complexity depreciates as models improve, task/responsibility complexity does not; a three-question test tells them apart rule by rule, for retirement and Gate 2 downgrade criteria / 补模型能力的复杂度随模型变强贬值，解事务锁责任的不贬值；三问逐条分辨，给退休与 Gate 2 降级判据 (2027-01) |
| [The Mill Donkey Is Borrowing My ID](./writings/mill-donkey-borrowed-identity-en.md) / [磨坊里的驴，借的是我的身份证](./writings/mill-donkey-borrowed-identity-zh.md) | Three kinds of agents, three identity rules: server agents need their own identity and logs, borrowed permissions cap autonomy / 三种 Agent 三种身份规矩：server Agent 要独立身份与完整 log，借人权限封顶自主性 (2026-12) |
| [The Selector Needs Calibration Too](./writings/the-selector-needs-calibration-en.md) / [选择器也要校准](./writings/the-selector-needs-calibration-zh.md) | Recording every decision is not governance; the selector deciding what gets checked is a judge and needs TPR/TNR calibration / 记录不是治理；决定查哪条的选择器也是 judge，要算 TPR/TNR 校准 (2026-12) |
| [The Gate Governs Projects; the Exam Governs the Gate](./writings/gate-governs-projects-exam-governs-the-gate-en.md) / [Gate 管项目，exam 管 Gate](./writings/gate-governs-projects-exam-governs-the-gate-zh.md) | A frozen exam set with blind judging guards the SDLC loop skill itself against degradation and bloat / 冻结考卷加盲判，守 SDLC loop skill 本身不退化不臃肿 (2026-12) |
| [What My Agent System Looks Like](./writings/my-agent-system-map-en.md) / [我的 Agent 系统长什么样](./writings/my-agent-system-map-zh.md) | Three classes: concentrate the portable into repos, index the private, schedule the process / 三类分开：可移植的集中、私人的索引、流程的调度 (2026-12) |
| [Building a Screenshot-Only Game Agent](./writings/screenshot-agent-random-veto-en.md) / [如何做一个只看截图玩游戏的 Agent](./writings/screenshot-agent-random-veto-zh.md) | A screenshot-only agent across 2048 and chess, six phases measured one variable at a time: random won, a 30x bigger model did not help, a deterministic veto and a legal-move list did, and a current mid-tier model reads the board perfectly for $0.0019 — eval flipped from -712cp to +816cp / 只靠截图打 2048 和象棋的 agent，六个阶段单变量实测：随机先赢，放大 30 倍模型没用，deterministic 否决与合法走法列表有用，当前中档模型 $0.0019/次读盘满分，评估从 -712cp 翻到 +816cp (2026-12) |
| [I Let My AI Enter a Bounty and Build the Whole Game](./writings/clockmakers-midnight-makefun-en.md) / [我让 AI 自己去参赛，把整个游戏做完交了](./writings/clockmakers-midnight-makefun-zh.md) | A make.fun escape-room bounty built end to end by the agent, four blind rounds 7,494→5,782→789, growing to three rooms / make.fun 密室悬赏由 agent 端到端做完，四轮盲评 7,494→5,782→789，长成三关 (2026-12) |
| [Twenty-Four Hours, Four Loops, One Complete Game: What an Agent SDLC Actually Looks Like](./writings/agent-sdlc-loop-makefun-en.md) / [二十四小时、四轮 loop、一个完整的游戏：agent SDLC 跑通是什么样](./writings/agent-sdlc-loop-makefun-zh.md) | Not for the prize: a complete agent SDLC run in public, external scoring round by round, human taste as the differentiation / 不是冲奖金：完整 agent SDLC 公开跑通，外部评分逐轮验证，人的品味才是差异化 (2026-12) |
| [Don't Let Your AI Remember in the Wrong Place](./writings/dont-let-ai-remember-wrong-place-en.md) / [别让 AI 记错地方](./writings/dont-let-ai-remember-wrong-place-zh.md) | Where each kind of information belongs: rules, memory, docs, specs, TODOs, databases, RAG / 每种信息该住哪：规则、记忆、文档、spec、TODO、数据库、RAG (2026-12) |
| [The Five Layers of AI: One Diagram, My Take on AI Engineering](./writings/five-layer-ai-my-take-en.md) / [五层 AI：用一张图，说说我对 AI Engineering 的理解](./writings/five-layer-ai-my-take-zh.md) | Five layers of shipping AI — prompt, context, harness, loop, graph — and the human on the loop / 落地 AI 的五层：提示词、上下文、Harness、Loop、Graph，以及 loop 外守望的人 (2026-11) |
| [I Built Muse a Think Tank](./writings/i-built-muse-a-think-tank-en.md) / [我给 Muse 写了个智囊团](./writings/i-built-muse-a-think-tank-zh.md) | Multi-model jury for Muse: disagreement as signal, human intuition can't be outsourced / 给 Muse 接入多模型智囊团：分歧即信号，人的直觉无法外包 (2026-10) |
| [I Gave My AI a Memory](./writings/i-gave-my-ai-a-memory-en.md) / [我给 AI 配了个记忆](./writings/i-gave-my-ai-a-memory-zh.md) | Long-term memory for AI coding assistants: local Markdown + full-text index / 给 AI 编程助手加长期记忆：本地 Markdown + 全文索引 (2026-10) |
| [The Human-AI Relationship](./writings/human-ai-relationship/index-en.md) / [人与 AI 的关系](./writings/human-ai-relationship/) | Ongoing notes: AI replaces toil not humans, agency × taste, and more — 37 entries, each its own page / 长期记录：AI 取代苦力不取代人类、agency × taste 等，37 条单篇目录 (2026-10 起) |
| [Stone's Musings](./writings/stone-musings-en.md) / [Stone 随想](./writings/stone-musings.md) | Personal musings: second brain, building to learn, ambition, and more / 个人随想：第二大脑、亲手造、野心等 (2026-10 起) |
| [AI Learning Resources](./writings/ai-learning/) / [AI 学习资料](./writings/ai-learning/) | Paper deep-dives and methodology docs: FDE-Gym, Alibaba Agent Handbook, 115 in total in the learning catalog / 论文详解、方法论文档、工程原则：FDE-Gym、阿里云 Agent 手册等，学习清单共 115 份 (2026-12) |
| [Agent Mechanisms Glossary](./writings/ai-learning/agent-mechanisms-glossary-en.md) / [Agent 机制词表](./writings/ai-learning/agent-mechanisms-glossary-zh.md) | 24 named agent mechanisms plus the three meanings of harness, each mapped to my own rules or systems / 24 个命名机制加 harness 三义，每条对上我自己的规矩或系统 (2026-12) |
| [Learning Notes](./writings/learning-notes/) / [学习笔记](./writings/learning-notes/) | Daily learning notes: the three-layer test (principle/implementation/trade-offs) / 每日学习笔记：三层验收（原理/实现/trade-off）(2026-10 起) |

## AI Toolbox

[AI Toolbox](./writings/ai-toolbox/index-en.md) / [AI 工具箱](./writings/ai-toolbox/index.md) — tools I actually use or have seriously evaluated, usage and rating scored separately. 21 entries plus 6 more listed under "Others". Skills live on their own page: [AI Skills](./writings/ai-toolbox/skills-en.md) / [AI 技能](./writings/ai-toolbox/skills.md) — skills I use plus the 10 most popular AI Skills. / 我用过或认真评估过的 AI 工具，使用强度与评价分开打分；21 项，另有 6 项列在“其他”。Skills 单独一页：[AI Skills](./writings/ai-toolbox/skills-en.md) / [AI 技能](./writings/ai-toolbox/skills.md)，含自用 skills 与全球最热门 10 个 AI Skills。(2026-12) Adapted and homegrown skills live on the public shelf [stoneskin/agents-skills](https://github.com/stoneskin/agents-skills) ([rendered docs](https://stoneskin.github.io/agents-skills/)) — 15 skills including easy-helix, an agentic SDLC loop, installable on any PC; the site keeps the 2026-11-29 snapshot of 13 adapted skills plus AGENTS.md. See [Adapted AI Skills](./writings/ai-toolbox/skills-adapted-en.md) / [改编版 AI Skills](./writings/ai-toolbox/skills-adapted.md). / 改编版与自研 skill 的维护版在公开货架 [stoneskin/agents-skills](https://github.com/stoneskin/agents-skills)（[在线文档](https://stoneskin.github.io/agents-skills/)）：15 个 skill，含 easy-helix（agentic SDLC loop），任意 PC 可装；站内保留 2026-11-29 的 13 个改编版快照 + AGENTS.md，说明见[改编版 AI Skills](./writings/ai-toolbox/skills-adapted.md)。

## Experience

- **iPipeline, Inc. (Roper Technologies), PA** — Expert Software Engineer, Tech Lead R&D, *2013–present* (Lead Developer → Solution Architect → Expert Software Engineer). Lead a team of 6 developers + 2 QA across 40+ applications. AWS serverless architectures, blue-green deployments. Key projects: Quote AI Agent (LLM prototype), Calc-Engine AWS migration (+70% quote speed), iSolve (iPipeline's first cloud-native app), Quote Client & Web API (React/.NET Core).
- **Comcast (via Turnberry), PA** — Senior .NET Lead Developer, *2012–2013*
- **Kemper Corporation, PA** — Senior Web Application Developer, *2010–2012*
- **Broadview Networks, PA** — Web Application Developer, *2003–2010*

## Teaching & Community

Taught programming (Scratch, Python, Java / AP CSA) to K-12 students at the Main Line Chinese Culture Center (2019–2026), ran summer coding camps, and mentored high school/college student contributors. Class materials remain available as an archive: [Scratch](./Scratch/index.md){:target="_blank"} · [Python](./python/index.md){:target="_blank"} · [Java](./Java/index.md){:target="_blank"}

## Education & Certifications

🎓 MS Computer Science, Villanova University (GPA 3.85) · Software Engineering Certificate, Villanova · Sun Certified Java Programmer · OCA Oracle 9i DBA
