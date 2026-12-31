---
type: concept
title: Fluent动网格光顺-扩散光顺与适用限制
question: Fluent 扩散光顺（Diffusion-Based Smoothing）的扩散系数如何定义，扩散参数如何影响近壁网格，线性求解与适用限制是什么？
description: 依据 Fluent 2024 R2 §13.6.2.1.1，扩散光顺解 ∇·(γ∇u)=0，γ 可按边界距离 1/d^α 或单元体积 1/V^α 定义，α 默认 0、旋转起步 1.5；优于弹簧但旋转不如 RBF，不支持边界层光顺、面区域重网格、共形周期与带运动壁的固体。
aliases: [扩散光顺, Diffusion-Based Smoothing, 扩散参数, Diffusion Parameter, 边界距离扩散]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.2.1.1
    lines: "#L55367-#L55478"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent动网格光顺-弹簧与线弹性及RBF选型]]", "[[Fluent动网格光顺-参考位置光顺]]", "[[Fluent动网格光顺-拉普拉斯光顺]]", "[[Fluent动网格光顺-边界层光顺]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动网格光顺-扩散光顺与适用限制

## 单点断言

扩散光顺以 $\nabla\cdot(\gamma\nabla\vec u)=0$ 控制内部节点位移（式 13.2，$\vec u$ 为网格位移速度），边界条件取用户给定或六自由度计算的边界运动，变形边界上法向速度为零；扩散系数 $\gamma$ 可取边界距离型 $\gamma=1/d^\alpha$（式 13.3）或单元体积型 $\gamma=1/V^\alpha$（式 13.4），$\alpha\ge0$ 为用户输入（§13.6.2.1.1，`#L55369-#L55385`）。它比弹簧光顺贵，但通常网格质量更好、可承受更大边界变形；对旋转运动不如 RBF，且**不兼容边界层光顺与面区域重网格**（`#L55469-#L55473`）。

## 关键参数与行为

- **扩散参数**（Diffusion Parameter）：0（默认）→ γ=1、全网格均匀扩散；增大 → 近运动边界区域保留更大、远离边界区域吸收更多运动。实用范围 0–2；旋转边界运动推荐 1.5 作为良好起点（`#L55437-#L55451`）。
- **边界距离型**：默认"standard"边界距离=到最近 **wall** 的归一化距离（不计入 inlet/outlet/symmetry/periodic）；可选 Generalized Boundary Distance Method，改用"到最近非变形边界（不限类型）"的归一化距离，会额外求解一个标量方程；两者都用所有变形 cell zone 中最大距离归一化（`#L55453-#L55455`）。
- **体积型**：单元体积是局部体积除以所有变形 zone 的平均体积；α 越大，大单元比小单元吸收更多运动，从而保护小单元质量（`#L55459-#L55465`）。
- **离散与线性求解**（`#L55387-#L55401`）：无多面体且无悬挂节点时用有限元离散，节点直接得位移；含多面体或悬挂节点用有限体积离散再按反距离加权插值到节点；节点按 $\vec x_{new}=\vec x_{old}+\vec u\Delta t$（式 13.5）更新；可 TUI `define/dynamic-mesh/controls/smoothing-parameters/diffusion-fvm? yes` 强制所有网格用有限体积。线性求解默认 CG（利用对称矩阵）；发散时自动用 GMRES 回退一步并在控制台提示；罕见情况下 CG 可能产生负体积，可把 Maximum Number of Iterations 从默认 50 增至 200–500；仍出现负体积或频繁回退则改选 GMRES（更鲁棒但更占内存/时间）；也可选 BCGSTAB（发散时同样回退 GMRES）。Maximum Number of Iterations、Relative Convergence Tolerance 控制精度；Verbosity=1 打印光顺残差。
- 扩散光顺不解掉网格既有缺陷：坏单元不会被打磨，而是随更新开始前算好的位移场一起移动（`#L55421`）。对平移（活塞型）运动可保留近壁多层单元；对旋转运动衰减过快、连薄层都难保留，故光顺总体上远擅长平移而非旋转（`#L55423`）。

## 适用性与限制（§13.6.2.1.1.3，`#L55467-#L55477`）

- 可用于任何边界运动/变形 cell zone、所有单元类型，但对多面体不如 RBF 鲁棒；非四面体/非三角（尤其多面体）质量优于弹簧。
- 不兼容边界层光顺（Boundary Layer Smoothing）与面区域重网格（Face Region Remeshing）。
- 与 RBF 不同，**不支持**光顺区含变形共形周期边界，或光顺区为带运动壁的固体。
- 周期/准周期运动可启用 Smoothing From Reference Position 提高循环间网格质量一致性（见 [[Fluent动网格光顺-参考位置光顺]]、[[Fluent动网格光顺-拉普拉斯光顺]]、[[Fluent动网格光顺-边界层光顺]]）。

相关：[[Fluent动网格光顺-弹簧与线弹性及RBF选型]]、[[Fluent滑移网格-动态网格更新方法与适用选择]]。
