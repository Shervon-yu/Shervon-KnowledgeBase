---
type: concept
title: Fluent显示状态与视图-镜像周期不随view保存
question: Fluent 的 display state 与 view 各保存什么，镜像与周期重复设置为什么不随视图恢复？
description: 区分 Display State 与 View 的保存范围：state 含视图、投影、光照等属性，除 view 外作用于所有用户窗口；view 存入 case 但默认名视图读取时自动重算，镜像与周期重复不随 view 保存。
aliases:
  - Display State
  - View
  - Mirror Planes
  - Periodic Instancing
  - 周期重复
  - 镜像平面
  - 视图保存
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.8
    lines: "#L114820-#L115250"
related:
  - "[[Fluent嵌入仪表盘-布局保存与动画限制]]"
  - "[[Fluent高级场景编排-对象显隐变换与边界框速查]]"
  - "[[Fluent色标-Colormap分类与刻度设置速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent显示状态与视图-镜像周期不随view保存

> 覆盖：《Ansys Fluent User's Guide》§40.8（#L114820-#L115250）。页型：P-01 断言页。

## 断言

**镜像（Mirror Planes）与周期重复（Periodic Repeats）设置不计入 view**：保存、读取视图文件或把视图存入 case，都不会带回镜像与周期重复；这两项必须在 View→Display→Periodic Instancing... 或 Views→Mirror Planes 中另行设置（§40.8.5.3，#L115103-#L115105；§40.8.6，#L115139-#L115250）。

## 依据

- **视图的保存与读取**：Save 对话框保存视图；Write.../Read... 读写 view 文件；视图随 case 保存。但读取 case 时默认视图（top/left/right/front 等）会自动重算，自定义视图若与默认视图同名会被覆盖——改过默认视图时应另存 view 文件（§40.8.5.3，#L115115-#L115134）。
- **镜像**：Views→Mirror Planes→Define Plane...，平面方程为 $Ax+By+Cz=distance$（式 40.1）；Add 加入 Mirror Planes 列表，勾选后 Apply 才纳入显示；删除时在列表选中后 Delete→OK 为永久移除（§40.8.6.2，#L115229-#L115250）。
- **周期重复**：对称域在 Periodic Instancing 中选对称边界并设 Number of Repeats（如 90° 扇形取 4）；非周期域用 Detect Surfaces 自动识别 cell zones/surfaces、角度与 repeats，再选 Periodic Type（Rotational/Translational）并填轴、轴原点、平移距离或角度；多个 zone 周期不同时分别设置（§40.8.6.1，#L115185-#L115228）。
- **周期重复的适用范围**：3D 多 zone 且周期不同时，只能重复 mesh/contour/vector，不能重复 pathlines/particle tracks；跨多个 fluid zone 的 iso-surface 不被 Detect Surfaces 纳入，需在各 zone 内分别建 iso-surface；Scene 的 transparency 不作用于重复表面（§40.8.6.1，#L115185-#L115228）。

## Display State 与 View 的区别

- **Display State** 是一组视觉属性：view、Front Faces Transparent、Projection、Axes、Ruler、Boundary Markers、Titles、Light ID、Headlight、Lighting、Anti-Aliasing、Reflections、Static Shadows、Dynamic Shadows、Grid Plane；可在 Display States 对话框或右键 Save State 保存、恢复、复制、删除（§40.8.1，#L114846-#L114905）。
- 多光源时 Light ID 不随 state 保存；除 view 外的属性作用于所有用户窗口（非 2D 图）；Display State=None 时对象沿用上一次显示对象的设置（§40.8.1，#L114846-#L114905）。
- **View** 只是视角与投影：Views 对话框给标准视图，也可用坐标轴 triad 操纵（点轴/半球取正负向、右键反向、青 iso-ball 取等轴测、白色旋转箭头面内转 90°）；2D 无 triad（§40.8.2，#L114906-#L114958）。
- **Camera 参数**：Projection 选 Perspective（默认）或 Orthographic；可设 position、target、up vector、field（X 水平/Y 垂直视场距离），每改一项点一次 Apply（§40.8.4，#L115063-#L115094）。

## 操作要点

- Ctrl+L 返回上一视图；可回退约 20 个视图（§40.8.5.2，#L115111-#L115114）。
- Default 回 front 视图；Previous 回上一视图；Delete 可删视图但不要删预定义视图（§40.8.5.1–§40.8.5.5，#L115107-#L115138）。
- Auto Scale 只缩放居中、不改变方向；旋转用左键或 triad；平移在 2D 用左键、3D 用中键或改键；缩放用中键对角拖动或 Roll-Zoom；迭代计算中缩放须把 Zoom In/Out 分配到左键，滚轮无效（§40.8.3，#L114959-#L115062）。
- 自转：拖动松手前停住是普通旋转；仍在拖动时松键则连续自转，直到再点任一鼠标键，速度由松手时拖动快慢决定（§40.8.3.2.1，#L115015-#L115028）。

## 相关

- [[Fluent高级场景编排-对象显隐变换与边界框速查]]
- [[Fluent嵌入仪表盘-布局保存与动画限制]]
- [[Fluent色标-Colormap分类与刻度设置速查]]
