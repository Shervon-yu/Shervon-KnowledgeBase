---
type: concept
title: FluentFW-H声源数据与接收点设置速查
question: Fluent FW-H 模型的模型常数、源数据导出格式与文件命名、接收点与时间步设置有哪些固定取值和限制？
description: 模型常数含远场密度、声速、参考声压默认 2e-5 Pa 等；源数据可导 ASD（.index/.asd，可不启 FW-H 供 SYSNOISE 用）或 CGNS（仅不通透面）；on-the-fly 须先设接收点，信号扩展名固定 .ard；写频默认 1、每文件步数 100（ASD）/1（CGNS）；密度基显式可自适应时间步并按声源导出时间步长采样。
aliases: [FW-H model constants, FW-H export formats, CGNS acoustic source, ASD file]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.2
    lines: "#L76690-#L77047"
related: ["[[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]", "[[FluentFW-H声学模型-积分法适用条件与流动求解前提]]", "[[Fluent声学源FFT与CGNS谱场导出流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentFW-H声源数据与接收点设置速查

> 覆盖：《Ansys Fluent User's Guide》§23.2（#L76690-#L77047）

## 模型常数与默认（P-04）

| 项 | 取值/默认 | 说明 | 出处 |
|:---|:---|:---|:---|
| Far-Field Density $\rho_0$ | 大气压空气默认值 | 远场密度 | §23.2.1 |
| Far-Field Sound Speed $a_0$ | $a_0=\sqrt{\gamma R T_0}$ | 远场声速 | §23.2.1 |
| Free Stream Velocity/Direction | 仅开 Convective Effects 时可用 | 绕体外流强烈建议启用 | §23.2.1 |
| Reference Acoustic Pressure $p_{ref}$ | $2\times10^{-5}$ Pa | 声压级分贝换算参考值 | §23.2.1 |
| Number of Time Steps Per Revolution / Number of Revolutions | — | 仅稳态+单 MRF 时可用 | §23.2.1 |
| Source Correlation Length | — | 仅 2D 流场结果时用：沿深度方向用相同源数据积分 | §23.2.1 |
| Compute Acoustic Signals Simultaneously | 每时间步末计算 | on-the-fly 声压计算；控制台打印 `Computing sound signals at x receiver locations...`；几乎不耗资源；可与源文件导出并用 | §23.2.1 |

## 源数据导出（P-04）

| 项 | 规则 | 出处 |
|:---|:---|:---|
| ASD 格式（Export Acoustic Source Data in ASD Format） | 写源面压力时间历程到 `.asd` 文件；主用途是给 Fluent FW-H 声学求解器作输入；不启用 FW-H 也可导出给 SYSNOISE，但须仍指定源面（生成 `.index` 与 `.asd`） | §23.2.1、§23.2.6 #L77100-#L77102 |
| ASD 四极子源 | 把 fluid zone 也选为发射源导出四极子：TUI `define/models/acoustics/export-volumetric-sources?` 设为 yes | §23.2.1 |
| 风扇噪声柱坐标导出 | `define/models/acoustics/cylindrical-export?` 设为 yes（默认 Cartesian）；`define/models/acoustics/write-centroid-info` 写 centroid 信息 | §23.2.1 |
| ASD 文件命名 | `<File Name><全局时间步号>.asd`（如 `acoustic_example240.asd`）；索引文件 `<File Name>.index`（ASCII，含源区列表与 ASD 文件名列表） | §23.2.1、§23.2.2.1、§23.2.6.1 |
| Write Frequency | 每 N 个时间步写一次，默认 1；若时间步比解析声频所需更小，可降低写出频率节省磁盘 | §23.2.2.1 |
| Number of Time Steps per File（ASD） | 每文件含多少时间步，如 100；可用于只用部分文件算声压、排除初始未达稳态段 | §23.2.2.1 |
| CGNS 格式（Export Acoustic Source Data in CGNS Format） | 供 Simcenter 3D Acoustics（Ansys Mechanical）使用；**仅非通透（impermeable）面可导 CGNS**；默认 Number of Time Steps per File=1 | §23.2.1 |
| CGNS 文件命名与限制 | 需 `<prefix>_mesh.cgns` 与 `<prefix>_<timestep>.cgns`，File Name 填 `<directory_name>/<prefix>`；含壁面质心静压；不可同时为多个不同旋转壁面导源数据（所有壁面须静止或同轴同速旋转，选错会错误） | §23.2.1 |
| CGNS 四极子 | TUI `define/models/acoustics/export-volumetric-sources-cgns?` 设为 yes；需 `<prefix>_Q_mesh.cgns` 与 `<prefix>_Q_<timestep>.cgns` | §23.2.1 |

## 接收点（P-04）

- `Acoustic Receivers` 对话框可设 **Number of Receivers** 与各点 X/Y/Z；也可由 Acoustic Sources 或 Acoustic Signals 中的 Receivers... 打开（§23.2.3）。
- **Moving Receivers**：可开；Velocity magnitude 与 Direction 对**所有**接收点相同；接收点坐标是它的**起始位置**（声发射到达时刻 t=0 的原点）：on-the-fly 从启用 Compute Acoustic Signals Simultaneously 的物理时间起算；读取已有源数据时从第一个所选源数据文件的物理时间起算，换起始文件会改变移动接收点位置（§23.2.3）。
- **Signal File Name** 为根名，扩展名固定 `.ard`（默认 `receiver-1.ard` 等）（§23.2.3、§23.2.5.1）。
- 接收点应离源面较远，且可在计算域之外（§23.2.3）。
- 须**先定义接收点**才能用 on-the-fly 计算（§23.2.2.1）。

## 时间步与声数据采样（P-04）

- 隐式双时间步可每时间步写源数据或按频率因子粗化；可分析的最高频率由采集源数据的步长决定（§23.2.4）。
- 密度基显式求解器 + Explicit Transient Formulation 时，物理步长由 CFL 决定；启用 FW-H 后可用自适应时间步，在 Run Calculation 页的 **Time Step Size for Acoustic Data Export** 指定声数据采样间隔，求解器自适应步长既满足 CFL 又保证所需时刻有源数据（免插值）；该常数步长决定声分析可再现的最高频率（§23.2.4）。

## 适用范围与边界

- FW-H 不适用于管道内或封闭空间传播（§23.1.2 #L76656）。
- 源面选择与通透面注意事项见 [[FluentFW-H声源面选择-多源面限制与通透面四极子项]]；后处理见 [[Fluent声学源FFT与CGNS谱场导出流程]]。

## 相关

- [[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]
- [[FluentFW-H声学模型-积分法适用条件与流动求解前提]]
- [[Fluent声学源FFT与CGNS谱场导出流程]]
- [[Ansys Fluent User's Guide]]
