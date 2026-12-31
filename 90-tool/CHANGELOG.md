# 90-tool CHANGELOG（精简版）

> 自 2026-12-29（VERSION 3.31）起，本文件只保留关键近期变更。旧版全文（至 v3.30，约 49 KB）在 git 历史中：用 `git log -- 90-tool/CHANGELOG.md` 找到精简前最后一次提交，再 `git show <旧提交>:90-tool/CHANGELOG.md` 查全文。现行规则以 `rules.md`、`AGENTS.wiki.md`、`schema.md`、`taxonomy.md`、`rules-page.md` 为准；历史条目不再回溯维护。

## 2026-12-31 同步闭合公式体系枚举与迁移出处更新（rules-page v0.8）

- §3.1 断言本体枚举补「闭合公式体系」；「不要求公式」段写明「没有公式或方程组」不是不建页的理由；§6 P-01 判别句枚举同步。§2.7 迁移补「迁移后同步更新 `sources` 行范围与台账去向」。
- rules-page.md **v0.8**；AGENTS.wiki.md、schema.md、rules.md、VERSION 不改。

## 2026-12-31 页型规则消歧、压缩与迁移条款（rules-page v0.7）

- 修正冲突：任务按骨架判定（「知道／判对错／算一个值」同属「取单点结论」）；一个闭合公式体系算一个单点判据；顺序/分支/权衡/查询键在 §2.4、§3.1、§5、§6 均为开放枚举（加「等不可替代结构」）；§2.4 无损检验明确属匹配步骤，不属建后自检；「重复才新增」改为首次未判明、重复后判明同样必须新增；§6 增「不可替代点」列并同步 P-01 行。
- 新增页型合并/废止的存量页迁移：能无损保留（只改型/结构），需拆并才不丢结构的按新骨架重建，不能无损的不得合并/废止；迁移前旧页保留，不删内容与出处。
- 压缩 §1、§2、§3.1、§5、§6 的条文，保留原意；rules-page.md **v0.7**。AGENTS.wiki.md、schema.md、rules.md、VERSION 不改。

## 2026-12-31 页型判别改按读者任务与专属骨架（rules-page v0.6）

### 规则
- 用户批准修改建页规则后落地：rules-page.md **v0.6**。
- §1 新增通用合格要素（条件、边界、配图（条件必填）、出处），将「有用」明确为补充判定，不得与三问及通用要素叠加成门槛。§3.1 断言页收窄为**一个可独立引用的单点结论**（定义/公式/判据/参数取值/定性判断）；单条定性原则仍归断言页，成流程的操作步骤、成树的排查分支、成矩阵的候选权衡、按键查值不归断言页；专属骨架改为「单点断言 + 依据」，配图要素指引保留并指向 §1。
- §2 增补为 7 步：先定读者任务，再按「成立条件 + 专属骨架」找页型，并做无损检验（顺序/分支/权衡/查询键会丢 → 无匹配；只有能无损写成单点断言+依据才归断言页）；补正向触发「同一任务形态重复出现且现有页型必须丢掉关键结构才能容纳 → 必须新增，不得硬塞」，同时保留「不为凑类型造页型、不得为复用旧页型把知识改扁」。
- 「同类」改为可核查的骨架判据：读者任务相同，且专属骨架可互相无损承载或互为特例；判定逐槽对照，不凭名称/印象；同类出现即合并。删除「同类超过 8 个必须合并」「判据总数上限 12 条」；改为达到 12 条时做全量骨架复核、此后每新增一条同样复核，不设硬上限；每条页型须写废止条件。
- §5 同步按 §2 匹配页型与并入规则；§6 表头改为「专属骨架」，P-01 判别句、专属骨架、废止条件同步。AGENTS.wiki.md、schema.md、rules.md、VERSION 均不改。

## 2026-12-31 配图要素与答题报图（rules-page v0.5 / AGENTS.wiki v2.1）

### 规则
- 用户批准《规则修订草案：配图要素＋答题报图》后落地：rules-page.md **v0.5** §3.1 断言页新增「配图（条件必填）」必填要素（sources 行范围内有服务结论的原书图必须引；图名按 `30-wiki\figures\` 索引行号反查；纯文字结论可不引，界面截图/整页扫描图/装饰图不引），§6 登记表 P-01 同步；AGENTS.wiki.md **v2.1** §3 概念页骨架「判据 / 计算」节加图槽位，§5 第 3/4 步对齐配图要素并补「既有页缺图同步补链」，§6 Query 第 3 步加「报图」条款（候选页已嵌图链随答案给图；未嵌的用 sources.lines 反查 figures 索引，命中且服务结论才报，不拿无关图凑数）。
- schema.md、wiki-lint.ps1、rules.md、VERSION 均不改：图链走正文，现有 lint 第 1 项（死链）与第 8 项（图无转述）天然覆盖。
- 试点：[[Rushton功率曲线]] 补图2-5（搅拌手册 §2.2 #L1484）图链＋转述，wiki-lint 第 1/8 项验证。存量页不强制回填，下次触及即补。

## 2026-12-31 取消入库费用锁与书目数量上限（VERSION 3.32）

### 规则与提示词
- **VERSION 3.32**；rules.md **v3.32**；AGENTS.wiki.md **v2.0**；prompt-dsh.md **v3.8**；prompt.md **v2.1**；schema.md v1.4、rules-page.md v0.4、taxonomy.md v3.0 不变。
- 取消费用锁：`prompt-dsh.md` 删除 20 元会话上限、`budget-watch.ps1` 看门狗启动与首屏确认、费用轮询、花费登记；`AGENTS.wiki.md` 的 `log.md` 不再要求记 token/成本/费用；同步修正 `README.md`、`kb-blueprint.md`、`AGENT-SETUP.md`；删除 `90-tool\scripts\budget-watch.ps1`（脚本数 18→17）。`.ingest.lock` 仅作防并发锁。入库不设费用锁，不设预算、token 或耗时上限，不得因成本、页数或书目数量缩减流程。
- 书目数量不设上限：`00-inbox` 顶层所有非 `_` 开头文件夹全部纳入本次入库，逐本确定主题、按主题分组执行；跨主题批次用 `-Book "<入库夹名>"` 指定该组，同主题可一次多本。修正 `rules.md` §1/§2/§12/§15、`AGENTS.wiki.md` §5/§7、`prompt-dsh.md`、`prompt.md`、`kb-blueprint.md`、`README.md`、`AGENT-SETUP.md`；一次入库提交可含单本或一批多本（`wiki(ingest): <书名1> 等 N 本 touch=M`），仍禁止混入无关改动。
- `ingest.ps1`：新增 `[string[]]$Book` 参数（支持逗号分隔或多次传参），按入库夹名过滤后顺序处理；不传则处理全部待入库夹；指定名不存在时清锁并 exit 2；脚本头补充多书批量用法。

## 2026-12-29 结构整理与工具链适配（VERSION 3.31）

### 书库与 wiki
- `10-source\`、`20-md\` 按四主题分组：化工工艺与设备（6 本）、压力容器（3 本）、永磁材料（4 本）、流体仿真（10 本）；每本书原件目录、正文 md、`---图片` 图夹同主题。`manifest.csv` 的 topic/md/src 同步。`60-illustration` 已删除。
- 30-wiki 22 个手写文件修正 29 处旧主题路径，修复 2 处自链接；不改知识断言。人写区目录为 `pages\`、`notes\`、`sources\`、`openq\` + `glossary.md`/`log.md`；未形成 `comparisons\` 目录，`comparison` 类型随之撤销。根目录 `未完成建页书目台账.md` 为治理台账，不是知识页。
- 8 个脚本适配主题分组（`catalog.ps1`、`coverage.py`、`fig-names.py`、`figure-index.py`、`ingest-build.ps1`、`ingest.ps1`、`md-build.py`、`refs-remap.py`），详见 git 历史。
- `check-links.ps1` 修复：先 URL 解码再校验，含 `%20` 的已有编码链接不再误判 bad；23/23 本书通过。

### 规则与提示词
- **VERSION 3.31**；rules.md **v3.31**；AGENTS.wiki.md **v1.9**；schema.md **v1.4**；rules-page.md **v0.4**；taxonomy.md **v3.0**；prompt-dsh.md **v3.7**；prompt.md **v2.0**。
- **rules.md**：路径改为 `10-source\<主题>\<入库夹>\`、`20-md\<主题>\<入库夹>.md`、`20-md\<主题>\<入库夹>---图片\`；删除「20-md 根平铺」「旧 `图片\`」「N 阈值分层」规则；§4 改为四主题归口、`topic`=主题名与扩展主题流程；`ingest.ps1` 已有主题时必须 `-Topic`（缺失/无效 exit 2，不自动建组、不平铺）；`todo.md` 第 4 节旧体检文字只读不执行；质检与失败记录对齐 `issues.log`，删除 `pending/todo` 旧说法；手工回退改用 `_待处理-`/`_done-` 前缀目录（`_done` 标记文件不再作为跳过判据）；frontmatter `kind`、命名、汇报格式更新；§13 只保留硬性提醒，细则统一指向 schema/AGENTS.wiki；§16 标题体检/八条产出/八条完成判据更新；§17 规模触发器保留阈值、去除过期现状数字。
- **AGENTS.wiki.md**：写者边界与实际数据流对齐；人写区只列四个目录与 glossary/log；删除 `comparisons\` 声明，口径差异写多源 pages 页或 openq；更新 index 分册命名、根台账说明；查重/来源/模板/正文结构/冲突换代/ingest/查询/巡检精简；lint 明细指向 schema。
- **schema.md**：`type` 枚举改为 `concept/entity/source/howto/note/openq`（删 `comparison`）；补根台账例外与 `sources` 块状要求；lint 第 5 项按 `wiki-lint.ps1` 实际行为改为「两页 title 相同」，别名跨页相同不判错；第 9 项仍是「别名遮蔽页名」；第 11 项仅告警。
- **taxonomy.md**：由建夹建议清单改为四主题登记表（覆盖内容、书目示例、归口顺序、用户确认的扩展流程、禁止项）。
- **rules-page.md**：版本定为 v0.4；溯源行号改为主题目录下对应 md 的绝对行号；`question` 引用改指 schema；`--judged` 机检说明对齐实现；其余建页判据与 `coverage.py` 命令保留。
- **prompt-dsh.md**：保留 DSH 守卫（20 元费用锁、`budget-watch.ps1` 必须后台作业启动且不用 `Start-Process`、不猜费用、单本顺序、LIMIT BREACHED 即停）；步骤改 `ingest.ps1 -Topic "<主题>"`，验收改为 `验收通过` + `TITLE-CHECK OK` + `SELFCHECK ... unresolved=0`；补 `-ZipDir` 重解析、`precommit-guard.ps1` 与选择性暂存；删除永久保留解析产物、`图片\`、七行验收表等旧说法。
- **prompt.md**：限外部免费 agent 只做 raw 层入库；保留第 0 步本机自检、只读规则不改规则、脚本路径与手工回退、汇报与完成判据；主题、路径、图片夹、验收输出、缺失元数据与「不手改 manifest/todo」更新；不再要求外部 agent 更新 `todo.md` 或跑 wiki 步骤。

## 更早版本（摘要，全文见 git 历史）

| 版本 | 要点 |
|---|---|
| v3.30 | 新增 `70-workdocs\` 项目中间文档区（非建库草稿区，本工具链不读写） |
| v3.26 | 新增 `coverage.py --judged --strict` 台账覆盖率门（新书强制、存量豁免） |
| v3.25 | 建页判据拆入 `rules-page.md`；完成判据扩为八条 |
| v3.24 | `md-build.py prune` 的未引用图归档在验收全过后由 `ingest-build.ps1` 自动清理 |
| v3.23 | MinerU 解析产物改为临时使用，不再复制进仓库长期保留 |
