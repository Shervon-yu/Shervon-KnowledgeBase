---
type: concept
title: FluentDPM-自定义颗粒定律与UDF入口
question: Fluent DPM 的 Custom Laws 怎样用自定义定律替换或组合标准定律，Switching 下拉由什么 UDF 控制，DPM 对话框 UDF 页有哪些挂钩？
description: 依据 Fluent 2024 R2 用户指南 §24.3.21 与 §24.2.6，说明加载 UDF 后在 Set Injection Properties 的 Laws 勾 Custom 打开 Custom Laws 对话框，逐条颗粒定律下拉选标准定律或已加载 UDF；Switching 下拉选 DEFINE_DPM_SWITCH UDF 按模型条件切换定律；
aliases: [Custom Laws, Custom Particle Laws, Switching law, DEFINE_DPM_SWITCH, UDF DPM hooks]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L80765-#L80780"
related: ["[[FluentDPM-颗粒类型与激活的定律]]", "[[FluentDPM-节点基平均与源项线性化]]", "[[FluentDPM-破碎模型-各模型必填参数与默认值]]", "[[FluentDPM-注射类型与初始条件概述]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-自定义颗粒定律与UDF入口

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## Custom 定律的构造

若标准 Fluent 定律不足以描述离散相物理，可用 UDF 创建自定义定律修改；也可只用现有定律的一个子集（如 Law 1、2、4）或现有定律与 UDF 的组合（§24.3.21，`#L80765-#L80767`）。流程（`#L80769-#L80779`）：

1. 定义并加载 UDF 后，在 Set Injection Properties 对话框 Laws 下勾 **Custom**，打开 Custom Laws 对话框；
2. 在每条颗粒定律左侧的下拉中选该自定义定律所用的定律（列表含标准定律与已加载的 UDF）；
3. **Switching** 下拉：可用 UDF 自定义 Fluent 在定律间的切换方式，选一个 UDF（`DEFINE_DPM_SWITCH`），实现按模型条件变化所用定律；
4. 示例：用专门描述独特物理的脱挥发分 UDF 替换标准脱挥发分定律（对话框文中示例称 Law 2，阅读时以实际定律编号为准）。

## 其他 UDF 挂钩（§24.2.6）

在 Discrete Phase Model 对话框 UDF 页，UDF 可用于：加入附加强体力、修改相间交换项（源项）、沿颗粒轨迹计算/积分标量、加入非标准侵蚀率定义；下拉包括（`#L78656-#L78688`）：

- **Body Force**
- **Scalar Update**
- **Source**
- **Spray Collide Function**
- **DPM Time Step**
- **Erosion/Accretion**（启用该物理模型时）
- **Impingement Model、Film Regime、Splashing Distribution**（Wall 对话框 DPM 页选 wall-film 或启用 Eulerian Wall Film 模型时）；注意用户定义的 Impingement Model 与 Splashing Distribution 会**覆盖**拉格朗日或欧拉壁膜边界条件中所选的撞击/飞溅模型。
- 还可设 **Number of Scalars**，为每个颗粒分配标量存信息以实现自定义颗粒模型。

## 相关

- [[FluentDPM-颗粒类型与激活的定律]]：各标准定律编号。
- [[FluentDPM-节点基平均与源项线性化]]：与线性化不兼容的 UDF 宏。
- [[FluentDPM-注射类型与初始条件概述]]：UDF 初始化（DEFINE_DPM_INJECTION_INIT）亦用于注射。
