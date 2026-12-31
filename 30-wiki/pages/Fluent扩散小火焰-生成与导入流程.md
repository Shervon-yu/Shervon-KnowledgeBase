---
type: concept
title: Fluent扩散小火焰-生成与导入流程
question: 使用稳态扩散小火焰模型时，如何从 Species Model 生成新小火焰或导入已有小火焰文件，对 CHEMKIN 机制有什么限制？
description: 稳态扩散小火焰可选 Create Flamelet 导入 CHEMKIN 机制自行计算，或选 Import Flamelet 按 Standard 或 CFX-RIF 类型导入一个或多个已有小火焰文件后转到 Table 选项卡。
aliases: [扩散小火焰生成, Import Flamelet, Create Flamelet, 稳态小火焰导入]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.3.3
    lines: "#L72853-#L72872"
  - book: Ansys Fluent User's Guide
    section: §20.1.3.4
    lines: "#L72853-#L72872"
related: ["[[Fluent非预混燃烧-化学模型选型对照]]", "[[Fluent稳态扩散小火焰-计算与自动网格加密流程]]", "[[Fluent扩散小火焰标准文件-关键字与缺失物种规则]]", "[[Fluent非预混燃烧-模型启用与求解全流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent扩散小火焰-生成与导入流程

> 覆盖：§20.1.3.3–§20.1.3.4（#L72843-#L72872）

## 前提

Species Model → Chemistry 已在 Non-Premixed（或 Partially Premixed）下选择 **Steady Diffusion Flamelet** 或 **Unsteady Diffusion Flamelet**，并完成绝热/非绝热（及操作压力）设置（#L72813-#L72852）。自行生成小火焰需要燃烧化学动力学机理与热力学数据，格式为 CHEMKIN（#L72853-#L72857）。

## 路径 A：导入已有小火焰文件

1. 在 Chemistry 页选择 **Import Flamelet**（#L72865-#L72872）。
2. 在 **File Type** 下拉选 **Standard**（默认）或 **CFX-RIF**（#L72865-#L72868）。
3. 点击 **Import Flamelet File...**，可一次选择一个或多个小火焰文件（#L72865-#L72872）。
4. 导入成功后可直接转到 **Table** 选项卡继续生成 PDF 表；无需再定义边界流物种（#L72639-#L72647、#L72865-#L72872）。

## 路径 B：由 CHEMKIN 机制自行生成小火焰

1. 在 Chemistry 页选择 **Create Flamelet**（#L72853-#L72858）。
2. 点击 **Import CHEMKIN Mechanism...**，选择气相反应机理文件与热力学数据库文件；Fluent 将机制加载为小火焰化学（#L72853-#L72858）。
3. 机制规模限制：**700 个物种及以下**（#L72853-#L72857）。
4. 机制导入后进入 **Flamelet** 选项卡，设置小火焰网格点数、最大小火焰数、初始标量耗散与步长，再执行 Calculate Flamelets（§20.1.5、§20.1.6 #L73319-#L73556）。

## 注意与边界

- 纯固相/凝聚相反应机理不能作为气相小火焰机制单独导入；Fluent 需要完整气相机制与热力学数据（#L72853-#L72858、#L73080-#L73082）。
- 非稳态扩散小火焰不能通过本条直接生成：须先在稳态扩散小火焰下获得有效收敛解，再切到 Unsteady Diffusion Flamelet 并初始化概率方程（#L72873-#L72876）。
- 导入的小火焰文件包含物种与热力学信息，若与当前边界流物种名不匹配会触发缺失物种处理（§20.1.8.2 #L73844-#L73855）。
- 稳态扩散小火焰的物理机制与选型对照见 [[Fluent非预混燃烧-化学模型选型对照]]。

## 相关

- [[Fluent稳态扩散小火焰-计算与自动网格加密流程]]
- [[Fluent非稳态扩散小火焰-启用前提与初始化规则]]
- [[Fluent扩散小火焰标准文件-关键字与缺失物种规则]]
- [[Fluent非预混燃烧-模型启用与求解全流程]]
