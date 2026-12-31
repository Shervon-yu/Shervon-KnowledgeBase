---
type: concept
title: FluentEulerian模型GENTOP启用流程
question: Fluent Eulerian 的 GENTOP 广义两相流模型如何启用，相/材料、曳力、PBM 与求解有哪些限制和设置步骤？
description: GENTOP 的限制（禁 Multi-Fluid VOF/DDPM/Boiling/Species）、自动附加三相、gentop-complete-coalescence、PBM/聚集破碎与校准系数、主-GENTOP 可用曳力、禁用湍流弥散与分步求解策略。
aliases: ["GENTOP启用", "Granular Eulerian Two-phase Model", "GENTOP设置"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.5.7
    lines: "#L90213-#L90305"
related: ["[[FluentEulerian模型AIAD与GENTOP流型过渡]]", "[[Fluent群体平衡模型PBM-方法选择与现象核设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentEulerian模型GENTOP启用流程

> 覆盖：《Ansys Fluent User's Guide》（#L90213-#L90305）。页型：P-02 操作流程页。

## 目标与前提
使用 Eulerian，已启用 AIAD；需要区分间隙流体与聚集相。

## 有序步骤
按原文步骤启用 GENTOP，自动添加三相并配置 PBM 与曳力。

### GENTOP 模型（§26.5.7，`#L90213-#L90305`）

**限制（§26.5.7.1 `#L90215`）**：仅 Eulerian 框架；不能与 Multi-fluid VOF、DDPM、Boiling、Species transport 同用。

**步骤（§26.5.7.2 `#L90229`）**：

1. Multiphase Model 选 Eulerian inhomogeneous，Regime Transition Modeling 组选 **Generalized Two Phase Flow (GENTOP)**。自动变更（不可修改）：增加三个 Eulerian 相（还可包含多于两个次相）；Heat, Mass, Reactions 标签自动选 **gentop-complete-coalescence** 把非 GENTOP 次相质量传给 GENTOP 相；PBM 自动启用 **Inhomogeneous Discrete** 方法、为所有相关活跃次相定义 Bins（GENTOP 相只分配一个最大直径 bin）、启用 Aggregation 与 Breakage 核以允许活跃次相与 GENTOP 相之间生长。
2. 指定 Calibration Coefficient $c_{clust}$（式 14.483），默认 **1.0** 对多数流型过渡/混合问题可接受 → Apply。
3. Phases 标签：一个次相须选 **GENTOP Hybrid Phase Modeling**；**所有次相材料相同**，且不同于主相 → Apply。
4. Phase Interaction > Forces：主相-GENTOP 相对中 Drag Coefficient **只有 ishii-zuber、grace、universal-drag** 可用；升力、壁面润滑、虚拟质量及表面张力所有选项均可用；**湍流弥散与湍流相互作用模型不可用**。其他相对无限制 → Apply。
5. PBM 标签检查/修改 bin 数、破碎与聚合核及子模型等 → Apply，然后照常计算。

**求解策略（§26.5.7.3 `#L90301-#L90305`）**：收敛问题可降低松弛因子、沿用 Eulerian 的收敛策略，或用 Coupled 求解器提高鲁棒性；提高精度可降低默认欠松弛因子。

## 完成判据与注意
主-GENTOP 曳力仅可 ishii-zuber/grace/universal-drag；禁用湍流弥散/相互作用；注意 Bins/聚合破碎设置。

## 相关
- [[FluentEulerian模型AIAD与GENTOP流型过渡]]
- [[Fluent群体平衡模型PBM-方法选择与现象核设置]]
- [[Ansys Fluent User's Guide]]
