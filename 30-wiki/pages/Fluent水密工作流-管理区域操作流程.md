---
type: concept
title: Fluent水密工作流-管理区域操作流程
question: Fluent 水密几何工作流中 Manage Zones 在生成体网格前后分别能做什么操作，合并、改前缀、重命名和 Body Labels 合并如何执行？
description: 依据 Fluent 2024 R2 用户指南 §3.24，分体积网格前与体积网格后两阶段列出 Manage Zones 的选择、Separate Zones、Split Cylinders、Split normal、Extract Edges 以及 Merge、Change Prefix、Rename、Body Labels 合并的有序步骤和命名冲突规则。
aliases: [Manage Zones watertight, Separate Zones, Split Cylinders, Change Prefix zones, 管理区域]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.24
    lines: "#L14508-#L14631"
related: ["[[Fluent水密工作流-多区控制与网格生成流程]]", "[[Fluent水密工作流-体网格生成与改进流程]]", "[[Fluent水密工作流-任务限制速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-管理区域操作流程

> 覆盖：《Ansys Fluent User's Guide》§3.24 Managing Zones（#L14508-#L14631）

## 目标与前提

目标：在生成体网格前对 zones 做分离/切分/抽取边标签，或在生成体网格后重命名、改前缀、合并 cell/face zones 或合并多 body label 的 cell zones（#L14510、#L14516、#L14560）。

前提：体积网格前的 Manage Zones 不能在 Import Geometry 的 Separate Zone By=face 时使用（#L14514）。支持多 body labels 模型（如电机多零件），但不同 body label 之间的 body 名须唯一，同一 body label 内可同名；label 与 body 不能同名（否则歧义）；body 名含 `fluid` 会自动分配为 fluid regions，而 `solid` 不自动（因为它是 SpaceClaim/DesignModeler 的默认体名）（#L14520-#L14524）。

## 阶段 A：Managing Zones Before Volume Meshing

| 步骤 | 操作 | 选项与说明 |
|:---:|:---|:---|
| 1 | 选择 By label 或 zone name | 有 body labels 时标签列表也列 body label 名（#L14532-#L14538） |
| 2 | 为所选 region(s) 选 Operation | 见下表（#L14542-#L14554） |
| 3 | （可选）填 Control Name 或默认名 | 无论哪种操作都可填写（#L14556） |
| 4 | 运行 | 由 Manage Zone 任务执行相应修改（#L14510） |

| Operation | 行为 / 取值 |
|:---|:---|
| Separate Zones | 按 Separation Angle 分离 zones；默认 40°，角度越小分出的面越多；分离的面在体网格生成后合回（#L14544） |
| Split Cylinders | 对所选柱面区域执行切分，同时在切出的面周围生成 edge labels（#L14550） |
| Split normal to X / Y / Z | 对非柱面区域（如换热器管）按全局方向法向切分 bodies（#L14552） |
| Extract Edges | 为后续 edge sizing 抽取 edges（#L14554） |

注意：多区网格需要的 zones 按角分离会被强制满足，即使本任务或 Generate Surface Mesh 尚未做（#L14548）。Split Cylinder 可用于减少多区圆柱的扭曲（#L13674）。

## 阶段 B：Managing Zones After Volume Meshing

| 步骤 | 操作 | 选项与说明 |
|:---:|:---|:---|
| 1 | 选 Type | Cell Zone、Face Zone 或 Body Labels（导入几何含多 body labels 时可用，可合并这些 bodies；多区+body labels 时 body label cell zones 总是合并）（#L14564-#L14570） |
| 2 | 施加类型过滤 | Cell zones：Type Filter = Fluid / Solid / All；Face zones：Internal / Fluid-Fluid / Solid-Fluid / Fluid-Solid / External-Solid / External-Fluid / External（#L14572-#L14576） |
| 3 | 施加值过滤 | Cell zones 用 Volume Filter，Face zones 用 Area Filter：All / Less than / More than / Equal to；Equal to 时可设 Equal within a range (%)（#L14578-#L14584） |
| 4 | 用 Filter Text / wildcard 辅助选择 | 过滤列表选择目标 cell/face zones（#L14586-#L14588） |
| 5 | 按目的选 Operation | Merge / Change Prefix / Rename / Body Labels → Merge cells within each body label（见下节）（#L14590-#L14626） |
| 6 | 点 Manage Zone 应用 | 可用 Draw Mesh 查看 zone 变更；可 Revert and Edit → Update 或 Cancel（#L14628-#L14630） |

## 合并、改前缀、重命名与 Body Labels 合并

| 操作 | 输入 | 行为与规则 |
|:---|:---|:---|
| Merge | 名称片段/默认名；Do you want to merge adjacent faces?（Yes/No） | 任务尝试创建合适名称；目标名已存在时追加数值（如 `my_label_1`、`my_label_2`）；合并 cell zones 也会合并底层 face zones，但带 face labels（named selections）的 zones 在 face merge 中不支持（#L14590-#L14602） |
| Change Prefix | From（要改的前缀）、To（新前缀） | 目标名已存在时追加数值（`my_label_1`…）（#L14604-#L14608） |
| Rename | 新 Name | 目标名已存在时追加数值（`my_label_1`…）（#L14610-#L14614） |
| Body Labels 合并 | Type=Body Labels → 选 labels → Operation=Merge cells within each body label → 新 Name → Merge Adjacent Faces?（Yes/No） | 对每个 body label 内的 cell zones 分别合并；名称冲突时追加数值（#L14616-#L14626） |

## 完成判据与注意

- 成功判据：点 Manage Zone 后修改应用到当前工作流；可 Draw Mesh 检查表面网格/zone 变化（#L14628）。
- 体积网格后合并 cell zones 不能自动合并不带支持条件的 face labels zones（#L14602）。
- 若在 Generate the Volume Mesh 已用 Merge Body Label Bodies=Yes 自动合并，则无需再手动执行 Body Labels 合并；自动合并要求各 Body Label 间 body 名唯一（#L13808-#L13824）。
- 若目标名称已存在，系统总是追加数值而非覆盖原 zone（#L14594、#L14608、#L14614、#L14624）。

## 相关

- [[Fluent水密工作流-多区控制与网格生成流程]]：生成前的按角分离、Split Cylinder 与多区设置。
- [[Fluent水密工作流-体网格生成与改进流程]]：Merge Body Label Bodies、Persistent Renaming 等体网格选项。
- [[Fluent水密工作流-任务限制速查]]：Separate Zone By=face 等限制。
