---
type: concept
title: FluentMHD模型-导电流体定义兼容范围与求解域
question: Fluent 的 MHD 模型研究什么、支持哪些外场与多相耦合，磁感应与电势方程又在哪些区域求解？
description: §33.1/§33.2.1：MHD 研究外加电磁场与导电流体的相互作用，支持 DC/AC 外场及 DPM、VOF、Eulerian 多相；感应/电势方程可扩到固体区但多相只在 mixture 域求解。
aliases: [MHD模型定义, Fluent MHD适用范围, MHD求解域, magnetohydrodynamics]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.1 Introduction
  lines: "#L101462-#L101467"
- book: Ansys Fluent User's Guide
  section: §33.2.1 Solving Magnetic Induction and Electric Potential Equations
  lines: "#L101486-#L101494"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD实现-UDF钩子与方程变量分工速查]]", "[[FluentMHD边界-壁面类型与材料可设置项速查]]", "[[Fluent多相流模型设置流程与体积分数格式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD模型-导电流体定义兼容范围与求解域

## 单点断言

Fluent 的 **MHD（magnetohydrodynamics，磁流体动力学）模型**分析**外加电磁场与流动导电流体之间的相互作用**；它支持恒定的 **DC** 或振荡的 **AC** 外加电磁场，外场既可选用内置简单函数，也可导入用户提供的数据文件，并与 **DPM、VOF、Eulerian Multiphase** 多相模型兼容（含离散相对混合物电导率的影响）（§33.1 #L101464）。

求解域上，磁感应方程与电势方程都在 **UDS（用户自定义标量）方程**中求解；感应方程在 2D 解 2 个标量、3D 解 3 个标量（感应磁场各 Cartesian 分量），电势方程解 1 个标量（§33.2.1 #L101486）。两类方程**也可在固体区 (solid zones) 求解**，此时忽略方程中的流体速度项；对多相流，MHD 方程**只在 mixture（混合相）域求解**（§33.2.1 #L101494）。

## 依据与口径

| 口径 | 手册说明 | 出处 |
|:---|:---|:---|
| 物理对象 | 外加电磁场与流动、导电流体的相互作用 | #L101464 |
| 外场类型 | 恒定 DC 场或振荡 AC 场；可内置函数或导入用户数据文件 | #L101464 |
| 多相兼容 | DPM、VOF、Eulerian Multiphase，均计入离散相对混合物电导率的影响 | #L101464 |
| 方程实现 | 磁感应方程（Eq21.14/21.16）与电势方程（Eq21.22）经 UDS 输运方程求解 | #L101470、#L101486 |
| 磁感应对应标量数 | 2D：2 个；3D：3 个，分别表示感应磁场矢量的 Cartesian 分量 | #L101486 |
| 电势对应标量数 | 1 个 | #L101486 |
| 固体区 | 允许求解感应/电势方程，速度项不考虑 | #L101494 |
| 多相流 | 只在 mixture 域求解 MHD 方程 | #L101494 |

## 适用边界

- 本页只界定模型对象与求解域；MHD 方程由哪组 UDF 钩子求解、变量如何存放见 [[FluentMHD实现-UDF钩子与方程变量分工速查]]。
- 物理适用前提（足够导电、常数各向同性电磁物性、只指定外加磁场、AC 低频显式时间分辨）见 [[FluentMHD模型限制-足够导电常数物性与低频交流前提]]。
- 在 Fluent 中实际执行的顺序见 [[FluentMHD建模流程-从加载模块到后处理]]。

## 相关

- [[FluentMHD实现-UDF钩子与方程变量分工速查]]
- [[FluentMHD边界-壁面类型与材料可设置项速查]]
- [[FluentMHD建模流程-从加载模块到后处理]]
- [[Fluent多相流模型设置流程与体积分数格式]]
- [[Ansys Fluent User's Guide]]
