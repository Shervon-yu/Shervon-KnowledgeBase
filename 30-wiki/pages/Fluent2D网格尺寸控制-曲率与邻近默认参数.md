---
type: concept
title: Fluent2D网格尺寸控制-曲率与邻近默认参数
question: Fluent 2D meshing workflow 的全局 Size Function 默认是哪一种，曲率法与邻近法的关键参数默认值或下限是多少？
description: 依据 §5.1.4：全局 Size Function 默认 Curvature and Proximity 联合；Curvature Normal Angle 默认 18°（约产生圆柱周向 20 个刻面）；Cells Per Gap 为间隙内单元层数，可取实数且最小 0.01；已加局部尺寸时两者会追加到局部尺寸。
aliases: [Curvature Normal Angle, Cells Per Gap, Size Function, Curvature and Proximity]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.1
    lines: "#L17739-#L18146"
  - book: Ansys Fluent User's Guide
    section: §5.1.4
    lines: "#L17941-#L17965"
related: ["[[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]]", "[[Fluent表面网格生成-几何投影与多线程互斥]]", "[[Fluent2D网格工作流-CAD单位选择原则]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent2D网格尺寸控制-曲率与邻近默认参数

> 覆盖：《Ansys Fluent User's Guide》§5.1.4（#L17941-#L17965）

## 查询对象与口径

查询新建全局尺寸控制时的 **Size Function 及 Curvature/Proximity 参数**。全局控制先输入 Minimum Size、Maximum Size、Growth Rate，再选择 Size Function（#L17941-#L17947）；本页只列与曲率/邻近相关的取值和叠加口径。

## 键值表

| 键 | 默认值 / 取值范围 / 行为 | 出处 |
|---|---|---|
| 默认 Size Function | **Curvature and Proximity**（同时按曲率与邻近） | #L17957 |
| Curvature Normal Angle | 曲率法的法向角；默认 **18°**，约在圆柱周向产生 **20 个刻面**。单用 Curvature 或默认联合模式下可指定 | #L17951、#L17959 |
| Proximity 的 Cells Per Gap | 邻近法中每个 gap（边邻近意义下）生成的单元层数；可为实数，**最小值 0.01**。单用 Proximity 或默认联合模式下可指定 | #L17955、#L17961 |
| 已有局部尺寸时 | 这些曲率/邻近尺寸控制**追加到局部尺寸**（appended），所得 size field 决定表面网格尺寸 | #L17965 |

- Curvature size function 依据底层曲线/曲面曲率细化表面网格；Proximity 依据 Cells Per Gap 控制间隙内层数（#L17949-#L17955）。

## 未定项

- 原文未给 Minimum Size、Maximum Size、Growth Rate 的统一默认数值；不要臆造（#L17941-#L17945）。
- 原文未给 Curvature Normal Angle 的可允许取值范围，只给默认 18° 及其近似刻面效果（#L17951、#L17959）。

## 相关

- [[Fluent2D局部尺寸-添加与生成表面网格后的追加流程]]：局部尺寸任务及回退追加流程。
- [[Fluent表面网格生成-几何投影与多线程互斥]]：用上述 size field 生成初始表面网格时的选项。
- [[Fluent2D网格工作流-CAD单位选择原则]]：尺寸输入所依赖的 CAD 单位。
- [[Ansys Fluent User's Guide]]：§5.1.4 原文。
