---
type: concept
title: Fluent区域寄存器与边界寄存器创建流程
question: Fluent 的 Region 与 Boundary 两类单元寄存器如何创建，区域形状和键盘/鼠标输入怎么定，边界寄存器体积距离的判据公式是什么？
description: Region：New→Region...，选 Inside/Outside，选形状并输坐标/半径，或用 Select Points with Mouse 右键取点。Boundary：New→Boundary...，按 Cell Distance 或 Volume Distance（Boundary Volume、Growth Factor），判据 V_n>V_boundary·e^(αd)。
aliases: [Region Register, Boundary Register, Fluent区域寄存器, Fluent边界寄存器]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.2.1–§39.2.2
    lines: "#L110763-#L110876"
related: ["[[Fluent单元寄存器类型与用途总览]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]", "[[Fluent数据表面类型总览与创建入口速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent区域寄存器与边界寄存器创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.2.1–§39.2.2（#L110763-#L110876）。页型：P-02 操作流程。

## A. Region Cell Register（#L110763-#L110837）

**定义**：Region 寄存器标记位于给定区域**内部或外部**的单元；区域可用文本（坐标）或鼠标输入。文本输入可指定六面体（2D 为四边形）、球（2D 为圆）或圆柱（#L110765）。

**区域定义方式（#L110769-#L110779）**
- **Hexahedron（2D 为 Quadrilateral）**：输入定义对角线的两点坐标。
- **Sphere（2D 为 Circle）**：输入球心/圆心坐标与半径。
- **Cylinder**：输入定义圆柱轴的两点坐标与半径。3D 生成圆柱；2D 生成**任意方向矩形**，长度等于圆柱轴长、宽度等于半径。
  - 用 cylinder 选项定义的矩形可在域内任意取向；用 quadrilateral 选项定义的矩形必须与坐标轴对齐（#L110777）。
- 可把精确坐标输入相应实数字段，或在网格/解场显示上用鼠标选位置。区域定义后，**形心（centroid）位于区域内/外的每个单元**按 Inside/Outside 被标记（#L110779）。

**创建步骤（#L110783-#L110835）**
1. 打开 Region Register 对话框（Figure 39.26）：`Solution → Cell Registers → New → Region...`。
2. 选 **Inside** 或 **Outside**：Inside 标记形心在区域内的单元；Outside 标记形心在区域外的单元。
3. 选形状：**2D**：Shapes 组选 Quad、Circle 或 Cylinder；**3D**：Hex、Sphere 或 Cylinder。
4. 定义区域（对话框输值或用鼠标）：
   - Hex/Quad：输对角线两点——3D Hex：X Min、Y Min、Z Min 与 X Max、Y Max、Z Max；2D Quad：X Min、Y Min 与 X Max、Y Max。
   - Sphere/Circle：输 Radius 与中心坐标——3D：X Center、Y Center、Z Center；2D：X Center、Y Center。
   - Cylinder：输 Radius 与定义轴的最小/最大坐标——3D：X-Axis Min、Y-Axis Min、Z-Axis Min 与 X-Axis Max、Y-Axis Max、Z-Axis Max；2D：X-Axis Min、Y-Axis Min 与 X-Axis Max、Y-Axis Max。注意原文称 2D 此值为所得矩形的宽度（width），而 §39.2.1.1 定义时说宽度等于半径，两处口径待核（#L110775、#L110817）。
   - **鼠标**：点 **Select Points with Mouse**，用右键从网格/解场显示选输入坐标；选后值自动载入相应字段；标记前仍可编辑这些值（#L110819-#L110821）。
   - 鼠标选点顺序（#L110823-#L110827）：
     - Hex/Quad：按任意顺序选对角线的两点；
     - Sphere/Circle：先选球心/圆心位置，再选球/圆周上一点（距中心一个半径）；
     - Cylinder：先选定义轴的两点，再选距轴线一个半径的点。
5. （可选）启用 **Create Volume Surface**，创建可在 mesh、contour 等图形对象中选用的体积“表面”（#L110829）。
6. 点 **Save** 创建寄存器（#L110831）。显示方式可在 **Display Options...** 打开的 Cell Register Display Options 对话框（p.5441）更改（#L110833-#L110835）。

## B. Boundary Cell Register（#L110839-#L110876）

**定义**：标记邻近某边界的单元。邻近度可基于（#L110841-#L110845）：
- **cell distance**：单元到边界的距离用**单元层数**（number of cells）度量；
- **volume distance**：距离基于目标边界体积（Boundary Volume）与增长因子（Growth Factor）。

**体积距离判据**（#L110847-#L110851）：按下列方程标记单元：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $V_n>V_{\text{boundary}}\,e^{\alpha d}$ | （39.2-1） |
| **文字式** | $\text{单元体积}_{n}>\text{边界体积}_{\text{boundary}}\times e^{\text{增长因子}\times\text{法向距离}}$ |  |

**解释**：$V_n$ 为单元体积（cell volume）；$V_{\text{boundary}}$ 为指定的边界体积（**Boundary Volume**）；$\alpha$ 为指数增长因子（**Growth Factor**）；$d$ 为单元形心到所选边界的法向距离（原文符号在 OCR 中丢失，由上下文与定义补记）。$V_{\text{boundary}}e^{\alpha d}$ 是该单元的目标体积（target volume）——单元体积大于目标体积者被标记（#L110851）。

**创建步骤（#L110853-#L110875）**
1. 打开 Boundary Register 对话框（Figure 39.27，p.3888）。
2. 选基于 **Cell Distance** 还是 **Volume Distance**。
3. 按上一步所选方法，指定 **Number of Cells**（单元距离）或 **Boundary Volume** 与 **Growth Factor**（体积距离）。
4. 选择用于该寄存器的 **boundary zone(s)**。
5. （可选）启用 **Create Volume Surface**，生成供 mesh/contour 等图形对象选用的体积“表面”。
6. 点 **Save**；可在 **Display Options...**（Cell Register Display Options，p.5441）改显示方式。

## 例外 / 未定项

- 原文 Figure 39.26/39.27 为对话框截图，不引（#L110789-#L110793、#L110855-#L110861）。
- Eq39.1 中 α、d 的符号未在 OCR 文本中显式印出（只以文字“is the exponential growth factor / is the normal distance…”出现），本页按式 39.1 的标准式样补记符号并标出；**OCR 待核**。
- 2D Cylinder 矩形宽度原文两处不一致：§39.2.1.1 为“width equal to the radius”（#L110775），步骤 4 为“In 2D, this will be the width of the resulting rectangle”（#L110817，Radius 字段），以软件实际行为为准，待核。

## 相关

- [[Fluent单元寄存器类型与用途总览]]
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]
- [[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]
- [[Fluent数据表面类型总览与创建入口速查]]
- [[Ansys Fluent User's Guide]]
