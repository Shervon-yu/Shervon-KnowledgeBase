---
type: concept
title: Fluent旋流湍流模型-Swirl数与RSM选型
question: Fluent 中有旋流的湍流流动应选哪种湍流模型，Swirl 数如何定义，弱/强旋流分别推荐什么模型？
description: 依据 Fluent 2024 R2 §9.3.2，Swirl 数 S 为角动量轴通量与轴向动量轴通量之比（式 9.15，含水力半径）；弱到中等旋流 RNG k-ε 与 realizable k-ε 优于标准 k-ε，强旋流强烈推荐 RSM；壁面主导旋流生成时非平衡壁面函数可改善预测。
aliases: [旋流湍流模型, Swirl Number, RSM, RNG k-epsilon, 旋流数]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §9.3
    lines: "#L53817-#L54012"
related: ["[[Fluent轴对称旋流-设置与分步求解策略]]", "[[Fluent单参考系MRF设置]]", "[[Fluent多运动参考系MRF-冻结转子与适用限制]]", "[[Fluent周期流-压力基与密度基输入及限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent旋流湍流模型-Swirl数与RSM选型

## 单点断言

对有显著旋流的湍流（旋风分离器、旋流射流等），Fluent 推荐优先考虑 **RNG k-ε、realizable k-ε 或雷诺应力模型（RSM）**：弱到中等旋流时 RNG 与 realizable k-ε 相对标准 k-ε 有可观改进；**强旋流强烈推荐 RSM**（只有二阶矩闭合能严格模化强湍流各向异性）（§9.3.2，`#L53817-#L54012`）。

## Swirl 数的定义（§9.3.2）

|  |  |  |
|:---|:---:|---:|
| **符号式** | $S=\dfrac{\int r\,w\,\vec{\nu}\cdot d\vec{A}}{\overline{R}\int u\,\vec{\nu}\cdot d\vec{A}}$ | （9-3） |
| **文字式** | $\text{旋流数}=\dfrac{\int\text{半径}\times\text{周向速度}\times\text{速度矢量}\cdot d\text{面积矢量}}{\text{水力半径}\times\int\text{轴向速度}\times\text{速度矢量}\cdot d\text{面积矢量}}$ |  |

式(9-3) 对应原文式 9.15，$\overline{R}$ 为水力半径（hydraulic radius）（`#L53817-#L54012`）。原文以 Swirl 数划分强弱旋流，但 OCR 文本中阈值括号为空；应用时以原文 PDF 的阈值为准。

## 选型依据（§9.3.2）

- **弱到中等旋流**：RNG k-ε 与 realizable k-ε 均比标准 k-ε 有可观改善（见理论指南 RNG k-ε / Realizable k-ε 的 Swirl Modification）。
- **强旋流**：强烈推荐 **RSM**（二阶矩闭合可严格体现强湍流各向异性）。
- **壁面角色**：旋风分离器、旋流燃烧器中近壁湍流模化多为次要问题，预测保真度主要取决于核心区湍流模型精度；但若壁面主动参与旋流生成（由压力梯度产生二次流与涡流），**非平衡壁面函数**往往能改善预测，因为其平均速度壁面律对压力梯度敏感（`#L53817-#L54012`）。

## 相关适用边界（§9.3.1）

- 轴对称带旋流/旋转：可用 2D 轴对称并预测周向（swirl）速度——轴对称假设意味着无周向梯度，但可有非零旋流速度。
- 有周向几何变化和/或流动梯度时须 3D 模型；3D 旋流/旋转没有专门输入、也没有专门求解步骤，但可考虑在设置速度入口时用柱坐标系，并可逐步提高转速以稳定求解。
- 旋转边界穿过流体（叶轮叶片、开槽/带缺口表面）必须用运动参考系；多个旋转边界可用多参考系或混合平面（见第 10 章页）。

## 相关

- 轴对称旋流设置与分步求解见 [[Fluent轴对称旋流-设置与分步求解策略]]。
- 单运动参考系见 [[Fluent单参考系MRF设置]]；多运动参考系见 [[Fluent多运动参考系MRF-冻结转子与适用限制]]。
