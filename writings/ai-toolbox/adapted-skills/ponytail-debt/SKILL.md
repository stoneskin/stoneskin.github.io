---
name: ponytail-debt
description: "List every `shortcut:` comment (and older `ponytail:` ones) as a debt ledger. One-shot report, changes nothing. Use for 'ponytail debt', 'what did ponytail defer', 'list the shortcuts', /ponytail-debt."
disable-model-invocation: true
---
<!-- 改编自 DietrichGebert/ponytail@ebd8654（skills/ponytail-debt，MIT）。扫描方式、输出格式和“无触发条件即腐烂风险”的标记保持原样。改动：(1) description 改成单行；(2) 加了 disable-model-invocation，只在显式调用时运行；(3) 清单要落盘时默认写到仓库之外（系统临时目录），只有用户说了才在仓库里新建 PONYTAIL-DEBT.md（团队共用的仓库不该被悄悄加文件）。 -->

Every deliberate ponytail shortcut is marked with a `shortcut:` comment naming
its ceiling and upgrade path (older code may say `ponytail:`). This collects them into one ledger so a deferral
can't quietly become permanent.

## Scan

Grep the repo for comment markers, skipping `.git` and everything the
`.gitignore` files ignore (dependencies, build output, caches, in any stack):

`git grep --no-index --exclude-standard -nE '(#|//|/[*]) ?(shortcut|ponytail):'`  (add other comment prefixes if your stack uses them)

If the user names their own marker word (`/ponytail-debt TODO`), grep for that word instead.

Each hit is one ledger row. The comment prefix keeps prose that merely mentions
the convention out of the ledger. Skip hits that are not a deferral, like a note
about a keyboard shortcut.

## Output

One row per marker, grouped by file:

`<file>:<line>, <what was simplified>. ceiling: <the limit named>. upgrade: <the trigger to revisit>.`

The convention is `shortcut: <ceiling>, <upgrade path>`, so pull the ceiling
and the trigger straight from the comment. Want an owner per row too? add
`git blame -L<line>,<line>`.

Flag the rot risk: any marker comment that names no upgrade path or
trigger gets a `no-trigger` tag, those are the ones that silently rot.

End with `<N> markers, <M> with no trigger.` Nothing found: `No shortcut debt. Clean ledger.`

## Boundaries

Reads and reports only, changes nothing. To keep it, ask the user first. By default write it outside the repository (the system temp folder); write `PONYTAIL-DEBT.md` into the repository only when the user says so, because a shared team repository should not get a new file unasked. One-shot.
