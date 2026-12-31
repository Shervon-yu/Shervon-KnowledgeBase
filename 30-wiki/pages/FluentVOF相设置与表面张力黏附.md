---
type: concept
title: FluentVOF相设置与表面张力黏附
question: Fluent VOF 的表面张力、壁面黏附与跳面黏附怎么设，CSF/CSS 与默认常数是多少，有哪些限制？
description: VOF 表面张力模型（CSF/CSS）、Wall Adhesion 与 Jump Adhesion 设置、Implicit Body Force、默认常数与 TUI 控制、互斥限制、后处理变量及凝固/熔化相变参数。
aliases: ["VOF表面张力", "Wall Adhesion", "CSS黏附", "Jump Adhesion"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.3.10.1
    lines: "#L87498-#L87805"
related: ["[[FluentVOF主相与次相定义流程]]", "[[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]", "[[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVOF相设置与表面张力黏附

> 覆盖：《Ansys Fluent User's Guide》（#L87498-#L87805）。页型：P-04 查表页。

## 查询对象与口径
查询键为表面张力/黏附模型、系数默认值、TUI 默认值与适用限制。

## 键值表


### 定义

VOF 计算的相定义在 Multiphase Model 对话框 **Phases** 标签完成；表面张力与壁面黏附在 **Phase Interaction > Forces** 标签设置（《Ansys Fluent User's Guide》§26.3.9 `#L87498`、§26.3.10.1 `#L87562`）。

### 表面张力与黏附（§26.3.10.1，`#L87560-#L87660`）

表面张力重要性由毛细数 $Ca$（Theory Guide 式 14.32）或 Weber 数 $We$（式 14.33）判断；当 $Ca$ 或 $We$ 超过相应界限时可忽略表面张力——OCR 文本此处丢符号，**OCR 待核**（`#L87560`）。

设置步骤（Phase Interaction > Forces 或 Global Options 标签，`#L87562-#L87610`）：

1. 在 Global Options 标签启用 **Surface Tension Force Modeling**；Surface Tension Coefficients 可选 constant、polynomial、piecewise-linear、piecewise-polynomial 或 user-defined，也可用 RGP 表；若选 none 则表面张力建模自动关闭（`#L87574-#L87578`）。
2. 选择表面张力方法：**Continuum Surface Force（CSF）** 或 **Continuum Surface Stress（CSS）**（`#L87580`）。
3. 对每一对要计表面张力的相给表面张力系数：Constant Value；随温度变化的多项式/分段多项式/分段线性（仅能量方程开启时可用）；或用户自定义（可为空间变量或时间的函数）（`#L87582-#L87596`）。**所有表面张力系数默认 0**，表示两相界面间无表面张力效应（`#L87596`）。
4. 勾选 **Wall Adhesion** 后在每个壁面边界条件指定接触角（`#L87602`）。
5. 勾选 **Jump Adhesion** 后在 Porous Jump 对话框指定多孔跳面的接触角，定义与量测同壁面黏附（`#L87604`）。
6. 点 Apply。

**重要建议**：涉及表面张力时推荐在 Multiphase Model 的 Body Force Formulation 开启 **Implicit Body Force**，通过计入动量方程中压力梯度与表面张力的部分平衡改善收敛（`#L87600`）。

**限制（`#L87616-#L87620`）**：
- 启用 Wall Adhesion 与 Jump Adhesion 时必须给非零表面张力系数。
- Jump Adhesion 不能与 Continuum Surface Stress 模型同用。
- Continuum Surface Stress 与 Jump Adhesion 均不能与 Coupled Level Set + VOF 同用。
- Jump Adhesion 只支持 surface tension 的 cell-based smoothing；启用时 Fluent 自动设好表面张力设置，可用 `solve/set/surface-tension` 查看（`#L87608`）。

**TUI `solve → set → surface-tension` 的平滑与曲率默认（`#L87624-#L87644`）**：
- 是否节点基平滑：默认 **yes**（读入 Ansys Fluent 13 之前创建的 case 时默认 cell-based smoothing）。
- 平滑次数：默认 **2**；更高值有助于减小高度扭曲、非均匀网格的寄生电流（Fluent 2020 R1 之前创建的 case 默认只平滑一次）。
- 平滑松弛因子：默认 **1**；用于体积分数平滑引发问题（如带壁面黏附、液体自入口进入）的场合。
- 是否用节点体积分数梯度算曲率：默认 **yes**，比用单元中心梯度结果更好。

**后处理变量**（启用 Surface Tension Force Modeling 后，Phases... 类别下）：Smoothed VOF Gradient-dX、-dY、-dZ 与 Smooth VOF Gradient Magnitude（`#L87646-#L87652`）。

**精度与网格**：表面张力效应在四边形或六面体网格区域更准确；若不能全流域使用，则在受影响区域用四边形/六面体的混合网格（`#L87656`）。Fluent 对平滑体积分数用节点基平滑、对平滑曲率用节点基梯度（`#L87658`）。表面张力压跳是间断且局部作用于界面，数值上通过在有限界面宽度内平滑体积分数分布近似处理；平滑过程依赖网格，其量与性质可能显著影响表面张力结果（`#L87660-#L87664`）。

### VOF 中的凝固/熔化（§26.3.12，`#L87797-#L87805`）

可在单相或多相中建凝固/熔化；对不熔化/不凝固的相应把潜热、液相线温度 $T_{liquidus}$、固相线温度 $T_{solidus}$ 均设为 0（OCR 在潜热符号处缺字，OCR 待核）。

### 适用范围与边界

- 表面张力系数默认全为 0；开黏附必须给非零值（`#L87596`、`#L87616`）。
- CSS、Jump Adhesion 与 Coupled Level Set + VOF 的组合限制见上（`#L87620`）。
- 相局域紧致离散见 [[FluentVOF相局域紧致格式与显式时间步设置]]。

## 相关
- [[FluentVOF主相与次相定义流程]]
- [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]
- [[Fluent多相流模型专属求解策略-VOF-Mixture-Eulerian]]
- [[Ansys Fluent User's Guide]]
