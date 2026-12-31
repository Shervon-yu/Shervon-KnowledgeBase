---
type: concept
title: Fluent二次曲面-Type对应方程与系数写法速查
question: Fluent Quadric Surface 对话框的 Type 选 Line/Plane、Circle/Sphere 或 Quadric 时，分别对应什么方程、系数写法或输入项？
description: 依据 §52.2.95：Type 选 Line/Plane 满足 i_x x+i_y y+i_z z=distance；Circle/Sphere 为球心 (x0,y0,z0)、半径 r 的平方距离方程；Quadric 直接输入 x²、y²、z²、xy、yz、zx、x、y、z 系数，二维忽略含 z 项；通用型方程源文 OCR 缺项。
aliases: [Quadric Surface, 二次曲面, Line/Plane, Circle/Sphere, 通用 Quadric, Fluent二次曲面-单位与方程]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.95（Quadric Surface Dialog Box）
    lines: "#L166636-#L166712"
related:
  - "[[Fluent二次曲面-输入必须使用SI单位]]"
  - "[[Fluent云图与矢量图-范围显示规则]]"
  - "[[Fluent界面显示与图形驱动已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent二次曲面-Type对应方程与系数写法速查

《Ansys Fluent User's Guide》§52.2.95（#L166636-#L166712）说明如何用二次曲面函数创建线（圆）与面（平面/球面），并给出各 Type 的方程、系数写法或输入项。本页为 **P-04 查表页**：按键 `Type` 查对应方程/写法；输入必须使用 SI 单位的硬约束见 [[Fluent二次曲面-输入必须使用SI单位]]。

## 查询对象与口径

- 查询键：Quadric Surface 对话框的 `Type`：`Line/Plane`、`Circle/Sphere`、通用 `Quadric`（§52.2.95 #L166648）。
- 背景：对话框用二次函数定义曲面；线（line）与圆（circle）是其中的特例（#L166636）。
- 口径：本页列几何方程、系数输入项与 Update 行为；各长度/坐标/系数输入均受 SI 单位硬约束（#L166640），单位另页展开。

## 键值表

### Type = Line/Plane（§52.2.95 #L166648-#L166670）

Line/Plane 是域中所有满足下式的点 $(x,y,z)$ 的集合：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $i_x x+i_y y+i_z z=d$ | （52.2-1） |
| **文字式** | $\text{系数}_{x}\cdot\text{坐标}_{x}+\text{系数}_{y}\cdot\text{坐标}_{y}+\text{系数}_{z}\cdot\text{坐标}_{z}=\text{距原点距离}$ |  |

其中 $i_x$、$i_y$、$i_z$ 分别是 $x$、$y$、$z$ 项的系数（手册正文在列这三项时漏写了变量名，可由原式与字段定义对应）；$d$ 是 line/plane 到原点的距离（手册原字段名为 `distance`，本页记作 $d$，#L166652-#L166670）。系数与距离均以 SI 长度单位输入。

### Type = Circle/Sphere（§52.2.95 #L166674-#L166686）

Circle/Sphere 是域中所有满足下式的点 $(x,y,z)$ 的集合：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $(x-x_0)^2+(y-y_0)^2+(z-z_0)^2=r^2$ | （52.2-2） |
| **文字式** | $(\text{坐标}_{x}-\text{中心坐标}_{x,0})^2+(\text{坐标}_{y}-\text{中心坐标}_{y,0})^2+(\text{坐标}_{z}-\text{中心坐标}_{z,0})^2=\text{半径}^2$ |  |

其中 $x_0$、$y_0$、$z_0$ 为球心的 $x$、$y$、$z$ 坐标，$r$ 为半径（#L166678-#L166684）。两者均为 SI 长度单位。

### Type = Quadric（§52.2.95 #L166688-#L166694）

| 键（字段 / 输入项） | 对应写法或行为 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| `Quadric` 的系数输入项 | 直接输入 $x^2$、$y^2$、$z^2$、$xy$、$yz$、$zx$、$x$、$y$、$z$ 各项的系数 | 二维情形忽略含 $z$ 的项（z entries） | #L166690-#L166694 |
| `Quadric Function` 显示框 | 选 `Quadric` 时在此框直接输入系数；`Update` 按钮不起作用（inactive） | 通用型完整方程在源 Markdown 抽录中缺项，本页不重建 | #L166690、#L166696-#L166698 |

### Update 按钮与 Type 的交互（键 = Update）

| 条件（键） | 对应行为 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| Type 为 `Line/Plane` | 点击 `Update` 时，Quadric Function 中的系数改写为反映当前输入的函数显示 | `Quadric Function` 框不能直接编辑数值 | #L166672、#L166698-#L166702 |
| Type 为 `Circle/Sphere` | 点击 `Update` 时，系数改写为反映当前输入的函数显示 | 同上 | #L166686、#L166698-#L166702 |
| Type 为 `Quadric` | `Update` 按钮 inactive（不生效）；系数直接在 Quadric Function 框输入 | — | #L166696-#L166698 |

## 未定项与边界

- **通用 Quadric 方程 OCR 缺项**：源 Markdown #L166690 只列 “satisfy the quadric function , where is …” 残句与系数输入列表，方程主体和变量名说明缺位；本页只保留系数输入项与 Update 行为，不重建、不杜撰通用方程。
- **单位硬约束**：§52.2.95 #L166640 要求 Quadric Surface 对话框输入为 SI 单位；本页不推断可切换为其他单位，详见 [[Fluent二次曲面-输入必须使用SI单位]]。
- Line/Plane 与 Circle/Sphere 的方程来自本节正文；通用 `Quadric` 的完整方程因 OCR 缺项未给出，仅有系数输入列表可核（#L166688-#L166694）。
- 本页公式只表达曲面几何；不涉及该曲面在云图、通量或边界条件中的具体用法。

## 相关

- [[Fluent二次曲面-输入必须使用SI单位]]：Quadric Surface 各输入项必须使用 SI 单位的硬约束。
- [[Fluent云图与矢量图-范围显示规则]]：在几何表面上显示云图/矢量时的取值范围与裁剪规则。
- [[Fluent界面显示与图形驱动已知限制]]：界面显示与图形驱动方面的已知限制。
- [[Ansys Fluent User's Guide]]
