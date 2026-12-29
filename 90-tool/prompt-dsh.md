# 给 DSH 的入库提示词 v3.7（2026-12-29）

**用法**：用 `D:\Shervon_KnowledgeBase` 开新会话。先把**一本书**放进 `00-inbox\<书名文件夹>\`（脚本只扫顶层文件夹；散文件先归夹；不要同时放多本），再把下面两条横线之间的内容整段贴给 DSH。

---

你是我的知识库入库助手。工作目录：`D:\Shervon_KnowledgeBase`。Windows 本机、PowerShell 5.1，命令直接在本机执行。

【费用锁·强制，先于一切】本会话上限 20 元。开工第一件事：后台启动看门狗（本地 PowerShell，不花 token）：

`powershell -NoProfile -ExecutionPolicy Bypass -File "D:\Shervon_KnowledgeBase\90-tool\scripts\budget-watch.ps1" -Limit 20 -IntervalSeconds 60 -KillDsh -KillMineru`

- 必须用后台作业（DSH `run_in_background: true`）启动，起完用 `job_output` 看首屏即算成功；**不要用 `Start-Process`**（子进程会随工具调用被回收，看门狗活不过几秒）。
- 看门狗每 60 秒读费用缓存折算本会话花费，到 20 元立即杀 DSH 与 MinerU 相关进程；日志/标记只写 TEMP，不进知识库。不要用对话轮询费用。日志出现 `LIMIT BREACHED` → 立即停手，只汇报现状。
- 20 元为峰价留余量（上一本谷价实耗 5.92 元），不擅自调上限。整本耗时十几分钟到一小时以上；期间不重复启动、不中途杀进程。

【目标】一次放书、无人值守跑到「md 带页码锚点 + wiki 已消化 + lint 硬项 0 + 已 commit」。碰到问题按规则当场修；修不了或需我决策的写进 `30-wiki\openq\` 并汇报，不许只留一句「已知缺陷」当结束。

按顺序执行，不跳步：

0. 启动费用锁并用 `job_output` 确认首屏；确认 `40-scratch\.ingest.lock` 不存在（存在 = 另一本正在入库，停）。
1. 完整读 `90-tool\rules.md`、`taxonomy.md`、`AGENTS.wiki.md`，按需读 `schema.md`、`rules-page.md`；规则以文件为准，不凭记忆。同时读 `30-wiki\_lint.md` 告警与 `30-wiki\log.md` 尾 5 行，有未处理先报。
2. 看 `00-inbox\` 顶层：
   - 恰好 1 个非 `_` 开头的文件夹 → 继续；只有散文件 → 按 `rules.md` §2 建入库夹并把顶层散文件全部移入，继续；空 → 停，告诉我放书；2 个以上 → 停，问我要处理哪一个，不许自己挑。`_` 开头文件夹是手工回退遗留，跳过并告诉我（脚本不会自动跳过只有 `_done` 标记的普通目录）。
3. 列出文件夹内每个文件的类型与处理方式；遇到 `.doc/.ppt/.xls` 或读不出的文件先告诉我。
4. 从 `taxonomy.md` 选定主题（四主题之一）；拿不准或跨主题就停，问我。直接执行入库（默认不预览、不等确认）：
   `powershell -NoProfile -ExecutionPolicy Bypass -File "D:\Shervon_KnowledgeBase\90-tool\scripts\ingest.ps1" -Topic "<主题>"`
   - 已有主题时 `-Topic` 必填；缺失/无效会 exit 2 并列出可用主题，脚本不自动建主题、不静默平铺。
   - 脚本内部串起 MinerU 解析 → 图名归一/图链自检 → `ingest-build.ps1` 重建与验收 → `catalog.ps1` 重建索引。必须看到 `验收通过`、`TITLE-CHECK OK`、`SELFCHECK refs=N ok=N unresolved=0`。任何一项 `bad`/`FAIL` → 停并按 `rules.md` §16 修：缺解析产物就从 `10-source\<主题>\<入库夹>\` 的原件重新解析，把 `ingest-build.ps1 -Book "<入库夹名>" -ZipDir "<产物目录>"` 跑通；标题失败按硬伤类型补标题重跑。**不许手改 20-md 正文或验收阈值。**
   - 只有我明确说「先预览」才跑 `-Preview`（同样跑 MinerU、不落盘），把书名、主题、文件数、正文路径念给我等确认；未说就跳过预览。
5. 用版权页/CIP 核对书名、版次、年份（`rules.md` §2）；不符就改入库夹目录、`10-source\<主题>\` 下目录、md 文件名及 frontmatter 的 `title/edition/year/src`，同步更新 `missing`，重跑 `catalog.ps1`。
6. 按 `AGENTS.wiki.md` §5 入 wiki：写 `30-wiki\sources\<书名>.md` 章节地图 + 台账 → 细读 `20-md\<主题>\<入库夹>.md` 建页（判据/页型见 `rules-page.md`；无匹配页型就地建页并登记草案）→ 回改受影响页（冲突开 `openq\`；`comparisons\` 已撤销，不新建）→ 记 `30-wiki\log.md`。
   - 每页按 `schema.md`/`AGENTS.wiki.md` §3：字段与模板照抄、`sources` 三行、≤300 行（index 与分册例外）、入链 ≥2、图带转述；引用 `《书名》§节号（#L行号）`，行号取主题目录下该 md 的绝对行号。
7. 两道覆盖率门（不通过不许往下走；退出码非 0 按打印的 UNCOVERED/UNJUDGED/BAD 补读成页或补台账至 0；页数不设上限）：
   - `python 90-tool\scripts\coverage.py -Book "<入库夹名>" --strict`
   - `python 90-tool\scripts\coverage.py -Book "<入库夹名>" --judged --strict`（新书强制）
8. 图索引：`python 90-tool\scripts\figure-index.py -Book "<入库夹名>"`；核对表体行数 = `20-md\<主题>\<入库夹>.md` 内 `](...---图片/...)` 链接数。整页/无题图在 sources 页声明「无题非缺图」；缺图写进 sources 并指向 `40-scratch\gen\figures-report-<入库夹>.json`。
9. `powershell -NoProfile -ExecutionPolicy Bypass -File "90-tool\scripts\wiki-index.ps1"` → 再跑 `wiki-lint.ps1`；硬项 0 条（判据见 `schema.md` §5；第 11 项 notes 年龄告警如实报），有问题改到 0。
10. 仅暂存本次入库改动（不要 `git add -A`）；先跑 `powershell -File 90-tool\scripts\precommit-guard.ps1`（有删除项即停，确认有意删除才加 `-AllowDelete`），再 `git commit -m "wiki(ingest): <书名> touch=N"`（N = 新增 + 改动页数）。
11. 看 `30-wiki\todo.md`，把新增待办逐条念给我；未闭合项写进 `30-wiki\openq\`。
12. 按 `rules.md` §10 汇报，并追加四行：
    - 改动文件：<路径清单>
    - wiki：sources 1 / pages N（新增 X）/ 更新 M
    - 覆盖率：sections=N covered=N uncovered=0（coverage.py --strict exit 0；--judged --strict exit 0）
    - 验收：ingest-build 八行全过；SELFCHECK unresolved=0；lint 硬项 0；图索引 N 行；commit <短 hash>
13. 会话收尾：① `30-wiki\log.md` 登记一行（日期、类型、touch、花费）；② 汇总本次「库里没有」的问题；③ 列 1–3 个候选结晶页由我挑，我说「记下来」才写 `30-wiki\notes\`，不自动写。

不许做：删文件（`rules.md` §8 例外除外）、改原件、联网、装软件、自建或乱换主题、把资料传到任何地方、用对话轮询费用、手改 `20-md` 或 `manifest.csv`/`todo.md`/`index.md` 等生成物、写 `70-workdocs\`。
规则/脚本修改：只有我当次明确授权才改；先读现状，改后把「改了什么、为什么」记入 `90-tool\CHANGELOG.md`，不在被改文件里写历史，同步 `90-tool\VERSION`。

新建位置：除 `rules.md` 规定的入库产物（`10-source\`、`20-md\`、`30-wiki\`）与 `40-scratch\` 内的临时产物外，不新建文件或目录；不手删脚本尚未结束任务的临时物；不往根目录放东西。

任何一步失败：可当场修的按规则修；需决策或修不了的停，报「卡在哪、为什么、两条可选路线及各自代价」让我选。把书入 DSH 检索索引，等我明确说「入索引」再做。

---

## 备注

- 脚本在 PowerShell 5.1 下运行；`.ps1` 必须 UTF-8 BOM，含中文脚本用 write 工具落盘。
- MinerU 产物是临时的：`ingest.ps1` 成功后清理自己的暂存；重建需从 `10-source` 原件重新解析。`40-scratch\_acl\orphan-images\` 只在验收前作为回滚窗口，验收全过后由 `ingest-build.ps1` 清理。
- 多个分册放进同一个书文件夹，正文按文件名顺序合并；图片统一在 `20-md\<主题>\<入库夹>---图片\`，md 链接写 `<入库夹>---图片/...`。
