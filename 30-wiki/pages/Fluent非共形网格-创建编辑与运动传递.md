---
type: concept
title: Fluent非共形网格-创建编辑与运动传递
question: 在 Fluent 中创建、编辑、检查和删除非共形网格界面以及把运动从一个界面侧传递到另一侧的流程是什么？
description: 依据用户指南 §6.6.4：建前做网格/zone 检查，选择 one-to-one 或 many-to-many 创建界面，设置前缀/选项并检查重叠，按需编辑或删除，最后为动态网格选择运动传递方式（默认自动、transfer-displacements 或 project-nodes）。
aliases: [Create Mesh Interfaces, non-conformal mesh interface workflow, 非共形界面创建流程, 运动传递]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.6.4
    lines: "#L38100-#L38461"
related: ["[[Fluent非共形界面-六种选项与算法]]", "[[Fluent非共形网格-使用要求与限制]]", "[[Fluent非共形网格-zone归属周期与模型限制]]", "[[Fluent非共形网格-创建选项与运动传递速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非共形网格-创建编辑与运动传递

## 目标与前提

目标：把相邻但不共形的两个（或多个）face zones 建立为可通量耦合的 mesh interface，并在动态网格中保持两侧运动协调（`#L38100-#L38105`）。前提：已满足 §6.6.3 的几何贴合、容差、zone 归属与周期定向要求；先核对网格单位与质量。

## 操作步骤

1. **检查边界与 zone 类型**：读入并合并网格后，确认非共形处 face zones 类型；在对话框或 Outline 右键可把一对面边界改为 interface/wall，many-to-many 须全部为 interface 类型（`#L38105-#L38125`）。
2. **选择创建方式**：Domain → Interfaces → Mesh Interfaces → Create/Edit...；`one-to-one` 自动配对两侧一一对应界面，适合简单对接；`many-to-many` 用两列 Boundary Zones 手工配多对多，适合周期重复/复杂界面；选择对应的 Options（如 Periodic、Coupled Wall、Matching、Mapped、Static 等）（`#L38127-#L38175`）。
3. **设自动命名与选项**：按需给 Interface Name Prefix；TUI 可设 naming-option、默认前缀、coupled-interfaces-inherit-bcs?、pairing-between-differentcell-zones-only? 与 one-to-one 配对容差/最小面积百分比（`#L38176-#L38240`）。
4. **自动生成 one-to-one**：选两列 Boundary Zones，界面显示配对计数；检查列表无误后点 Create；生成界面及额外 zones（`#L38241-#L38300`）。
5. **检查界面**：用 Contours/Mesh 显示 Interface Overlap Fraction；可在 TUI List 查看各界面面积百分比，必要时调配对容差或删除小重叠界面（`#L38301-#L38335`）。
6. **手动建周期/非重叠界面**：Periodic Repeats 必须用 Edit Mesh Interfaces 手动建；每侧仅选一个 zone，Auto Compute Offset 依赖 Fluid 对话框已定义旋转轴/原点；按需在 Periodic BC 选 Matching、在 Periodic Repeats 选 Coupled Wall；Create/Edit 会生成额外 zones（`#L38340-#L38395`）。
7. **编辑或删除**：one-to-one 与 many-to-many 均可在 Edit 面板改选项/名称；Periodic BC/Periodic Repeats 在 Edit 中不可直接开关，只能删除后重建，但可改 Type/Offset（关 Auto Compute Offset 才可手改）；删除 one-to-one 后方可改回原边界类型；删除后检查 non-overlapping zones 与 coupled wall BC（`#L38400-#L38435`）。
8. **动态网格运动传递**：默认自动插值；TUI `define/mesh-interfaces/transfer-motion-across-interfaces?` 与 `transfer-displacements`；`project-nodes` 把节点投影到主动侧单元面适合明显切向运动；大间隙/穿透时 `transfer-displacements` 的逆距离加权可能把切向运动传成非预期拖拽，应给被动侧 smooth/remesh（`#L38336-#L38339`、`#L38436-#L38461`）。

## 完成判据与注意

- 界面列表无遗漏配对、交叠比例在预期、无 left-handed faces；运动界面完成一次 update 后无泄漏/非预期拖拽。
- 旧版 17.2 及更早 case 读入 18.0+ 的 sliding interfaces，用 Scheme `(recreate-sliding-interfaces)` 重建（`#L38396-#L38400`）。
- 详细 TUI/对话框选项默认值与 many-to-many 规则见 [[Fluent非共形网格-创建选项与运动传递速查]]；选项选择见 [[Fluent非共形界面-六种选项选型]]。

## 相关

- [[Fluent非共形界面-六种选项与算法]]
- [[Fluent非共形网格-创建选项与运动传递速查]]
- [[Ansys Fluent User's Guide]]
