---
type: concept
title: Fluent部分预混-启用与求解流程
question: 从读网格到求解，Fluent 部分预混燃烧模型的完整设置流程有哪些步骤，各步在哪个界面、与预混/非预混哪些章节对应？
description: 部分预混 11 步流程：建模/湍流→启用 Partially Premixed→选 Premixed Model 与 State Relation→设 FGM 或薄小火焰→Flamelet 参数→生成 PDF 表→未燃物性→给进出口 c̄、f̄ 及 f'²̄→patch c→稳健数值→求解后处理。
aliases: [partially premixed setup, 部分预混设置步骤, 部分预混启用, 部分预混求解流程]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3
    lines: "#L74468-#L75183"
related: ["[[Fluent部分预混-入口流股数与FGM方程限制]]", "[[Fluent部分预混-状态关系模型选型对照]]", "[[Fluent部分预混-预混入口混合物分数设定规则]]", "[[Fluent部分预混-导入已建小火焰文件流程]]", "[[Fluent部分预混-未燃混合物性多项式与层流火焰速度速查]]", "[[FluentPDF表-稳健数值自动稳定标记]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-启用与求解流程

> 覆盖：§20.3.2.1 Setup and Solution Procedure（#L74510-#L74586）及 §20.3.2 全节结构（#L74468-#L75183）

## 前提

- 先读网格，设置与部分预混联用的其他模型（湍流、辐射等）；**须先选除 Spalart-Allmaras 以外的湍流模型**（Note）#L74512-#L74522。
- 理论前提：部分预混部分沿用了非预混与预混两套模型；限制见 [[Fluent部分预混-入口流股数与FGM方程限制]] #L74470-#L74482。

## 操作流程（11 步）

| 步 | 操作 | 入口 / 设置 | 依据 |
|:---|:---|:---|:---|
| 1 | 读网格并设置湍流、辐射等其他模型 | Meshing→Switching to Solution Mode；Setup→Models | #L74512 |
| 2 | 启用 **Partially Premixed Combustion**；再选 **Premixed Model**：C Equation 或 G Equation | Setup → Models → Species → Edit...，Model 选 Partially Premixed Combustion，Chemistry/ Premixed 页 #L74516-#L74528 | #L74518 |
| 3 | 在 Chemistry 页按预混方程选择 **State Relation**（见选型页） | C 方程：Chemical Equilibrium／Steady Diffusion Flamelet／Unsteady Diffusion Flamelet（稳态从已收敛稳态扩散小火焰续算）／FGM；G 方程：仅 Chemical Equilibrium 或 Steady Diffusion Flamelet | #L74526-#L74530 |
| 4 | 若选 **FGM**：指定 FGM 由预混小火焰还是扩散小火焰生成，并在 **Premix** 页选 Turbulence-Chemistry Interaction（Finite-Rate 或 Turbulent Flame Speed） | Flamelet Type：Premixed Flamelet / Diffusion Flamelet；Premix tab #L74532、#L74600-#L74602、#L75048-#L75058 | #L74532 |
| 5 | 在 **Flamelet** 页修改小火焰参数（FGM 专用参数见 §20.3.2.3），必要时点 **Calculate Flamelets** 生成小火焰 | Species Model → Flamelet tab | #74534 |
| 6 | 生成 PDF 查表：在 **Table** 页设参数并点 **Calculate PDF Table**（FGM 可先选 FGM Scalar Transport 标量） | Species Model → Table tab | #L74536 |
| 7 | 定义域内**未燃材料**物性；Laminar Flame Speed 默认自动选 prepdf-polynomial，也可改常数/UDF/metghalchi-keck-law/laminar-flame-speed-computed/laminar-flame-speed-library | Setup → Materials → Create/Edit... | #L74546-#L74550 |
| 8 | 在流动进出口设 **平均进度变量 c̄**、**平均混合物分数 f̄** 及 **方差 f'²̄**；含次要流再加次要分率与方差 | Setup → Boundary Conditions；预混入口两法见专门页 | #L74552-#L74572 |
| 9 | 先初始化流场，再 **patch 进度变量**（上游 0 下游 1） | Solution → Initialization → Patch... | #L74574-#L74580 |
| 10 | （可选）对焓低于 PDF 表最小值的单元启用 poor mesh numerics，提高稳健性 | 见 [[FluentPDF表-稳健数值自动稳定标记]] | #L74582 |
| 11 | 求解并后处理 | Run Calculation；Results | #L74584-#L74586 |

## 第 6 步重要提示

- 若在部分预混物性计算时 Fluent 警告任何参数超出层流火焰速度函数范围，**必须在保存 PDF 文件前手动修改分段线性点**（§20.3.2.7） #L74538-#L74540。
- 热扩散率计算使用 Create/Edit Materials 中的热导率；想获得更准确的热扩散率多项式，可先修改材料热导率，再于 **Properties** 页点 **Recalculate Properties** #L74540-#L74544。

## 第 8 步预混入口要点（摘要）

- 方法 a（推荐）：在 Boundary 页把燃料组成定义为预混入口物种，则边界条件设 $\bar f=1$、$\bar c=0$。
- 方法 b：Boundary 页只填纯燃料，则需在边界设正确的当量比对应混合物分数（0<f̄<1）与 c̄=0。方法 a 在火焰区有更多查表点、更推荐。详见 [[Fluent部分预混-预混入口混合物分数设定规则]] #L74558-#L74572。

## 生成/导入小火焰

- 生成 FGM/扩散小火焰的 Flamelet 页设置见 §20.3.2.3；导入已存在的小火焰文件可直接跳到 Table 页（§20.3.2.2 见 [[Fluent部分预混-导入已建小火焰文件流程]]）#L74588-#L74596。
- PDF 表计算完成后的 Premix 页（FGM 方差、湍流化学交互）、Properties 页（未燃物性多项式、应变层流火焰速度）设置见后续各页 #L75016-#L75168。

## 验证与检查

- 第 9 步后检查 c 场在入口为 0、已燃区为 1；若全場 1 会依赖入口吹回，收敛更慢（§20.2.3.6 同理）#L74408、#L74574-#L74580。
- 后处理：组分浓度直接查表或选 FGM 标量输运输出；FGM 的 PDF 表维数（绝热 4 维/非绝热 5 维）见 §20.3.2.4.1 #L74898-#L74940。

## 相关

- [[Fluent部分预混-入口流股数与FGM方程限制]]
- [[Fluent部分预混-状态关系模型选型对照]]
- [[Fluent部分预混-预混入口混合物分数设定规则]]
- [[Fluent部分预混-导入已建小火焰文件流程]]
- [[Fluent部分预混-未燃混合物性多项式与层流火焰速度速查]]
- [[FluentPDF表-稳健数值自动稳定标记]]
