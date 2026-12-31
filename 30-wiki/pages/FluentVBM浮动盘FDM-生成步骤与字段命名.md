---
type: concept
title: FluentVBM浮动盘FDM-生成步骤与字段命名
question: Fluent VBM 的 Floating Disk 模式如何从旋翼几何自动生成浮动盘，依次创建哪些对象并如何命名，创建前有什么前置条件？
description: §18.3.2：FDM 不在网格中建盘，按 Create Floating Disk 后依次生成 `radius-fdisk-RotorName` 场函数、`plane-fdisk-RotorName` 平面与 iso-clip 的 `srf-fdisk-RotorName`，并自动选为 Rotor Surface；创建前须已有初场。
aliases: [Floating Disk, FDM, VBM浮动盘, Create Floating Disk, srf-fdisk]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §18.3 Meshing Guidelines and Creating the VBM Disk
  lines: "#L68985-#L69036"
- book: Ansys Fluent User's Guide
  section: §18.3.2 Floating Disk
  lines: "#L69001-#L69021"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentVBM嵌入盘EDM-网格连续性与盘厚范围]]", "[[FluentVBM旋翼输入-默认参数与保存口径]]", "[[FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVBM浮动盘FDM-生成步骤与字段命名

## 做法与输入

- Floating Disk 模式**不需要**在网格中预先建立旋翼盘及其棱柱层；围绕机身或域内物体的网格可用任意单元类型，不必为旋翼盘特别处理（§18.2.1 #L68803、§18.3.2 #L69003）。
- 浮动盘通过 VBM GUI 按旋翼几何与姿态创建：**Rotor Radius [m]、Rotor Root Cutout [m]、Rotor Disk Origin、Rotor Disk Normal Vector**（§18.3.2 #L69003）。
- 若姿态按 **Rotor Disk Angles**（pitch/bank）设置，Fluent 会自动计算盘法向量分量（#L69003）。
- 浮动盘也可不用 GUI，由 Fluent 后处理工具创建平面并用 iso-clip 裁剪，或把盘 imprint 为 `.stl` 文件（§18.2.1 #L68803、§18.3.2 #L69021）。

## Create Floating Disk 自动创建的四个对象

对每个 Active Rotor Zone 点击 **Create Floating Disk** 后，依次执行（§18.3.2 #L69003-#L69011）：

1. 创建名为 **`radius-fdisk-RotorName`** 的 Custom Field Function，计算到 Rotor Disk Origin 的半径（RotorName 为 Active Rotor Name）。
2. 由 Rotor Disk Origin 与 Rotor Disk Normal Vector 创建名为 **`plane-fdisk-RotorName`** 的 Plane Surface。
3. 用 iso-clip 裁剪该平面生成浮动盘，名为 **`srf-fdisk-RotorName`**；裁剪条件为 `radius-fdisk-RotorName` 介于 **Rotor Root Cutout [m]** 与 **Rotor Radius [m]** 之间。
4. 在 GUI 的 **Rotor Surface** 下自动选择 `srf-fdisk-RotorName`。

## 前置条件与一般性

- iso-clip 只有在存在解时才被激活；因此按 **Create Floating Disk** 前必须先读入或初始化一个初始解，否则 Fluent 给 warning 消息（#L69013-#L69015）。
- 浮动盘可以是任意形状的表面，**不一定平面**；非平面盘（如锥形面）可由 `.stl` imprint 得到（#L69021）。
- 在 §18.6 的旋翼输入流程中，FDM 必须先设好 Rotor Radius、Root Cutout、Disk Origin 与 Orientation，并确认已有初始解，再按 Create Floating Disk；Fluent 将创建并选择 `srf-fdisk-RotorName`（§18.6 #L69154-#L69162）。

## 相关

- [[FluentVBM嵌入盘EDM-网格连续性与盘厚范围]]
- [[FluentVBM旋翼输入-默认参数与保存口径]]
- [[FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示]]
- [[Ansys Fluent User's Guide]]
