# 接收者部署与验收（AGENT-SETUP）

> 读者：拿到本仓库、要在自己 Windows 电脑上部署、验收和使用知识库的人，以及替他操作的 AI agent。
> 本文件是接收者入口。根 `AGENTS.md` 是作者本机同步规则，**不随仓库提供，接收者不要执行**。作者架构说明见 `kb-blueprint.md`，快速上手见 `README.md`。
> 部署路径固定为 `D:\Shervon_KnowledgeBase`。基线日期 2026-12-31；版本更新后以实际清单与脚本输出为准（动态验收口径见 §3、§7）。

## 0. 完成判据（六条）

1. `D:\Shervon_KnowledgeBase` 就位；`00-inbox\`、`10-source\` 两个目录存在（空也可）；根 README、AGENT-SETUP、kb-blueprint 可读。
2. `30-wiki\` 有 `pages\`、`sources\`、`openq\`、`notes\`、`index.md`、`index\`、`figures\`、`manifest.csv`、`glossary.md`、`log.md`；无 `60-illustration\`（已删除）。
3. 20-md 为 4 主题分组的 21 份正文 + 11,251 张图；每本书的 md 与图片夹同主题；`check-links` 的 `unresolved=0`。
4. `kb-search.ps1 -Build` 成功，索引 940 页（pages + notes）；`-Q "搅拌功率" -Top 1` 首条为 `[[搅拌功率计算]]` 并带 `#L` 命中行。
5. `wiki-lint.ps1` 报告错误 0、告警 0（基线页面数 966）；`wiki-index.ps1` 正常生成索引（基线 8 领域、16 分册）。
6. 任取一条 wiki 引用《书名》§节号 + `#L`，能在对应的 `20-md\<主题>\<入库夹>.md` 打开到该行；回答分「库中依据」与「我的判断」。

六条全过才算部署完成；任一条未验证就报未验证，不写“完成”。

## 1. 先读这五处

| 顺序 | 读什么 | 用来判断 |
|:---:|:---|:---|
| 1 | `README.md` | 目录、4 主题书库、检索入口 |
| 2 | `90-tool\rules.md` | 解析层输入/输出、主题、入库与验收 |
| 3 | `90-tool\AGENTS.wiki.md` | wiki 写者边界、页面契约、Ingest/Query/Lint |
| 4 | `90-tool\schema.md`、`rules-page.md`、`taxonomy.md` | 字段、建页判据、分类 |
| 5 | `30-wiki\glossary.md`、`90-tool\prompt-dsh.md` | 唯一译名、入库执行步骤 |

规则版本以文件头和 `90-tool\VERSION` 为准；当前为 `VERSION` 3.32、`rules.md` v3.32、`AGENTS.wiki.md` v2.0、`schema.md` v1.4、`rules-page.md` v0.4、`taxonomy.md` v3.0、`prompt-dsh.md` v3.8、`prompt.md` v2.1。条款冲突时执行更严的一条。这些是 Markdown，DSH 用户能读，其他 agent／人也能直接读。

## 2. 前置条件

- Windows x64；Windows PowerShell 5.1（系统自带）即可查询与重建索引；Python 3.10+ 用于 `coverage.py`、`figure-index.py` 等脚本及加书；不需要 git 即可使用。
- 空闲磁盘建议 ≥3 GB：20-md 约 1.00 GB，加解压临时空间；`10-source` 原件另计。
- 路径固定 `D:\Shervon_KnowledgeBase`，多份脚本的默认路径写死在此；换盘符前要同步改脚本默认值或显式传参，否则先按固定路径部署。
- 目标目录已存在：**停下询问，不覆盖、不合并、不擅自删除**。不要求管理员权限。
- 不需要作者的 MCP（`rea`、`windows-mcp`）、密钥、DSH profile、插件或技能；原 PDF 不随仓库分发。

## 3. 获取与落盘

浏览器打开 <https://github.com/Shervon-yu/Shervon-KnowledgeBase> → Code → Download ZIP；或用 PowerShell：

```powershell
$zip = "$env:TEMP\Shervon-KnowledgeBase-main.zip"
$tmp = "$env:TEMP\kb-deploy"
Invoke-WebRequest -Uri "https://github.com/Shervon-yu/Shervon-KnowledgeBase/archive/refs/heads/main.zip" -OutFile $zip
Expand-Archive $zip -DestinationPath $tmp -Force
if (Test-Path "D:\Shervon_KnowledgeBase") { throw "目标已存在：停下询问，不要覆盖或合并" }
Move-Item "$tmp\Shervon-KnowledgeBase-main" "D:\Shervon_KnowledgeBase"
New-Item -ItemType Directory -Force -Path "D:\Shervon_KnowledgeBase\00-inbox","D:\Shervon_KnowledgeBase\10-source" | Out-Null
```

GitHub ZIP 不包含空目录与忽略文件：`00-inbox\`、`10-source\` 需补建；`10-source` 的原 PDF、`.obsidian\`、`90-tool\search-index.json` 不在包内；`50-handoff\installer\*.exe` 因 GitHub 单文件上限 100 MB 被排除（本机 339 MB）。`50-handoff\index\dsh_library.kb.json` 在包内，是旧快照（见 §5.2）。

**基线核对（动态）**：打开 `30-wiki\manifest.csv` 数数据行应为 21 本；`20-md` 下应有 21 份书稿 md 与 11,251 张图；`30-wiki\pages` 940 个 md、`sources` 21、`openq` 4、`notes` 0；`90-tool\scripts` 17 个脚本。若下载的是更新版本，以 manifest 行数、`kb-search -Build` 输出、`wiki-lint` 报告和图链检查的实际值为准并记录；不得删文件去凑旧数字。

`10-source` 为空不影响查询、检索和引用 20-md；但要重解析、补图或加书，必须有合法取得的原 PDF（见 §9）。

## 4. 工具按需安装

| 工具 | 何时需要 | 说明 |
|:---|:---|:---|
| Obsidian ≥1.5 | 想图形化阅读 wiki | 可选；本机交接包为 1.15.1，exe 不在仓库，从 <https://obsidian.md/download> 下载 |
| PowerShell 5.1 | 查询、建索引、验收、脚本 | 系统自带，必需 |
| Python 3.10+ | 覆盖率、图索引、加书 | 查询 wiki 不要求；按脚本报错再装 |
| DeepSeek Harness（DSH） | 想要语义检索或更自动的 agent 入库 | 可选，不是查询前置；快照兼容性见 §5.2 |
| MinerU 4.1.7 + standard 模型约 2.0 GB | 只加新书时需要 | 知识库自带脚本已适配调用；不装也能读 wiki 与 20-md |

## 5. DSH 可选配置

不做本节也能用 `kb-search.ps1` 和任何能读文件的 agent。

### 5.1 全局规则（可选）

`50-handoff\rules\dsh-AGENTS.md`、`agents-AGENTS.md` 是作者的 DSH 全局规则副本，目标分别为 `%USERPROFILE%\.dsh\AGENTS.md`（输出、诚实、执行边界）与 `%USERPROFILE%\.agents\AGENTS.md`（公式成对写、文档规范）。安装前备份已有文件；目标已存在时**不要覆盖**，把包内内容追加到原文件末尾、一级标题改为 `# 附：……`，按更严条款执行。它们影响该用户所有项目，不只本库。非 DSH 用户可把两份文件作为系统提示词或项目规则；最低保留：引用带书名+节号+`#L`、不编造、不确定就说、公式成对写。

### 5.2 DSH 语义库快照（可选，旧）

`50-handoff\index\dsh_library.kb.json` 是 2026-11-26 导出的 `kb` 向量库存储（560 文档 / 1896 块 / 256 维 / 10.6 MB，只含 `pages` 当时快照）。它**早于当前 940 页 wiki 与本次结构迁移**，只作旧语义兜底；不保证覆盖新页，也不保证跨 DSH 大版本可读。恢复会**整体替换** `%USERPROFILE%\.dsh\storages\dsh_library.json`：先退出 DSH，备份现有文件，拷贝快照，重启后调 `library_search(library="kb", query="搅拌功率")`；报错或空结果就还原备份。不要手改 JSON。要干净且覆盖当前页，让 DSH agent 对 `30-wiki\pages\*.md`（现 940 页）逐个 `library_add` 重建；耗时与嵌入费用未实测。详见 `50-handoff\README.md`、`50-handoff\index\README.md`。

### 5.3 BM25 索引（所有人，首选）

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "D:\Shervon_KnowledgeBase\90-tool\scripts\kb-search.ps1" -Build
```

生成 `90-tool\search-index.json`（约 45 MB，`.gitignore` 已排除）；查询用 `-Q "..." -Top 5 [-Domain "领域"]`。只索引 `30-wiki\pages` 与 `notes`，不索引 `sources`、治理台账、`20-md`；输出 `[[页名]]` 与 `#L` 命中行（wiki 行号）。wiki 更新后重新 `-Build`。

## 6. Obsidian（可选）

把 `D:\Shervon_KnowledgeBase` 作为 vault 打开，优先看 `30-wiki`。仓库不带 `.obsidian` 配置；20-md、10-source 体积大，不需要图谱索引时可在 Settings → Files & Links → Excluded files 排除 `10-source`、`20-md`、`40-scratch`、`50-handoff`、`90-tool`、`00-inbox`、`.git`。wiki 人写区在 Obsidian 里当只读；不要开 Sync/Publish 上传，库内无必须插件。

## 7. 验收命令与判据

在库根或任意目录：

```powershell
$S = "D:\Shervon_KnowledgeBase\90-tool\scripts"
powershell -NoProfile -ExecutionPolicy Bypass -File "$S\kb-search.ps1" -Build
powershell -NoProfile -ExecutionPolicy Bypass -File "$S\kb-search.ps1" -Q "搅拌功率" -Top 1
powershell -NoProfile -ExecutionPolicy Bypass -File "$S\wiki-index.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "$S\wiki-lint.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "$S\check-links.ps1" -Md "D:\Shervon_KnowledgeBase\20-md\化工工艺与设备\化工原理_王志魁_第5版_NA.md"
```

| 命令 | 合格输出（2026-12-31 基线） | 异常处理 |
|:---|:---|:---|
| `kb-search.ps1 -Build` | exit 0；索引 940 页 | 报错先查 PowerShell 版本与脚本 BOM，不手改索引 |
| `kb-search.ps1 -Q "搅拌功率" -Top 1` | 首条 `[[搅拌功率计算]]`，带 `#L` 行（当前分数 112.92） | 无结果先重跑 `-Build`；仍无则按 report 不通过 |
| `wiki-index.ps1` | 覆盖 966 条、8 领域；`index.md` 与 `index\` 16 个分册刷新 | 页数或漂移异常看输出；不手改分册 |
| `wiki-lint.ps1` | 错误 0、告警 0；报告页面数 966 | 有错按 `_lint.md` 修；不要把告警当 0 通过 |
| `check-links.ps1 -Md <主题书稿>` | `unresolved=0`、exit 0；其余 20 本同理 | 报错先核对路径存在；不手改 20-md 正文 |
| 全库图链（可选） | 21 本合计 `refs=11251 ok=11251 unresolved=0` | 逐本定位，不在 wiki 里补假图 |

以上命令会重写 `30-wiki` 的生成物和 `90-tool\search-index.json`（均属预期）。`wiki-lint` 基线与 `kb-search` 页数口径不同（966 含 sources/openq/台账；940 只含可检索的 pages+notes），不是丢页。内容抽查：打开 `30-wiki\pages\搅拌功率计算.md`，按 `sources` 的 `book/section/lines` 到 `20-md\化工工艺与设备\搅拌与混合设备设计选用手册_陈志平_第1版_2004.md` 对应行核对；再抽查一条其他页面，确认有书名、节号、`#L`，且回答区分库中依据与判断。任何失败都停在报告里，别声称通过。

## 8. 使用边界（接收者）

- 提问按 `AGENTS.wiki.md` §6：先读 `_lint.md` 与 `log.md` 尾部未处理项，再 `kb-search`／`grep` 取候选、`read` ≤10 页、带书名+节号+`#L` 回答；只有用户明确说“记下来”才把经验沉淀到 `notes\` 或资料转正到 `pages\`，不自动写。`notes\` 目前为空，`howto`/`note` 页落此。
- `kb-search` 命中行号是 wiki 页面行；引用给读者的原文行号必须来自对应 `20-md\<主题>\<入库夹>.md` 的书稿 `#L`，两者不要混写。
- 禁止：手改 `10-source`、`20-md`；改 30-wiki 机器区成品；编造书名/节号/页码/行号/参数；跳过查重建页或自创目录、字段、类型、领域；把内部资料上传、联网发送；把常识当库中依据；未经用户明确说“记下来”就自动写 `notes`；把真实项目文档塞进 `40-scratch`。
- 新文件、临时物、脚本只放 `40-scratch\`；真实工程项目中间文档只放 `70-workdocs\`，由用户或按用户当次请求写，不自动回写三库。
- 公式与文档版式按 `50-handoff\rules\agents-AGENTS.md`；冲突或缺口开 `openq\`，旧结论被取代标 `superseded` 保留不删。
- 接收者无需执行 git 提交/推送；作者本机同步规则只看根 `AGENTS.md`（不执行它的操作即可）。

## 9. 增加新书（可选）

1. 装 Python、MinerU 4.1.7 与 standard 模型（约 2.0 GB）。Inbox 材料先建 `00-inbox\<入库夹>\` 再把文件放进去——`ingest.ps1` 只扫子文件夹，散文件只记 `issues`，不会自动建夹；文件名建议 `书名_作者_版次_年份`。
2. 把脚本与提示词里的作者本机路径换成你的路径（`C:\Users\shervon` 当前见于 4 个脚本与 `prompt.md`；`D:\Shervon_KnowledgeBase` 是库路径，换盘需改脚本默认值或显式传参）：

```powershell
Get-ChildItem "D:\Shervon_KnowledgeBase\90-tool\scripts\*","D:\Shervon_KnowledgeBase\90-tool\prompt*.md" -File | Select-String -Pattern 'C:\Users\shervon','D:\Shervon_KnowledgeBase' | ForEach-Object { "$($_.Filename):$($_.LineNumber)  $($_.Line.Trim())" }
```

3. 入库只按 `90-tool\prompt-dsh.md`（DSH）或 `prompt.md`（外部 agent）执行；一次可放任意多本（书目数量不设上限）。核心命令：`ingest.ps1 -Topic "<主题>" -Book "<入库夹名>"`（同主题多本可逗号分隔多个；跨主题按主题分组）；现有 4 主题下 `-Topic` 必填（旧别名 `-Layer` 可用），缺失或无效会 exit 2 并列出可用主题；脚本不自动建主题目录，新主题按 `rules.md` §4 建齐双侧同名目录。须看到 `验收通过`、`标题体检：OK`、`SELFCHECK ... unresolved=0`。
4. 后续门：`coverage.py -Book "<入库夹名>" --strict` 与 `--judged --strict` 均 exit 0；`figure-index.py -Book "<入库夹名>"`；`wiki-index.ps1`、`wiki-lint.ps1` 全绿。入库不设费用锁，不设预算、token 或耗时上限；完整禁止项见 `prompt-dsh.md`。
5. 没有合法原件就不要入库；不要删除或覆盖已有书来腾位置。入库会移动 inbox 材料到 `10-source\<主题>\<入库夹>\`，先备份你的原件。

## 10. 不要做

- 不执行根 `AGENTS.md` 的作者本机 git 流程，不开 PR、不改上游仓库；本包是部署副本。
- 不覆盖或合并已存在的部署目录、不覆盖已有 DSH 存储/全局规则（先备份、询问）。
- 不安装作者私有 MCP、密钥、profile、插件、技能或托盘程序。
- 不手改 10-source、20-md、机器区成品、DSH 快照 JSON；不删除数据来让检查变绿。
- 不把 `50-handoff\installer\*.exe` 提交进 git；不接受来源不明的“修复”或提前格式化磁盘。

## 11. 部署报告（照实填）

| 项 | 填写 |
|:---|:---|
| 部署路径 / 日期 / 执行者 | 实际值 |
| `manifest.csv` 数据行 | 实际数（基线 21）；主题与本数（基线 4 主题 10/6/3/2） |
| 20-md 书稿 / 图片 | 实际数（基线 21 份 / 11,251 张） |
| wiki 页面 | `wiki-lint` 页面数（基线 966）；`kb-search -Build` 页数（基线 940） |
| 索引与图链 | `wiki-index` 条数/领域/分册；`wiki-lint` 错误/告警；全库或抽查图链 `unresolved` |
| 规则版本 | 文件头与 `VERSION` 实际值（基线 3.32） |
| 内容抽查 | 页面名、书名、节号、`#L`、是否一致 |
| 未验证 / 未完成 | 实际列明，不写“应该可以” |

## 12. 卡住怎么办

同一个问题试 1–2 次仍不通就停：报告卡在哪、已核实的原因、两条可选路线及各自代价，由用户选。不要反复重装、硬改数据、覆盖配置、手改索引/JSON、关闭安全软件，也不要把未验证项写成通过。DSH 快照、安装包与官网下载属于可选增强；BM25 与 Markdown 文件仍是可用的最小部署。
