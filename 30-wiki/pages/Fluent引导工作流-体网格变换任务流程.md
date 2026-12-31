---
type: concept
title: Fluent引导工作流-体网格变换任务流程
question: Fluent 引导工作流的 Transform Volume Mesh 任务如何对体网格做平移或旋转变换，复制与原地修改如何区分？
description: 用户指南 §4.26：生成体网格后可添加 Transform Volume Mesh 任务，对体网格做 Translational 或 Rotational 变换。流程含 Type、mesh object、平移量或旋转角与轴、Create a Copy and Translate 与复制数、Preview Transformation、Transform Mesh。
aliases: [Transform Volume Mesh, Transforming the Volume Mesh, Translational, Rotational, Create a Copy and Translate, Preview Transformation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.26
    lines: "#L17413-#L17442"
related: ["[[Fluent引导工作流-创建Overset网格界面的流程]]", "[[Fluent引导工作流-Manage-Zones区域管理选项速查]]", "[[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]", "[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]", "[[Fluent引导工作流-零件替换的Volume与Surface策略选择]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-体网格变换任务流程

> 覆盖：《Ansys Fluent User's Guide》§4.26 Transforming the Volume Mesh（#L17413-#L17442）

## 目标与前提

**前提**：已经生成体网格（volume mesh）后，才可在工作流中添加 **Transform Volume Mesh** 任务（《Ansys Fluent User's Guide》§4.26，`#L17415`）。

**目标**：对 volumetric mesh 创建并应用平移（translational）或旋转（rotational）变换（`#L17415`）。

## 有序步骤

1. **Name**：提供名称，或使用默认名（`#L17417`）。默认名随下面所选的 Type 变化：平移为 `translate_copy_1`，旋转为 `rotate_copy_1`（`#L17419`）。
2. **Type**：选择 `Translational` 或 `Rotational`（`#L17419`）。
3. **选择 mesh object**：从列表中选择一个 mesh object；列表可用 Filter Text 文本/正则（`*`、`?`、`[]`）或 Use Wildcard 通配符过滤，含 `?`/`*` 自动选中匹配项，`^`/`|`/`&` 为 NOT/OR/AND（`#L17421-#L17423`；语法见 [[Fluent引导工作流-通配符语法速查]]）。
4. **Translational 参数**：指定 `Translational Shift` 在 X、Y、Z 三个方向的数值（`#L17425`）。
5. **Rotational 参数**：指定 `Angle`，以及 `Rotation Axis Origin` 与 `Rotation Axis Direction` 各自的 X、Y、Z 分量（`#L17427`）。
6. **Create a Copy and Translate?**（`#L17429-#L17433`）：
   - 选 `yes`：复制体网格并把变换应用到副本；随后可选择 `Number of Copies?`（`#L17431`）。
   - 选 `no, only translate`：把体网格变换直接应用到原始体网格（in-place）（`#L17433`）。
7. **Preview Transformation**：点击预览体网格变换在图形窗口中的效果（`#L17435`）。
8. **Transform Mesh**：点击执行；变换后的网格会显示在图形窗口（`#L17437`）。
9. **调整或取消**：点击 **Revert and Edit** 修改后点 **Update**，或点 **Cancel** 放弃更改（`#L17441`）。

## 完成判据与注意

- **完成**：点击 **Transform Mesh** 后变换后的网格出现在图形窗口并进入工作流下一步（`#L17437`）。
- **先预览后应用**：第 7 步 Preview Transformation 只显示预览，第 8 步 Transform Mesh 才执行变换（`#L17435`、`#L17437`）。
- **复制 vs 原地**：`Create a Copy and Translate?` 选 yes 生成副本并可设复制数量，原网格不被该次变换替换；选 no 直接把变换应用到原始 volume mesh（`#L17431`、`#L17433`）。
- **原文用词**：即使第 2 步 Type 选 `Rotational`，第 6 步提示仍写作 `Create a Copy and Translate?`（`#L17429`）；本页保留原文提示名，不推断界面在旋转模式下另有提示名。
- 原文未说明 `Number of Copies?` 的默认值、旋转角单位、轴向量是否需归一化，以及平移/旋转的单位；本页不补猜（`#L17425-#L17431`）。

## 适用范围与边界

- 本页只适用于 §4.26 的 **Transform Volume Mesh** 任务；它作用于已生成的 volumeric mesh，不是几何导入时的 Transform 对话框，也不等同于 `Manage Zones` 的重命名/合并（`#L17415`、`#L17547`）。
- 本节原文标题在 md 中写作 `4.26.Transforming the Volume Mesh`（无空格），本页引用时按 §4.26 标识；章节内容覆盖 L17413–L17442（`#L17413`、`#L17442`）。
- 本节没有命名的 Figure 图号，仅有步骤文字与界面截图，因此本页无原书图可引（`#L17415-#L17437`）。

## 相关

- [[Fluent引导工作流-创建Overset网格界面的流程]]：在同一体网格阶段为重叠网格对象创建 interface（§4.24）。
- [[Fluent引导工作流-Manage-Zones区域管理选项速查]]：体网格生成后对 cell/face zones 的过滤、重命名、前缀与合并（§4.28）。
- [[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]：边界名称/类型更新（§4.19）。
- [[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]：体网格填充类型背景。
- [[Fluent引导工作流-零件替换的Volume与Surface策略选择]]：体网格阶段另一任务 Part Replacement 的策略选择（§4.30）。
- [[Fluent网格质量评价指标]]：网格质量评价指标。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
