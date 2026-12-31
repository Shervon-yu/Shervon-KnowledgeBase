# 入库规则 v3.32（2026-12-31）

解析层（`10-source` / `20-md` → `30-wiki`）规则的唯一来源。建页判据见 `rules-page.md`；wiki 页面写作契约见 `AGENTS.wiki.md`；frontmatter 机器口径见 `schema.md`。冲突时执行更严的一条。
改规则：同步本文件版本、`VERSION`、`CHANGELOG.md`；变更历史只记 CHANGELOG。

## 1. 总则

**一次入库的书目数量不设上限。** 每本书/每份资料 = `00-inbox` 下一个非 `_` 文件夹 = 一个入库夹；可一次放任意多本、逐本顺序处理（不并行跑多个入库进程、不跳步）。`ingest.ps1` 会顺序处理它看到的全部非 `_` 文件夹；同主题可一起跑，跨主题按主题分组并用 `-Book "<入库夹名>"` 指定该组/该书。
**入库不设费用锁、预算、token 或耗时上限**，不因成本、页数或书目数量缩减流程或跳过内容；必须完整做完。
下文「入库夹」= `书名_作者_版次_年份`。

## 2. 输入

- `00-inbox` 顶层：所有非 `_` 开头文件夹都纳入入库，数量不设上限；`_` 开头文件夹是手工回退遗留，跳过并报告。只有散文件 → 执行者先按书/资料建入库夹并把顶层散文件全部移入（脚本不自动建夹、不搬散文件）；空 → 停。
- 入库夹初值 `书名_作者_NA_NA`：去掉文件名里的 `(作者编著)`、`（作者主编）` 等括号及「编著/主编/著/编」，全角 `－` 归一为 `-`。解析后用版权页/CIP 校准书名、版次、年份；不符则改入库夹目录、md 文件名、`10-source\<主题>\` 下目录名及 frontmatter 的 `title/edition/year/src`，`missing` 改为剩余缺项，重跑 `catalog.ps1`。
- 文件夹名 `书名_作者_版次_年份`，缺项写 `NA`。一夹多文件（分册、扫描页、补充图）按文件名排序解析，合并成一份正文。
- 支持：`.pdf .png .jpg .jpeg .webp .bmp .tif .tiff`（MinerU）、`.md .txt`、`.docx .pptx .xlsx`（直接读 OOXML，不需 Office）、`.html`（粗提取）；不支持 `.doc .ppt .xls`，要求另存为新格式。
- 成功后 `00-inbox` 中已空的本书文件夹删除（原件已移入 `10-source`）。解析失败记 `30-wiki\issues.log` 并跳过该文件；整本无可读文本则整本不入库、原件留在 inbox，汇报「未完成」。不得声称脚本会写 `pending` 或 `todo.md`。
- `70-workdocs\` 存真实工程项目中间文档，不是建库草稿区，不写入、不回写本链三层。

## 3. 输出与主题

- 原件 → `10-source\<主题>\<入库夹>\`（移动，保持原文件名）
- 正文 → `20-md\<主题>\<入库夹>.md`
- 图示 → `20-md\<主题>\<入库夹>---图片\`（图夹与正文 md 同主题目录、同级，夹名带 `---图片`）
- 隔离 → `20-md\_quarantine\Q-<入库夹>.md`
- 索引 → `30-wiki\manifest.csv`、`catalog.md`、`todo.md`，由 `catalog.ps1` 重建，不手改
- 脚本/日志/临时目录 → `40-scratch\`

**主题契约**：现有主题 `化工工艺与设备`、`压力容器`、`永磁材料`、`流体仿真`（归口见 `taxonomy.md`）。一本书的三处产物必须同主题；禁止在 `10-source` 或 `20-md` 根平铺，禁止自造未登记主题。
`ingest.ps1` 已有主题时必须传 `-Topic "<主题>"`；缺失或无效时脚本报错、列出可用主题并 `exit 2`，不会自动建组、不会静默平铺（旧别名 `-Layer` 仍可用，不作为步骤写法）。主题由用户确认后建目录，流程见 §4。

frontmatter 十五字段（顺序固定）：

```
id / title / authors / edition / year / kind / topic / pages / ocr /
quality / sha256 / src / files / added / missing
```

`kind` 取 `book / standard / paper / project / web / note`（standard = 标准/规范；`note` 书目不入 catalog）。`topic` 填主题名，与所在目录一致。

## 4. 主题归口与 N 计数

- **N** = `20-md` 下全部入库正文 md 数（含 warn，不含 `_quarantine` 与 note）。N 用于 §10 汇报与 `todo.md` 旧体检文案；规模触发器用 §17 页数口径。**分类不再按 N 阈值决定**。
- 规则：新书必须按 `taxonomy.md` 归入现有四主题之一，三处同主题。N 小于 20 或超过 40 都不改变这一点。
- `todo.md` 第 4 节仍由 `catalog.ps1` 打印旧「层级体检」阈值文字；若出现「保持扁平」「必须分组」等字样，不据此移动或新建分类夹，分组只按本节执行。
- 归口拿不准（两主题都说得通）→ 停，问用户；不看文献类型下菜（标准也按内容归口）。
- **扩展主题**（仅用户确认）：在 `10-source\`、`20-md\` 下各建一个同名目录（目录内不得有同名 `<主题>.md`，否则 `ingest.ps1` 会当成入库夹），登记 `taxonomy.md` 后再用 `-Topic`；脚本不会自动建主题。
- 已有书改主题、改名、移动只由 DSH 在用户明确授权后做；任何移动后必须重跑 `catalog.ps1`。全程保持 `10-source\<主题>\<入库夹>\` ↔ `20-md\<主题>\<入库夹>.md` + `---图片` 镜像。

## 5. 图示规则（强制）

- 正文：原文图号与图题原样保留（如 `图3-1 结构示意图`），不删图号、不改写法。
- 图片：由 MinerU 导出，脚本按 `middle_json.json` 定位图题并改名，放入 `20-md\<主题>\<入库夹>---图片\`（旧 `图片\` 子目录作废）。
- 文件名：`图X.Y 说明.jpg`（图号归一为 `图X.Y`，如 `图1.1 问题描述.jpg`）；说明超 60 字截断；图题引用号 `[31]`、`[31-33]` 命名前剥掉。
- 禁用字符 `( ) [ ] { } * ? : " < > | / \ # %` 换成空格或下划线。子图用 `_a`、`_b`；同号重复用 `_2`、`_3`，与子图组合为 `_a_2`。无图号图按 §16 第 4 条定名，不编造图号。
- md 链接：`![](<入库夹>---图片/图1.1 问题描述.jpg)`，只用相对路径；真实文件名含空格照写，不主动写 `%20`/百分号编码（`check-links.ps1` 解码后校验，兼容已有编码链接）。

## 6. 命名

文件名 `书名_作者_版次_年份.ext`；正文 md、入库夹、图夹前缀、frontmatter `title` 同名。

## 7. 质检（`ingest.ps1` 内自动）

| 指标 | 阈值 | 处置 |
|---|---|---|
| 有效字符（去空白） | < 200 | quarantine → `20-md\_quarantine\Q-<入库夹>.md` |
| 有效字符 | 200 ~ 1999 | warn，照常入库；manifest/catalog 标「注意」 |
| U+FFFD 占比 | > 2% | quarantine |
| 单个 md/txt | > 5 MiB | 记 `30-wiki\issues.log`，不拦 |
| 解析失败 | — | 记 `30-wiki\issues.log`，跳过；整本失败见 §2 |
| 图题存在但 MinerU 未导出图 | — | `figures.py`/`check-links.ps1` 报缺图清单与 `40-scratch\gen\figures-report-<入库夹>.json`；可重解析补齐 |

隔离不等于删除：原件照进 `10-source\<主题>\<入库夹>\`，md 进 `_quarantine`，`manifest.csv`/`todo.md` 都留痕。

## 8. 禁止（九条）

1. 不删任何文件（原件、md、图片）。例外：`figures.py --dedupe` 只删同字节副本；成功入库后已空的 inbox 夹；`check-links.ps1` 只删指向不存在文件的链接标记，不删图。
2. 不改 `10-source` 里的文件内容。
3. 不覆盖已有 md。
4. 不移动、不改名已入库的入库夹或书；不擅自给已有书换主题（仅用户授权的 DSH 可做全局重排）。
5. 不联网（不上传、不下载模型）。
6. 不安装软件。
7. 不新增未登记主题或分类层级；不在 `10-source`、`20-md` 根平铺。
8. 不跳过 MinerU 解析手写正文；`.md/.txt` 直读与 §9 手工回退除外，Preview 不能替代解析。
9. 不直接写 DSH 检索索引（插件私有存储，只能由 DSH 在用户要求时写）。

## 9. 手工回退（执行者不能跑命令时）

1. 能直读的 `.md/.txt`：按 §3、§5、§6 写 md + frontmatter，放进对应主题目录。
2. PDF / 图片：只用本机工具转文字，不许上传网站、不许联网；转不出则整本留在 `00-inbox`，把文件夹改名为 `_待处理-<原夹名>`（`ingest.ps1` 跳过 `_`/`.` 开头目录），汇报未完成。
3. 原件**复制**（不是移动）到 `10-source\<主题>\<入库夹>\`，inbox 原文件夹保留；完成后把该夹改名为 `_done-<原夹名>`，下次脚本自动忽略。旧「夹内放 `_done` 标记文件」做法作废。
4. 不生成 `manifest.csv`，交 DSH 跑 `catalog.ps1` 重建。
5. 汇报注明「手工完成，未跑脚本」。

## 10. 汇报格式

```
书名：
主题：
入库夹：搅拌与混合设备设计选用手册_陈志平_第1版_2004
图夹：20-md\<主题>\<入库夹>---图片\
正文：20-md\<主题>\<入库夹>.md
文件：3 个（2 PDF + 1 图）
图示：12 张（<入库夹>---图片\ 内，图3.1 … 图3.12）
inbox：已清空
质检：ok / warn / quarantine
图链：SELFCHECK refs=N ok=N unresolved=0
缺图：N 张（报告：40-scratch\gen\figures-report-<入库夹>.json）
元数据缺失：edition, year
20-md 当前入库正文 N：N（化工工艺与设备 x / 压力容器 y / 永磁材料 z / 流体仿真 w）
未完成：无 / 具体清单
```

## 11. 图名归一（DSH 专用）

`figures.py` 读 MinerU 产物，按 bbox 配回图题，按 SHA256 去重，改名 `图X.Y 说明[_a].jpg` 放进 `<入库夹>---图片\`，改写 md 链接为 `<入库夹>---图片/...`，报告写 `40-scratch\gen\figures-report-<入库夹>.json`。`ingest.ps1` 成功路径会内部调用；MinerU 产物是临时的，成功后清理，需重跑时从 `10-source\<主题>\<入库夹>\` 的原件重新解析。

```
python -X utf8 "D:\Shervon_KnowledgeBase\90-tool\scripts\figures.py" `
  --mineru "<本次 MinerU 产物目录>" --book "20-md\<主题>\<入库夹>---图片" --dedupe [--apply]
```

默认 dry-run，`--apply` 才动文件与 md；`--dedupe` 只删同字节副本并把引用指向保留件；重复跑幂等。跑完用 `check-links.ps1 -Md "20-md\<主题>\<入库夹>.md"`（默认 dry-run，`-Fix` 才修）确认 `unresolved=0`。

## 12. 30-wiki 层

三层：raw（`10-source` + `20-md`）→ wiki（`30-wiki`）→ schema（`AGENTS.wiki.md`、`schema.md`、本文件）。

- **机器区**（脚本生成，不手改）：`catalog.md`、`manifest.csv`、`todo.md`、`issues.log`、`figures\figures-<入库夹名>.md`、`index.md` 与 `index\index-<领域>-<section>.md`、`_lint.md`。
- **人写区**（只有 LLM 写）：四个子目录 `pages\`（资料区）、`notes\`（经验区）、`sources\`（书页）、`openq\`（缺口），外加 `glossary.md`、`log.md`。写者边界见 `AGENTS.wiki.md` §0。
- `comparisons\` 目录与 `comparison` 类型已撤销（库内从未形成该目录）；跨书口径差异按 §12.2 处理。
- 两区：`pages\` 永久有效、无年龄告警；`notes\` 的 `updated` 硬必填、超 90 天 lint 第 11 项告警。机器口径见 `schema.md`。
- 一次入库的提交可含一本或多本（书目数量不设上限）；只暂存本次入库的改动，不混入无关文件。新增 `30-wiki` 子目录前先改 `AGENTS.wiki.md` §0。页面写作契约全文见 `AGENTS.wiki.md`。

### 12.1 建页判据（正文见 `rules-page.md`）

- 唯一正文是 `rules-page.md`。细读 `20-md\<主题>\<入库夹>.md` 原文，边读边判断「是否一个可独立建页的知识」（能独立被问/被引/被用、自闭合），不靠条件清单；页型有则套用，无则就地建页，入库收尾按 `rules-page.md` §2 登记。
- 每页必带全库唯一的疑问句 `question`；页数不设上限，不设每书页数目标。
- 工程主题总览页各 1 页，放 `pages\`，命名 `<主题>-总览`，只导航与取舍；该主题知识点页链回它。
- 思考题、参考文献、符号说明、索引不建页，在 `sources\` 页台账标「未建」。

### 12.2 四目录职责

- `pages\`：书内知识落地页——机理与定义、公式/判据、参数范围、适用边界；设备结构与型式、零件；测量与实验方法；设计步骤；放大与工程实例；主题总览。`type` 用 `concept` 或 `entity`。跨书/跨标准口径差异有据可判时写入 `pages\` 页，逐源列明适用条件；无法判定则开 `openq\`。
- `sources\`：每本书 1 页章节地图 + 台账，只导航、不复述知识。
- `openq\`：缺口与矛盾——无来源、单来源存疑、两源冲突、OCR 待核；有来源可解的不进。
- `notes\`：经验区，两类：
  - `type: howto` 项目复盘：问题、硬约束、用到库内哪些页（逐条 `[[...]]`）、怎么选/算、结论与验证、知识缺口。
  - `type: note` 会话结晶：正文按 digest 四字段 `question / findings / entities / lessons` 写。
  - 命名 `notes\<日期>-<主题>.md`；必须链回所用知识页，入链 ≥2 同样适用；只写「这次怎么用知识解决」，不抄书。
  - 由用户发起或确认后建，LLM 不擅自结晶。自推结论 `confidence` 不超过 `medium`，标「本会话推导（日期）」；库内结论写《书名》§节号 + `#L`。
  - 进门槛：带库内 `§节号 + #L` 引用，或整页标「本会话推导」且 `confidence ≤ medium`；两者都没有不许写入。暴露的缺口同步记 `openq\` 并互链。`updated` 硬必填。

## 13. 页面契约

本文件不重复抄写页面契约：字段顺序、必填、枚举、`type` 与目录、两区规格、非字段硬约束以 `schema.md` 为准（`wiki-lint.ps1` 第 0 项直接读取）；写作口径、模板与正文结构以 `AGENTS.wiki.md` §3 为准。与解析层规则冲突时执行更严的一条并报告。

## 14. 引用格式（书名 + 节号 + 行号）

正文与 `sources` 引用一律 `《书名》§节号（#L行号）`，如 `《搅拌与混合设备设计选用手册》§1.4（#L960-#L1064）`。

- 节号用书中真实章节号，不自编、不猜；只写书名不写节号 = 无来源，进 `openq\`。
- 行号是 `20-md\<主题>\<入库夹>.md` 的绝对行号；md 重建会整体换行号，按 §16 重算。
- 同一断言跨书时逐条列全，不合并成一条。

## 15. SOP 与巡检

wiki 侧入库/查询步骤见 `AGENTS.wiki.md` §5/§6；建页判据见 `rules-page.md`；生成验收与完成判据见 §16。巡检命令：

```
powershell -NoProfile -ExecutionPolicy Bypass -File "D:\Shervon_KnowledgeBase\90-tool\scripts\wiki-index.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "D:\Shervon_KnowledgeBase\90-tool\scripts\wiki-lint.ps1"
```

`wiki-index.ps1` 重建 `index.md` 与 `index\index-<领域>-<section>.md`；`wiki-lint.ps1` 写 `30-wiki\_lint.md`，十二项判据见 `schema.md` §5（第 0–10 项计错；第 11 项 `notes\` 年龄只告警）。
提交信息：单本 `wiki(ingest): <书名> touch=N`；一次多本可逐本分别提交，或一批合并提交 `wiki(ingest): <书名1> 等 N 本 touch=M`（M = 本批新增 + 改动页数）。`crystallize`、`lint` 分别用 `wiki(crystallize):`、`wiki(lint):` 前缀。

## 16. 解析产物 → 20-md：生成与验收

一条命令（`-Book` 为入库夹名，不带主题；脚本在 `20-md` 各主题目录下定位 md）：

```
powershell -NoProfile -ExecutionPolicy Bypass -File "90-tool\scripts\ingest-build.ps1" -Book "<入库夹名>"
```

内部：`md-build.py write`（按页序重建）→ `fig-names.py apply`（无图题图定名）→ `md-build.py prune`（未引用图暂存 `40-scratch\_acl\orphan-images\`）→ `check-links.ps1`（图链自检）→ `md-build.py verify`（标题体检）→ 验收表 8 行 → 全过后清空该书未引用图归档。
只有 `write` 需要 MinerU 产物；需要重建时先解析 `10-source\<主题>\<入库夹>\` 的原件，把 `-ZipDir` 指向现场产物目录。`ingest.ps1` 在 md 尚无锚点时自动调用本脚本；成功后清理自己的临时产物，并自动跑 `catalog.ps1`。单独手跑用于重建（`-Force`）。

**硬性产出（八条）**：

1. 逐页 `<!-- page: N -->`，N 用物理页序 `page_idx+1`（不用页脚印刷页码）；锚点数 = PDF 页数，且 1..N 连续无缺。
2. `equation` 块 → 独立 `$$ ... $$`；`equation_inline` → 行内 `$...$`；不得丢公式。
3. `table_body` HTML → pipe 表格（colspan 补空列、rowspan 后续行留空），表题/表注各占一行。
4. 图名四级：① 有图号图题 → `图X.Y 说明.jpg`；② 同页紧跟无号文字 → 用它作图名；③ 方形小图（长边 ≤200 px 且宽高差 ≤15%）→ `二维码-第NN页.jpg`；④ 仍无 → `图_第NN页_n.jpg` 并进 `openq\` 登记，**不编造图号**。
5. `write` 保留原 md 的 YAML frontmatter。
6. 目录页 `paragraph_title` 只输出 `- 文本` 列表，禁止生成 `## 第三章 ...` 假章标题。
7. 标题体检：`python 90-tool\scripts\md-build.py verify "<入库夹名>"`（或 `ingest-build.ps1` 内）必须 `TITLE-CHECK OK`。三类硬伤当场补标题后重跑：粗体假标题（如 `**1 范围**`、`**附录A**`）；整族标题没生成（目录有章/附录而 md 无，或正文引用附录却无标题行）；可比族内部缺失（目录与 md 同类数量差 ≤30% 时逐条比对）。孤立 h3/h4、章号跳号仅警告，`--strict` 才失败。
8. 表格单元格内公式必须行内 `$...$`，裸 `|` 改 `\vert`（`\left|`/`\right|` → `\left\vert`/`\right\vert`）；`\begin{array}` 伪造合并单元格须按 PDF 原表重建。该补丁目前是人工后处理，重建 md 后重做。

**守卫**：

- md 已是生成版（锚点 ≥10 且无 `图_第NN页_`）时 `ingest-build.ps1` 默认跳过重建；确需重建加 `-Force`。
- 新书（`refs-remap.py` 未收录）不用 refs-remap，按 §14 用旧/新 md 逐行比对重取行号，只改本书专用页。
- 旧书重建换行号：先 `git checkout -- '30-wiki' kb-blueprint.md` → 从 `10-source` 原件重新解析 → `refs-remap.py dry`（报告落 `%TEMP%`）→ 人工核 LCS<14 条目 → `refs-remap.py apply`。重复 apply 会二次映射，每次重试前先 checkout。
- `md-build.py prune` 只把未引用图暂存到 `40-scratch\_acl\orphan-images\<入库夹名>\`；验收（`check-links` + 标题体检）全过后由 `ingest-build.ps1` 清空，未过则保留供回滚。
- 提交前：暂存本次改动（不要 `git add -A`），先跑 `powershell -File 90-tool\scripts\precommit-guard.ps1`；暂存区有删除项即中止，确认有意删除才加 `-AllowDelete`。

**完成判据（八条全过才算入库完成）**：

1. `ingest-build.ps1` 验收表八行全过（含 `TITLE-CHECK OK`）+ `SELFCHECK refs=N ok=N unresolved=0`；
2. `wiki-lint.ps1` 硬项 0 条（十二项；第 11 项告警如实报告）；
3. 引用覆盖率门：`python 90-tool\scripts\coverage.py -Book "<入库夹名>" --strict` 退出码 0；未覆盖的 `###` 当场成页，不留到汇报；
4. 图索引：`python 90-tool\scripts\figure-index.py -Book "<入库夹名>"` 生成 `30-wiki\figures\figures-<入库夹名>.md`，表体行数 = 20-md 内 `](...---图片/...)` 链接数；`整页图-pNN_n`、`未命名图N` 无题图在 sources 页声明「无题非缺图」，缺图见 `40-scratch\gen\figures-report-<入库夹名>.json`；
5. 每页 `question` 非空、疑问句、全库唯一；
6. 已 `git commit`；
7. 表格内无未包裹 LaTeX：逐行检查 `20-md\<主题>\<入库夹>.md`，凡 `|` 开头且含 `\` 命令的行必须含 `$`；
8. 台账覆盖率门（新书强制，存量豁免）：`python 90-tool\scripts\coverage.py -Book "<入库夹名>" --judged --strict` 退出码 0；每个 `###` 在 `sources\` 页台账有记录；「建页/并入」去向非空、指向存在页且行范围被该页 `sources.lines` 覆盖；「未建」原因非空；每页 `lines` 非空、格式合法、起 ≤ 止、不超 md 行数。

## 17. 规模触发器（P4 值守）

| 触发条件 | 动作 | 谁做 |
|:---|:---|:---|
| 页数 ≤ 2,000 | 维持 `kb-search.ps1` 倒排索引 + `wiki-lint` | 不用管 |
| 页数 > 2,000 | 实测 `kb-search.ps1 -Q` 单次响应；> 5 秒才把倒排索引从 JSON 迁到 SQLite，只换存储层 | DSH，先量后动 |
| 页数 > 5,000 | 重跑 golden set；Recall@5 < 85% 或「库里没有」误命中 > 20% 才评估向量层 | DSH，需用户同意 |

- 页数口径：`30-wiki\pages` + `30-wiki\notes` 下 `*.md` 总数（不含 index、figures、sources、openq、根目录台账）。
- 计数：`(Get-ChildItem '30-wiki\pages','30-wiki\notes' -Filter *.md -Recurse).Count`
- 每次入库收尾与月度体检各查一次；不提前升级、不越档硬扛。
