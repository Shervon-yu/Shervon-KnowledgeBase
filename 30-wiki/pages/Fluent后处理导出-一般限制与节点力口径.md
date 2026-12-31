---
type: concept
title: Fluent后处理导出-一般限制与节点力口径
question: Fluent 导出解数据支持哪些格式、哪些格式在并行/串行和 VKI 许可下受限，壁面节点力是怎样由面力分摊得到的？
description: 给出 File→Export→Solution Data 支持的格式清单及并行/串行/VKI/多面体支持差异；说明节点力由壁面 face 的压力、黏性力与表面张力合成面力后按共享节点均摊再求和，以及 >2GB CGNS 与瞬态多文件成套等限制。
aliases: [Fluent导出限制, Fluent节点力导出, Fluent Export Solution Data, Fluent导出格式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.14 Exporting Solution Data
    lines: "#L32639-#L32726"
related:
  - "[[Fluent后处理数据导出-各格式选项与限制]]"
  - "[[Fluent联动导出-CFD-Post与EnSight并行]]"
  - "[[Fluent瞬态计算-自动导出设置与限制]]"
  - "[[Fluent压力速度耦合算法与欠松弛]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent后处理导出-一般限制与节点力口径

> 覆盖：《Ansys Fluent User's Guide》§3.14（#L32639-#L32726）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 概述

计算完成后通过 `File → Export → Solution Data...` 导出解数据（《Ansys Fluent User's Guide》§3.14，#L32641-#L32645）。可导出的格式包括：ABAQUS、Mechanical APDL Input、ASCII、AVS、CDAT for CFD-Post and EnSight、CGNS、Common Fluids Format - Post、EnSight Case Gold、EnSight DVS、Data Explorer、FAST、FIELDVIEW、I-deas、NASTRAN、PATRAN、TAITherm、Tecplot（#L32641-#L32645）。第三方软件版本兼容见原书 Table 1.2（#L32645）。

### 可导出的量

对 NASTRAN、ABAQUS、Mechanical APDL Input、I-deas Universal、PATRAN 导出时可选：Nodes、Elements、Node Sets (BC)、Temperature、Pressure、Heat Flux、Heat Transfer Coefficient、Force（#L32649-#L32663）。

#### 壁面节点力的分摊口径

原文算法（#L32663-#L32669）：

1. 每个壁面 face 的 **facial force** = 该面受到的压力 + 黏性力 + 表面张力（若有）之和；
2. 每个壁面 face 的 **partial force** = facial force ÷ 与该 face 共享的节点数；
3. 每个壁面节点的 **total force** = 所有与该节点共享的壁面 face 的 partial force 之和。

> 口径要点：力在**节点间平均分摊**，不是把整个 face 的面力直接赋给某一个节点；多面共享的节点会把各面分摊值累加。

### 并行/串行与格式限制

| 限制类别 | 具体规则 | 出处 |
|:---|:---|:---|
| 并行 Fluent 可导出 | ABAQUS、CDAT for CFD-Post and EnSight、ASCII、CGNS、Common Fluids Format - Post、EnSight Case Gold、EnSight DVS、Fieldview Unstructured、Mechanical APDL Input、NASTRAN、TAITherm、Tecplot；并行 TAITherm 仅能导 surface data | #L32675-#L32681 |
| 导出由谁写文件 | 由 host 进程写导出文件；写文件时内存需求可能超过 host 可用内存 | #L32681-#L32685 |
| 串行 Fluent 的 TAITherm | 只能导出 surface data | #L32685-#L32689 |
| surfaces 不可读回求解模式 | 求解模式不能导入 surfaces，故含 surfaces 的文件可能无法读回求解模式；Fluent meshing 模式可导入 surface data | #L32689-#L32693 |
| 需要 VKI license 的格式 | ABAQUS、CGNS、Ideas-Universal、NASTRAN、PATRAN、Tecplot（原文 §3.14.1 列表；与 §3.13 导入清单口径不同，照录） | #L32693-#L32697 |
| 支持多面体导出 | ASCII、CDAT for CFD-Post and EnSight、CGNS、Common Fluids Format - Post、EnSight Case Gold、EnSight DVS、Fieldview Unstructured、NASTRAN、TAITherm、Tecplot | #L32697-#L32705 |
| 瞬态多文件成套 | 做多个瞬态模拟导出的文件要成套使用，须在同一平台、相同处理器数下导出 | #L32705-#L32713 |
| 用户定义表面 | 用户定义/创建表面的数据不能导出到 EnSight Case Gold | #L32713-#L32717 |
| CGNS 大文件 | Windows 不能导出大于 2GB 的 CGNS 文件（原文旧口径）；需导出 >2GB 时在 Linux 上导出 | #L32717-#L32725 |

### 适用范围与边界

- 各格式的具体选项、文件后缀与写出内容见 [[Fluent后处理数据导出-各格式选项与限制]]。
- 瞬态计算的自动导出（Automatic Export）与批量 EnSight 导出见 [[Fluent瞬态计算-自动导出设置与限制]] 与 [[Fluent联动导出-CFD-Post与EnSight并行]]。
- 节点力口径与导出量列表仅适用于若干结构 FEA 格式，不等同于 Fluent 内置的 wall force 报告定义；后者见 [[Fluent残差定义与收敛判据]] 与 [[Fluent移动固体壁面传热通量报告含对流项]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent后处理数据导出-各格式选项与限制]]：逐格式的选项与写出文件。
- [[Fluent联动导出-CFD-Post与EnSight并行]]：CFD-Post/EnSight 专用导出与并行 EnSight。
- [[Fluent瞬态计算-自动导出设置与限制]]：自动导出的频次、文件成套与限制。
- [[Fluent压力速度耦合算法与欠松弛]]：导出前求解结果的来源。
- [[Ansys Fluent User's Guide]]：§3.14 原文。