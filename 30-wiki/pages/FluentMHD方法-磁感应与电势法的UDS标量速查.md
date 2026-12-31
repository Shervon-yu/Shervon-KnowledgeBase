---
type: concept
title: FluentMHD方法-磁感应与电势法的UDS标量速查
question: Fluent MHD 的 Magnetic Induction 与 Electrical Potential 两种方法分别分配哪些 UDS，标量名与单位是什么？
description: §33.3.3.2/表33.1：磁感应法 2D 分配 2 个、3D 分配 3 个标量 B_x、B_y、B_z（Tesla）；电势法分配 1 个标量 Phi（Volt）。
aliases: [MHD方法选择, MHD UDS标量表, Magnetic Induction method, Electrical Potential method]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.3.3.2 Selecting an MHD Method
  lines: "#L101650-#L101672"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD实现-UDF钩子与方程变量分工速查]]", "[[FluentMHD边界-壁面类型与材料可设置项速查]]", "[[FluentMHD外磁场施加-B0的Patch与Import选项速查]]", "[[FluentUDS设置流程-单相与多相差异]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD方法-磁感应与电势法的UDS标量速查

## 查询对象与口径

MHD 计算方法在 **MHD Model 对话框的 MHD Method** 下选择，共 **Magnetic Induction** 与 **Electrical Potential** 两种（§33.3.3.2 #L101652）。所选方法决定模块分配的 UDS 个数与标量含义；标量表按手册 **Table 33.1** 原样列出（#L101660-#L101672）。这些 UDS 由 MHD add-on 模块自动分配并求解，不须手工新建，相关 UDF 求解链见 [[FluentMHD实现-UDF钩子与方程变量分工速查]]。

## 键值表：两种方法的 UDS

| Method（方法） | Scalar（标量序号） | Name（标量名） | Unit（单位） | Description（含义） | 出处 |
|:---|:---|:---|:---|:---|:---|
| Induction（磁感应法） | Scalar-0 | **B_x** | Tesla | 感应磁场矢量的 X 分量 | #L101664 |
| Induction（磁感应法） | Scalar-1 | **B_y** | Tesla | 感应磁场矢量的 Y 分量 | #L101665 |
| Induction（磁感应法，仅 3-D） | Scalar-2 (3-D) | **B_z** | Tesla | 感应磁场矢量的 Z 分量 | #L101671 |
| Potential（电势法） | Scalar-0 | **Phi** | Volt | 电势（electric potential field） | #L101672 |

## 计数的口径

- **磁感应法**：为求解感应磁场，**2D 分配 2 个 UDS、3D 分配 3 个 UDS**，即感应磁场矢量的 Cartesian 分量；标量单位为 **Tesla**（#L101654）。
- **电势法**：只求解 **1 个 UDS**，即电势场；标量单位为 **Volt**（#L101656）。
- 标量求解的源项、通量等由 MHD UDF 提供；变量存放与钩子见 [[FluentMHD实现-UDF钩子与方程变量分工速查]]，物理前提与限制见 [[FluentMHD模型限制-足够导电常数物性与低频交流前提]]。

## 未定项

- 手册抽取文本中电势标量名与括号内公式符号有缺印（#L101656），本页以 Table 33.1 印出的名称 `Phi` 与单位 Volt 为准（#L101672）。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]
- [[FluentMHD实现-UDF钩子与方程变量分工速查]]
- [[FluentUDS设置流程-单相与多相差异]]
- [[Ansys Fluent User's Guide]]
