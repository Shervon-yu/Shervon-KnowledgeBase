---
type: concept
title: Fluent Web界面-Surface构造与Vector仅cell-center限制
question: Fluent Web 界面的 Point、Line、Rake、Plane、Iso-Surface、Transform、Plane/Sphere Slice、Quadric 各按什么规则取值和构造？Vector 图能否使用节点平均值？
description: 依据用户指南 §47.3.4.1–§47.3.4.2：Point 对 node-value 取相邻节点线性平均、cell-value 取所在单元值；Line 数据点位于交点故可不均；Rake 等距；Plane 三类；Iso-Surface/Iso-Clip、Transform、Sphere/Quadric；Vector 始终用 cell-center 值，不支持节点平均。
aliases: [Fluent web surfaces, Fluent web Vector, Point surface node average, Fluent web quadric surface]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.3.4.1
    lines: "#L127759-#L127904"
  - book: Ansys Fluent User's Guide
    section: §47.3.4.2
    lines: "#L127905-#L128034"
related:
  - "[[Fluent Web界面-结果后处理与报告]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent二次曲面-Type对应方程与系数写法速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-Surface构造与Vector仅cell-center限制

> 覆盖：《Ansys Fluent User's Guide》§47.3.4.1 Surfaces（`#L127759-#L127904`）与 §47.3.4.2 Graphics Objects（`#L127905-#L128034`）。

## 断言一：Surface 构造与取值口径

| Surface | 构造/取值规则 | 入口与输入 |
|:---|:---|:---|
| Point | 查看域中某位置变量/函数值。显示 node-value 数据时取**相邻节点值的线性平均**；显示 cell-value 数据时取点所在单元的值 | Results → Surfaces → Point New；坐标 (x,y,z) |
| Line | 两端点线段；数据点位于线与 cell faces 的交点，**间距可能不均匀** | Line New；P0、P1 |
| Rake | 两端点之间**等间距**指定数量点 | Rake New；P0、P1、Number of points |
| Plane（仅 3D） | 沿任意平面切域：坐标系基面 YX/ZX/XY（由某坐标值限定）、Point and normal、Three points | Method 等 |
| Iso-Surface | 指定变量取常值的单元上显示；可基于坐标或压力等，可从已有 surface 或全域生成并限定 cell zone | Iso-Surface New；Field、可选 Surface/Zone、Min/Max、Iso-Value（多个空格分隔） |
| Iso-Clip | 把已有 surface 在指定标量场两个等值之间裁剪，得到只含该子范围场值的点的新 surface | Iso Clip New；Clip to Values of、一个或多个 Clip Surfaces、Display |
| Transform Surface | 对已有 surface 旋转和/或平移生成新数据表面（如旋转叶轮叶片画叶栅间区域），也可生成与原表面法向距离为常数的表面 | Transform Surface New；Surface、旋转/平移属性、Display |
| Plane Slice | 输入平面函数系数生成平面切片；可见项含 ix、iy、iz 与 Distance（线/平面到原点距离），Display | Plane Slice New（变量符号处 OCR 空缺，待核） |
| Sphere Slice | 球面方程 $(x-x_0)^2+(y-y_0)^2+(z-z_0)^2=r^2$ 上所有点；输入球心 x0/y0/z0 与半径 r | Sphere Slice New；Center、Radius、Display |
| Quadric Surface | 一般二次曲面函数零点集；原文列出 xy、yz、zx、x、y、z 与常数项，部分二次项 OCR 空缺，待核 | Quadric Surface New；Attributes（系数项）与 Value、Display |

## 断言二：Vector 图仅 cell-center 值

- Vector 可全域或所选 surface 绘制；默认每个 cell 中心（或数据表面每 facet 中心）画一个矢量，箭头长度与颜色表示速度大小；可改间距、尺寸、着色等；默认速度矢量，也可画其他矢量量。
- **始终使用 cell-center 值，不能画 node-averaged（节点平均）值**（§47.3.4.2）。
- 对比：Point surface 在 node-value 模式下取相邻节点线性平均；两者取值口径不可互推。

## 未定项

- Plane Slice 的 `ix/iy/iz` 后变量符号、Quadric Surface 部分二次项在 OCR 中空缺；只记可见项并标待核，不猜系数。

## 相关

- [[Fluent Web界面-结果后处理与报告]]：Web 后处理与报告查表页。
- [[Fluent后处理报告与图形对象已知限制]]：通用限制。
- [[Fluent二次曲面-Type对应方程与系数写法速查]]：二次曲面方程。
- [[Ansys Fluent User's Guide]]：本页出处章。
