---
type: concept
title: Fluent代数多重网格AMG-循环类型与粗化松弛参数
question: Fluent 代数多重网格（AMG）各算法的默认循环类型是什么，终止/限制判据、稳定化方法、粗化与光滑参数如何取默认值和调优？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.5，按求解算法列出压力方程、流动方程、能量与标量方程的默认循环类型，并给出 Restriction/Termination、BCGSTAB/GMRES/RPM/CG、Pre/Post-Sweeps、Coarsen by、Max Coarse Levels、Smoother Type 的默认值与配对规则。
aliases: [AMG参数, 代数多重网格, Multigrid Cycle, BCGSTAB, GMRES, Coarsen by]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.5
    lines: "#L104510-#L104753"
related: ["[[FluentFAS多重网格-粗网格层数与工业强度策略]]", "[[Fluent压力速度耦合算法与欠松弛]]", "[[Fluent空间离散格式的选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent代数多重网格AMG-循环类型与粗化松弛参数

## 定义

代数多重网格（AMG）在多数情况下不需要用户干预；仅当收敛困难，或想用更激进的设置压缩总求解时间时，才监控并修改参数（§36.5，`#L104512`）。判断依据：①各网格层是否获得所要求的残差下降；②切换到更强的循环能否总体减少求解器工作量（`#L104516`）。

## 默认循环类型（§36.5.1，`#L104550-#104554`）

| 求解器/方程 | 默认循环 |
|---|---|
| 压力基分离算法：压力方程（压力修正） | V-Cycle |
| 压力基分离算法：能量方程 | F-Cycle |
| 压力基分离算法：其余方程 | Flexible |
| 压力基耦合算法：耦合流动方程、能量方程 | F-Cycle |
| 压力基耦合算法：其余标量方程 | Flexible |
| 密度基隐式：流动修正（flow correction） | F-Cycle |
| 密度基显式：流动修正 | V-Cycle |
| 密度基两种格式：标量方程 | Flexible |

- Flexible 默认在细层只做少量（约 5–10）松弛，常不访问粗层，个别情况访问 1–2 个粗层；不够时可增大 Max Fine Relaxations 或改用 V 循环（`#L104518`）。
- 压力基分离算法中压力修正默认 V 循环、默认 Max Cycles=30 不够时可改 W 循环，但 W 循环效率可能下降（`#L104520`）。
- 在 Multigrid 页（Advanced Solution Controls）顶部逐方程选 Flexible、V-Cycle、W-Cycle 或 F-Cycle（`#L104552-#104554`）。

## 终止与限制判据（§36.5.2，`#L104556-#104564`）

- **Flexible 循环**：用 Termination 与 Restriction 两个判据控制性能。Restriction 是残差下降容差（Theory Eq. 23.131），决定何时必须访问更粗层（本层改进不足）；其值越大，访问粗层越少，反之越多。Termination（Theory Eq. 23.132）决定残差充分改进后何时返回更细层（`#L104562`）。
- **V/W/F 循环**：Termination 决定最细（原始）层是否再做一次循环——若最细层当前残差未满足 Eq. 23.132 且未达到最大循环数，Fluent 再做一次多重网格循环；V/W/F 循环不使用 Restriction 参数（`#L104564`）。

## 稳定化方法（§36.5.3，`#L104566-#104580`）

- AMG 通过凝聚细单元构造粗层并采用分片常数插值（`#L104568`）。
- 使用固定型循环（F/V/W）时，除密度基求解器流动修正外，可对任何方程改用其他稳定化方法；可选 BCGSTAB、RPM、GMRES；BCGSTAB 与 GMRES 可预条件，这些方法可提供比 AMG 求解器更强的稳定性与鲁棒性（`#L104570-#104574`）。
- Fluent 通常为线性求解器构造对角占优矩阵，但多相空化等复杂物理模型离散后可能出现强烈非对角占优；此时稳定化方法有用；并行下用 BCGSTAB 或 GMRES 配 AMG 也可改善 AMG 收敛。建议先用 BCGSTAB；GMRES 通常更鲁棒更易收敛，但更耗内存与求解时间（`#L104576`）。
- 压力基分离、不可压流动：压力方程额外提供 CG（共轭梯度），通常与 AMG 预条件配合；CG 要求对称矩阵（不可压压力修正方程即如此），相比 BCGSTAB 可降低内存与浮点运算量，尤其适合 LES 和/或 NITA 中压力修正占比较高的瞬态分离求解（`#L104578`）。
- AMG、BCGSTAB 和/或 CG 检测到发散时，会用替代方法做一次迭代作为后备（fallback），控制台提示"an equation is being stabilized to enhance linear solver robustness"；若流动相关方程反复出现该提示，说明需修订 Solution Methods 或 AMG 控制设置（`#L104580`）。

## 附加 AMG 参数（§36.5.4，`#L104582-#104692`）

- **适用条件**：密度基显式或压力基分离算法只设置 Scalar Parameters；密度基隐式或压力基耦合算法可设置 Coupled Parameters（`#L104588-#104590`）。
- **固定循环参数**（§36.5.4.1，`#L104594-#104602`）：Pre-Sweeps（进入粗层前松弛次数，β₁）；Post-Sweeps（施加粗层修正后松弛次数，β₃）。标量参数默认 1 次后松弛、0 次前松弛（β₃=1，β₁=0），少数情况可把前松弛增到 1 或 2；耦合参数默认 3 次后松弛、0 次前松弛；压力基耦合求解器配伪时间法求解稳态时，标量参数也是 3 次后松弛。注意：AMG V 循环解能量方程时，若固体导热模型各向异性或导热系数极高，默认后松弛可能发散，应增大后松弛；并行 Fluent 建议能量方程用固定 F-Cycle（`#L104600-#104602`）。
- **粗化参数**（§36.5.4.2，`#L104604-#104644`）：
  - Max Coarse Levels：继续构造粗层直到达到最大层数或最粗层只剩 3 个方程；每层未知数约为上一层一半；减层省内存但可能需更多迭代；设为 0 关闭 AMG（`#L104606-#104608`）。
  - Coarsen by：把多少细单元合并为一个粗单元（算法：每单元与最强邻居成组，逐次扩展直到目标）。标量典型 2–10，默认 2（Gauss-Seidel 光滑器）性能最好、内存最多；耦合参数与压力基耦合+伪时间法的标量参数，ILU 光滑器默认 4（2D）/8（3D）性能最好；除非要省内存，否则不应调整（`#L104610-#104614`）。
  - 非默认光滑器配对：ILU 时 Post-Sweeps=3、Coarsen by=8；Gauss-Seidel 时 Post-Sweeps=1、Coarsen by=2（`#L104616-#104626`）。
  - 粗化选项：Conservative Coarsening 默认启用（按系数强度与并行分区调整粗化，改善困难问题）；Aggressive Coarsening 用于更高更激进的粗化率，默认 AMG 发散时推荐，尤其在 Coarsen by>2 或高核心数时有用；Laplace Coarsening 默认关闭（开启则用 Laplace 系数评估邻居强度，粗层不随解演化，可改善稳定性、尤其高核数下减少重建时间）（`#L104628-#104644`）。
- **光滑器类型**（§36.5.4.3，`#L104646-#104652`）：标量默认 Gauss-Seidel（最简单，推荐压力基分离算法）；耦合默认 ILU（CPU 开销更大但块耦合系统光滑性更好，用于压力基耦合与密度基隐式）；压力基耦合+伪时间时标量方程也用 ILU。
- **Flexible 循环参数**（§36.5.4.4，`#L104654-#104658`）：Multigrid 页 Flexible Cycle Parameters 下改 Max Fine Relaxations、Max Coarse Relaxations。
- **Verbosity**（§36.5.4.5，`#L104660-#104686`）：设为 1 或 2，迭代一步观察；verbosity=2 每方程打印方程名、方程容差、每个固定循环或 flexible 细松弛后的残差、各多重网格层的方程数（第 0 层为原始最细层）；第 0 次循环/松弛的残差为初始残差；verbosity=1 只打印方程名、容差与残差。
- **恢复默认**（§36.5.4.6，`#L104690-#104692`）：Multigrid 页点 Default 恢复全部默认，按钮变为 Reset，点 Reset 可恢复改过的设置。
- **FAS 参数**（§36.5.5）：见 [[FluentFAS多重网格-粗网格层数与工业强度策略]]。

## 适用范围与边界

- 默认 AMG 参数适合几乎所有问题，少数情况只需微调（§36.21.3，`#L107902`）。
- 调整前应先开始计算并监控 AMG 行为：无收敛困难且不追求更激进设置时无需关注（`#L104512`）。
- 本页数值（0.1 默认 AMG 终止判据、Max Cycles=30 等）取自 §36.5；NITA 下 AMG 终止判据仍为常规 AMG 终止判据（§36.3.4.1，`#L104048`）。

## 相关

- [[FluentFAS多重网格-粗网格层数与工业强度策略]]
- [[Fluent压力速度耦合算法与欠松弛]]
- [[Fluent空间离散格式的选择]]
- [[Fluent非迭代时间推进NITA的设置与兼容性]]
