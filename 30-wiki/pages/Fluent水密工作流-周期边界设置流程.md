---
type: concept
title: Fluent水密工作流-周期边界设置流程
question: Fluent 水密几何工作流中 Set Up Periodic Boundaries 如何选择周期类型、自动或手动方法、参数和多周期选项，并在什么顺序下执行？
description: 依据 Fluent 2024 R2 用户指南 §3.6，列出周期边界任务的插入时机与前置条件、自动/手动方法的分支与参数、多周期 Tagging 方式、非对称重划与结果核验，并标注主要边界。
aliases: [Set Up Periodic Boundaries watertight, watertight periodic boundary, 水密工作流周期边界, Automatic Multiple Periodic Setup]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.6
    lines: "#L12694-#L12813"
related: ["[[Fluent水密工作流-任务限制速查]]", "[[Fluent水密工作流-表面网格生成流程]]", "[[Fluent水密工作流-几何描述与共享拓扑应用流程]]", "[[Fluent水密工作流-任务限制速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-周期边界设置流程

> 覆盖：《Ansys Fluent User's Guide》§3.6 Setting Up Periodic Boundaries（#L12694-#L12813）

## 目标与前提

目标：定义旋转和/或平移周期，重划周期面使其与参考侧完全匹配，并设置对应的 Fluent 边界类型（periodic 与 shadow），为求解器准备周期网格（#L12696）。

前提：若模型还涉及共享拓扑，必须先执行 Apply Share Topology，再运行本任务（#L12696、#L12102）。任务通常在 Create Surface Mesh 之后加入；也可在表面网格生成前加入，但此时**只能手动按 labels 选择周期面**，不能使用 Zone 选项；好处是对大模型且周期两侧网格密度不对称时可避免额外的 size function 计算（#L12704、#L12728）。

## 有序步骤

| 步骤 | 操作 | 选项 / 输入 | 依据 |
|:---:|:---|:---|:---|
| 1 | 选择周期 Type | Rotational 或 Translational | #L12722 |
| 2 | 选择 Method | Automatic - pick both sides（选两个 zones/labels）；或 Manual - pick reference side（选单个 zone/label） | #L12728-#L12740 |
| 3 | 若 Manual，填写周期参数 | 旋转：Periodicity Angle、Origin Components（X/Y/Z）、Vector Components（X/Y/Z）；平移：Translational Shift（X/Y/Z） | #L12768-#L12776 |
| 4 | 选 Select By 与对象 | By zone name 或 By label；可用 Filter Text 过滤 | #L12778-#L12784 |
| 5 | 若为多个平移周期对，设置 Automatic Multiple Periodic Setup? | 选 yes 后选择 Tagging method：Paired（默认，每对对应一个 NS）或 Alphabetical | #L12786-#L12794 |
| 6 | （可选）设置 Remesh Asymmetric Mesh Boundaries | auto / yes / no | #L12796 |
| 7 | （可选）显示全部 labels | 默认表只列 external wall；使用 labels 时可勾 List All Labels 显示 fluid-fluid internal 等 | #L12798 |
| 8 | 运行并核验 | 点 Set Up Periodic Boundaries；完成后图形窗显示 origin 与 vector 及更新网格 | #L12800-#L12802 |

## 方法分支与判据

| 方法 / 情形 | 适用条件与判据 |
|:---|:---|
| Automatic - pick both sides | 依据所选 zones/labels 自动推导周期参数；必须选两个 zones/labels（#L12730-#L12734）。无法推导的两类情形：没有平面面；或平面法向不与圆弧切向一致（#L12094-#L12098、#L12752-#L12756） |
| Manual - pick reference side | 已知周期角或平移量、原点各分量与矢量各分量，并知道哪侧是参考侧；全部周期面非平面；或两侧网格不对称且需要以更细网格侧为参考（#L12742-#L12748） |
| 旋转周期角很小（如 <~10°） | Automatic 可能推导不准，推荐 Manual；周期角最好由几何 arc angle 与 arc radius 得到，而不是物体夹角与最小距离（#L12100、#L12766） |
| 平移周期恢复 | 建议在周期面上加局部 proximity size control，且 Cells Per Gap 设为 2（#L12726） |
| zones 含多个彼此分离的 regions | 不能用 Manual - pick reference side；改用 Automatic - pick both sides（配 labels，两侧分离成单独区域后可成功恢复周期）（#L12706） |
| 多个周期条件 | 可插入多个 Set Up Periodic Boundaries 实例；自动多周期仅用于 Translational 且 Method 必须为 Automatic - pick both sides（#L12708、#L12718） |

## 完成判据与注意

- 完成后图形窗应显示周期原点与矢量，并能看到更新后的网格，可核对周期两侧网格完全一致（#L12802）。
- 使用 Automatic 时，控制台打印计算得到的周期角、origin 分量与 vector 分量，便于后续复用（#L12802）。
- 自动多周期 Tagging：模型每对周期各有一个 named selection → Paired；模型两侧各有一个按字母序的 NS，或所有周期面一个 NS、所有 shadow 面一个 NS → Alphabetical（#L12790-#L12794）。
- 限制：两个不同的周期边界不能共享一条边；单区域内多周期与 multizone meshing 组合不支持；Capability Level 设为 Pro 时该任务不可用（#L12092、#L12714-#L12716）。
- 已生成体网格后返回任务，可按 F2 后用 Fit to Window 图标或任务底部 Draw Mesh 按钮恢复网格可见性（#L12808-#L12812）。
- 点击 Update/Edit/Cancel 规则同其他任务；若改动设置，Edit → Update（#L12804）。

## 相关

- [[Fluent水密工作流-任务限制速查]]：周期相关全部限制索引。
- [[Fluent水密工作流-表面网格生成流程]]：周期任务通常插入在其后，Insert before 时的限制见上。
- [[Fluent水密工作流-几何描述与共享拓扑应用流程]]：Shared Topology 需先于本任务执行。
