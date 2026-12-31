---
type: concept
title: FluentDPM-空间与时间交错-默认值与StaggeringFactor语义
question: Fluent DPM 的 Stagger Positions 与时间交错各解决什么问题，TUI 默认哪些交错开启，staggering factor 0.5/0.1/0.9 分别对应采样初始步长的哪个区间？
description: 依据 Fluent 2024 R2 用户指南 §24.2.7.7，说明空间交错在雾化器注射区域随机采样以用更少流束覆盖整个几何、时间交错让每个颗粒首步只跟踪初始步长的随机百分比以平滑喷雾；TUI 默认雾化器（含实心锥）空间交错开启、时间交错关闭、时间交错因子 1.0；staggering factor 0.5→跟踪初始步长的 50%–100%，0.1→90%–100%，0.9→10%–100%；
aliases: [Stagger Positions, temporal staggering, staggering factor, stagger-temporally, stagger-radius, 交错注入]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78896-#L78944"
related: ["[[FluentDPM-Parcel释放方法与粒子数公式]]", "[[FluentDPM-节点基平均-核函数与默认项]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[FluentDPM-追踪参数-最大步数与步长因子默认值]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-空间与时间交错-默认值与StaggeringFactor语义

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 空间交错（spatial staggering）

空间交错时 Fluent 从喷雾指定区域内随机采样（如压力旋流雾化器的液膜厚度），随计算推进轨迹会从整个区域发出；这样可用更少输入流束覆盖雾化器给出的整个几何，降低计算开销（§24.2.7.7，`#L78896-#L78902`）。

- **启用**：Set Injection Properties 的 Point Properties 页 Stagger Options 组勾 **Stagger Positions**，适用时给 **Stagger Radius** 定义释放区域；TUI：`define/models/dpm/options/stagger-spatially-atomizer-injections?`、`.../stagger-spatially-standard-injections?`；对非雾化器注射启用空间交错时须用 `define/models/dpm/options/stagger-radius` 指定交错半径（`#L78904-#L78914`）。

## 时间交错（temporal staggering）

在瞬态计算中用相对喷雾事件较大的时间步注入时，颗粒可能聚成不真实的离散团簇（轨迹与气相耦合虽仍正确）；时间交错让颗粒在首个时间步内只跟踪其初始步长的**随机百分比**，从而采样颗粒首步扫过的初始体积，得到更平滑均匀的空间分布（`#L78916`）。

- TUI：`stagger-temporally?`、`staggering-factor`（`#L78918-#L78922`）。
- **staggering factor 的语义**：它是乘时间步长得到随机采样区间的常数，控制每个颗粒初始步长被采样的百分比（`#L78924`）：

| staggering factor | 每个 parcel 首步被跟踪的区间（占各自完整初始时间步） |
|:--:|:--|
| 0.5 | 一半到全部（50%–100%） |
| 0.1 | 90% 到全部（90%–100%） |
| 0.9 | 10% 到全部（10%–100%） |

## 默认值

TUI 默认：**雾化器（含实心锥）空间交错开启；时间交错关闭；时间交错因子 1.0**；时间交错因子在时间交错标志启用前不起作用（`#L78926`）。

## 随机数与可复现性

交错用伪随机数计算初始颗粒位置；默认随机数发生器的初始化依赖当前迭代数与时间步数，故交错位置在不同迭代间变化——若注射流束数量有限，这有助于 DPM 源项在域内更平滑分布（`#L78928-#L78932`）。某些情形这种依赖会拖慢整体收敛，可用 `define/models/dpm/numerics/re-randomize-every-iteration?`（默认为 yes）与 `.../re-randomize-every-timestep?` 使随机数与当前迭代/时间步无关；使用这些命令时须保证每个注射的流束数足够大（`#L78934-#L78944`）。

## 相关

- [[FluentDPM-Parcel释放方法与粒子数公式]]：parcel 数与注射流束。
- [[FluentDPM-追踪参数-最大步数与步长因子默认值]]：颗粒初始步长控制。
- [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]：稳态/非稳态追踪。
