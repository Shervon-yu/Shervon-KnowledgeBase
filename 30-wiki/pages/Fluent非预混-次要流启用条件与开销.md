---
type: concept
title: Fluent非预混-次要流启用条件与开销
question: 非预混燃烧在哪些情形下必须启用次要流，启用入口在哪里、为什么开销会显著增加，假定 PDF 形式又在哪里选择？
description: 仅有单一燃料与单一氧化剂流时无需次要流；存在两种异种燃料、煤燃烧或单一燃料配两股异种氧化剂流时，须在 Chemistry 选项卡 Stream Options 下启用 Secondary Stream，运行时多维 PDF 积分会显著增加计算时间。
aliases: [Secondary Stream, 二次流, 双混合分数PDF, psec]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.2.3
    lines: "#L72735-#L72775"
related: ["[[Fluent非预混-经验燃料流的适用限制与输入]]", "[[Fluent非预混-富燃可燃极限RFL规则]]", "[[Fluent非预混燃烧-模型启用与求解全流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非预混-次要流启用条件与开销

> 覆盖：§20.1.2.3 Enabling a Secondary Inlet Stream（#L72735-#L72775）

## 结论（单点断言）

只含单一燃料流与单一氧化剂流时不需要次要流；当 PDF 反应模型要区分两种异种燃料、煤的焦炭/挥发分或两股异种氧化剂时，须在 **Species Model → Chemistry 选项卡 → Stream Options** 中启用 **Secondary Stream**。启用后运行时要做多维 PDF 积分，计算时间显著增加；PDF 表只存瞬时量，平均量在运行时由假定 PDF 求积得到（#L72737-#L72775）。

## 何时需要启用次要流（满足任一即可，#L72737-#L72763）

| 情形 | 原文分配方式 |
|:---|:---|
| 两种异种气态燃料流 | fuel stream 定义其中一种燃料，secondary stream 定义第二种燃料 |
| 气态燃料 + 液态燃料的异种燃料系统 | fuel stream 定义气态燃料、secondary stream 定义液态燃料（或相反） |
| 气态燃料 + 煤的异种燃料系统 | 煤或气态燃料可任选由 fuel stream 或 secondary stream 定义 |
| 煤 + 液态燃料的异种燃料系统 | 煤或液态燃料可任选由 fuel stream 或 secondary stream 定义 |
| 煤燃烧（更精确做法） | fuel stream 必须定义 char（焦炭），secondary stream 必须定义 volatile components（挥发分） |
| 单一燃料 + 两股异种氧化剂流 | fuel stream 定义燃料，oxidizer stream 定义其中一股氧化剂，secondary stream 定义第二股氧化剂 |

## 启用入口与计算代价（#L72765-#L72775）

- **启用入口**：在 Species Model 对话框 **Chemistry** 选项卡的 **Stream Options** 下打开 **Secondary Stream**（#L72765）。
- **开销来源**：次要流存在时要做多维 PDF 积分（multi-dimensional PDF integrations），计算时间会大幅增加；替代做法是对 PDF 积分做完全制表（Full Tabulation of the Two-Mixture-Fraction Model，见 p. 2548）（#L72767-#L72769）。
- **PDF 表存储口径**：有次要流时 PDF 表内只保存瞬时（instantaneous）物种质量分数、温度与混合物性；运行时再由 PDF 计算平均物种质量分数与平均混合物性（#L72771）。
- **假定 PDF 形式的选择位置**：PDF 表生成或读入之后，在 **PDF Options** 组的 **Probability Density Function** 下拉列表选择假定 PDF 形状——**double delta**（Theory Guide 式 8.21）或 **beta**（Theory Guide 式 8.22）（#L72771-#L72775）。

## 边界

- 经验燃料/次要流（Empirical Fuel Stream）只在平衡化学下可用，与次要流开关不是同一件事（见 [[Fluent非预混-经验燃料流的适用限制与输入]]）。
- 富燃可燃极限对次要流限制的是次要混合物分数 $f_{sec}$，次要流不是燃料时其 RFL 应取 1（见 [[Fluent非预混-富燃可燃极限RFL规则]]）。
- 完整的非预混建模步骤见 [[Fluent非预混燃烧-模型启用与求解全流程]]。

## 相关

- [[Fluent非预混-经验燃料流的适用限制与输入]]
- [[Fluent非预混-富燃可燃极限RFL规则]]
- [[Fluent非预混燃烧-模型启用与求解全流程]]
