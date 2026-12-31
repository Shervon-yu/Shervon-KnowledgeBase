# B08b 建页报告（§5.5 Appendix: Supported Field Variables）

- 任务：t52；Attempt：`35bb2ba8-38af-4434-aeba-0d6fd12904da`
- 日期：2026-12-31
- 范围：仅 B08 §5.5 的 P-04 补建；按 captain 更正，B28 §42.3/§42.4 由 builder-06（t53）承担，本批不建 B28 页，也不改 B08/B28 原报告。
- 独立报告：`40-scratch/batches/B08b-report.md`（未改 `B08-report.md`、`B28-report.md`）。
- 原文：`20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`。任务给出的上限 #L36775 已越过下一章章首；本页 §5.5 实际内容为 **#L35311-#L36745**（#L36741 起为分页注释与空行，#L36746 起为 Chapter 6），sources 按实际整节覆盖。

## 五列台账

| 节 | 原文行范围 | 判定 | 细读摘要 | 成果去向 |
|---|---|---|---|---|
| §5.5 Appendix: Supported Field Variables | L35311-L36745（1435 行） | 补建 1 个 P-04 查表页 | 全节是四列场变量总表 `Description / Variable / Section / Type`，无定义、公式或单位正文；唯一常注（#L35313-#L35315）限定 `Structure...` 后处理变量只在 solid cell zones 用，做任何相关计算只可含 solid zones。数据区 #L35319-#L36740 共 **1177 行**（Scalar 1124、Vector 53），**53 个 Section 标签**，按 Variable 原文精确去重 1161 个写法；最大组 `Acoustics...` 254 行，其次 `Turbulence...` 89、`Mesh...` 86、`Sensitivities...` 82。代表族含基本流场、湍流/统计、声学、组分/燃烧、多相/DPM/液膜、网格/残差/导数、壁面/敏感性/结构/电池/结冰等。已记录拼写/排版异常：Helicity 行 Variable 与上一行同为 `WallSurfaceTensionForce`；1/3 倍频程 PSD 多频带共用丢小数点的 token；11 行 token 带空格；`Volumefraction`、`AirVelocitymagnitude`、`IceMasscaught` 等大小写异常；MeshSmoothing 三个 token 各重复；UDS/UDM/Runtime DFT 是通用模板。 | `30-wiki/pages/Fluent支持的场变量-附录分类与命名速查.md`（新建，P-04，132 行） |

## 页型与内容组织

- 页型：**P-04 查表页**。`## 查询对象与口径` 给四列读法、Structure 边界、查表顺序与“只给清单，不推定义/单位/上下文”的范围；`## 键值表` 给表头读法表、7 个重要变量族的代表量与出处、**全部 53 个 Section 的条数/起止行/代表 token（含 S/V）索引**；`## 未定项` 列无法由本节闭合的语义与表内异常；`## 相关` 链 4 页。
- 不照抄 1177 行整表；用全量 Section 索引与代表量覆盖整节，保留所有可复用结构与风险边界。
- frontmatter：`type: concept`，标题=文件名；question 以全角问号结尾；description 152 字；`sources: §5.5 lines "#L35311-#L36745"`；4 条 related；`updated: 2026-12-31`。YAML 可解析、12 键顺序与现行页一致。

## 入链与改动范围

仅给两篇既有 B08 §5.1/§5.2 页的 `related` 追加新页，**未改既有正文/来源/其他字段**：

- `30-wiki/pages/Fluent表达式语法与单位校验.md`（§5.1，related 4→5）。
- `30-wiki/pages/Fluent表达式的变量来源与引用语法.md`（§5.2，related 3→4）。
- 新页本身指向两篇 B08 页、`Fluent场变量寄存器派生方法与缩放及标记类型速查`、书页；入链回查共 2 条。

## 校验（最终结果）

1. **源表对账**：脚本解析 #L35311-#L36745 的四列表，与页内 53 组 Section 索引逐项比对——Section 集合无缺/多、53/53；每组条数、起止行、所有代表 token 的拼写与 Type 全一致；索引合计 1177 行=源数据行 1177。家族表 48 个 `token（Type[，行号]）` 引用全部在源表匹配，错误 0。另单独修正过 5 个猜错行号（TurbulenceDissipationRate→#L35555、EffectiveViscosity→#L35597、AcousticPower→#L35664、DPMVelocityMagnitude→#L36233、CellVoltage→#L36128）。
2. **结构与链接**：新页总 132 行、正文 115 行（≤300）；frontmatter 12 键顺序正确；title=文件名；description 152≤200；related 4≥2；正文与 related 的 wikilink 全部可解析（书页按 `sources/` 存在）；2 篇被改页字段/链接均有效。
3. **唯一性与清洁**：全库 2087 页 2087 条 question 扫描，新页无重复；正文无 TODO/TBD/FIXME/待补/XXX 占位符。首次内联校验在遍历无关页时因测试脚本的 frontmatter 正则过严报 AttributeError（非目标页问题）；改为逐页扫描 question、目标页严格解析后复跑全绿。

## 未定项与边界

- Structure/Structural Model 后处理变量只在 solid cell zones 可用；作任何计算只应包括 solid zones（#L35313-#L35315）。
- `Helicity`（#L36553）疑似串行/错位，附录没有给出它可靠的独立 token，不能直接沿用该行。
- 1/3 倍频程 PSD 多个频带共用丢小数点的 token（如 `...at125Hz` 对应 1.25/12.5/125 Hz；`...at315Hz` 对应 3.15/31.5/315 Hz），无法从本附录得到唯一频带写法。
- 11 行带空格 token 与若干大小写异常是否可直接输入、是否为 OCR/排版噪声，节内未说明；本页按原文照录，不擅自规范化。
- `UDS`/`UDSDiff`/`UDM` 的索引占位与 Runtime DFT 的 `<quantity>`、`<#>` 模板参数值不在本节；变量定义、方向/单位、启用条件和表达式上下文需回到对应模型章节或 §5.1–§5.2、寄存器页查读。
