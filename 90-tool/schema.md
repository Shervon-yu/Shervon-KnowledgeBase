# 90-tool\schema.md —— 页面契约（机器可读）

> 版本：v1.4（2026-12-29）｜ `wiki-lint.ps1` 第 0 项读 §1；模板见 `AGENTS.wiki.md` §3；冲突取更严。

## 1. 字段表（行序 = 字段序，不得增删调序）

必填：`all` 全部 ｜ `except:openq` 除 openq ｜ `notes` 仅 `notes\` ｜ `openq` 仅 openq ｜ `optional` 选填。枚举用 `/` 分隔，不写竖线。

| 序 | 字段 | 类型 | 必填 | 枚举或约束 | 说明 |
|:--|:--|:--|:--|:--|:--|
| 1 | type | enum | all | concept/entity/source/howto/note/openq | 与目录一致，见§2 |
| 2 | title | text | all | 非空；= 文件名 = 正名 | 取自 glossary |
| 3 | question | text | all | 以 ？ 或 ? 结尾；全库唯一 | 一个疑问句 |
| 4 | description | text | notes | ≤200 字；不复制标题 | 回答什么、给什么数 |
| 5 | aliases | list | optional | 行内 [a, b] 或 YAML 列表 | 等价写法 |
| 6 | domain | text | all | 领域名须在 glossary 登记 | 领域路由 |
| 7 | status | enum | all | draft/stable/superseded/open | openq 固定 open |
| 8 | confidence | enum | except:openq | high/medium/low | low 须首段说明 |
| 9 | opened | date | openq | yyyy-mm-dd | 替代 updated |
| 10 | sources | block | all | book/section/lines 三行块 | 不用行内写法 |
| 11 | related | list | optional | [[页名]] 列表 | 相关页 |
| 12 | supersedes | list | optional | [[页名]]；链 ≤3 级 | 旧页留档并标 superseded |
| 13 | updated | date | except:openq | yyyy-mm-dd | notes 超 90 天告警 |

## 2. type 与目录

| type | 目录 | 区 | 说明 |
|:--|:--|:--|:--|
| concept | pages | 资料区 | 概念、机理、公式、参数、边界 |
| entity | pages | 资料区 | 设备结构、零件、型式 |
| source | sources | — | 每书 1 页章节地图 + 台账 |
| howto | notes | 经验区 | 项目复盘 |
| note | notes | 经验区 | 会话结晶（四字段） |
| openq | openq | — | 冲突与缺口 |

口径差异有据可判进 `pages\` 多源页，否则进 `openq\`；`comparisons\` 与 `comparison` 类型已撤销。

## 3. 两区规格

- pages（资料区）：书、规范、论文等经 ingest 编译；永久有效、无年龄告警；`supersedes` 只指同区新页；`confidence` 按来源权威给 high/medium。
- notes（经验区）：会话问答与项目实操结论；`updated` 必填，超 90 天告警；`supersedes` 可指同区页或 pages 页；`confidence` 默认 medium，会话推导 ≤medium。

## 4. 非字段硬约束

- 单页 ≤300 行；`index.md`、`index\index-<领域>-<section>.md` 不设上限。
- 每页被其他页入链 ≥2（自链接不计）；文件名 = `title`，禁用 `\ / : * ? " < > |`。
- `sources` 块状三行；行内写法判无来源。
- 表格内公式用 `$...$`，禁裸竖线（用 `\vert`/`\lvert x\rvert`/`\left\vert`），禁 `\begin{array}` 伪造合并（改 `rowspan`/`colspan` 或拆行列）。
- 新建 `.ps1` 带 UTF-8 BOM；含中文用 write 工具落盘，不用 PS 5.1 `Out-File`/here-string 写中文。

## 5. lint 项号与判据

| 项 | 判据 |
|:--|:--|
| 0 | 字段序、必填、枚举与 §1 一致；description ≤200 字 |
| 1 | 死链：`[[...]]`/`![](...)` 指向不存在的页或文件 |
| 2 | 孤儿页：其他页入链 <2 |
| 3 | 无来源：`sources` 为空（openq 除外） |
| 4 | 超长页：>300 行（index 文件除外） |
| 5 | 同义重复：两页 `title` 相同（别名相同不判错） |
| 6 | 过期断言被引用：superseded 页仍被他页引用 |
| 7 | index 漂移：页无 index 链接，或 index 链接无页 |
| 8 | 图无转述：图链接后无文字说明 |
| 9 | 别名遮蔽页名：aliases 命中另一页文件名 |
| 10 | question 空、非疑问句或全库重复 |
| 11 | `notes\` 的 `updated` 超 90 天：只告警，不计错 |

依据 `rules.md` §12–§16、`AGENTS.wiki.md` §2–§6；报告由 `wiki-lint.ps1` 写 `30-wiki\_lint.md`；0–10 计错，11 计告警。
