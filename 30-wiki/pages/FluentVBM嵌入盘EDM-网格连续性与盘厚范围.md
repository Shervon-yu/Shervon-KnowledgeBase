---
type: concept
title: FluentVBM嵌入盘EDM-网格连续性与盘厚范围
question: Fluent VBM 的 Embedded Disk 模式对盘面网格连续性、作动盘单元类型与厚度有何要求，盘下游单层单元应如何划区？
description: §18.3.1、§18.3.3：EDM 需在流场中建扁平 internal disk，CAD 标为 internal wall/surface，以单层节点离散且网格连续无重复节点；沿盘法向挤出单层均匀 prism 或 hex 单元，厚度建议为盘直径的 1/40–1/100，盘下游该层标为独立 rotor zone；金字塔/四面体过渡单元属流场。叶尖损失带、盘圆周与下游尾迹区需加密。
aliases: [Embedded Disk, EDM, VBM嵌入盘, 嵌入式作动盘, Rotor Zone]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §18.3 Meshing Guidelines and Creating the VBM Disk
  lines: "#L68985-#L69036"
- book: Ansys Fluent User's Guide
  section: §18.3.1 Embedded Disk
  lines: "#L68991-#L68999"
- book: Ansys Fluent User's Guide
  section: §18.3.3 General Considerations
  lines: "#L69023-#L69035"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentVBM浮动盘FDM-生成步骤与字段命名]]", "[[FluentVBM叶尖损失-二次阻尼与修正Prandtl因子]]", "[[FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVBM嵌入盘EDM-网格连续性与盘厚范围

## EDM 的构造要求

- Embedded Disk 模式把旋翼效应施加到网格中一层独立标记的单元上；这些单元在网格中预先划为单独 rotor zone（§18.3 #L68987、§18.3.1 #L68995）。
- 需在流场中旋翼位置创建一个**扁平盘形内部面**；CAD 中标记为 **internal wall 或 internal surface**，由**单层节点**离散，使网格跨盘面连续，例如**不出现重复节点**（§18.3.1 #L68993）。
- 轮毂附近不参与作动盘的“死区”——**cutout** 可以忽略（#L68993）。
- 从盘上单元面沿盘法向挤出**单层均匀的棱柱（prism）或六面体（hexahedral）单元**；厚度没有定死的规则，但建议保持在**盘直径的 1/40 到 1/100**（#L68995）。
- 盘**下游方向**的这一单层棱柱单元标记为单独 zone（rotor zone）（#L68995）。
- 为与其余网格衔接而连到盘单元的金字塔（pyramids）与四面体（tetra）单元属于**流场域，不属于 rotor zone**（#L68997-#L68999）。

## 与 FDM 的取舍

- EDM 在网格中显式建盘层，多旋翼时网格生成较困难；优点是结果更准确、更稳定（§18.2.1 #L68801）。
- 在 EDM 下进行非定常模拟时，盘的任何运动都需要网格位移或网格替换，不切实际（#L68801）。

## 一般网格加密与边界考虑

- VBM 同时支持结构网格与混合非结构网格；建议在**盘面附近**、**盘的内外圆周**加密，因为干扰效应与损失模型在此起作用（§18.3.3 #L69025）。
- 当前默认 Quadratic Tip Loss 模型在 **0.96≤r/R≤1.0** 区间网格很粗时不会产生光滑解（#L69025）。
- 计算域的入口/出口边界要足够大，尤其重型直升机悬停时，通过整个计算域的空气质量流率应为通过所有旋翼质量流率的**许多倍**；否则可能发散、收敛很差或旋翼达不到目标推力（#L69027）。
- 这一过指定（over-specified）问题源于：真实旋翼飞行器速度由受力平衡决定，而 CFD 中该速度由用户指定，可能与旋翼设定不相容；悬停时远场边界应给合适的非零质量流率（#L69027）。
- 旋翼下游网格应足够加密，以捕捉 VBM 施加动量变化后的复杂效应、旋翼尾迹与其他旋翼（主/尾桨）或机体部件的干扰；旋翼载荷非均匀还会产生二次涡，应尽量解析（#L69035）。

## 相关

- [[FluentVBM浮动盘FDM-生成步骤与字段命名]]
- [[FluentVBM叶尖损失-二次阻尼与修正Prandtl因子]]
- [[FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示]]
- [[Ansys Fluent User's Guide]]
