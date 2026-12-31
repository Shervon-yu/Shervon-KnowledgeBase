---
type: concept
title: Fluent网格自适应实例
question: 书中用边界寄存器、区域寄存器、场变量寄存器与纯表达式做网格自适应时，各有什么典型做法与推荐阈值？
description: §38.3 四类实例：Boundary Cell Register（按体积距离）、Region Cell Register（指定形状区域）、Field Variable Cell Register（缩放梯度按阈值标记）、Expression Adaption（布尔表达式标记）。含 Cell Registers 创建、Display 查看与自适应触发操作。
aliases: [Adaption Examples, Fluent自适应示例, Expression Adaption Refinement]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §38.3
    lines: "#L109581-#L109706"
related: ["[[Fluent求解自适应网格使用准则与适用边界]]", "[[Fluent网格细化与粗化设置流程]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Fluent区域寄存器与边界寄存器创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格自适应实例

> 覆盖：《Ansys Fluent User's Guide》§38.3（#L109581-#L109706）。页型：P-04 查表页（四类示例的条件与推荐取值）。

## 查询对象与口径

本节给出基于不同类型 cell registers 及仅用表达式的网格自适应示例（《Ansys Fluent User's Guide》§38.3 #L109583）。全为文字说明配 GUI/网格前后对比图；图 38.24–38.36 均不逐图收录。

## 1. 边界单元寄存器（§38.3.1）

| 项 | 要点 | 行号 |
|:---|:---|:---|
| 何时用 | 边界附近需要更多单元时用 boundary adaption：标记或细化所选边界 zone 邻近单元；因重要流体相互作用常发生在此类区域（如壁面附近边界层强速度梯度） | #L109595 |
| 建寄存器入口 | Manual Mesh Adaption 的 Predefined Criteria 按钮（按 §38.2.1.1 Cell Distance）或 Boundary Register 对话框 | #L109599 |
| 不能做什么 | 该过程**不能提高曲面的分辨率**；若曲面形状重要且曲面需更多单元，须在把网格读入求解器前创建足够表面节点 | #L109607 |
| 效果 | 可增加单元数（Figure 38.25 自适应前→Figure 38.26 自适应后；整图不引） | #L109607-#L109617 |

## 2. 区域单元寄存器（§38.3.2）

| 项 | 要点 | 行号 |
|:---|:---|:---|
| 场景 | 机翼绕流：近翼面网格已细；为捕获机翼唇口表面出现的流动分离，用鼠标探针选唇口周围圆形区域、标记其中单元后细化 | #L109621 |
| 结果 | Figure 38.27（自适应前）、Figure 38.28（按区域标记设置，整页图）、Figure 38.29（区域寄存器自适应后的机翼网格）；图不引 | #L109621-#L109639 |

## 3. 场变量单元寄存器：梯度、缩放等（§38.3.3）

- 原理：对 point-insertion 自适应方案直接做误差估计困难（准确估计与建模自适应网格误差复杂），CFD 尚无完整严谨的误差估计与收敛理论；假设最大误差出现在高梯度区，可用流场演化中的现成物理特征驱动网格自适应（#L109643）。
- 推荐取值（#L109645、#L109653）：

| 缩放选项 | 参数 | 首试推荐值 | 备注 |
|:---|:---|:---|:---|
| Scaling Option | Cells More Than（细化阈值） | **0.3–0.5** | 取值越小→自适应区域越大（#L109645） |
| Scaling Option | Cells Less Than（粗化阈值） | **0.7–0.9** | 取值越小→自适应区域越大（#L109645） |
| Scale by Global Maximum | 粗化阈值 Coarsening threshold | **0.2–0.4** | 取值越小→自适应区域越大（#L109653） |
| Scale by Global Maximum | 细化阈值 refinement threshold | **0.5–0.9** | 取值越小→自适应区域越大（#L109653） |

- Scale by Global Maximum 将 $e_{i1},e_{i2},e_{i3}$ 的取值用其在域内最大值缩放，故对任何自适应变量都得到与问题无关的 [0, 1] 范围（#L109647）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dfrac{\left|e_i\right|}{\max\left|e_i\right|}$ | （38-1） |
| **文字式** | $\dfrac{\left|\text{误差}_i\right|}{\max\left|\text{误差}_i\right|}$ |  |

  其中 $e_i$ 为被缩放的场量（原文列出 $e_{i1},e_{i2},e_{i3}$ 三种导出差分形式），分母为全域内 $\left|e_i\right|$ 的最大值；无量纲，值域 [0, 1]；式号 (38.1)（#L109647-#L109649）。
- 用导数与缩放选项可建细化寄存器（Figure 38.30 Field Variable Refinement Register），再用 Cells Less Than 类型的场变量寄存器建粗化寄存器（Figure 38.31 Field Variable Coarsening Register）；两类寄存器可在 Manual 或 Automatic Mesh Adaption 对话框中组合成自适应控制参数（Figure 38.32）（#L109655-#L109673）。

## 4. 表达式自适应细化（§38.3.4）

| 用法 | 原文示例 / 要点 | 行号 |
|:---|:---|:---|
| 有无 cell registers | 表达式可用于 refinement 与 coarsening criteria：可配合或不配合 cell registers；GUI 示例分简单（Figure 38.33、38.34）与高级（Figure 38.35、38.36）设置 | #L109677-#L109697 |
| 布尔与后处理变量组合 | `AND(OR(Static-Pressure<0.5[Pa], CellRefineLevel<3), CellVolume>1e-06[m^3])` | #L109699-#L109701 |
| 布尔与 cell register 组合 | 细化出口附近且压力小于 p0 的单元：`AND(Pressure<p0 [Pa], near_outlet_cells)`；p0 为常数实数值，near_outlet_cells 为带指定值的 boundary cell register（见 Boundary，p.3888） | #L109703-#L109705 |

## 例外 / 未定项

- 本节 GUI 截图与网格前后图未给文字参数表，除所引阈值与表达式外不补造数值（#L109603、#L109609、#L109615、#L109625、#L109631、#L109637、#L109657、#L109663、#L109671、#L109679、#L109685、#L109689、#L109695）。
- 式 (38.1) 的 $e_i$ 在正文以 $e_{i1},e_{i2},e_{i3}$ 出现，下标含义见 §39.2.4 场变量寄存器（[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]）。

## 相关

- [[Fluent求解自适应网格使用准则与适用边界]]
- [[Fluent网格细化与粗化设置流程]]
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]
- [[Fluent区域寄存器与边界寄存器创建流程]]
- [[Ansys Fluent User's Guide]]
