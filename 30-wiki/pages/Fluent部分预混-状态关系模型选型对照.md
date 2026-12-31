---
type: concept
title: Fluent部分预混-状态关系模型选型对照
question: 部分预混燃烧在 Species Model 的 Chemistry 页应怎样按预混方程（C 方程还是 G 方程）选择 State Relation 模型？各候选分别适合什么情形？
description: 选型对照：部分预混 C 方程可选 Chemical Equilibrium、Steady Diffusion Flamelet、Unsteady Diffusion Flamelet（稳态模拟从收敛的稳态扩散小火焰起步）或 FGM；G 方程只能选 Chemical Equilibrium 或 Steady Diffusion Flamelet。FGM 是有限厚度小火焰模型，其余为薄火焰面模型。
aliases: [部分预混 State Relation, 部分预混化学模型选择, FGM vs Steady Diffusion Flamelet, chemical equilibrium partially premixed]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2–§20.3.2.1
    lines: "#L74526-#L74532"
related: ["[[Fluent部分预混-入口流股数与FGM方程限制]]", "[[Fluent部分预混-启用与求解流程]]", "[[Fluent部分预混-FGM启用与优势与进度变量定义]]", "[[Fluent非预混燃烧-化学模型选型对照]]", "[[Fluent部分预混-预混入口混合物分数设定规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-状态关系模型选型对照

> 覆盖：§20.3.2.1 第 2b–4 步（#L74526-#L74532）

## 选择任务与约束

给定部分预混燃烧问题，先定 **Premixed Model**（C Equation 或 G Equation），再在 **Species Model → Chemistry** 的 **State Relation** 中选化学状态关系模型。硬约束：
- G Equation 仅非稳态（§20.2.1），且不能与 FGM 搭配（§20.3.1）；FGM 只能配 C Equation #L74482、#L74526-#L74528。
- 预混燃烧模型只能配压力基求解器，部分预混继承此限制 #L74266、#L74480。
- 薄火焰面（thin-flamelet）模型 = 平衡与扩散小火焰；有限厚度小火焰（finite-thickness flamelet）模型 = FGM #L74530。

## 候选 × 准则对照

| 候选 State Relation | 允许的预混方程 | 模型类别 | 适用情形 / 说明 | 依据 |
|:---|:---|:---|:---|:---|
| **Chemical Equilibrium** | C Equation 或 G Equation | 薄火焰面（平衡） | 化学平衡假设、快速化学；部分预混的平衡状态关系，计算成本低 #L74526-#L74530 | #L74526-#L74528 |
| **Steady Diffusion Flamelet** | C Equation 或 G Equation | 薄火焰面（稳态扩散小火焰） | 稳态扩散小火焰库；G 方程唯一可选的非平衡薄火焰面模型 #L74526-#L74530 | #L74526-#L74530 |
| **Unsteady Diffusion Flamelet** | **仅 C Equation** | 薄火焰面（非稳态扩散小火焰） | 仅用于从**已收敛的 Steady Diffusion Flamelet 解**出发的稳态模拟（或瞬态续算）；G 方程无此选项 #L74526 | #L74526 |
| **Flamelet Generated Manifold (FGM)** | **仅 C Equation（且仅 c-Equation 部分预混模型）** | **有限厚度小火焰** | 相对薄火焰面平衡/稳态扩散小火焰的优势：能建模**稀释导致的火焰熄火（flame quenching due to dilution）**；可基于预混小火焰或扩散小火焰 #L74482、#L74530-#L74532 | #L74532 |

## 推荐分支

1. 稳态部分预混、需要非稳态扩散小火焰效应 → 必须选 **C Equation**；可先算稳态扩散小火焰收敛，再切 Unsteady Diffusion Flamelet 续算 #L74526、#L74530。
2. 需要 FGM（有限厚度、稀释熄火效应）→ 选 **C Equation + FGM**；随后还在 Flamelet tab 选 Flamelet Type（Premixed Flamelet 或 Diffusion Flamelet，§20.3.2.3）并在 Premix tab 选 Turbulence-Chemistry Interaction（Finite-Rate 或 Turbulent Flame Speed）#L74532、#L74600-#L74602、#L75048-#L75058。
3. 需 G Equation 追踪火焰面（非稳态）→ State Relation 只能 **Chemical Equilibrium** 或 **Steady Diffusion Flamelet**，并用薄火焰面假设计算 #L74528。
4. 需要各物种浓度直接预测 → 部分预混优先于纯预混；平衡/扩散小火焰/FGM 都能输出各组分场（FGM 还可选 FGM 标量输运，§20.3.2.4）#L74304-#L74306、#L74870。

## 验证与检查

- 选 FGM 时 Chemistry 页的选择会触发 Premix tab 与 Flamelet tab 的新增输入；确认 Flamelet Type 与 Turbulence-Chemistry Interaction 均已设置再算表 #L74532、#L74600、#L75048。
- 多股入口（三股）只能双混合物分数；FGM 与双混合物分数能否共用 Automated Grid Refinement 明确不可（AGR 不支持 two mixture fractions）#L74480、#L74868，因此三股+AGR 须关 AGR 手调网格或合并流股。
- 若收敛后需要污染物（soot/NOx）→ 纯预混模型不可用，但部分预混可用；选 State Relation 时预留污染物后处理兼容性 #L74270。

## 相关

- [[Fluent部分预混-入口流股数与FGM方程限制]]
- [[Fluent部分预混-启用与求解流程]]
- [[Fluent部分预混-FGM启用与优势与进度变量定义]]
- [[Fluent非预混燃烧-化学模型选型对照]]
- [[Fluent部分预混-预混入口混合物分数设定规则]]
