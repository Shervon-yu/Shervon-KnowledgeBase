---
type: concept
title: FluentUDS扩散率-各向同性与各向异性选项速查
question: Fluent 的 UDS 扩散率有哪些设定方式，各向同性与各向异性的下拉选项、所需参数与求解器限制是什么？
description: 依据 §8.6，速查 UDS Diffusivity 的 user-defined、defined-per-uds 及各向同性/各向异性（anisotropic、orthotropic、cyl-orthotropic、user-defined-anisotropic）选项与压力基/密度基可用性。
aliases: [UDS扩散率, UDS Diffusivity, defined-per-uds, 各向异性扩散率]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.6
    lines: "#L51052-#L51207"
related: ["[[FluentUDS方程-单相通量与多相混合口径]]", "[[FluentUDS设置流程-单相与多相差异]]", "[[FluentPEMFC各向异性电子电导率-UDS扩散率替代材料电导率]]", "[[Fluent辐射物性-吸收散射系数与WSGGM路径口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentUDS扩散率-各向同性与各向异性选项速查

一般形式扩散项 $\nabla\cdot(\boldsymbol{\Gamma}\cdot\nabla\phi^k)$（8.59），3D 中 Γ 为 3×3 张量；各向同性退化为 $\nabla\cdot(\Gamma\nabla\phi^k)$（8.60）。全部在 Create/Edit Materials 的 **UDS Diffusivity** 下拉设定（§8.6，`#L51052-#L51071`）。

| 下拉选项 | 类型 | 设定方式与参数 | 限制/备注 |
|---|---|---|---|
| user-defined | 各向同性（单一 UDF 适用全部 UDS 方程） | 挂接 DEFINE_DIFFUSIVITY UDF（`#L51052`、`#L51080`） | 需已编译/解释 UDF，否则报错 |
| defined-per-uds → constant / polynomial / user-defined | 各向同性，逐标量 | UDS Diffusion Coefficients 对话框选 uds-0… 再选系数方法；默认空气常数 kg/(m·s)（原文数值 OCR 缺失）；polynomial 为温度函数（`#L51085-#L51097`） | 各向异性也须先选 defined-per-uds |
| defined-per-uds → anisotropic | 各向异性 | 输矩阵分量；Diffusivity 选常数/温度多项式（polynomial、piecewise-linear、piecewise-polynomial）或 UDF；$k_{ij}=k\,\hat e_{ij}$（8.61），$\hat e_{ij}$ 可非对称（§8.6.2.1，`#L51122-#L51143`） | 各向异性选项压力基与密度基均可用（`#L51104-#L51107`） |
| defined-per-uds → orthotropic | 各向异性，主方向处处相同 | 给正交主方向 $\hat e_\xi$、$\hat e_\eta$（3D 只前两个，2D 只 $\hat e_\xi$）与沿向扩散率 k_ξ、k_η、k_ζ（各可常数/温变/UDF）；$k_{ij}=k_\xi e_{\xi i}e_{\xi j}+k_\eta e_{\eta i}e_{\eta j}+k_\zeta e_{\zeta i}e_{\zeta j}$（8.62）（§8.6.2.2，`#L51144-#L51171`） | — |
| defined-per-uds → cyl-orthotropic | 各向异性，柱坐标 | 3D 给原点、轴向与径向/切向/轴向导率；2D 给原点与径向/切向（轴向恒 +Z）；Fluent 按单元位置逐单元算扩散率矩阵（§8.6.2.3，`#L51172-#L51191`） | — |
| defined-per-uds → user-defined-anisotropic | 各向异性，逐标量 UDF | 挂接 DEFINE_ANISOTROPIC_DIFFUSIVITY UDF（§8.6.3，`#L51192-#L51207`） | 需已加载 UDF |

## 边界提示

- 各向异性扩散可用于 fluid 与 solid 区（如多孔介质/固体中的各向异性物种扩散）（`#L51112-#L51113`）。
- **UDS 扩散系数仅在各向同性单元可后处理**；其余单元扩散系数显示 0（`#L51115-#L51116`）。
- 方程与求解流程见 [[FluentUDS方程-单相通量与多相混合口径]]、[[FluentUDS设置流程-单相与多相差异]]；燃料电池中 UDS 扩散率替代电导率的用法见 [[FluentPEMFC各向异性电子电导率-UDS扩散率替代材料电导率]]。
- 材料辐射物性（吸收/散射系数、WSGGM）见 [[Fluent辐射物性-吸收散射系数与WSGGM路径口径]]。
- 出处：[[Ansys Fluent User's Guide]] §8.6。
