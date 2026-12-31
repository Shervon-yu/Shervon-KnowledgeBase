---
type: concept
title: Fluent密度基求解器-CASM与发散抑制
question: Fluent 密度基隐式求解器的拉伸网格收敛加速 CASM 如何工作、默认参数是什么，局部发散与显式松弛怎么调？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.4.3–§36.4.6，说明 CASM 按单元长宽比放大局部 CFL 的机制、CFL 乘子上限默认 100、增强 CASM 默认显式松弛 0.75、发散防止冻结 p/T 与显式松弛取值范围。
aliases: [CASM, Convergence Acceleration for Stretched Meshes, 拉伸网格收敛加速, divergence prevention, 发散防止]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.4.3–§36.4.6
    lines: "#L104388-#L104469"
related: ["[[Fluent密度基求解器-CFL库朗数与通量格式]]", "[[Fluent求解限制-绝对压力温度与正性速率限制]]", "[[Fluent解导向SolutionSteering-流型分档与两阶段策略]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent密度基求解器-CASM与发散抑制

## 定义

CASM（Convergence Acceleration for Stretched Meshes，拉伸网格收敛加速）是密度基隐式稳态求解器的收敛加速选项，用于高拉伸、各向异性网格（如外气动算例）的更优收敛（§36.4.3，`#L104390`）。启用：General 选 Density-Based + Steady；Solution Methods 选 Implicit 并勾选 Convergence Acceleration For Stretched Meshes（`#L104394-#104396`）；TUI 为 `solve → set → convergence-acceleration-for-stretched-meshes/`，对 CASM 提问答 yes（`#L104404-#104408`）。

## 机制与默认参数

- **局部 CFL 按长宽比放大**：单元长宽比接近 1（远离壁面）时局部 CFL 等于用户输入值；单元被拉伸、长宽比增大（近壁）时局部 CFL 乘以单元长宽比，直到超过乘子上限 cut-off（`#L104414`）。
- **CFL 乘子上限**：默认 100；若调低 CFL 仍无法收敛，建议把上限降到 50、20、10（`#L104408-#104412`）。
- **推荐 CFL**：使用 CASM 时不需要像标准方法那样设很大 CFL，多数流动 5–10 通常即可（`#L104414`）。
- **显式松弛**：标准 CASM 默认 0.5（`#L104416`）；增强 CASM 默认 0.75（`#L104440`）。可用 `solve/set/advanced/explicit-underrelaxation-value` 调整（`#L104416`、`#L104420`）。
- **更保守的设置**：降低 CFL；降低密度基隐式显式松弛；降低 CFL 乘子上限（`#L104418-#104422`）。
- **启动要求**：该方法非常激进，尤其当初始即用二阶空间离散时，须有良好初值，建议先做全多重网格初始化（FMG）（`#L104424`）。
- **增强 CASM（§36.4.3.1）**：与标准 CASM 类似，但采用改进的单元长宽比公式，对极高长宽比网格更稳健、对流动拓扑变化更敏感，且与初始流场无关；用同一 TUI 启用，须对首个提问答 no、第二个提问答 yes；默认显式松弛 0.75（`#L104434-#104440`）。

## CASM 的边界与副作用

- CASM 启用时 Pseudo Time Method 被关闭且不可用；两者只能二选一。二者都能加速各向异性网格收敛，但一个输入 CFL、另一个输入伪时间步长（`#L104426-#104428`）。
- CASM 会改变所选通量格式的数值耗散；与不启用 CASM 的解相比，可能轻微影响监测的载荷水平（`#L104430`）。
- 相对标准方法，CASM 在低 Y+（近 1）拉伸网格上优势尤其明显（`#L104430`）。
- 主控仍是 CFL；若收敛困难优先降低 CFL（`#L104418`）。

## 局部发散抑制与显式松弛（§36.4.4–§36.4.6）

- **High-Speed Numerics**（§36.4.4）：密度基求解器内置的高速流数值设置，用于稳定并加速高速流动收敛（`#L104442-#104445`）。
- **局部发散征兆（§36.4.5）**：个别单元的温度和/或压力接近 Solution Limits 的最小/最大限，是该单元局部发散的信号，可能先于全局发散；若控制台反复出现重置到限值的警告，应先核对尺寸、边界条件与物性，可用基于场变量的 cell register 标出等于限值的单元（`#L104446-#104448`）。
- **发散防止（divergence prevention）**：设置无误仍发散时启用。Fluent 识别局部发散单元，冻结其压力/温度（把欠松弛因子设为 0），并对其他变量施加欠松弛。TUI：`solve → set → divergence-prevention → enable?` 答 yes；其他变量的欠松弛因子默认 0.1 已推荐，若仍不能防止发散可尝试把该因子减小到 0（`#L104448-#104454`）。
- **使用注意**：警告只涉及小比例单元时可继续计算；比例较高时建议从初始化重新开始（`#L104456-#104458`）。
- **显式松弛（§36.4.6）**：密度基隐式下可用 `solve → set → advanced → explicit-underrelaxation-value` 输入 0–1 的值，以改善某些流动向稳态的收敛（`#L104460-#104466`）。

## 相关

- [[Fluent密度基求解器-CFL库朗数与通量格式]]
- [[Fluent求解限制-绝对压力温度与正性速率限制]]
- [[Fluent解导向SolutionSteering-流型分档与两阶段策略]]
- [[FluentFAS多重网格-粗网格层数与工业强度策略]]
