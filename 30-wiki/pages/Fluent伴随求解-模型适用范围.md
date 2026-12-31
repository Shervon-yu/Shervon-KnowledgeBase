---
type: concept
title: Fluent伴随求解-模型适用范围
question: Fluent 伴随求解器的基本假设与模型支持范围是什么——哪些流动、湍流、标量、参考系与固体区域被支持，哪些不支持？
description: 依据用户指南 §48.2.1.1，给出伴随求解只面向稳态单相或理想气体、支持 k-ε/k-ω/GEKO 与最多 50 个 UDS/组分方程，不支持 2D 轴对称与混合平面等结论。
aliases: [adjoint supported models, adjoint assumptions, 伴随模型支持范围]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.1.1
    lines: "#L128983-#L129020"
related: ["[[Fluent伴随求解-适用模型与边界条件限制]]", "[[Fluent伴随求解-一致性检查-Warning与Error]]", "[[Fluent伴随求解器-离散伴随原理]]", "[[Fluent求解模式与分析能力范围]]", "[[Ansys Fluent User's Guide]]", "[[Fluent伴随求解-§48.2子页导航与主题速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-模型适用范围

> 覆盖：《Ansys Fluent User's Guide》§48.2.1.1（`#L128983-#L129020`、`#L129125`）。

## 单点断言

Fluent 伴随求解器只对稳态单相流或理想气体（层流或湍流 $k$-$\varepsilon$/$k$-$\omega$/GEKO）定义；标量最多 **50 个**伴随 UDS/组分方程；**不支持 2D 轴对称**、混合平面模型（MPM），运动参考系只支持 SRF 与 MRF 且必须用绝对速度形式（不支持某区动系相对另一个已在运动的动系）（`#L128983-#L129020`）。

## 依据

- 湍流：支持 $k$-$\varepsilon$ 与 $k$-$\omega$；未启用伴随湍流方程时为**冻结湍流**（不计湍流状态变化）；GEKO 下启用伴随湍流方程后计入湍流状态变化（`#L128989`）。
- 标量：支持 UDS 与组分输运；未启用时为冻结 UDS/冻结组分（`#L128991`）。
- 伴随组分支持：Species Transport、Chemistry Solver（None–Direct Source、Stiff Chemistry Solver）、Volumetric reactions、Diffusion Energy Source 选项、全部 Turbulence-Chemistry Interaction 选项（`#L128993-#L129007`）。
- 固体区域可用，前提是不使用运动参考系（`#L129015`）；动量/能量/湍流/UDS/组分方程的常数源项及表达式/UDF 源项均受支持（`#L129125`）。
- 默认空间离散格式按稳定性选取，可选更高精度格式（`#L129019`）；初始化与评估观测量前做一致性检查（`#L129129`）。

## 适用范围与边界

- 本页只给模型范围；非恒定物性函数与边界条件白名单见 [[Fluent伴随求解-适用模型与边界条件限制]]，检查后果见 [[Fluent伴随求解-一致性检查-Warning与Error]]。
- 常规流动求解器能力范围见 [[Fluent求解模式与分析能力范围]]；伴随源项 UDF 要求见 [[Fluent伴随求解-源项UDF的导数要求]]。

## 相关

- [[Fluent伴随求解器-离散伴随原理]]：伴随方程为何依赖这些模型假设。
- [[Fluent伴随求解-稳定化方案]]：模型范围内的数值稳定化。
- [[Fluent求解模式与分析能力范围]]：流动求解器本身的模型支持。
