---
type: concept
title: Fluent群体平衡模型PBM-后处理与UDF
question: Fluent PBM 可报告哪些解变量与派生变量，Moments 和 Number Density Function 报告怎么设置？
description: PBM 可报告解变量（Bin-i fraction、Number density、Diffusion Coef、Sources、Moment-i、Abscissa/Weight）与 Moments/Number Density 对话框选项、SMM/QMOM 限制、直方图/曲线与 .pbd 输出。
aliases: ["PBM后处理", "PBM矩报告", "Number Density Function"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.6.3.1
    lines: "#L91671-#L92081"
related: ["[[FluentPBM UDF宏与异相反应速率宏速查]]", "[[Fluent群体平衡模型PBM-方法选择与现象核设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent群体平衡模型PBM-后处理与UDF

> 覆盖：《Ansys Fluent User's Guide》（#L91671-#L92081）。页型：P-04 查表页。

## 查询对象与口径
查询键为 PBM 输出变量、报告类型与对话框参数。

## 键值表


### 定义

PBM 后处理含解变量显示/绘图/报告（§26.6.3）、自定义核与异相反应率 UDF（§26.6.4–§26.6.5）；设置步骤见 [[Fluent群体平衡模型PBM-方法选择与现象核设置]]（《Ansys Fluent User's Guide》§26.6.3–§26.6.5 `#L91671-#L92081`）。

### 可报告的解变量（§26.6.3.1 `#L91679-#L91705`）

- **Bin-i fraction**（仅离散法）：第 i 个粒径箱的总体积分数 $f_i$。
- **Number density of Bin-i fraction**（仅离散法）：第 i 箱的数密度 $N_i$（$\mathrm{particles/m^3}$）。
- **Diffusion Coef. of Bin-i fraction / Moment-i**：可报告但**恒为零**，因 PBM 方程不含扩散项。
- **Sources of Bin-i fraction / Moment-i**：只含成核、生长、破碎、聚并产生之源项，**不含**在 Fluid 单元区域条件中指定的源项。
- **Moment-i**（仅 SMM、QMOM）：分布的第 i 阶矩；**Abscissa-i**、**Weight-i**（仅 QMOM）。
- **Inhomogeneous Discrete**（n 个 bin）：**bin-0 为最大粒径，bin-(n-1) 为最小粒径**（与常规升序相反）。

### 矩与数密度报告（§26.6.3.2 `#L91707-#L91795`）

**Computing Moments**：Results → Model Specific → Population Balance → Moments...。离散法可指定 Number of Moments；SMM/QMOM 的矩数等于已求解矩数、不可改。表面平均在 Surfaces 列表选面，体积平均在 Cell Zones 列表选区域；点 Print 打印到控制台；点 Write... 存为 **.pb** 文件。

**Number Density Function**：Results → Model Specific → Population Balance → Number Density...。

- Report Type：Surface Average 或 Volume Average。
- Plot Type：**Histogram** 仅离散法可用（柱数 = PBM 设置的 bin 数）；**Curve** 给平滑曲线。
- （仅 QMOM）**Diameter Upper Limit**：按矩重构长度/体积数密度所用积分上限，默认 **1.5**（最大直径 = 1.5 倍分布均值），精度取决于积分上限。
- Fields：**Discrete Number Density**（仅离散法，单位物理体积中第 i 箱的颗粒数，对粒径作图）；**Length Number Density Function**（单位物理体积、单位长度颗粒数）；**Volume Number Density Function**（单位物理体积、单位颗粒体积颗粒数）。
- 选 Cell Zones，点 Plot... 绘图，Print 打印，Write 存为 **.pbd** 文件。

## 相关
- [[FluentPBM UDF宏与异相反应速率宏速查]]
- [[Fluent群体平衡模型PBM-方法选择与现象核设置]]
- [[Ansys Fluent User's Guide]]
