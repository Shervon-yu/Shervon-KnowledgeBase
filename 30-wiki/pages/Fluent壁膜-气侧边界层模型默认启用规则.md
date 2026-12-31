---
type: concept
title: Fluent壁膜-气侧边界层模型默认启用规则
question: Fluent 拉格朗日壁膜模型的 Gas-Side Boundary Layer Model 默认是否启用，它服务于哪些过程，在什么情况下即使取消勾选也始终使用边界层公式？
description: 依据 Fluent 2024 R2 用户指南 §24.6.4（P-01 单点断言）：Gas-Side Boundary Layer Model 默认启用，为膜蒸发与沸腾的质量、传热方程启用边界层公式；取消勾选 Wall 对话框 DPM 页该项可禁用它，但启用 Film Condensation 时无论凝结率还是蒸发率都始终使用边界层公式。
aliases: [Gas-Side Boundary Layer Model, gas side boundary layer, film vaporization boundary layer]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.6
    lines: "#L81768-#L81772"
related: ["[[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]", "[[Fluent壁膜凝结-启用步骤与限制]]", "[[Fluent拉格朗日壁膜-膜壁传热模型与壁温限制器要点]]", "[[Fluent壁膜-初始化patch流程与膜质量公式]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent壁膜-气侧边界层模型默认启用规则

> 覆盖：《Ansys Fluent User's Guide》§24.6（#L81496-#L81839）。页型：P-01 断言页。

## 单点断言

**Gas-Side Boundary Layer Model 默认启用**，为膜蒸发与沸腾的质量与传热方程启用边界层公式（Theory Guide "Film Vaporization and Boiling" 与 "Energy Transfer from the Film"）；虽可取消勾选禁用，但**一旦启用 Film Condensation，凝结率与蒸发率都始终使用该边界层公式**（§24.6.4，`#L81770-#L81772`）。

## 依据与设置位置

- 启用位置：Wall 对话框 DPM 页 Discrete Phase Model Boundary Conditions 组的 **Gas-Side Boundary Layer Model** 勾选（`#L81772`）。
- 禁用法：清除该勾选（`#L81772`）。
- 自动联动：在 Wall 对话框对某壁面启用 Film Condensation 时，若该选项原先被禁用，Fluent 自动启用（§24.6.3，`#L81752`）。

## 相关

- [[Fluent壁膜凝结-启用步骤与限制]]：Film Condensation 的自动联动。
- [[Fluent拉格朗日壁膜-膜壁传热模型与壁温限制器要点]]：膜-壁传热模型。
- [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]：总设置流程。
