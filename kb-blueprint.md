# 知识库蓝本（kb-blueprint）

> 定位：目标架构与当前现状（2026-12-31 实测）。只写现行结构、真实边界与取舍理由；早期外部方案调研、5 本书时代的施工计划、未实施的升级草案已从工作文档移除，需要时查 git 历史。操作入口见 `README.md`，接收者部署见 `AGENT-SETUP.md`，规则以 `90-tool\` 为准。

## 1. 设计原则

- **三层单向数据流**：原件 `10-source` → 可检索正文 `20-md` → 编译后的知识 `30-wiki`；契约、提示词、脚本在 `90-tool`。知识在入库时消化一次，查询时直接引用，不每次重新推导。
- **每个事实可核**：wiki 事实断言必须挂 `sources` 三元组（书名、节号、`20-md` 的 `#L` 行号）；无出处只能进 `openq`；跨书冲突登记不擅自二选一；被取代的旧断言标 `superseded` 保留，不删行。
- **写者分离**：`10-source` 只增不改；`20-md` 只由入库脚本写；`30-wiki` 机器区只由脚本生成，LLM 只写人写区；规则由人改。这样行号可重算、索引可重建、查重不被绕过。
- **检索分层**：先用 `kb-search.ps1` 在 wiki 的 pages/notes 上做 BM25；不够再 `grep` 原文取行号；DSH 语义库只是可选兜底。引用必须回到原书行号，而不是只信摘要。
- **单人单写、git 审计**；真实工程项目中间文档隔离在 `70-workdocs`，不混入知识库或草稿区。

## 2. 目录现状与写者

```text
D:\Shervon_KnowledgeBase\
├─ 00-inbox\                 待入库材料（数量不设上限，一本书/资料一个人工入库夹）
├─ 10-source\<主题>\<入库夹>\  原件 PDF（只增；git 忽略）
├─ 20-md\<主题>\
│   ├─ <入库夹>.md            正文（脚本写）
│   └─ <入库夹>---图片\       裁剪图，正文相对链接
├─ 20-md\_quarantine\         隔离区（现为空）
├─ 30-wiki\                  wiki 本体、索引、清单（见 §4）
├─ 40-scratch\               草稿、解析缓存、备份、一次性脚本、临时
├─ 50-handoff\               接收者交接包（规则副本、旧 kb 快照、安装包说明）
├─ 70-workdocs\              真实工程项目中间文档（不自动写）
├─ 90-tool\                  规则、提示词、schema、17 个脚本、VERSION
├─ README.md  AGENT-SETUP.md  kb-blueprint.md
└─ AGENTS.md                 仅作者本机 git 同步规则（不入库）
```

不存在 `60-illustration\`（已删除，原 6 张 PNG 不再保留）；根层不放书稿或图片目录；无 `50-wiki`、`30-index`、`80-setup` 等历史/提案目录。

| 目录 | 边界与写者 |
|:---|:---|
| `00-inbox\` | 人投放；可一次放任意多个入库夹（书目数量不设上限），执行者全部纳入入库并按主题分组。`ingest.ps1` 只扫子文件夹，散文件只记 `issues`，不自动建夹或搬入 |
| `10-source\` | 人放一次，不含脚本/LLM 改删；21 本、1,026,860,777 B；按 `.gitignore` 保持未跟踪 |
| `20-md\` | 仅 `ingest.ps1`、`figures.py`、`check-links.ps1` 等入库链脚本写；LLM 不改；11,272 个文件、1,001,471,083 B |
| `40-scratch\` | 新建物、临时与一次性脚本；不作长期仓库。`parse\` 仅为历史遗留（旧 Anderson 残留），非现行解析产物或输入；当前子目录 backup/desc/gen/legacy/parse/_tmp 会随工作变化，不把它们当契约 |
| `50-handoff\` | 只读交接资产；exe 被 `50-handoff\.gitignore` 排除（GitHub 100 MB 限制）；入口是 `AGENT-SETUP.md` |
| `70-workdocs\` | 真实项目用库产生的中间文档，命名 `<YYYY-MM-DD>_<主题>.md`；用户或按当次请求的 LLM 写；不自动写、不回写三库、不作 40-scratch |
| `90-tool\` | 规则由人改；脚本 17 个；`search-index.json` 约 45 MB 且被忽略；`VERSION` 3.32 |

## 3. 书库：4 主题、21 本

| 主题 | 本数 | 书目（入库夹主名） |
|:---|:---:|:---|
| 流体仿真 | 10 | Ansys Fluent User's Guide / Theory Guide / Tutorial Guide；Fluent Workspaces Tutorials / User's Guide；Rocky CFD Coupling Technical Manual / Rocky Technical Manual / Tutorial Guide / User Manual；计算流体力学基础及其应用 |
| 化工工艺与设备 | 6 | 化工原理（王志魁 第5版）；搅拌与混合设备设计选用手册（陈志平）；混合原理与应用（永田进治）；气液搅拌釜γ-CT测量、成像与模拟；氟树脂及其应用；HGT 3796.12-2005 锚框式搅拌器 |
| 压力容器 | 3 | GBT 150.1～150.4-2024 压力容器；HGT 20592～20635-2009 钢制管法兰、垫片和紧固件；NBT 47065.1～47065.5-2018 容器支座 |
| 永磁材料 | 2 | GBT 13560-2017 烧结钕铁硼永磁材料；GBT 3217-2013 永磁（硬磁）材料 磁性试验方法 |

**路径契约**：每本书三处同主题，主题为上述四个中文名之一：

- 原件：`10-source\<主题>\<入库夹>\`
- 正文：`20-md\<主题>\<入库夹>.md`
- 图片夹：`20-md\<主题>\<入库夹>---图片\`（与 md 同级，带 `---图片` 后缀）

理由：21 本若平铺会让 `20-md` 根层出现 21 份 md 与 21 个图夹，10-source/20-md 也难镜像；改成分组后一个主题一个目录，manifest 显式记录 `topic/md/src`，图夹与正文仍同级。新书在已有主题下 `ingest.ps1 -Topic <主题>` 必填（旧别名 `-Layer` 可用），缺失/无效 exit 2 并列出可用主题；跨主题批次按主题分组并用 `-Book "<入库夹名>"` 指定该组；脚本不自动建组，新主题须先建同名双侧目录并按 `rules.md` §4 处理。

**现状核验**：`30-wiki\manifest.csv` 21 行数据、8,437 B、SHA-256 前缀 `3a25314e…`；21 本的 `src`/`md`/图夹均同主题且路径存在；11,251 条图片引用全为相对路径，零缺失、零跨主题、无未引用图。`20-md\_quarantine\` 为空。`manifest.csv` 的 `sha256` 列是历史值，与部分现有 PDF/MD 字节不一致（本次未改），不要把它当唯一完整性依据；图链、文件计数与 manifest 路径才是当前核验口径。

## 4. 30-wiki：结构、页面契约与治理

### 4.1 现状清单

| 对象 | 现状 | 写者 / 来源 |
|:---|:---|:---|
| `pages\` | 940 个知识页（936 个 concept、4 个 entity） | LLM 人写区 |
| `sources\` | 21 个书页：元信息、章节地图、解析台账 | LLM 人写区 |
| `openq\` | 4 个冲突/缺口 | LLM 人写区 |
| `notes\` | 0 页（仅 `.gitkeep`）；经验区，`note`/`howto` 页的落点 | 仅用户说“记下来”后由 LLM 写 |
| `未完成建页书目台账.md` | 30-wiki 根治理汇总：9 本未完成 = 8 本零页 + Ansys Fluent User's Guide 部分完成（8 页/10 节） | 治理台账；被 `wiki-index` 归入 pages 分区，但不被 `kb-search` 索引 |
| `index.md` + `index\` | 16 个分册，8 领域（生成物） | `wiki-index.ps1` |
| `figures\` | 21 个图索引文件（一书一个） | `figure-index.py` |
| `catalog.md`、`todo.md`、`manifest.csv` | 书目、待办、清单 | `catalog.ps1` 维护 |
| `_lint.md` | lint 报告 | `wiki-lint.ps1` |
| `glossary.md`、`log.md` | 唯一译名表；只追加的时间线 | 人/LLM 维护 |

**两个口径**：`wiki-lint` 统计 966 页 = pages 940 + sources 21 + openq 4 + 台账 1；`kb-search -Build` 只索引 pages+notes = 940 页。不是缺页。当前 `_lint.md` 为错误 0、告警 0（页面数 966，schema 字段 13）。

领域分布（`index.md` 计数，含全部类型）：搅拌与混合设备 297、高分子材料 235、化工原理 153、压力容器标准 128、气液搅拌釜γ-CT 68、计算流体力学 50、永磁材料 31、离散元 4。

**实际人写区只有 `pages`、`sources`、`openq`、`notes` 四个目录**；没有 `comparisons\`、独立 `howto\` 目录，也没有对应页面；跨书对比写 `openq\` 或综合页，`howto` 仅作 `notes` 内的复盘子型。`howto` 历史 0 页，无迁移遗留。

**覆盖并不均衡**：21 本中 12 本已完成建页；8 本为零页，Ansys Fluent User's Guide 部分完成。`未完成建页书目台账.md` 的“9 本未完成”即此口径，与 `todo.md` 不冲突：前者是全库汇总，后者只列缺 year、Ansys UG 等具体待办；`sources` 页不被语义/BM25 检索命中，问覆盖范围要直接读 `sources\` 或该台账。

### 4.2 页面契约

- frontmatter 固定 13 字段顺序：`type`、`title`、`question`、`description`、`aliases`、`domain`、`status`、`confidence`、`opened`、`sources`、`related`、`supersedes`、`updated`；可枚举值与必填差异以 `90-tool\schema.md` §1、`AGENTS.wiki.md` 为准。
- 文件名=正名=`title`，一页一文件；`question` 全库唯一且为疑问句；`description` ≤200 字、不复述标题；`aliases` 供检索但不遮蔽他页正名。
- 单页 ≤300 行（`index.md`、`index\` 分册除外）；入链 ≥2；图引用必须有 ≥1 句文字转述；`sources` 必须是 `[书名, 节号, lines]`，无来源只能进 `openq`；`notes` 的 `updated` 必填，超 90 天 lint 告警（只计不计错）。
- 两区规则：`pages\` 为资料区，长期有效，旧页被新资料取代时 `superseded` + `supersedes`；`notes\` 为经验区，`note`/`howto` 由用户明确发起，会话推导 `confidence` 不超过 `medium`；资料页可取代经验页，经验页不能取代资料页（翻书结论走 `openq`）。
- 禁止把 wiki 内容写回 `20-md`/`10-source`；禁止编造来源、页码、参数；禁止跳过查重直接建页；禁止手改机器区成品；禁止无契约新增子目录、字段或类型；禁止一次提交混入与本次入库无关的改动（本次入库可含多本）。
- 页面模板、建页判据、枚举最终版以 `AGENTS.wiki.md`、`rules-page.md`、`schema.md` 为准；规则版本与改动史见 `90-tool\CHANGELOG.md`。

### 4.3 机器区与治理

- `catalog.ps1` 重建书目清单；`wiki-index.ps1` 生成领域路由与分册（单册超 300 行再切分）；`figure-index.py` 每本生成一图一行索引；`wiki-lint.ps1` 检查 12 项（schema、死链、孤儿、无来源、超长、同义重复、过期引用、index 漂移、图无转述、别名遮蔽、question 合规、notes 年龄）；`kb-search.ps1` 建/查倒排索引。机器区不改成品，只重跑脚本或修脚本。
- 已删除的 `60-illustration\` 是旧图片区，6 张 PNG 共 1,241,804 B 已清理；现图片只存在 `20-md\<主题>\<入库夹>---图片\`，由正文相对链接引用。
- 已知限制：`kb-search` 不索引 `sources`、台账与 `20-md`，没有向量语义；DSH `kb` 快照为 2026-11-26 的 560 文档旧版，需重建才覆盖当前 940 页；`refs-remap.py dry` 依赖 `40-scratch\_acl\rebuild-*` 旧文备份，当前不存在，重解析前要保备。`wiki-lint` 全绿只证明机械项，不代表所有书已建页或知识已完整。

## 5. 工具链（90-tool\scripts，17 个）

| 分组 | 脚本 | 职责 |
|:---|:---|:---|
| 入库/解析 | `ingest.ps1` | 顺序处理 00-inbox 待入库夹（不限数量；`-Book` 可指定一个/多个），调 MinerU、图名归一、图链、重建、catalog；已有主题时必须 `-Topic`；`-Preview` 也跑解析但不写盘 |
| | `ingest-build.ps1` | 六步：重建 → 图名 → prune → 图链 → 标题体检 → 打印验收表；必须 `验收通过`+`标题体检：OK`+`SELFCHECK unresolved=0` |
| | `md-build.py` | 带页码锚点的正文重建/校验；图名与正文构建核心 |
| | `figures.py`、`fig-names.py`、`md-anchor.ps1` | 图名归一/去重、页码锚点 `<!-- page: N -->` |
| | `check-links.ps1` | 相对图链/锚点体检与修复；当前 21 本 11,251 链全通过 |
| | `coverage.py` | `-Book` 引用覆盖（`--strict`）与台账覆盖（`--judged --strict`）；`--suspect` 防照目录切页 |
| | `refs-remap.py` | 重建后按旧备份重映射 wiki 的 `#L`、`dry|apply`；无旧备份会 exit 1 |
| 检索/清单 | `catalog.ps1` | 维护 `manifest.csv`、`catalog.md`、`todo.md` |
| | `figure-index.py` | `-Book` 生成 `30-wiki\figures\figures-<入库夹>.md` |
| | `wiki-index.ps1` | 生成 `index.md` 与 `index\` 分册 |
| | `kb-search.ps1` | BM25 全库（pages/notes）；`-Build`、`-Q`、`-Top`、`-Domain`；`k1=1.2`、`b=0.75`，字段权重 title 3 / aliases 2 / description 2 / body 1 |
| 治理/辅助 | `wiki-lint.ps1` | 12 项体检，写 `_lint.md` |
| | `precommit-guard.ps1` | 暂存区有删除项时中止，除非 `-AllowDelete` |
| | `graph.ps1` | 从 related/supersedes 导 Mermaid/DOT，只读、只给人看 |
| | `export.ps1` | 导 `llms.txt` 摘要清单到 `40-scratch\gen\`，不参与检索 |

运行环境：Windows PowerShell 5.1；`.ps1` 必须 UTF-8 带 BOM，否则中文解析崩；`.py` 需 Python 3.10+（标准库为主）。版本基线：`VERSION` 3.32、`rules.md` v3.32、`AGENTS.wiki.md` v2.0、`schema.md` v1.4、`rules-page.md` v0.4、`taxonomy.md` v3.0、`prompt-dsh.md` v3.8、`prompt.md` v2.1。

## 6. 数据流（从 PDF 到可引用）

1. **投放**：`00-inbox\<入库夹>\` 每本书/资料一个入库夹，数量不设上限（入库夹名 `书名_作者_版次_年份`）；散文件先由执行者归拢，脚本只认子文件夹。
2. **解析入库**：逐本定主题后按主题分组运行 `ingest.ps1 -Topic "<主题>" -Book "<入库夹名>"`（同主题多本可一次处理）→ MinerU 4.1.7（standard 模型）→ 原件移到 `10-source\<主题>\<入库夹>\`，正文落 `20-md\<主题>\<入库夹>.md`，裁剪图落 `<入库夹>---图片\`；MinerU 产物是临时的，写在 `$env:TEMP`，成功后由 `ingest.ps1` 清理，不留存到 `40-scratch\parse\`。已有主题缺 `-Topic` 或无效：exit 2、列主题、不动文件。
3. **正文验收**：`ingest-build.ps1 -Book "<入库夹名>"` 或主脚本内部链；验收三行不过就停并读 `rules.md` §16，不手改 20-md。
4. **清单**：`catalog.ps1` 更新 manifest/catalog/todo；核对版权页后书名、版次、年份不符要同步改入库夹、md、10-source 目录与清单。
5. **编译 wiki**：按 `prompt-dsh.md` 与 `AGENTS.wiki.md` §5：先查重 → 写 `sources\<书名>.md`（章节地图 + 台账）→ 细读逐节建 pages（判据 `rules-page.md`）→ 冲突开 openq、被取代标 superseded → 记 `log.md`。
6. **覆盖率与索引**：两道 `coverage.py` 门（引用门、台账门）→ `figure-index.py -Book` → `wiki-index.ps1` → `kb-search.ps1 -Build` → `wiki-lint.ps1` 0 错。作者本机提交只用 `git add <本次文件>`、不 `-A`，再按 `AGENTS.md` 提交推送；接收者无需 git 操作。
7. **查询**：`kb-search.ps1 -Q` → `read` 候选（≤10 页）→ 不够 `grep` `20-md\<主题>\<入库夹>.md` 取行号 → 回答带《书名》§节号 + `#L`，分「库中依据 / 我的判断」；无命中写「库里没有」，不以常识补。
8. **回填**：只有用户明确说“记下来”才写 `notes\` 或资料转正到 `pages\`；会话收尾登记 `log.md`、汇总缺口、列候选页交用户挑。
9. **重解析/维护**：改书稿会换行号，需旧备份 + `refs-remap.py`；日常体检 `wiki-lint`，改索引后重跑 `wiki-index` 与 `kb-search -Build`。

## 7. 明确不在当前架构内

- 不恢复 `60-illustration\`、`50-wiki\`、`30-index\`、`80-setup\` 等历史/提案目录；安装包与索引快照统一在 `50-handoff\`。
- 不做图数据库、图参与检索、多 agent mesh 协同、自动结晶、查询时自动重推、session 自动回写；`graph.ps1`、`export.ps1` 只导文件。
- 不做独立 `comparisons\` 目录或类型；跨书对比内容归 `pages\` 综合页或 `openq\` 冲突页。
- 不让 `kb-search` 索引 `sources`、治理台账或 `20-md`；它们用 `read`/`grep`，避免把导航台账误当知识页。
- 不在 `wiki` 机器区手改成品；`manifest.csv` 历史 `sha256` 列不自动变更，需要新校验另行约定，不能把它当唯一真值。

## 8. 文档与版本地图

| 文件 | 用途 |
|:---|:---|
| `README.md` | 目录、检索、入库要点、常见问题 |
| `AGENT-SETUP.md` | 接收者部署、验收、边界、加书 |
| `kb-blueprint.md` | 本文件：目标架构与现状 |
| `AGENTS.md` | 作者本机 git 同步规则，不入库 |
| `90-tool\rules.md`、`AGENTS.wiki.md`、`rules-page.md`、`schema.md`、`taxonomy.md` | 解析层、wiki 层、建页、字段、分类契约 |
| `90-tool\prompt-dsh.md`、`prompt.md`、`VERSION`、`CHANGELOG.md` | 入库提示词、版本与改动史 |
