# B05 细读建页报告（§5.1、§6.1、§6.2、§6.3）— B 粒度返工

- 任务：t35 [B05 返工]（原建页任务 t3）
- Attempt：`c7558dc3-9102-4aa2-b74b-ce0b5f21275a`
- 日期：2026-12-31
- 范围：`40-scratch/batches/B05.json`，4 节，2505 行
- 返工依据：用户 2026-12-31 对 B 粒度裁决；现行 rules-page 的 P-01～P-05 页型口径（多结论页拆分/改型，保留原文事实、数字与适用条件，不改 rules-page、不改其他批次页面）

## 台账

| 节 | 原文行范围 | 行数 | 处置 | 返工后成果 |
|---|---|---:|---|---|
| §5.1 2D Meshing Workflow | L17739-L18146 | 408 | 建页（返工） | 8 页：边连通性 P-04、导入格式/平台/路由 P-04、CAD 输入单位选择 P-01、求解器自动米制缩放 P-01、曲率/邻近默认参数 P-04、局部尺寸添加与追补流程 P-02、表面网格生成限制 P-04、2D 专用导出 P-01。 |
| §6.1 Improving the Mesh | L18157-L18924 | 768 | 建页（返工） | 11 页：Laplace P-04、Skewness-Based P-04、Sliver 手动改善 P-04、Improve 接受准则 P-01、AutoNodeMove P-04、Hexcore Cavity P-04、Domains P-01、Clear/Reset P-01、网格检查判据 P-04、网格检查异常分诊 P-03、Check Quality P-04。 |
| §6.2 Examining the Mesh | L18925-L19563 | 639 | 建页（返工） | 1 页：框选方向决定包含/接触 P-04；其余为显示选项/字段罗列，未单建页。 |
| §6.3 Determining Mesh Quality | L19564-L20253 | 690 | 建页（返工） | 20 页：表面质量限制 P-04、正交质量分级 P-04、增强正交质量 P-01、偏斜度等体积/等角/分级 3 页、EdgeRatio/AspectRatio 边长法/AspectRatio 质心法 3 页、Squish P-01、ICEM CFD 0–2 换算 P-01、ICEM CFD 单元底层指标 P-04、Ortho Skew 单元/面/Rapid Octree 3 页、边界单元质量 P-01、表面诊断 P-04、Report Mesh Size P-04、Size Change P-01、Dihedral Angle P-01。 |

## 页型统计与旧→新映射

| 页型 | 页数 |
|---|---:|
| P-01 单点断言页 | 20 |
| P-02 流程步骤页 | 1 |
| P-03 故障分诊页 | 1 |
| P-04 查表页 | 18 |
| P-05 候选选型页 | 0 |
| 合计 | 40 |

初版 29 页 → 返工后 40 页：保留原文件名 23 页（内容按页型改写/收束或补链），删除旧页 6 页，新建 17 页（其中 15 页来自由旧页拆分，2 页为初版未单建内容的补建）。

### 旧页逐页映射（初版 29 页）

| # | 初版页 | 处置 | 返工后页（实际页型） |
|---:|---|---|---|
| 1 | `Fluent2D网格工作流-边连通性着色规则.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 2 | `Fluent2D网格导入-格式平台与路由限制.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 3 | `Fluent2D网格工作流-CAD单位选择与求解器米制缩放.md` | 删除旧页，拆 2 页 | `Fluent2D网格工作流-CAD单位选择原则.md`（P-01）；`Fluent2D网格工作流-求解器自动米制缩放.md`（P-01） |
| 4 | `Fluent2D网格尺寸控制-曲率与邻近默认参数.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 5 | `Fluent2D局部尺寸-添加时机限制.md` | 删除旧页，改为流程页 | `Fluent2D局部尺寸-添加与生成表面网格后的追加流程.md`（P-02） |
| 6 | `Fluent表面网格生成-几何投影与多线程互斥.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 7 | `Fluent2D网格导出-2D求解器专用且不可回读.md` | 保留文件名，收束为 P-01 | 同页（P-01） |
| 8 | `FluentLaplace节点平滑-松弛因子与缠线风险.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 9 | `FluentSkewness-Based节点平滑-适用网格与停止判据.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 10 | `Fluent四面体Sliver手动改善-默认阈值.md` | 保留文件名，改 P-04 | 同页（P-04，保留图 6.3） |
| 11 | `FluentImprove网格-修改接受准则.md` | 保留文件名，收束为 P-01 | 同页（P-01） |
| 12 | `FluentAutoNodeMove-两种模式默认重复次数.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 13 | `FluentHexcoreCavity重划-不支持情形与弃用.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 14 | `FluentDomains-网格报告与清除仅活动域.md` | 保留文件名，收束为 P-01 | 同页（P-01） |
| 15 | `Fluent网格检查-负体积零面积与右手系判据.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 16 | `FluentCheckQuality-默认指标与详细级别.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 17 | `Fluent网格显示-框选方向决定包含与接触.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 18 | `Fluent表面网格质量-偏斜度与金字塔底面长宽比判据.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 19 | `Fluent正交质量-分级表与增强定义.md` | 删除旧页，拆 2 页 | `Fluent正交质量-分级表与简化关系.md`（P-04）；`Fluent增强正交质量-综合度量与启用要求.md`（P-01） |
| 20 | `Fluent网格偏斜度-等体积与等角定义公式及分级表.md` | 删除旧页，拆 3 页 | `Fluent网格偏斜度-等体积公式与适用单元.md`（P-01）；`Fluent网格偏斜度-等角偏差公式与适用单元.md`（P-01）；`Fluent网格偏斜度-取值分级速查.md`（P-04） |
| 21 | `Fluent网格长宽比-EdgeRatio-AspectRatio与FluentAspectRatio.md` | 删除旧页，拆 3 页 | `FluentEdgeRatio-定义与适用单元.md`（P-01）；`FluentAspectRatio-边长度比定义与适用单元.md`（P-01）；`FluentAspectRatio-质心距离法与单位立方体1732.md`（P-01，保留图 6.22） |
| 22 | `FluentSquish-面与单元定义公式.md` | 保留文件名，收束为 P-01 | 同页（P-01） |
| 23 | `FluentICEMCFD质量-0至2取值与换算.md` | 保留文件名收束为 P-01；另拆出底层指标页 | 同页（P-01）；`FluentICEMCFD质量-单元类型底层指标速查.md`（P-04） |
| 24 | `FluentOrthoSkew-单元与面公式及边界忽略规则.md` | 删除旧页，拆 3 页 | `FluentOrthoSkew-单元定义公式与边界规则.md`（P-01）；`FluentOrthoSkew-面定义公式.md`（P-01，保留图 6.21）；`FluentRapidOctree-默认质量度量OrthoSkew.md`（P-01） |
| 25 | `Fluent边界单元质量-四面体最大偏斜度下界.md` | 保留文件名，收束为 P-01 | 同页（P-01） |
| 26 | `Fluent表面网格诊断-并行与体网格后不可用.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 27 | `FluentReportMeshSize-网格规模统计与ReportNumberMeshed.md` | 保留文件名，改 P-04 | 同页（P-04） |
| 28 | `Fluent网格尺寸变化-SizeChange定义.md` | 保留文件名，收束为 P-01 | 同页（P-01） |
| 29 | `Fluent二面角-仅适用面且范围0到180.md` | 保留文件名，收束为 P-01 | 同页（P-01） |

### 删除的旧页（6 页）

1. `Fluent2D网格工作流-CAD单位选择与求解器米制缩放.md`（→ 第 3 行两页）
2. `Fluent2D局部尺寸-添加时机限制.md`（→ P-02 流程页）
3. `Fluent正交质量-分级表与增强定义.md`（→ 第 19 行两页）
4. `Fluent网格偏斜度-等体积与等角定义公式及分级表.md`（→ 第 20 行三页）
5. `Fluent网格长宽比-EdgeRatio-AspectRatio与FluentAspectRatio.md`（→ 第 21 行三页）
6. `FluentOrthoSkew-单元与面公式及边界忽略规则.md`（→ 第 24 行三页）

### 补建的新页（2 页，非旧页直接拆分）

- `Fluent网格清除-Clear与Reset删除范围.md`（P-01）：§6.1 正文中 Clear/Reset 删除范围，初版未建。
- `Fluent网格检查异常-分诊与Repair处置.md`（P-03）：按入口症状→分支→处置组织 §6.9.1–§6.9.2 的 Mesh Check 异常与 Repair；sources 同时挂 §6.1 整节 `#L18157-#L18924` 以满足 B05 追溯。

## 建页要点（事实保留口径）

- 公式页均按「符号式 / 文字式」三列表格成对给出，并保留变量定义、编号与原文 OCR/范围异常说明：Squish 式 6.3、Ortho Skew 单元式 6.5/6.6、面式 6.7、Size Change 定义式、偏斜度两式。
- 旧 Ortho Skew 单页内的三组独立结论（单元规则/面公式/Rapid Octree 默认切换）拆为 3 个单点 P-01；单元页保留普通单元、pyramid 汇总与边界/internal wall/parent-child 三类规则；面页保留图 6.21；Rapid Octree 页仅陈述默认改为 ortho skew，不外推其他 mesher。
- 旧正交质量页拆为「分级表与简化关系」P-04 与「增强正交质量」P-01；后者保留范围 −1 到 1 与表 6.2 仅 0–1 档的矛盾提示。
- 旧 ICEM CFD 页保留 `Fluent 报告值 = 1 − ANSYS ICEM CFD 原生质量`、只适用于 cells、0/1/2 对应原生 1/0/−1 及 >1 无效的判据；底层指标页按单元类型列 Tetra（skewness）、Hexa（Determinant/Max Orthogls/Max Warpgls）、Pyramid（Determinant）、Prism（Determinant 与 Warp 取小），并注明六面体归一化细节原文未给。
- 长宽比页拆成 Edge Ratio、Aspect Ratio 边长法、Fluent Aspect Ratio 质心距离法三页，保留单位立方体 1.732 示例与图 6.22；偏斜度拆为等体积 P-01、等角偏差 P-01、分级表 P-04 三页。
- 旧 2D 局部尺寸时机页改为「添加与生成表面网格后的追加」流程 P-02：按前提→步骤→完成判据/注意组织，保留追加时机限制。

## 页型提案

本批按现行 rules-page 已定义的页型落地：P-01 20 页、P-02 1 页、P-03 1 页、P-04 18 页，未使用 P-05。原初版报告的 T-01「引导式操作流程页」与 T-02「诊断分诊页」已分别由 P-02、P-03 承载，不再另提新页型。

## 待决问题

1. §6.3.3.4 Warp（式 6.4）：变量说明 L20042、L20044 缺符号，无法核实文字式对应关系，未建 Warp 页；Hexa/Prism 的底层 Warp 已记入 ICEM CFD 底层指标页。
2. 增强正交质量范围写 −1 到 1（L19908），表 6.2 仅列 0–1 档，负值如何分级未说明；已在增强正交质量页保留矛盾提示。
3. 式 6.1 L19968 分子 OCR 为 `Optim`、分母为 `optimal`，大小写/拼写不一致；偏斜度公式页原样保留并标注。
4. 图 6.20 为整页扫描 `整页图-p572_379.jpg`，未引用；图 6.3、6.21、6.22 已引用且本地图片存在。
5. §6.2 多数为网格显示选项/字段罗列，仅以框选方向建 1 个 P-04 页，其余未单建。
6. 旧页 `Fluent网格质量评价指标` 来源为另一处 §6.2（Mesh Requirements L37057-L37188，求解器侧），与本批行段不同且内容不冲突；未修改该旧页。
7. 书页 `Ansys Fluent User's Guide` 尚待总管建立；本批 40 页所有 `[[...]]` 中，除指向该同一书页的 80 条外，其余链接无缺失。
8. `Fluent网格检查异常-分诊与Repair处置` 的实际内容来源是 §6.9.1–§6.9.2（L39524-L39667），为满足 B05 §6.1 整节覆盖另挂 §6.1 整节行段；未改 §6.9 原始正文。
9. 本次仅 B05 本批 40 页及本报告，不改其他批次页面、不改 rules-page；未运行 wiki-lint / wiki-index、未提交 Git。

## 验证（只读脚本，最终一次）

- 范围：`40-scratch/batches/B05.json` 4 节均已逐节读完；返工后仅本批 40 页与 B05-report.md 写入。
- 页存在：40/40 存在；6 个旧页文件名均不存在（删除成功）。
- frontmatter：12 键且顺序为 `type,title,question,description,aliases,domain,status,confidence,sources,related,supersedes,updated`，无错误。
- 命名/去重：title 与文件名一致；question 全角问号结尾；全库 1927 页重复 question 0。
- description ≤200 字：通过；每页行数 45–70（≤300）：通过。
- related：每页 ≥2：通过。
- sources 整节范围：§5.1 8 页均含 `#L17739-#L18146`；§6.1 11 页均含 `#L18157-#L18924`；§6.2 1 页含 `#L18925-#L19563`；§6.3 20 页均含 `#L19564-#L20253`：通过。
- 链接：B05 40 页 wikilink 共 80 条指向待建书页 `Ansys Fluent User's Guide`；其余目标全部存在，0 条断链。
- 图片：3 处引用（图 6.3/6.21/6.22）本地路径均存在。
- `python -` 内联校验输出：`checked_pages 40 all_pages 1927 line_range 45 70 errors 0`。
- 未运行：wiki-lint、wiki-index、Git 暂存/提交/推送、其他批次验收。

## 统计

- 读：4 节，2505 行。
- 最终页面：40 页（P-01 20、P-02 1、P-03 1、P-04 18）。
- 初版 29 页 → 保留文件名 23、删除 6、新建 17。
- 未建节：0。
- 新页型提案：0（沿用现行 P-01～P-04）。
- 待决问题：9 条。

## 实际写入路径

- 报告：`D:\Shervon_KnowledgeBase\40-scratch\batches\B05-report.md`
- 页面目录：`D:\Shervon_KnowledgeBase\30-wiki\pages\`

最终 40 页（按节）：

```
# §5.1（8）
Fluent2D网格工作流-边连通性着色规则.md
Fluent2D网格导入-格式平台与路由限制.md
Fluent2D网格工作流-CAD单位选择原则.md
Fluent2D网格工作流-求解器自动米制缩放.md
Fluent2D网格尺寸控制-曲率与邻近默认参数.md
Fluent2D局部尺寸-添加与生成表面网格后的追加流程.md
Fluent表面网格生成-几何投影与多线程互斥.md
Fluent2D网格导出-2D求解器专用且不可回读.md
# §6.1（11）
FluentLaplace节点平滑-松弛因子与缠线风险.md
FluentSkewness-Based节点平滑-适用网格与停止判据.md
Fluent四面体Sliver手动改善-默认阈值.md
FluentImprove网格-修改接受准则.md
FluentAutoNodeMove-两种模式默认重复次数.md
FluentHexcoreCavity重划-不支持情形与弃用.md
FluentDomains-网格报告与清除仅活动域.md
Fluent网格清除-Clear与Reset删除范围.md
Fluent网格检查-负体积零面积与右手系判据.md
Fluent网格检查异常-分诊与Repair处置.md
FluentCheckQuality-默认指标与详细级别.md
# §6.2（1）
Fluent网格显示-框选方向决定包含与接触.md
# §6.3（20）
Fluent表面网格质量-偏斜度与金字塔底面长宽比判据.md
Fluent正交质量-分级表与简化关系.md
Fluent增强正交质量-综合度量与启用要求.md
Fluent网格偏斜度-等体积公式与适用单元.md
Fluent网格偏斜度-等角偏差公式与适用单元.md
Fluent网格偏斜度-取值分级速查.md
FluentEdgeRatio-定义与适用单元.md
FluentAspectRatio-边长度比定义与适用单元.md
FluentAspectRatio-质心距离法与单位立方体1732.md
FluentSquish-面与单元定义公式.md
FluentICEMCFD质量-0至2取值与换算.md
FluentICEMCFD质量-单元类型底层指标速查.md
FluentOrthoSkew-单元定义公式与边界规则.md
FluentOrthoSkew-面定义公式.md
FluentRapidOctree-默认质量度量OrthoSkew.md
Fluent边界单元质量-四面体最大偏斜度下界.md
Fluent表面网格诊断-并行与体网格后不可用.md
FluentReportMeshSize-网格规模统计与ReportNumberMeshed.md
Fluent网格尺寸变化-SizeChange定义.md
Fluent二面角-仅适用面且范围0到180.md
```

删除的 6 页（不再存在于 `30-wiki\pages`）：

```
Fluent2D网格工作流-CAD单位选择与求解器米制缩放.md
Fluent2D局部尺寸-添加时机限制.md
Fluent正交质量-分级表与增强定义.md
Fluent网格偏斜度-等体积与等角定义公式及分级表.md
Fluent网格长宽比-EdgeRatio-AspectRatio与FluentAspectRatio.md
FluentOrthoSkew-单元与面公式及边界忽略规则.md
```
