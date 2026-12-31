---
type: concept
title: FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示
question: Fluent VBM 中旋翼盘由哪些几何量定义，盘姿态角按什么顺序旋转、方向约定是什么，叶片如何用截面堆叠表示？
description: §18.2.2–§18.2.3：VBM 最多 25 个旋翼盘；盘由中心坐标、叶尖半径、根部半径与俯仰/横滚角或盘法向量定义。自然法向为 +Z，先绕 Y 轴转俯仰角 φ，再绕旋转后的 x' 轴转横滚角 θ；旋转不可相加、不可交换，遵循右手定则。叶片用沿 r/R 堆叠的二维翼型表示，弦长、扭角和升阻力线性插值。
aliases: [VBM Rotor Disk, Rotor Disk Orientation, Pitch Angle, Bank Angle, Blade Geometry, 旋翼盘姿态]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §18.2 The Virtual Blade Model (VBM)
  lines: "#L68745-#L68984"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent虚拟叶片模型VBM-时间平均动量源与压力盘区别]]", "[[FluentVBM叶片桨距与挥舞-周期系数及有效角公式]]", "[[FluentVBM叶尖损失-二次阻尼与修正Prandtl因子]]", "[[FluentVBM翼型数据文件格式-表项上限与攻角范围]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示

## 旋翼盘数量与几何量

- VBM 当前实现最多允许 **25 个旋翼盘**（§18.2.2 #L68807）。
- 每个旋翼盘由以下量表征：盘中心位置 **{X,Y,Z}**、**叶尖半径**、**根部半径**，以及**俯仰角 pitch angle / 横滚角 bank angle** 或**盘法向量**（#L68811）。

## 自然朝向与旋转顺序

- 当前实现中盘法向量的自然朝向指向 **+Z**（#L68815）。
- 若目标法向不同，必须先绕 **Y 轴**转俯仰角 φ，再绕俯仰后的 **x' 轴** `{cosφ, 0, sinφ}` 转横滚角 θ（#L68815）。
- 三条硬规则：**旋转不可相加（not additive）**、**不可交换且必须按此顺序施加**、**遵循右手定则**（#L68817-#L68823）。
- CAD 建模中的旋翼倾斜也必须按同一顺序施加以保持一致（#L68825）。
- 示例：螺旋桨法向轴指向 **−X** 时取 φ=−90°、θ=0°；旋翼轴指向 **+Y** 时取 φ=0°、θ=−90°（#L68825）。
- 也可直接输入盘法向量分量，Fluent VBM 会按自然朝向与法向量计算盘的 pitch、bank 角（#L68827）。

## 叶片几何表示

- 叶片用沿归一化叶展 **r/R** 堆叠的二维翼型表示，可在展向改变弦长、扭角与翼型类型（§18.2.3 #L68833）。
- VBM 假定每个截面两端之间弦长、扭角以及 **C_L、C_D 均线性分布**（#L68833）。
- 翼型查表应尽量涵盖可能工况的 Reynolds 数与 Mach 数范围，VBM 据当地 Re、Ma、迎角插值取 C_L、C_D，精度随之提高（#L68833）。
- 具体 VBM 输入中 Number of Sections 默认最多 **25**，每截面从最内（cutout）向外输入半径 r/R、弦长 [m]、扭角 [deg] 与翼型文件名（§18.6 #L69174-#L69176）。

## 相关

- [[Fluent虚拟叶片模型VBM-时间平均动量源与压力盘区别]]
- [[FluentVBM叶片桨距与挥舞-周期系数及有效角公式]]
- [[FluentVBM旋翼输入-默认参数与保存口径]]
- [[Ansys Fluent User's Guide]]
