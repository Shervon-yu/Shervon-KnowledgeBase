---
type: concept
title: Fluent拉格朗日壁膜-启用与壁膜模型设置流程
question: 在 Fluent 中启用拉格朗日壁膜（LWF）模型并按什么顺序设置撞击/飞溅、区域参数、膜剥离与膜分离等选项，哪些选项随选择自动联动？
description: 依据 Fluent 2024 R2 用户指南 §24.6（P-02 操作流程页，sources 覆盖整节）：先建至少一条 DPM 注射并启用非稳态颗粒追踪，在 Wall 对话框 DPM 页选 Discrete Phase BC Type=wall-film…
aliases: [Lagrangian Wall Film, LWF setup, wall-film boundary condition, Impingement/Splashing Model, Film Stripping, Film Separation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.6
    lines: "#L81496-#L81839"
related: ["[[Fluent拉格朗日壁膜-颗粒材料假设与边界相遇规则]]", "[[Fluent拉格朗日壁膜-不兼容模型与网格限制]]", "[[Fluent壁膜-撞击飞溅模型与膜剥离分离选项速查]]", "[[Fluent壁膜凝结-启用步骤与限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent拉格朗日壁膜-启用与壁膜模型设置流程

> 覆盖：《Ansys Fluent User's Guide》§24.6（#L81496-#L81839）。页型：P-02 操作流程页。

## 目标与前提

拉格朗日壁膜（LWF）模型用 DPM 颗粒表示壁膜，可预测液滴或多组分颗粒撞壁后形成薄膜及其在壁面上的生成与流动；模型含四个子题：初始撞击壁面的相互作用、壁面后续追踪、膜变量计算、与气相的耦合（`#L81500-#L81508`）。**前提**：LWF 仅可用于非稳态颗粒追踪（`#L81526`）；已定义一个或多个 DPM 注射后才能在 Wall 对话框 DPM 页选择 wall-film（`#L81510`）。所有输入与模型参数都在 Boundary Conditions → Wall 对话框的 DPM 页设置（`#L81510`）。

## 有序步骤

1. **指定壁膜边界**：Wall 对话框 DPM 页 Discrete Phase BC Type 选 **wall-film**；选中后 Fluent 自动在 Discrete Phase Model 对话框 Physical Models 页启用 **Consider Children in the Same Tracking Step**（`#L81510`、`#L81666`）。
2. **按需启用/设置 DPM 页的模型**（`#L81562-#L81586`）：
   - **Particle-Wall Heat Exchange**（见 §24.4.5）；
   - **Film condensation**（见 §24.6.3）；
   - **Gas-side boundary layer model**（**默认启用**，见 §24.6.4）；
   - **Particle erosion**（需全局 Erosion/Accretion 选项，见 §24.4.6）；
   - **Initialize wall film**（膜初始化/patch，见 §24.6.5）。
3. **选撞击/飞溅模型**（Impingement/Splashing Model）：stanton-rutland（默认）、kuhnke、stochastic kuhnke；要模拟飞溅须给 **Number of Splash Drops**，其值为 0 表示不使用飞溅模型；kuhnke 须给 Ra、Rz，stochastic kuhnke 须给 Rz（`#81588-#81600`）。
4. **设区域参数**（Regime Parameters）：stanton-rutland/kuhnke 在 critical temperature factor 与 calibratable temperature 中选一确定临界转变温度；stochastic kuhnke 须给 Upper Deposition Limit Offset、Deposition Delta T、Laplace Number Constant、Partial Evaporation Ratio（`#81604-#81622`）。
5. **按需启用膜剥离**：勾 Particle Stripping 并给 Critical Shear Stress；超过时从有液膜的面上取质量；可用 TUI 设直径系数与质量系数（`#81624-#81642`）。
6. **按需选膜分离模型**：Film Separation Model 下拉可选 o'rourke、foucart（仅 3D）、friedrich；并给 Critical Weber Number 与 Film Separation Angle（`#81644-#81662`）。
7. **按需设置膜-壁传热与壁温限制器**（TUI，见 §24.6.2.1–24.6.2.2、[[Fluent拉格朗日壁膜-膜壁传热模型与壁温限制器要点]]）；**按需初始化壁膜**（§24.6.5、[[Fluent壁膜-初始化patch流程与膜质量公式]]）。

## 完成判据与注意

- 壁膜模型**仅当** Wall 对话框 DPM 页选了 wall-film 边界类型时才适用；壁膜颗粒遇到其他类型边界会从膜释放成自由流颗粒——例外是 trap（被壁面吸收并同时释放动量、能量与组分源项）与 symmetry（反射）；运动壁面上壁膜颗粒移入未选 wall-film 的 zone 时服从该 zone 的边界条件（`#81552-#81558`）。
- 选 wall-film 前须确认不与其他模型冲突（见 [[Fluent拉格朗日壁膜-不兼容模型与网格限制]] 与 [[Fluent拉格朗日壁膜-颗粒材料假设与边界相遇规则]]）。
- 两个 TUI 子节的命令名在原文 md 中缺失（原文为对话框/截图，OCR 未带出），页面只记语义并标为未定项（`#81670-#81708`）。

## 相关

- [[Fluent壁膜-撞击飞溅模型与膜剥离分离选项速查]]：第 3–6 步各选项的键值表。
- [[Fluent壁膜凝结-启用步骤与限制]]：Film Condensation 的启用步骤。
- [[Fluent壁膜-气侧边界层模型默认启用规则]]：第 2 步气侧边界层模型。
- [[Fluent壁膜-初始化patch流程与膜质量公式]]：Initialize Wall Film。
