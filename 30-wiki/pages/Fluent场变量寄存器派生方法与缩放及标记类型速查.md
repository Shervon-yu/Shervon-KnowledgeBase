---
type: concept
title: Fluent场变量寄存器派生方法与缩放及标记类型速查
question: Fluent 场变量单元寄存器支持哪些派生方法（Gradient/Curvature/Hessian/Isovalue）、缩放方式和 11 种标记类型，公式与适用场景是什么？
description: 场变量寄存器按 Gradient、Curvature、Hessian、Isovalue 派生；缩放 None/Global Average/Zone Average/Global Maximum/Zone Maximum。11 种类型：Min/Max、阈值上下、Top/Low、Range/SD 内外、SD 限值上下；公式与步骤见页内。
aliases: [Field Variable Cell Register, 场变量寄存器, Gradient Curvature Hessian Isovalue]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.2.4
    lines: "#L110901-#L111063"
related: ["[[Fluent单元寄存器类型与用途总览]]", "[[Fluent区域寄存器与边界寄存器创建流程]]", "[[Fluent极限寄存器与残差寄存器创建流程]]", "[[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent场变量寄存器派生方法与缩放及标记类型速查

> 覆盖：《Ansys Fluent User's Guide》§39.2.4（#L110901-#L111063）。页型：P-04 查表页。

## 派生方法与判据公式

场变量寄存器按**场变量值**标记单元；可先由场变量计算误差指标（derivative option），再按缩放方式归一。下文式号为原文 Eq39.2–Eq39.7，本页编号（39.2-2）–（39.2-7）按出现顺序。

**1. Gradient（梯度）**：把所选变量的梯度欧氏范数乘以特征长度尺度（#L110911-#L110927）。推荐用于强激波，如超声速无粘流（#L110923）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\left|e_{i1}\right|=\left(A_{\text{cell}}\right)^{r/2}\left|\nabla f\right|$ | （39.2-2，原文 Eq39.2） |
| **文字式** | $\text{误差指标}_{i1}=\left(\text{单元面积}_{\text{cell}}\right)^{r/2}\left|\nabla\text{场变量}\right|$ |  |

解释（#L110913-#L110919）：$A_{\text{cell}}$ 为单元面积；$r$ 为梯度体积权重（gradient volume weight），**默认 $r=1$** 即全体积加权，$r=0$ 取消体积加权，$0<r<1$ 按比例折中；$f$ 为所选场变量。

**2. Curvature（曲率）**：基于未除的 Laplacian（undivided Laplacian）乘特征长度，适用于等分布网格标记；推荐用于光滑解（#L110927、#L110933）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\left|e_{i2}\right|=\left(A_{\text{cell}}\right)^{r/2}\left|\nabla^{2}f\right|$ | （39.2-3，原文 Eq39.3） |
| **文字式** | $\text{误差指标}_{i2}=\left(\text{单元面积}_{\text{cell}}\right)^{r/2}\left|\nabla^{2}\text{场变量}\right|$ |  |

解释（#L110929-#L110931）：$A_{\text{cell}}$ 单元面积；$r$ 同上，默认 1，0–1 为比例，0 取消；$\nabla^2 f$ 为场变量 $f$ 的未除 Laplacian。

**3. Hessian**：基于 Hessian 的误差指标，刻画二阶导与局部插值误差关系（#L110933）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $e(x)=\left|u(x)-u_{\text{h}}(x)\right|\approx\left|x^{T}Hx\right|$，$H=\begin{bmatrix}\partial_{xx}u&\partial_{xy}u\\\partial_{xy}u&\partial_{yy}u\end{bmatrix}$ | （39.2-4，原文 Eq39.4） |
| **文字式** | $\text{误差}(x)=\left|\text{精确解}(x)-\text{近似解}_{\text{h}}(x)\right|\approx\left|x^{T}\text{二阶导矩阵}x\right|$，$\text{二阶导矩阵}=\begin{bmatrix}\text{对}x\text{二阶导}&\text{对}x\text{、}y\text{混合导}\\\text{对}x\text{、}y\text{混合导}&\text{对}y\text{二阶导}\end{bmatrix}$ |  |

解释（#L110933-#L110939）：$u$ 精确解、$u_{\text{h}}$ 近似解；$H$ 为 Hessian 矩阵；可检测多尺度与强度流场特征，适用于外部空气动力学自适应网格。**推荐同时选 Scale by Global Average**，因为 Hessian 值是相对的、随局部网格尺寸缩放（#L110939）。

**4. Isovalue（等值）**：不使用导数，$e=f$（#L110941）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $e_{i3}=f$ | （39.2-5，原文 Eq39.5） |
| **文字式** | $\text{误差指标}_{i3}=\text{场变量值}$ |  |

解释（#L110943）：在导数无助时使用；例如标记反应速率的高值区，以在火焰前缘等位置细化网格；支持自定义场函数与 UDS。

**补充（#L110947-#L110957）**：任何可用于云图的场变量都可用于标记单元，含几何与物理特征；可标记 cell volume 场以减小单元体积的剧烈变化。

## 缩放选项（Scaling Option）

| 选项 | 公式 / 行为 | 行号 |
|:---|:---|:---|
| None | 标准模式，不做归一 | #L110959 |
| Scale by Global Average | 误差除以全场平均值，相对缩放 | #L110961 |
| Scale by Zone Average | 按区域平均值缩放 | #L110961 |
| Scale by Global Maximum | 误差除以全局最大值，结果在 [0,1]，与问题无关 | #L110961-#L110965 |
| Scale by Zone Maximum | 按区域最大值缩放，同样给出 [0,1] | #L110965 |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\left|e_{i}\right|/\left\langle\left|e_{i}\right|\right\rangle$ | （39.2-6，原文 Eq39.6） |
| **文字式** | $\left|\text{误差指标}_{i}\right|/\text{全场}\left|\text{误差指标}_{i}\right|\text{的平均值}$ |  |

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\left|e_{i}\right|/\max\left|e_{i}\right|$ | （39.2-7，原文 Eq39.7） |
| **文字式** | $\left|\text{误差指标}_{i}\right|/\text{全场}\left|\text{误差指标}_{i}\right|\text{的最大值}$ |  |

## 创建步骤（#L110967-#L111063）

1. `Solution → Cell Registers → New → Field Variable...`（Field Variable Register 对话框，Figure 39.29，p.3891）。
2. 输 **Name**。
3. **Derivative Option**：选 None、Gradient、Curvature 或 Hessian（None 直接用场变量值）。选 Hessian 时建议同时把 Scaling Option 设为 Scale by Global Average（#L110973）。
4. **Scaling Option**：选 None、Scale by Global Average、Scale by Zone Average、Scale by Global Maximum 或 Scale by Zone Maximum（#L110975）。
5. **Field Values of** 下拉选场变量；其名称随派生选项与缩放选项变化（#L110979）。
6. 选 **Type of field variable register** 并填相应参数；点 **Compute** 可计算所选场变量的 min、max、average，以及从平均值出发的标准差（standard deviation from average）及由此得到的 range minimum / range maximum / limit（#L110981-#L110993）。

## 11 种标记类型速查（#L110997-#L111053）

| Type | 标记规则 / 输入参数 |
|:---|:---|
| Min/Max Value Cells | 标记包含所选场变量最小值和最大值的单元 |
| Cells Less Than | 标记场变量值低于指定阈值的单元 |
| Cells More Than | 标记场变量值高于指定阈值的单元 |
| Top Value Cells | 标记值最高的 n% 单元 |
| Low Value Cells | 标记值最低的 n% 单元 |
| Cells Inside Range | 标记场变量值（isovalues/gradient/curvature/Hessian）在指定 min 与 max 之间的单元 |
| Cells Outside Range | 标记在指定 min 与 max 之外的单元 |
| Cells Inside Standard Deviation Range | 定义 Lower Limit Factor 与 Upper Limit Factor，与计算的标准差相乘，乘积加到计算的平均值得到 Range Minimum 与 Range Maximum；标记落在该区间内的单元（原文表述如此，下限是否应为减，OCR 待核） |
| Cells Outside Standard Deviation Range | 同上构造区间，标记区间外单元 |
| Cells Less Than Standard Deviation Limit | 定义 Limit Factor，乘标准差后加到平均值得到 Limit；标记值小于该 Limit 的单元 |
| Cells More Than Standard Deviation Limit | 同上 Limit；标记值大于该 Limit 的单元 |

7. （可选）启用 **Create Volume Surface**（#L111057）。
8. 点 **Save**；**Display Options...** 可改显示（Cell Register Display Options，p.5441）（#L111061-#L111063）。

## 例外 / 未定项

- Eq39.6 的分母原文为 ⟨|e_i|⟩ 记号，正文说明为“global average of the error indicator”；Eq39.2–39.4 中的 r 默认 1、r=0 取消、0–1 比例均原文明确。
- 标准差两型中“product added to Average”对下限是否取负号，原文 OCR 未见减号；按原文转述并标 **OCR 待核**。

## 相关

- [[Fluent单元寄存器类型与用途总览]]
- [[Fluent区域寄存器与边界寄存器创建流程]]
- [[Fluent极限寄存器与残差寄存器创建流程]]
- [[Fluent体积寄存器与Yplus-Ystar寄存器创建流程]]
- [[Ansys Fluent User's Guide]]
