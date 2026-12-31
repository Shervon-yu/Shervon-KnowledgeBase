# 50-handoff/index：DSH `kb` 旧语义库快照

> 结论：`dsh_library.kb.json` 是 **2026-11-26 导出的旧快照**，仅含当时 `30-wiki\pages` 的 560 个 `kb` 文档；早于 2026-12-31 的当前 940 个知识页与 4 主题迁移。它不是当前索引，不要当作最新，也不要手改 JSON。本次审计未修改该文件。

## 文件事实（2026-12-29 只读核实）

| 项 | 值 |
|:---|:---|
| 文件 | `50-handoff/index/dsh_library.kb.json` |
| 大小 / SHA256 | 10,647,827 字节；`2813583901395142C75F172209C5496B318F3B08CC9B2AA1A75BB9A8D6673A9D` |
| 落盘时间 | 2026-11-26 14:12:16 +08:00（文件 mtime/ctime）；最后涉及该文件的提交 `ef67de2`，2026-11-26 14:56:41 +08:00 |
| 内含文档时间 | `documents` 的 createdAt：2026-11-25 10:38:49–11:12:13 +08:00 |
| 格式 | DSH `library` 存储：`unit.name=dsh_library`、`version=1`；表为 `documents`、`chunks`、`purges` |
| 范围 | 仅 `library=kb` 的 560 个文档；文档名全部为 `D:\Shervon_KnowledgeBase\30-wiki\pages\<页名>.md`；不含 `sources`、`openq`、`notes`、`20-md`、其他 library、MCP 或会话 |
| 向量 | 1,896 个块，全部 256 维；`purges=0` |
| 与当前对照 | 2026-12-31 基线：`kb-search -Build` 索引 `pages` + `notes` = 940 页；`wiki-lint` 966 页；书库为 4 主题 21 本。快照比当前少 380 个知识页，且不包含此后页面内容改动 |

## 当前首选：BM25（不依赖 DSH）

```powershell
$S = "D:\Shervon_KnowledgeBase\90-tool\scripts"
powershell -NoProfile -ExecutionPolicy Bypass -File "$S\kb-search.ps1" -Build
powershell -NoProfile -ExecutionPolicy Bypass -File "$S\kb-search.ps1" -Q "搅拌功率" -Top 5
# 可加 -Domain "领域"
```

`kb-search.ps1 -Build` 从当前 wiki 生成 `90-tool\search-index.json`（`.gitignore` 排除，不入库；2026-12-31 实测 45,227,392 B，约 43 MiB），再执行查询。只索引 `30-wiki\pages` 与 `notes`（当前 940 页），不索引 `sources`、治理台账、`20-md`；输出 `[[页名]]`、分数与 `#L` 命中行（wiki 行号）。wiki 页面更新后重新 `-Build`。这是无 DSH 也能用的检索入口，旧快照不影响它。

## 恢复旧快照（可选；沿用作者原说明，本次未在当前 DSH 重测）

正常安装 DSH 不会提供 `%USERPROFILE%\.dsh\storages\dsh_library.json`；没有该存储时，`library_search` 没有本库结果，但 BM25 不受影响。想试用 2026-11-26 的旧语义快照时：

1. 完全退出 DSH。先确认 `%USERPROFILE%\.dsh\storages\` 是你所用 DSH 版本的存储目录（原说明为 `version=1` 的 DSH 存储路径；新版本位置或格式可能不同）。
2. 若目标 `dsh_library.json` 已存在，先备份为 `.bak` 或带日期的备份文件名，不要覆盖旧备份。此操作会**整体替换**该存储文件；若你已有其他 library，先备份并自行判断是否放弃它们，**不要**把快照与其他库合并或手工拼接 JSON。
3. 复制快照覆盖目标：

```powershell
$src = "D:\Shervon_KnowledgeBase\50-handoff\index\dsh_library.kb.json"
$dst = "$env:USERPROFILE\.dsh\storages\dsh_library.json"
if (Test-Path $dst) { Copy-Item $dst "$dst.bak" }
Copy-Item $src $dst
```

4. 启动 DSH，尝试 `library_search(library="kb", query="搅拌功率")`。若报错或空结果，用备份还原 `.bak`，改用 BM25 或重建。命中只说明该旧库至少可读，不代表包含当前 940 页。本次审计未运行 DSH，兼容性未验证。

## 重建当前语义库（目标机可选；本次未执行）

- 想让 DSH 语义检索覆盖当前页面，应新建干净的 `kb` 库后重建，而不是修改旧 JSON。先备份现有 DSH 存储；清空/替换库的方法以你使用的 DSH 版本为准（本次未验证）。
- 让 DSH agent 对当前 `30-wiki\pages\*.md`（2026-12-31 基线 940 个知识页）**逐个**调用 `library_add`（`library="kb"`）；若希望 `notes` 的经验页也可语义检索，再一并加入（当前 `notes` 为空）。只覆盖部分页面不是全量索引。
- 重建由 DSH 自动分块并生成 embedding；分块边界与排序不保证与旧快照逐字一致，只要覆盖当前全部页面即可。耗时与嵌入费用未实测。
- 重建后以新库为准，不再恢复旧快照；在本目录只有用户明确要求且完成可核验的新导出后，才替换 `dsh_library.kb.json`。

## 限制

- 旧快照只代表 2026-11-25 内容生成的 560 个页面（2026-11-26 落盘），当前知识页为 940 个，且 4 主题迁移与 wiki 修订发生在其后；旧快照会漏新页、可能返回旧内容，只能作旧语义兜底。
- 存储为 DSH 私有 `version=1` 格式，不保证当前或未来 DSH 可读；不要手改 JSON。
- 文档路径写死为 `D:\Shervon_KnowledgeBase\30-wiki\pages\...`；换盘符或改路径后展示会不符，重建前应按 `AGENT-SETUP.md` §2 固定路径或同步脚本/库路径。
- 只含 `kb` 的 pages 文档；不含 `magverify`、其他 library、MCP 或会话记录。
- 本快照的大小、SHA256、mtime/ctime 在本次审计前后保持不变；旧快照恢复与重建流程的当前可用性未实测。
