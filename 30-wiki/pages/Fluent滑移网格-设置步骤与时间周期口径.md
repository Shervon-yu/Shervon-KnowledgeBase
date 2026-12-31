---
type: concept
title: Fluent滑移网格-设置步骤与时间周期口径
question: Fluent 滑移网格适用于哪些问题、有哪些几何与边界要求，如何一步步设置，时间周期与时间步长如何确定与判定收敛？
description: 依据 Fluent 2024 R2 §13.1–§13.5，滑移网格用于无网格变形的时间精确相对运动；需各运动部分独立 cell zone、界面无法向运动，设置含瞬态、Mesh Motion、interface、Mesh Interfaces、预览与保存 case；旋转周期 T=θ/Ω，相邻周期变化约 5% 内可判周期态。
aliases: [滑移网格, Sliding Mesh, 滑移网格设置, 周期解, 界面形状]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.1
    lines: "#L54877-#L54902"
  - book: Ansys Fluent User's Guide
    section: §13.2
    lines: "#L54903-#L54924"
  - book: Ansys Fluent User's Guide
    section: §13.3
    lines: "#L54925-#L54942"
  - book: Ansys Fluent User's Guide
    section: §13.4
    lines: "#L54943-#L54970"
  - book: Ansys Fluent User's Guide
    section: §13.5
    lines: "#L54971-#L55160"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent单参考系MRF设置]]", "[[Fluent多运动参考系MRF-冻结转子与适用限制]]", "[[Fluent非共形网格-创建编辑与运动传递]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent滑移网格-设置步骤与时间周期口径

## 单点断言

滑移网格用于**无网格变形、但不同区域存在相对运动且需要时间精确解**的问题（典型为转子-静子相互作用）：不涉及网格变形时推荐滑移网格而非动网格；若网格变形或运动依赖流场解（如六自由度），必须用动网格；两者不能用于同一或相邻 cell zone，须由不运动的 cell zone 隔开（§13.1）。滑移网格最精确也最耗算力（§13.2）。

## 适用判定与接口形状（§13.1–§13.4）

- 需要时准转子-静子相互作用、平移滑移（两列车过隧道）时使用；无动静相互作用只需单参考系，弱相互作用稳态近似用 MRF 或混合平面（§13.2，`#L54905-#L54923`）。
- 旋转流体区默认启用 rotating-mesh-flow-predictor 改善流场预测，可用 `solve/set/transient-controls/rotating-mesh-flow-predictor?` 关掉（§13.1，`#L54899`）。
- 技术要点：两个以上 cell zone 各有 interface zone，相邻两侧配对成 mesh interface；网格以离散步相对滑动，界面节点无需对齐，非共形界面自动更新；本质非稳态，须时间依赖求解（§13.3，`#L54927-#L54931`）。
- 接口形状任意（含 3D 非平面），前提是两侧边界基于同一几何；2D 直线→3D 平面矩形，圆弧→圆柱；另有圆锥面、轴流式转子/静子间的平面扇区（§13.4，`#L54945-#L54963`）。

## 网格与边界要求（§13.5.1，`#L54985-#L55019`）

- 每个以不同速度滑动的部分必须各有独立 cell zone；界面上不允许有法向运动。
- 单一多 zone 网格中每个 cell zone 在滑移边界上须有独立 face zone；也可分别生成网格后合并。
- 周期转子/静子：转子与静子周期角须一致；所有周期区在创建界面前方向正确；periodic repeats 限制：不邻接 solid；第二界面边缘相对第一界面作均匀偏移；两部分须有重叠；不重叠部分形状尺寸始终相同；每个界面邻接一对共形周期区且 3D 最多一对，不能用非共形周期。
- 同一界面不能部分为 coupled two-sided wall 部分为普通界面，须拆为两个界面。
- 界面两侧节点分布尽量一致可减小质量通量插值引起的压力振荡，必要时用 Matching；窄缝开合可用 gap model。

## 设置步骤（§13.5.2，`#L55025-#L55095`）

1. **General → Transient** 启用瞬态。
2. **Cell Zone Conditions → Mesh Motion**：为运动 fluid/solid zone 设平移和/或旋转速度；同时平移与旋转只在旋转轴与平移方向一致（原点固定）时允许；速度可为常数、瞬态 profile 或 UDF（`DEFINE_TRANSIENT_PROFILE`、`DEFINE_ZONE_MOTION`）；挂 UDF 后不再能访问轴与速度输入。
3. **Boundary Conditions**：将相邻 cell zone 的界面 zone 类型改为 **interface**；壁面速度默认相对邻近网格为零（随网格运动的壁面无需改），只有绝对静止的壁面才需改壁面速度。
4. **Setup → Mesh Interfaces → New...** 定义网格界面；滑移网格相关选项为 Periodic Repeats、Coupled Wall、Matching。
5. **Solution → Run Calculation → Preview Mesh Motion...** 预览运动（预览会改变网格位置，先保存初始 case/data）。
6. 可选：初始化或计算后用 **Moving Mesh Courant Number**（Velocity... 类别）判断时间步，其无量纲含义是单步可能被网格运动扫过的单元数。

**保存约定**：网格位置存于 case，计算中保存的 case 对应不同网格位置；必须先保存初始 case 以便回到原始位置。由 MRF 改为滑移网格可用 TUI `mesh → modify-zones → mrf-to-sliding-mesh`（需提供 fluid zone ID；不适用于与 MRF 区相邻固体的热仿真，因为要求所有界面是 interior boundary）（`#L55081-#L55095`）。

## 求解策略与时间周期（§13.5.3，`#L55099-#L55139`）

- 初始化后设时间步长与步数，与一般瞬态相同；每步迭代到满意残差或达到每步最大迭代数，进入下一步时网格自动移动、界面重新求交并更新。可用 MRF 解作滑移网格初值。建议先预览运动以提前发现运动定义问题。
- 自动保存可用，但**每次保存 data 必须同时保存 case**（网格位置在 case）；初始 case 也应保留。
- 周期解：$\phi(t)=\phi(t+NT)$（式 13.1）；旋转问题周期 $T=\theta/\Omega$（扇区角/角速度）；2D 转子-静子 $T=P/\nu_b$（节距/叶片速度）；每周期步数=周期/步长；相邻周期同一量变化小于约 5% 可视为达到周期态。
- 启动阶段可故意用大时间步加速进入周期态，之后再减步长保证时间精度；**二阶时间精度**下改步长会损害时间精度：全程步长变化不应超过 20%，最后若干周期完全不改步长。

## 后处理（§13.5.4，`#L55143-#L55157`）

- 与一般瞬态相同：读对应时刻 case+data。空间周期问题可在 Views 里设 periodic repeats 显示。
- 矢量默认显示**绝对速度**；Vectors of 选 Relative Velocity 显示相对 Reference Values 中 reference zone 的速度（即该 zone 在 Fluid 对话框定义的速度）。
- 不能对界面相交产生的 interior/periodic/external 面建 zone surface，应改用 interface zone 面：数据显示为单侧、跨界面等值线可能轻微不连续，3D 非平面接口的填充云图可能有小缝，均属图形现象；仅后处理连续化可用 TUI `define/meshinterfaces/enforce-continuity-after-bc?`。
- 可用圆周平均 XY 图；滑移网格结果可用 Run Calculation 的 Data Sampling for Time Statistics 做时间平均/RMSE 平均，但须在进入周期态后再启用并至少积累一个周期。

相关：[[Fluent滑移网格-动态网格更新方法与适用选择]]、[[Fluent多运动参考系MRF-冻结转子与适用限制]]、[[Fluent单参考系MRF设置]]。
