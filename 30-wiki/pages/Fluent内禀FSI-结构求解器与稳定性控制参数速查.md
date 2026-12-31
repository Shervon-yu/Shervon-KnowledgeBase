---
type: concept
title: Fluent内禀FSI-结构求解器与稳定性控制参数速查
question: Fluent 内禀 FSI 的结构线性求解器默认用什么方法、回退与最大内迭代数是多少，增强应变单元、Rayleigh 阻尼、FSI 力开关和数值阻尼对应哪些 TUI 命令？
description: 用户指南 §28.2 第 10–14 步（P-04 查表页）：结构线性求解默认 BCGSTAB，发散时 GMRES 回退一次，最大内迭代默认 500；GMRES 建议从 50 次开始；增强应变单元仅 2D quad/3D hex；给出 amg-stabilization、enhanced-strain?、unsteady-damping-rayleigh? 等命令与阻尼系数单位。
aliases: [BCGSTAB, GMRES, enhanced strain element, Rayleigh damping, numerical-damping-factor, 内禀FSI求解器控制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §28.2
    lines: "#L93682-#L93991"
related:
  - "[[Fluent内禀FSI-完整设置流程]]"
  - "[[Fluent内禀FSI-限制与不支持功能速查]]"
  - "[[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]"
  - "[[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]"
  - "[[Fluent单精度与双精度求解器的选择]]"
  - "[[Fluent压力速度耦合算法与欠松弛]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent内禀FSI-结构求解器与稳定性控制参数速查

> 覆盖：《Ansys Fluent User's Guide》§28.2（#L93682-#L93991）

## 定义

本表汇总 §28.2 中结构模型的时间积分、线性求解器、稳定性与阻尼相关选项及其 TUI 命令。它们是设置流程第 10–14 步的展开（《Ansys Fluent User's Guide》§28.2，#L93818-#L93874），完整流程见 [[Fluent内禀FSI-完整设置流程]]。

## 求解与稳定性参数表

| 项目 | 默认值 / 选项 | 说明或命令 | 出处 |
|---|---|---|---|
| 瞬态结构时间积分 | Newmark（默认）或 Backward Euler | Solution Methods → Structure Transient Formulation 下拉选择 | §28.2，#L93818 |
| 结构线性求解器 | BCGSTAB（默认） | 速度与鲁棒性兼顾；检测到发散时下一次迭代用 GMRES 回退，控制台会提示 “fe-structure” 方程 stabilized | §28.2，#L93824 |
| 最大内迭代数 | 默认 500 | 残差/下降不理想可增大；对应 TUI 命令在源 md 中为空（#L93828），不补造 | §28.2，#L93828 |
| 切换线性求解器方法 | GMRES / CG 可用 | `define → models → structure → controls → amg-stabilization`；GMRES 最稳健但内存/时间更贵，建议最大迭代从 50 开始；CG 可能更快（利用矩阵对称性）但鲁棒性可较低 | §28.2，#L93830-#L93832 |
| 瞬态数值阻尼因子 | 可修改 | 即 Theory Guide 式 16.16 的 amplitude decay factor；命令 `define → models → structure → controls → numerical-damping-factor?` | §28.2，#L93834-#L93836 |
| 显式 FSI 力 | 可启用 | `define → models → structure → expert → explicit-fsi-force?` | §28.2，#L93838-#L93840 |
| FSI 力计入运行压力 | 可启用 | `define → models → structure → expert → include-pop-in-fsi-force?` | §28.2，#L93842-#L93844 |
| FSI 力计入粘性力 | 可启用 | `define → models → structure → expert → include-viscous-fsi-force?` | §28.2，#L93846-#L93848 |
| 剪切锁定（shear locking） | 线性插值位移在弯曲主导、尤其粗网格时低估位移 | 用增强应变单元（enhanced strain element）修正：2D quad 单元与 3D hex 单元可用；TUI `define → models → structure → controls → enhanced-strain?`，随后回答 yes | §28.2，#L93850-#L93858 |
| Rayleigh 阻尼（非稳态） | 可启用 | `define → models → structure → controls → unsteady-damping-rayleigh?`；固体材料阻尼系数：Mass Proportional Damping 单位 [1/s]、Stiffness Proportional Damping 单位 [s] | §28.2，#L93860-#L93872 |
| 强耦合动网格 | 可选 Implicit Update | 流体与固体密度相当或大变形时启用，设置位于 Implicit Update 标签 | §28.2，#L93812 |
| 位移收敛准则 | 默认在 Residual Monitors 中 | 按需修改 x、y（3D 的 z）位移残差方程默认收敛准则 | §28.2，#L93874 |
| 推荐精度 | Double Precision | 所有内禀 FSI 模拟推荐双精度 | §28.2，#L93688 |

## 适用范围与边界

- 表内命令只针对结构模型控制（`define/models/structure/...`）；增强应变单元只对 2D quad 与 3D hex 单元提供（#L93852），其他单元不能通过该开关修正剪切锁定。
- 源 md 在 #L93828（增大最大内迭代数的 TUI 命令）处为空，本页仅给出默认值 500 与可增大这一事实，不给出未出现在原文的命令名。
- GMRES 的“最大迭代从 50 开始”是推荐起点，不是默认最大内迭代数（后者为 500，用于 BCGSTAB；#L93824、#L93830）。
- 结构模型本身的单元类型、壁面与动网格限制见 [[Fluent内禀FSI-限制与不支持功能速查]]。

## 相关

- [[Fluent内禀FSI-完整设置流程]]：这些控制项在 17 步流程中的位置。
- [[Fluent内禀FSI-限制与不支持功能速查]]：动网格、UDF、单位与平台限制。
- [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]：何时需要双向与 Implicit Update。
- [[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]：开启结构模型后的文件格式限制。
- [[Fluent单精度与双精度求解器的选择]]：双精度推荐背景。
- [[Fluent压力速度耦合算法与欠松弛]]：线性求解器与算法的通用背景。
- [[Ansys Fluent User's Guide]]：出处原书。
