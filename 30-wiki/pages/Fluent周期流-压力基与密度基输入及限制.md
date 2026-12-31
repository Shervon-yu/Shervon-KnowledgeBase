---
type: concept
title: Fluent周期流-压力基与密度基输入及限制
question: Fluent 的流向周期（充分发展）流动用什么边界条件与求解器选项，压力基与密度基求解器的输入有何不同，有哪些建模限制？
description: 依据 Fluent 2024 R2 §9.2，流向周期流要求不可压、无净质量加入；压力基可在 Periodic Conditions 对话框指定质量流量或压力梯度（β 迭代默认 2 次），密度基只能指定周期压力跳变；后处理中压力梯度等值线是辅助场，密度基只报压力线性分量。
aliases: [周期流, 流向周期流, Streamwise-Periodic Flow, Periodic Flows, 周期边界质量流量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §9.2
    lines: "#L53659-#L53816"
related: ["[[Fluent网格模式周期边界的创建规则]]", "[[Fluent可压缩流-建模输入与边界条件口径]]", "[[Fluent压力速度耦合算法与欠松弛]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent周期流-压力基与密度基输入及限制

## 单点断言

流向周期流（streamwise-periodic / fully-developed flow）的几何与流场沿流向重复、每个周期模块上压降恒定（§9.2.1.1）。**压力基求解器**可在 Periodic Conditions 对话框指定**质量流量**或**压力梯度**，**密度基求解器**只能指定**周期压力跳变（Periodic Pressure Jump）**；指定质量流量时压力梯度 β 需迭代求出，其子迭代次数默认 **2**（§9.2.2–§9.2.3，`#L53659-#53816`）。

## 适用与限制（§9.2.1.2）

手册列出的限制（`#L53659-#53816`）：

- 流动必须**不可压**。
- 瞬态 + 平移周期边界：建议指定压力梯度。
- 密度基求解器只能给 pressure jump；压力基可给 pressure jump 或 mass flow rate。
- 不允许入口/出口有净质量加入，也不允许额外源项。
- 组分只有在问题含入口/出口（无净质量加入）时才可模拟；不允许反应流。
- 指定周期质量流量时，Fluent 假定全部流量通过**一个**周期连续面区；多于 1 对周期边界不支持质量流量规格。
- 稳态颗粒轨迹仅当颗粒能离开计算域且不产生不完整轨迹时可模拟。
- 多相流可与平移周期边界合用，但**不能**用质量流量规格，可用恒定压力梯度。
- 压力基求解器：指定非零质量流量和/或压力梯度的周期边界不能用于变密度流；密度基：周期压力跳变不能用于密度是压力函数的流动。
- 周期边界节点上的温度/压力等值线取相邻单元值的加权平均，因此对应周期面与影子面上的显示值可能不同。
- 含传热的周期模拟另见周期传热限制。

## 压力基求解器输入（§9.2.2）

前提：网格有互相平行且等大的平移周期边界；通过 **Setup → Boundary Conditions → Periodic Conditions...** 打开对话框（`#L53659-#53816`）：

1. 选 **Specify Mass Flow** 或 **Specify Pressure Gradient**。多数问题质量流量已知；未知而压力梯度已知时选后者。
2. 输入值：Specify Mass Flow → 输 Mass Flow Rate（轴对称问题为每弧度质量流量），可选压力梯度初值；Specify Pressure Gradient → 输 Pressure Gradient。
3. 设 Flow Direction：在 X,Y,Z（2D 为 X,Y）填一点，方向为从原点到该点的矢量，必须与周期平移方向平行或反向。
4. 若选了质量流量，设置计算 β 的参数（见下）。

设好输入后求解周期速度场至收敛（`#L53659-#53816`）。

### β 的计算参数（§9.2.2.1）

- **Number of Iterations**：压力修正步内对 β 修正的子迭代次数（发生在 SIMPLE、SIMPLEC、PISO 的压力修正步中）；按目标质量流量与实际值之差修正 β，默认 **2** 次，多数问题足够，增大可加速收敛。
- **Relaxation Factor**：控制 β 迭代收敛的欠松弛因子。
- 可选 **Pressure Gradient** 初值加速收敛；计算后该字段显示当前 β，点 **Update** 可随时把当前值写入（`#L53659-#53816`）。

## 密度基求解器输入（§9.2.3）

前提同样为互相平行且等大的平移周期边界（`#L53659-#53816`）：

1. 在 Periodic 对话框中指示周期类型为 **Translational**（默认）。
2. 设置 **Periodic Pressure Jump**（理论指南式 1.21）。

然后求解周期速度场至收敛。

## 监控与后处理（§9.2.4–§9.2.5）

- 指定质量流量时，可建包含 **periodic pressure gradient** 的 report plot 监视压力梯度，以确认收敛（`#L53659-#53816`）。
- 速度场应完全周期；密度基求解器只报告压力场的线性分量（非周期）；压力基报告的是式 1.22 中的周期压力场 $\tilde p(\vec r)$。
- **Contours of Pressure Gradient** 是求解器使用的辅助压力场，不代表真实量。
- 若指定质量流量并让 Fluent 计算压力梯度，可在 Periodic Conditions 对话框查看当前 Pressure Gradient。

## 相关

- 周期边界的网格创建见 [[Fluent网格模式周期边界的创建规则]]。
- 压力耦合算法见 [[Fluent压力速度耦合算法与欠松弛]]。
