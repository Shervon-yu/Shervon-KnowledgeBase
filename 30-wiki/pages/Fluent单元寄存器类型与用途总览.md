---
type: concept
title: Fluent单元寄存器类型与用途总览
question: Fluent 的 Cell Registers 是什么、能做什么，有哪些类型，使用中受哪些数量、并行、命名和显示规则约束？
description: Cell registers 按准则标单元，用于网格自适应、patch、删除单元与后处理；随 case 保存、最多 16 个；名须字母/下划线开头且不含斜杠。类型：Region、Boundary、Variable Limiter、Field Variable、Residuals（仅压力基）、Volume、Yplus/Ystar。可启 Overlays 叠加显示。
aliases: [Using Cell Registers, Cell Registers, Fluent单元寄存器]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.2
    lines: "#L110727-#L111262"
related: ["[[Fluent区域寄存器与边界寄存器创建流程]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Fluent极限寄存器与残差寄存器创建流程]]", "[[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]", "[[Fluent单元寄存器管理与操作流程]]", "[[Fluent数据表面类型总览与创建入口速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent单元寄存器类型与用途总览

> 覆盖：《Ansys Fluent User's Guide》§39.2（#L110727-#L111262，含 §39.2.1–§39.2.10）。页型：P-04 查表页。

## 定义与用途

Cell registers 是按特定准则**标记单元**（marking cells）的手段，准则如等值（iso-values）或临近边界（proximity to a boundary）。被标记的寄存器可用于：细化或粗化网格（Adapting the Mesh p.3807）、patch 解（Patching Values in Selected Cells p.3664）、删除单元（Deleting Cells p.1298）；也可从寄存器创建 volume，供后处理可视化（Expression Volumes p.3879）等（《Ansys Fluent User's Guide》#L110729）。寄存器还能用于显示被标记单元、应用 poor mesh numerics、报告单元（#L109783，第 39 章导言）。

## 寄存器类型速查

| 类型 | 标记依据 / 关键机制 | 专项页（行号） |
|:---|:---|:---|
| Region（区域） | 标记位于指定区域 Inside 或 Outside 的单元；按单元形心（centroid）在区域内/外判断；区域形状：3D Hex/Sphere/Cylinder，2D Quad/Circle/Cylinder（cylinder 在 2D 为任意方向矩形，长=轴长、宽=半径） | [[Fluent区域寄存器与边界寄存器创建流程]]（#L110763-#L110837） |
| Boundary（边界） | 标记邻近边界的单元；按细胞距离（Number of Cells）或体积距离（Boundary Volume、Growth Factor，Eq39.1 $V_n>V_{boundary}e^{\alpha d}$） | 同上（#L110839-#L110876） |
| Variable Limiter（解限值寄存器） | 标记求解中已达到 solution limit 的单元；限值可在 Solution Limits 对话框查看修改 | [[Fluent极限寄存器与残差寄存器创建流程]]（#L110879-#L110900） |
| Field Variable（场变量） | 按场变量值标记；可选派生方法 None/Gradient/Curvature/Hessian/等值，缩放 None/Global Average/Zone Average/Global Maximum/Zone Maximum，11 种标记类型 | [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]（#L110901-#L111063） |
| Residuals（残差） | 按单元残差值标记；可显示残差最高的单元位置以按需修改；**仅 pressure-based solver** | [[Fluent极限寄存器与残差寄存器创建流程]]（#L111065-#L111095） |
| Volume（体积） | 按单元体积大小（Magnitude）或体积变化（Change）标记；用于找大单元或改善网格平滑度 | [[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]（#L111097-#L111135） |
| Yplus/Ystar | 按指定黏性壁面边界单元的 $y^+$ 或 $y^*$ 值标记；低于最小或高于最大允许阈值的单元被标 | 同上（#L111137-#L111180） |

## 通用规则与注意

| 项 | 内容 | 行号 |
|:---|:---|:---|
| 保存与命名 | 寄存器随 case 文件保存；**所有 cell register 与 surface 名必须以字母或下划线（_）开头，且不能含斜杠** | #L109783-#L109787 |
| 数量上限 | 最多可定义 **16** 个 cell registers | #L110759 |
| 并行核数差异 | （Parallel only）同一 case 在不同核数会话间寄存器的精确单元数可能不同；但差异不会大到影响结果 | #L110757 |
| 同窗叠加显示 | 要在同一图形窗口显示多个寄存器，在 Scene Description 对话框（View 功能区 Compose... 打开）启用 **Overlays**；此后每个后续显示的寄存器叠在现有显示之上 | #L110753-#L110755 |
| 显示样式 | 各寄存器对话框均提示：可点 **Display Options...** 打开 Cell Register Display Options 对话框（p.5441）改变显示方式 | 如 #L110833-#L110835 |
| 新建入口 | `Solution → Cell Registers → New → ...`（第 39.2.1–39.2.7 各类型）；管理入口见 [[Fluent单元寄存器管理与操作流程]] | — |

## 相关

- [[Fluent区域寄存器与边界寄存器创建流程]]
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]
- [[Fluent极限寄存器与残差寄存器创建流程]]
- [[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]
- [[Fluent单元寄存器管理与操作流程]]
- [[Fluent数据表面类型总览与创建入口速查]]
- [[Ansys Fluent User's Guide]]
