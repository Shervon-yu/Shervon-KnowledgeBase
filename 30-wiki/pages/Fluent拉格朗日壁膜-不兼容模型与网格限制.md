---
type: concept
title: Fluent拉格朗日壁膜-不兼容模型与网格限制
question: Fluent 拉格朗日壁膜（LWF）模型与哪些辐射、壁膜、网格算法或边界条件不兼容或被自动禁用，重叠网格下液膜区必须满足什么条件？
description: 依据 Fluent 2024 R2 用户指南 §24.6.1（P-01 单点断言）：LWF 仅支持非稳态颗粒追踪，不兼容壁面悬挂节点网格加密、Rosseland 辐射模型、Workpile Algorithm（选壁膜时自动禁用）、Eulerian Wall Film（EWF，二者互斥须先取消 wall-film），重叠网格仅当液膜区完全位于单个重叠网格内且颗粒不进入背景与部件网格重叠区时可用；
aliases: [LWF limitations, wall film incompatibilities, hanging node refinement, Rosseland, Workpile Algorithm, EWF incompatible]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.6
    lines: "#L81524-#L81550"
related: ["[[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]", "[[Fluent拉格朗日壁膜-颗粒材料假设与边界相遇规则]]", "[[Fluent壁膜凝结-启用步骤与限制]]", "[[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent拉格朗日壁膜-不兼容模型与网格限制

> 覆盖：《Ansys Fluent User's Guide》§24.6（#L81496-#L81839）。页型：P-01 断言页（适用边界）。

## 单点断言

拉格朗日壁膜模型只在**非稳态颗粒追踪**下可用，并受下列互斥/网格限制（§24.6.1，`#L81524-#L81550`）。

## 依据：逐项限制

| 项 | 原文约束 |
|:--|:--|
| 颗粒追踪 | LWF **仅**可用于 Unsteady Particle Tracking（`#L81526`） |
| 壁面网格加密 | 与壁面上的 **hanging node mesh refinement** 不兼容；流体网格可以自适应，但加密后的网格**不得接触启用壁膜模型的壁面**（`#L81530`） |
| 颗粒材料 | 假定液体颗粒材料：惰性颗粒与壁膜边界作用时在壁膜模型计算中按液体处理；燃烧颗粒仅在启用 Wet Combustion Model 且颗粒液相分数非零时适用壁膜；干燃烧颗粒撞壁膜边界会粘在壁上并服从燃烧颗粒定律（`#L81532`） |
| 辐射 | 与 **Rosseland Radiation** 模型不兼容（`#L81534`） |
| Workpile | **Workpile Algorithm** 选项对壁膜边界条件不可用；在壁面选壁膜时自动禁用（`#L81536`） |
| 欧拉壁膜 | **Eulerian Wall Film（EWF）** 与拉格朗日壁膜边界条件不兼容；要用 EWF 须先在 Wall 对话框 DPM 页取消 wall-film（`#L81538`） |
| 重叠网格 | 仅当液膜 zone **完全包含在单个 overset 网格内**时可用；拉格朗日壁膜颗粒不得进入背景网格与部件网格的重叠区（`#L81540`）；原文称图 24.52 为合法配置、图 24.53 为膜区跨越背景与部件网格的非法配置（`#L81540-#L81548`；两图在 md 中仅存一个整页图占位，不引） |

## 相关

- [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]]：启用与模型设置步骤。
- [[Fluent拉格朗日壁膜-颗粒材料假设与边界相遇规则]]：壁膜颗粒遇各边界类型的去向。
- [[Fluent壁膜凝结-启用步骤与限制]]：Film Condensation 的限制。
