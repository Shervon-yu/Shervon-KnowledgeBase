---
type: concept
title: Fluent网格检查异常-分诊与Repair处置
question: Fluent 求解模式 Mesh Check 报负体积、零/极小面积、左手面、节点顺序问题、重复影节点或劣质单元时，各怎样定位并用 Repair/improve 处置？
description: 依据 §6.9.2：Repair 尝试修节点顺序、面手性/非凸、过小/不存在面与劣质单元；默认只调内部节点；还可分支用 repair-face-node-order、repair-face-handedness、repair-periodic、improve-quality，并用 Mark Poor Elements 定位。
aliases: [Repair mesh, report-poor-elements, repair-face-node-order, repair-face-handedness, repair-periodic, Mark Poor Elements]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1（网格改进；B05 节级覆盖）
    lines: "#L18157-#L18924"
  - book: Ansys Fluent User's Guide
    section: §6.9
    lines: "#L39524-#L39667"
  - book: Ansys Fluent User's Guide
    section: §6.9.1（检查报告）
    lines: "#L39552-#L39578"
  - book: Ansys Fluent User's Guide
    section: §6.9.2（劣质单元与修复）
    lines: "#L39582-#L39666"
related: ["[[Fluent网格检查-负体积零面积与右手系判据]]", "[[FluentCheckQuality-默认指标与详细级别]]", "[[Fluent边界网格改进-质量度量与边长交换判据]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格检查异常-分诊与Repair处置

> 覆盖：《Ansys Fluent User's Guide》§6.9.1–§6.9.2（#L39552-#L39666）

## 入口症状

`Setup → General → Check` 的控制台报告或警告：最小体积为负、最小面积为 0 或面积极小、左手面/节点顺序错误、`WARNING: node on face thread 2 has multiple shadows.`，或需统计并定位劣质单元（§6.9 #L39524-#L39667）。检查报告各字段的完整含义与 check-verbosity 级别见 [[Fluent网格检查-负体积零面积与右手系判据]]。

## 分支表/树

| 现象 / 判据 | 检查 / 定位方法 | 处置 / 下一步 | 出处 |
|---|---|---|---|
| 最小体积为负（一个或多个单元连通性不当） | 可用 iso-value 场变量单元寄存器识别查看；也可试网格自适应 | **继续求解前必须消除负体积**；Repair 是后续处置入口之一 | #L39558、#L39616-#L39628 |
| 最小面积为 0（存在退化面）；或面积非零但很小 | 检查报告的面面积统计 | 最小面积 0 必须消除；非零但很小也建议修正对应单元；Repair 可尝试修过小或不存在面 | #L39560、#L39620-#L39628 |
| 报告指出需修节点顺序/面手性等问题 | 查看检查报告中的问题与警告 | `Domain → Mesh → Repair`：尝试修正节点顺序错误、面手性错误/面非凸、面过小或不存在、质量很差 | #L39616-#L39628 |
| 需 Repair 处理边界节点（默认只调整内部节点） | 默认行为 | 在 Repair 前先运行 TUI `mesh → repair-improve → allow-repair-at-boundaries` | #L39630-#L39632 |
| Repair 可能把退化单元转成多面体，但要求修复后不得含多面体（如计划 hanging node adaption） | Repair 的按偏斜度转换行为 | Repair 前用 TUI `mesh → repair-improve → include-local-polyhedra-conversion-in-repair` 禁用该转换 | #L39634-#L39636 |
| 只想改善劣质单元，不要完整 Repair | TUI `mesh → repair-improve → improve-quality` | 可多次执行到满意；需更细控制可做质量导向平滑 | #L39638-#L39644 |
| Repair/improve-quality 对大量劣质单元可能很耗 CPU；不太在意质量而只修左手面与节点顺序 | 若只处理这两类问题 | 先 `mesh → repair-improve → repair-face-node-order` 修节点顺序（左手面可能源于顺序不当，可一并解决）；执行后务必重新 Mesh Check 确认 | #L39646-#L39650 |
| 只有左手面、无节点顺序问题 | 检查报告仅左手面 | `mesh → repair-improve → repair-face-handedness` 修改单元质心以修面手性，之后重新检查；对高纵横比单元最有效 | #L39652-#L39656 |
| 警告 `WARNING: node on face thread 2 has multiple shadows.`（重复影节点） | 只发生在带 periodic-type walls 的网格 | `mesh → repair-improve → repair-periodic` 修复；旋转周期界面会提示输入旋转角 | #L39658-#L39666 |
| 需统计劣质单元 | Solution Methods 底部 `Report Poor Quality Elements` 按钮（仅当 Mesh Check 检出劣质单元或已为 poor mesh numerics 标记单元时可用）；等价 TUI `mesh → repair-improve → report-poor-elements` | 打印劣质单元统计后再决定 Repair/improve | #L39582、#L39592 |
| 需可视化无效/劣质单元 | Field Variable Register 的 Field Value 或 Contours 的 Contours of 选 `Mesh...` 与 `Mark Poor Elements` | 标记并显示；solver variable：`1.0 user_defined_poor_elements`、`2.0 poor_quality_cells`、`3.0 modified_centroid_cells`、`4.0 cell adjacent to small_face_area`、`5.0 invalid_cells`、`6.0 solver_identified_poor_cells`；**默认 3.0、4.0、5.0 启用，建议用 2.0** | #L39594-#L39614 |

## 停止与边界

- 任一修复（尤其 `repair-face-node-order`、`repair-face-handedness`）之后都应重新执行 Mesh Check 确认；不要只执行一次修复就认为已完成（#L39650、#L39654）。
- Repair 的默认范围是内部节点；`allow-repair-at-boundaries` 只在需要动边界节点时于修复前开启。`include-local-polyhedra-conversion-in-repair` 是按“修复后是否允许含多面体”的条件分支，不是默认必做（#L39630-#L39636）。
- Repair/improve-quality 对劣质单元多时可能很耗 CPU；实际修复效果与是否需重复未在原文保证（#L39638-#L39650）。
- 本页不涵盖 meshing 模式的 Smink/Tet 专项改进或边界网格改进；分别见 [[Fluent四面体Sliver手动改善-默认阈值]]、[[Fluent边界网格改进-质量度量与边长交换判据]]。

## 相关

- [[Fluent网格检查-负体积零面积与右手系判据]]：检查项含义、报告顺序与 check-verbosity 级别。
- [[FluentCheckQuality-默认指标与详细级别]]：质量指标报告。
- [[Fluent边界网格改进-质量度量与边长交换判据]]：边界网格改进工具。
- [[Fluent网格质量评价指标]]：求解器侧质量要求。
- [[Ansys Fluent User's Guide]]：§6.9 原文。
