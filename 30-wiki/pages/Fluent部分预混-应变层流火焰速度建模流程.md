---
type: concept
title: Fluent部分预混-应变层流火焰速度建模流程
question: 在 FGM + 湍流火焰速度模型下，如何启用并计算应变层流火焰速度（Strained Laminar Flame Speed），热损失点数默认 1 有何含义，怎样在 Flamelet 2D Curves 中查看并保存结果？
description: 应变层流火焰速度：选FGM并算完小火焰与PDF表；Premix选Turbulent Flame Speed；Properties勾Strained Laminar Flame Speed（需导入输运数据）；点Compute表按钮；非绝热设Heat Loss Points≠1（默认1=绝热，步长0.05，多数<10点）；Display Strained Flamelets查看或写文件。
aliases: [Strained Laminar Flame Speed, Compute Strained Laminar Flame Speed Table, Number of Heat Loss Points, Display Strained Flamelets, Flamelet 2D Curves]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.8
    lines: "#L75122-#L75169"
related: ["[[Fluent部分预混-未燃混合物性多项式与层流火焰速度速查]]", "[[Fluent部分预混-Premix页火焰传播参数与FGM封闭设置速查]]", "[[Fluent部分预混-FGM启用与优势与进度变量定义]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-应变层流火焰速度建模流程

> 覆盖：§20.3.2.8 Modeling Strained Laminar Flame Speed（#L75122-#L75169；图 20.50 #L75132、图 20.51 #L75150）

![图20.50 Species Model 对话框的 Strained Laminar Flame Speed 选项](<../../20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024---图片/图20.50 The Species Model Dialog Box· Strained Laminar Flame.jpg>)

图 20.50 显示 Properties 页中 Strained Laminar Flame Speed 勾选项及 Compute Strained Laminar Flame Speed Table、Display Strained Flamelets 按钮；该选项仅在导入输运数据文件时可见 #L75132-#L75136。

![图20.51 Flamelet 2D Curves 对话框](<../../20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024---图片/图20.51 The Flamelet 2D Curves Dialog Box.jpg>)

图 20.51 的 Flamelet 2D Curves 对话框以 Flamelet Variable 中多出 Flame Speed、X 轴可选 Strain Rate 或 Mixture Fraction，Slice by 可选 Index 或 Value 并给出 Min/Max 范围 #L75148-#L75162。

## 适用前提

仅对 **Flamelet Generated Manifold（FGM）模型 + 湍流火焰速度模型（Turbulent Flame Speed）** 可建模应变层流火焰速度 #L75124。

## 操作步骤

1. **选状态关系**：Chemistry 页确认 State Relation = **Flamelet Generated Manifold** #L75126。
2. **算小火焰与 PDF 表**：在 Flamelet 与 Table 页完成小火焰生成和 PDF 查表计算 #L75128。
3. **选封闭模型**：在 Premix 页 Turbulence-Chemistry Interaction 选 **Turbulent Flame Speed**，并设定所有相关参数 #L75128。
4. **导入输运数据**：确保导入 CHEMKIN 机制、热力学数据**以及输运数据文件**；Properties 页的 **Strained Laminar Flame Speed** 选项只有在导入了输运数据文件时才出现，勾选它 #L75130。
5. **生成应变小火焰表**：点 **Compute Strained Laminar Flame Speed Table**，Fluent 为不同混合物分数点与不同应变率生成应变小火焰 #L75136。
6. **非绝热设置（如适用）**：若模拟非绝热应变速率的火焰速度，把 **Number of Heat Loss Points** 设为不等于 1 的值；各点代表热损失参数（Theory Guide 式 8.139）的不同取值 #L75138、#L75142。
7. **显示/检查**：生成后点 **Display Strained Flamelets...** 打开 Flamelet 2D Curves 对话框，其中 Flame Speed 出现在 Flamelet Variable 列表 #L75146-#L75148。
   - 选 **X-Axis Function** = Strain Rate 或 Mixture Fraction；未选的那个变量将被固定为常数 #L75154。
   - 选 **Slice by** 离散化类型：Index → 填被固定变量的离散索引（取值范围为 Min/Max 显示的点数，等于后处理火焰数据所用点数）；Value → 填被固定变量的数值（Min/Max 给可输范围）#L75156-#L75160。
   - 点 **Plot**；可用 **Write to File** 把小火焰表结果写入文件 #L75162-#L75164。

## Heat Loss Points 规则（关键数值）

| 项 | 规则 | 依据 |
|:---|:---|:---|
| 默认值 | **1** → 对应**绝热**应变火焰速度 | #L75142 |
| 多热损失点时的步长 | 按热损失参数 **0.05** 递增计算 | #L75142 |
| 示例 | 设 3 个热损失点 → 计算热损失参数 **0、0.05、0.1** 的应变速率的非绝热火焰速度（共 3 个） | #L75142 |
| 推荐点数 | 大多数应用 **< 10 个热损失点足够** | #L75142 |
| 理论依据 | 热损失参数见 Theory Guide 式 8.139；详见 Strained Non-Adiabatic Flame Speed | #L75142-#L75144 |

## 边界与排错

- 若 Properties 页看不到 Strained Laminar Flame Speed：最常见原因是未同时导入**输运数据文件**（仅有 CHEMKIN 机制和热力学数据不够）#L75130。
- 若看不到/不能显示应变小火焰：先将 Turbulence-Chemistry Interaction 选为 Turbulent Flame Speed 并先点 Compute Strained Laminar Flame Speed Table 生成表 #L75128、#L75136、#L75146。
- Number of Heat Loss Points 保持默认 1 只算绝热；要非绝热须改非 1（如 3 对应 0/0.05/0.1）；设过多点计算量与存储增大，手册建议多数应用少于 10 点 #L75138-#L75142。
- 在 Flamelet 2D Curves 中，范围 Min/Max 随 Slice by=Index（后处理点数）或 Value（变量数值范围）含义不同，勿把数值当索引填 #L75156-#L75160。
- 本页对应 FGM 应变层流火焰速度，非 steady/unsteady diffusion flamelet 的普通小火焰曲线显示；详见 Theory Guide Strained Laminar Flame Speed #L75168。

## 相关

- [[Fluent部分预混-未燃混合物性多项式与层流火焰速度速查]]
- [[Fluent部分预混-Premix页火焰传播参数与FGM封闭设置速查]]
- [[Fluent部分预混-FGM启用与优势与进度变量定义]]
