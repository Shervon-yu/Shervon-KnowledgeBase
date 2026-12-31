---
type: concept
title: Fluent材料点-CreateMaterialPoints创建流程
question: 在 Fluent Meshing 中从界面创建材料点的步骤与各按钮作用是什么？
description: 依据 §7.3.2.1，右键 Model→Material Points→Create 打开创建对话框，选 zones/objects 后 Compute 求坐标或手动输入，Preview 验证，填流 zone Name，Create 创建；List/Delete/Draw 管理。
aliases: [Create Material Points, 创建材料点流程, Material Points 对话框]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.3.2.1
    lines: "#L21600-#L21625"
related: ["[[Fluent材料点-单元区分离与双侧规则]]", "[[Fluent网格对象-优先级与重叠归属规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent材料点-CreateMaterialPoints创建流程

> 覆盖：《Ansys Fluent User's Guide》§7.3.2.1（`#L21600-#L21625`）

## 操作流程（P-02）

**前提**：对象/区域已导入；材料点应落在目标流体域内部。

1. 右键 **Model → Material Points...**。
2. 点击 **Create...** 打开创建材料点对话框。
3. 选择 zones 或 objects 使材料点位于目标流体域中心。
4. 点击 **Compute** 自动计算坐标，或手工输入 X/Y/Z 坐标。
5. 点击 **Preview** 验证点位置是否在目标区域内。
6. 输入流 zone 的 **Name**，点击 **Create** 创建。
7. 用对话框的 **List / Delete / Draw** 按钮管理已有材料点。

## 完成判据与注意

- 生成体网格后出现以该 Name 命名的 fluid cell zone 即成功；多个互不连通区域需各建一个材料点。
- 被双面面隔开时两侧都要建点，见 [[Fluent材料点-单元区分离与双侧规则]]。

## 相关

- [[Fluent材料点-单元区分离与双侧规则]]
- [[Fluent网格对象-优先级与重叠归属规则]]
- [[Fluent体积区域-重算覆盖命名与合并删共享面]]
