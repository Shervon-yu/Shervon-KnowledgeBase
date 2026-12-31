---
type: concept
title: Fluent湍流入口边界条件-必填变量与RSM指定方法速查
question: Fluent 各湍流模型在速度入口或压力入口最少要给定哪些湍流量，RSM 的雷诺应力如何指定，层流区和 SRS 入口波动速度有哪些选项？
description: 用户指南 §15.17.2–§15.17.5：SA 入口给定修正湍流粘度 ν~；k-ε/k-ω 入口给定 k 与 ε（或 ω）；RSM 默认按各向同性 2/3 k 与零剪应力生成雷诺应力，也可直接给定六个分量；层流区通过 TUI 或 Fluid 对话框设置；SRS 可给定非定常脉动速度。
aliases: [湍流入口边界条件, inlet turbulence, turbulent viscosity ratio, Reynolds-Stress Specification Method, ν~, modified turbulent viscosity, laminar zone, SRS inlet fluctuations]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §15.17
    lines: "#L63221-#L63306"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]", "[[Fluent湍流公共选项-默认值与可用模型速查]]", "[[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]", "[[Fluent湍流初始化-k与epsilon或omega的估算公式]]", "[[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]", "[[Fluent湍流模型选择要点]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湍流入口边界条件-必填变量与RSM指定方法速查

> 覆盖：《Ansys Fluent User's Guide》§15.17（#L63221-#L63306）

## 定义

湍流模型的入口边界条件决定下游湍流变量从入口起的演化；Fluent 要求不同模型在入口给出不同变量集合，而壁面边界条件由近壁处理内部处理（§15.17.1–§15.17.5 `#L63221`–`#L63306`）。本页按模型给出必填变量键与 RSM 的两种指定方式。

## P-04 速查表

| 模型 | 入口必填变量 / 键 | 壁面处理与补充 | 出处 |
|:---|:---|:---|:---|
| Spalart-Allmaras（SA） | **Modified Turbulent Viscosity（ν~，修正湍流粘度）** | 入口边界为速度入口或压力入口时均需给定；壁面条件由模型内部处理。入口给值是否合理直接影响下游解 | `#L63265`–`#L63271` |
| k-ε 系列 | **k** 与 **ε**（或 Turbulent Intensity / Viscosity Ratio 组合） | 壁面边界由近壁处理内部处理；入口湍流会显著影响下游解 | `#L63273`–`#L63275` |
| Standard / BSL / SST / GEKO 等 k-ω 模型 | **k** 与 **ω** | 同上 | `#L63273`–`#L63275` |
| 层流区（Laminar Zone） | 不选为“湍流”；TUI：`define/boundary-conditions/fluid` → 对 `Set Turbulent Viscosity to zero within laminar zone?` 答 `yes` | 功能：把层流区内的生产项和湍流粘度 μ_t 置零；在 Fluid 对话框启用 Laminar Zone 时默认执行同样设置；SA、RSM 也支持层流区 | `#L63277`–`#L63287` |
| RSM（默认方式） | **K** 或 **Turbulent Intensity**（通过 Reynolds-Stress Specification Method 选择） | 采用各向同性假设自动生成雷诺应力：法向应力 `#L63303` 的式 (15.4) `\overline{u_i'^2}=2/3 k`（i=1,2,3），剪应力 `#L63305` 的式 (15.5) `\overline{u_i'u_j'}=0.0`；湍流变量初始化同样使用该式 | `#L63295`–`#L63305`、`#L63329`–`#L63331` |
| RSM（直接给定） | Reynolds-Stress Specification Method 选 **Reynolds-Stress Components** | 直接输入六个雷诺应力分量；可用常数、profile 或 UDF 给出 | `#L63295`–`#L63301` |
| SRS（LES/混合）入口 | 可在速度入口和压力入口给定**非定常脉动速度（unsteady fluctuating velocity）** | 与给定的湍流参数一起产生具有真实湍流特征的入口脉动 | `#L63305`（SRS 段） |

## 入口值设置方式与边界

- 复杂流动、多入口时，指南更推荐在各入口指定 **Turbulent Intensity** 与 **Turbulent Viscosity Ratio**（典型 TI 1%–10%，粘度比 1–100）；具体换算公式见 [[Fluent湍流初始化-k与epsilon或omega的估算公式]]（`#L63307`–`#L63331`）。
- 层流区设置只影响所指定区域；对全湍流模型，入口仍需给湍流量。
- 壁面粗糙度与模型组合的禁用清单见 [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]；近壁处理选型见 [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]。
- RSM 的 ε 基/ω 基子模型选择见 [[Fluent雷诺应力模型子模型选型-epsilon基与omega基]]。

## 相关

- [[Ansys Fluent User's Guide]]：§15.17 原文。
- [[Fluent湍流壁面处理选型-不敏感壁面处理与壁面函数]]：入口之后的近壁处理。
- [[Fluent湍流公共选项-默认值与可用模型速查]]：各模型可用公共选项。
- [[Fluent壁面粗糙度-与湍流模型组合的禁用范围]]：同节 §15.17.1。
- [[Fluent湍流初始化-k与epsilon或omega的估算公式]]：由 TI 与粘度比估算入口值。
- [[Fluent湍流模型启用流程-模型选择-边界条件与初始化]]：入口条件是总流程第 3 步。
- [[Fluent湍流模型选择要点]]：模型本身的适用性。
