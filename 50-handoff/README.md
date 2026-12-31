# 50-handoff 交接包

> 读者：拿到本仓库或本机交接包的人。部署入口是仓库根 `AGENT-SETUP.md`；本文件只说明 `50-handoff` 的用途、目录、安装与使用、限制和副本维护。基线 2026-12-31。

## 用途

- 收纳作者本机 DSH 层与体积大、不宜放主目录的交接资产：两份全局规则副本、DSH `kb` 旧语义快照、Obsidian 安装器（exe 仅作者本机）。
- 本目录不是知识库正文，也不是当前索引；日常检索不依赖它。当前库为 4 主题 21 本书（流体仿真 10、化工工艺与设备 6、压力容器 3、永磁材料 2）；`30-wiki\pages` 940 个知识页（`kb-search` 940 页，`wiki-lint` 966 页）；`60-illustration` 已删除。首选 `kb-search.ps1`（BM25），见根 `README.md` 与 `AGENT-SETUP.md` §5.3。

## 目录

| 路径 | 作用 | 入 GitHub |
|:---|:---|:---:|
| `README.md` | 本说明：用途、目录、安装使用、限制、副本更新 | 是 |
| `rules/README.md` | 规则副本的用途、安装步骤、限制与同步状态 | 是 |
| `rules/dsh-AGENTS.md` | DSH 全局行为规则副本（§0–§9，91 行 / 8197 B；§0 两处作者路径改写为 `%USERPROFILE%`） | 是 |
| `rules/agents-AGENTS.md` | 文档与公式版式规则副本（73 行 / 5333 B，与当前全局字节一致） | 是 |
| `index/README.md` | 旧快照的日期、范围、恢复、重建与限制 | 是 |
| `index/dsh_library.kb.json` | DSH `kb` 语义库历史快照：2026-11-26 导出，560 文档 / 1896 块 / 256 维 / 10,647,827 B；仅当时 `pages` 快照 | 是（旧快照） |
| `installer/README.md` | 安装器来源、安装步骤、SHA256 校验 | 是 |
| `installer/Obsidian-1.15.1.exe` | Obsidian 1.15.1 Windows x64 安装器，339,406,872 B（约 324 MiB）；仅作者本机存在，未跟踪且被忽略 | 否 |
| `.gitignore` | 排除 `installer/*.exe`、`installer/*.msi` | 是 |

## 安装与使用

- **整体部署**：按 `AGENT-SETUP.md` §3。GitHub ZIP 不含空目录与忽略文件，`00-inbox\`、`10-source\` 需补建；`10-source` 原件 PDF 不随库分发；`20-md` 4 主题 21 份正文与 11,251 张图随库提供（约 1.00 GB）；`90-tool\search-index.json` 不入库，需本地生成。
- **全局规则（可选）**：见 `rules/README.md`。先备份；目标已存在时不要覆盖，把副本内容追加到末尾、一级标题改为 `# 附：……`，条款冲突按更严的执行。规则影响该用户所有项目；非 DSH 用户可作系统提示词或项目规则。
- **DSH 旧语义快照（可选，旧）**：见 `index/README.md`。不要当作当前索引；恢复前备份并接受它只覆盖旧 560 页。
- **Obsidian（可选）**：GitHub 不含 exe；作者本机可用 `installer\Obsidian-1.15.1.exe`，其他接收者从官网下载 Obsidian ≥1.5 的 Windows 版（见 `installer/README.md`）。它只用于图形化阅读，BM25 与 Markdown 不依赖它。仓库不带 `.obsidian` 配置。
- **日常查询**：`kb-search.ps1 -Build` 生成当前 `90-tool\search-index.json`（被忽略；2026-12-31 实测 45,227,392 B，约 43 MiB），再 `-Q "搅拌功率" -Top 5 [-Domain "领域"]`。它只索引 `30-wiki\pages` + `notes`，不索引 `sources`、治理台账或 `20-md`；输出 `[[页名]]` 与 `#L`（wiki 行号）。引用给读者的原文行号须到 `20-md\<主题>\<入库夹>.md` 核对，勿把 wiki 行号当书稿行号。

## 限制

1. **索引快照已过时**：`index\dsh_library.kb.json` 是 2026-11-26 的导出（内含文档 createdAt 2026-11-25），只含当时 `30-wiki\pages` 的 560 个 `kb` 文档 / 1896 块 / 256 维，10,647,827 字节。当前 `kb-search` 覆盖 940 个知识页，快照少 380 页且不含此后改动；它只能作旧语义兜底，不保证兼容当前或未来 DSH。不要手改 JSON；本次审计未重建、未替换该快照。
2. **安装器不在仓库**：`installer\Obsidian-1.15.1.exe` 339,406,872 字节（约 324 MiB），被 `.gitignore` 排除且未跟踪，仅在作者本机存在；GitHub 只提供 `installer\README.md`。
3. **规则是全局规则**：影响该用户所有项目。`rules\dsh-AGENTS.md` §9 的默认输出目录 `D:\Agent Document\Documents`、旧路径 `D:\Documents` 与 `agents-AGENTS.md` §1.6 的 REA 样板属作者环境；接收者按自身环境调整后再启用。仓库根 `AGENTS.md` 是作者本机 git 同步规则，不随包、不发送给接收者。
4. **DSH 不是必需**：不装 DSH 时，Markdown、`kb-search.ps1`（BM25）与 `20-md` 仍可使用；本包不含作者 MCP、密钥、DSH profile、插件或技能。
5. **未实测项**：旧快照在目标 DSH 版本上的恢复、`library_add` 重建的耗时、嵌入费用与当前 DSH 兼容性、Obsidian 1.15.1 的重新安装过程，本次均未实测。

## 来源与同步时间

| 项 | 来源与状态（2026-12-29 核对） |
|:---|:---|
| `rules/agents-AGENTS.md` | 复制当前 `C:\Users\shervon\.agents\AGENTS.md`，字节一致，未改写。 |
| `rules/dsh-AGENTS.md` | 取自当前 `C:\Users\shervon\.dsh\AGENTS.md`（91 行 / 8203 B），仅 §0 两处作者 profile 路径改为 `%USERPROFILE%\...`（91 行 / 8197 B），补齐旧副本缺少的 §9；其余条款一致。 |
| `index/dsh_library.kb.json` | 2026-11-26 14:12:16 +08:00 落盘（最后触及它的提交 `ef67de2`，2026-11-26 14:56:41 +08:00）；内含 `kb` 文档 createdAt 2026-11-25 10:38:49–11:12:13 +08:00。原样保留。 |
| `installer/Obsidian-1.15.1.exe` | 来源 <https://obsidian.md/download>；本机文件 mtime 2026-11-20 15:48:56 +08:00；大小与 SHA256 见 `installer/README.md`，本次仅核对，未运行。 |
| 说明文档 | 2026-12-29 审计同步本文件与 `rules/README.md`、`index/README.md`、`installer/README.md`。 |

## 副本更新方式（维护者）

- **规则副本**（唯一来源是作者本机当前全局文件）：
  1. 把 `C:\Users\shervon\.agents\AGENTS.md` 复制为 `50-handoff\rules\agents-AGENTS.md`，当前无需改写。
  2. 把 `C:\Users\shervon\.dsh\AGENTS.md` 复制为 `50-handoff\rules\dsh-AGENTS.md`，只把 §0 两处作者 profile 路径 `C:\Users\shervon\.agents\AGENTS.md`、`C:\Users\shervon\.dsh\AGENTS.md` 换成 `%USERPROFILE%\.agents\AGENTS.md`、`%USERPROFILE%\.dsh\AGENTS.md`；其余条款（含 §9 本机默认输出路径）保持原文，不增删。
  3. 不把根 `AGENTS.md`、密钥、MCP 配置或作者私有 profile 放入本包；若全局规则新增其他机器专属路径，先与用户确认处理方式，不静默改写。
  4. 写入 UTF-8（无 BOM）、LF；同步更新本文件与 `rules/README.md` 的日期、行数、字节和 SHA256，并运行下方校验。
- **索引快照**：不要手工改 JSON。只有用户明确要求、且在可核验的 DSH 中重新导出后，才替换 `index\dsh_library.kb.json`，并同步更新 `index/README.md` 与根文档中的旧快照表述、日期、统计和 SHA256；否则保持原样并继续标注“旧快照”。
- **安装器**：更新时替换为新版本官方 exe，更新 `installer/README.md` 的文件名、大小、SHA256 与核对日期；exe 始终不入库。

## 校验

```powershell
$H = "D:\Shervon_KnowledgeBase\50-handoff"
Get-Item "$H\index\dsh_library.kb.json","$H\installer\Obsidian-1.15.1.exe" | Select-Object Name,Length
Get-FileHash "$H\index\dsh_library.kb.json","$H\installer\Obsidian-1.15.1.exe","$H\rules\agents-AGENTS.md","$H\rules\dsh-AGENTS.md" -Algorithm SHA256 | Format-Table Hash,Path -AutoSize
```

预期值（2026-12-29）：

| 文件 | 字节 | SHA256 |
|:---|---:|:---|
| `index/dsh_library.kb.json` | 10,647,827 | `2813583901395142C75F172209C5496B318F3B08CC9B2AA1A75BB9A8D6673A9D` |
| `installer/Obsidian-1.15.1.exe` | 339,406,872 | `218C7D30ACC065355CE94719DD996D5E2A2347CDE3811EA5DC29380583F02B58` |
| `rules/agents-AGENTS.md` | 5,333 | `E2B0C1C9C5A14FBDF7FB31FE63A5993E7A5E754E1C6815FD2D838F7F8536B2CF` |
| `rules/dsh-AGENTS.md` | 8,197 | `1FD74F748C72FE45F934420ACB6ED15051F3E325B13D02C4CA6E5297A85EAF3B` |

规则副本与当前全局的逐字校验：

```powershell
$H = "D:\Shervon_KnowledgeBase\50-handoff"
$gA = [IO.File]::ReadAllText('C:\Users\shervon\.agents\AGENTS.md')
$cA = [IO.File]::ReadAllText("$H\rules\agents-AGENTS.md")
"agents identical: $($gA -ceq $cA)"
$gD = [IO.File]::ReadAllText('C:\Users\shervon\.dsh\AGENTS.md')
$want = $gD.Replace('C:\Users\shervon\.agents\AGENTS.md','%USERPROFILE%\.agents\AGENTS.md').Replace('C:\Users\shervon\.dsh\AGENTS.md','%USERPROFILE%\.dsh\AGENTS.md')
$cD = [IO.File]::ReadAllText("$H\rules\dsh-AGENTS.md")
"dsh matches transformed global: $($want -ceq $cD)"
```
