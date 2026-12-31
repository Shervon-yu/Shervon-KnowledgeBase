# Shervon 知识库

工程文献知识库：原件 → 可检索正文 → 可复核 wiki；结论落到 `《书名》§节号（#L行号）`。现状 2026-12-31，书目以 `30-wiki\manifest.csv` 为准。

## 目录

| 路径 | 内容 |
|:---|:---|
| `00-inbox\` | 待入库：书目数量不设上限，每本书/资料一个入库夹（人投放） |
| `10-source\` | 21 本书 PDF，4 主题分组，约 1.03 GB；不入库 |
| `20-md\` | 21 份正文 md + 11,251 张图，4 主题分组，约 1.00 GB；空 `_quarantine\`；仅入库脚本写 |
| `30-wiki\` | 知识页、书页、openq、notes（空）、索引、图索引、清单；机器区脚本生成，人写区仅 LLM 写 |
| `40-scratch\` | 草稿、解析缓存、备份、一次性脚本、临时；不作正式仓库 |
| `50-handoff\` | 交接包：全局规则副本、DSH kb 旧快照、Obsidian 安装包（exe 不入库） |
| `70-workdocs\` | 真实工程项目中间文档（`<YYYY-MM-DD>_<主题>.md`）；用户或按当次请求写，不自动写 |
| `90-tool\` | 规则、提示词、`schema.md`、`taxonomy.md`、17 个脚本、`VERSION`、`search-index.json`（忽略） |

无 `60-illustration\`（已删除）；根层不放书稿/图片。根文档：`README.md`、`kb-blueprint.md`（架构）、`AGENT-SETUP.md`（接收者部署）、`AGENTS.md`（仅作者本机同步、不入库）。

## 书库与正文

4 主题 21 本：**流体仿真 10**、**化工工艺与设备 6**、**压力容器 3**、**永磁材料 2**（完整书目见 manifest）。每本三处同主题：

- `10-source\<主题>\<入库夹>\`：原件 PDF；
- `20-md\<主题>\<入库夹>.md`：带页码锚点的正文，不得手改；
- `20-md\<主题>\<入库夹>---图片\`：裁剪图，正文全用相对链接。

`manifest.csv` 记 21 本的 `topic`、`md`、`src` 与元数据；11,251 条图链零缺失、无跨主题。正文 md 不再平铺在 `20-md` 根层。

## 30-wiki

- **人写区（仅 LLM 写）**：`pages\` 940 个知识页（936 个 concept、4 个 entity）、`sources\` 21 个书页（章节地图+解析台账）、`openq\` 4 个冲突/缺口、`notes\` 经验区（空；`note`/`howto` 落此）。无 `comparisons\`、`howto\` 独立目录；跨书对比写 `openq\` 或 `pages\`。
- **机器区（不改成品）**：`catalog.ps1` 维护 `manifest.csv`/`catalog.md`/`todo.md`；`wiki-index.ps1` 生成 `index.md`+`index\`（8 领域、16 分册）；`figure-index.py` 生成 `figures\` 21 个图索引；`wiki-lint.ps1` 生成 `_lint.md`。
- **治理文件**：`未完成建页书目台账.md`（9 本未完成 = 8 本零页 + Ansys Fluent User's Guide 部分）被 index 计入 pages 分区，但不被 `kb-search` 索引，不是可检索知识页；`glossary.md` 唯一译名；`log.md` 只追加。

口径：`wiki-lint` 966 页 = pages 940 + sources 21 + openq 4 + 台账 1；`kb-search -Build` 只索引 pages+notes = 940 页。当前 lint 错误 0、告警 0。

## 检索

`kb-search.ps1`（BM25，中文二元组+英文词）只索引 `pages`+`notes`，输出 `[[页名]]`、分数、`#L` 命中行（wiki 行号），再 `read` 页面。`sources`、治理台账、`20-md` 不在索引内，直接读或 `grep`；引用原文行号须到对应 `20-md\<主题>\<入库夹>.md` 核对。DSH `library_search` 是可选语义兜底；`50-handoff\index\dsh_library.kb.json` 是 2026-11-26 的 560 文档旧快照，早于当前 940 页，且为 DSH 私有格式。

```powershell
$S = "D:\Shervon_KnowledgeBase\90-tool\scripts"
powershell -NoProfile -ExecutionPolicy Bypass -File "$S\kb-search.ps1" -Build
powershell -NoProfile -ExecutionPolicy Bypass -File "$S\kb-search.ps1" -Q "搅拌功率" -Top 5
# 可加 -Domain "搅拌与混合设备"；首条基线 [[搅拌功率计算]]
```

合格答案 = 书名 + 节号 + `#L`；先列**库中依据**再列**我的判断**；查不到写「库里没有」，不用常识补。

## 入库

入库书目数量不设上限；`00-inbox\<入库夹>\` 放材料（每本书/资料一个入库夹，可一次放多本；执行者先归拢散文件，`ingest.ps1` 只扫子文件夹）。完整流程只认 `prompt-dsh.md`（DSH）或 `prompt.md`（外部 agent）：

- 已有主题时 `-Topic "<主题>"` 必填（旧别名 `-Layer` 可用）；缺失/无效 exit 2 并列出可用主题，不静默平铺。跨主题批次按主题分组，用 `-Book "<入库夹名>"`（可逗号分隔多个）指定本次处理的入库夹；不传则处理全部非 `_` 文件夹（仅适合同主题批次）。脚本不自动建夹或建主题，新主题按 `rules.md` §4。
- 必见 `验收通过`、`标题体检：OK`、`SELFCHECK ... unresolved=0`；再跑 `coverage.py -Book "<入库夹名>" --strict` 与 `--judged --strict`、`figure-index.py -Book "<入库夹名>"`、`wiki-index.ps1`、`wiki-lint.ps1`。
- 入库不设费用锁，不设预算、token 或耗时上限；禁止项以 `prompt-dsh.md`、`AGENTS.wiki.md` 为准。

## 规则与同步

当前 `VERSION` **3.32**：`rules.md` v3.32、`AGENTS.wiki.md` v2.0、`schema.md` v1.4、`rules-page.md` v0.4、`taxonomy.md` v3.0、`prompt-dsh.md` v3.8、`prompt.md` v2.1；以 `VERSION`、文件头与 `CHANGELOG.md` 为准。本机同步、禁止 `git add -A`、推送验收与例外全在根 `AGENTS.md`；`10-source\`、`.obsidian\`、`90-tool\search-index.json`、`50-handoff\installer\*.exe` 不入库。

## 常见问题

- 禁止运行脚本：用 `-ExecutionPolicy Bypass`；`.ps1` 必须 UTF-8 带 BOM。
- `kb-search` 无结果先 `-Build`；新页没进索引跑 `wiki-index.ps1`；入库报锁确认无入库进程后删 `40-scratch\.ingest.lock`。
- 图链：`check-links.ps1 -Md "20-md\<主题>\<入库夹>.md"`。重解析会换行号：先保备 `40-scratch\_acl\rebuild-*` 再 `refs-remap.py dry|apply`；无旧备份时 dry exit 1（当前无备份）。
- 已知残留：`manifest.csv` 的 `sha256` 列是历史值，与部分现有 PDF/MD 字节不符，不作唯一完整性依据。
