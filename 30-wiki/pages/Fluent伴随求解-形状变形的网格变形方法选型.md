---
type: concept
title: Fluent伴随求解-形状变形的网格变形方法选型
question: Fluent 伴随设计工具里多项式、直接插值与 RBF 三种网格变形方法，在约束（设计条件）需求与网格拓扑限制下如何选？
description: 依据用户指南 §48.2.3.1–§48.2.3.2，对照 Polynomials、Direct Interpolation、RBF 三种变形方法与 Standard/Enhanced 约束方法，给出有约束须选 Enhanced（仅多项式/RBF）等分支。
aliases: [mesh morphing methods, polynomials, direct interpolation, RBF, enhanced constraint method]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.3.1–§48.2.3.2
    lines: "#L128807-#L128950"
related: ["[[Fluent伴随求解器-离散伴随原理]]", "[[Fluent伴随后处理-形灵敏度重光滑方法选型]]", "[[Fluent伴随后处理-形灵敏度正方向与最优位移]]", "[[Fluent梯度优化器-设置与运行流程]]", "[[Ansys Fluent User's Guide]]", "[[Fluent几何参数化与探索-设置流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-形状变形的网格变形方法选型

> 覆盖：《Ansys Fluent User's Guide》§48.2.3.1–§48.2.3.2（`#L128807-#L128950`）。

## 选择任务与约束

Design Tool 把形灵敏度转成实际网格变形；先选变形方法（Morphing Method）与约束方法（Constraint Method），再设控制体积区域（`#L128807-#L128926`）。约束在于：是否需要设计条件（如壁面法向位移为零、保持平直/对称等）以及网格是否为无结构/多面体等。

## 候选×准则对照

| 候选 | 机制 | 适用/限制 |
|:--|:--|:--|
| Polynomials | 以多项式位移场描述控制体积内的变形 | 需 Smoothness 设置；与约束方法配合时只能选 Standard 或 Enhanced（`#L128807-#L128926`） |
| Direct Interpolation | 直接按边界形灵敏度对节点插值变形 | 不使用约束方法，只适用于只含设计条件/光滑需求的情形；网格质量可能快速局部恶化（`#L128869-#L128926`） |
| Radial Basis Function（RBF） | 用径向基函数插值位移 | 可保持网格质量更久；支持约束方法与 Enhanced 约束；适用于较大变形（`#L128889-#L128950`） |
| Standard 约束方法 | 一次修正控制体积内网格以满足约束 | 推荐仅对简单光滑需求；约束多或网格复杂时易出问题（`#L128889-#L128926`） |
| Enhanced 约束方法 | 先用主变形（Primary Morpher）得到初值，再用 RBF 次变形（Secondary Morpher）满足约束 | 有设计约束时的推荐；仅可与 Polynomials / RBF 变形方法组合（`#L128889-#L128950`） |

## 推荐分支

- 需要约束壁面不动/保持几何特征 → 选 Enhanced 约束方法（配合 Polynomials 或 RBF），不要选 Direct Interpolation。
- 网格是四面体/多面体或需要维持质量做较大变形 → RBF；要控制光滑度（Smoothness）时用 Polynomials 并配合 Enhanced。
- 仅需对表面做简单插值且无约束 → Direct Interpolation（检查局部网格质量）。

## 验证与检查要求

- 变形后检查网格质量与是否出现负体积/网格自交；质量不达标时缩步或改 RBF/Enhanced（参见 [[Fluent梯度优化器-网格质量闸门]]）。
- 设计条件下灵敏度导数的边界条件在 [[Fluent伴随求解-适用模型与边界条件限制]] 中给出。

## 相关

- [[Fluent伴随后处理-形灵敏度重光滑方法选型]]：后处理阶段的重光滑，与变形方法不同。
- [[Fluent伴随后处理-形灵敏度正方向与最优位移]]：法向形灵敏度的正负号口径。
- [[Fluent梯度优化器-设置与运行流程]]：自动创建变形迭代的入口与流程。
