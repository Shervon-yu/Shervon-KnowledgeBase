---
type: concept
title: Fluent非预混后处理-变量类别与名称速查
question: 非预混燃烧结果后处理时，平均混合物分数、方差、温度、物种质量分数、PDF 表焓、非稳态小火焰与惰性模型变量分别在哪个变量类别下、名称是什么？
description: 查表：Fluent 非预混后处理变量按 Pdf…、Species…、Temperature…、Unsteady Flamelet… 与 Inert… 类别列出；含 fmean/fvar、Scalar Dissipation、PDF 表焓、物种质量/摩尔分数/RMS、静温与惰性物性，非稳态小火焰平均物种仅前50。
aliases: [非预混后处理变量, Pdf 类别变量, PDF Table Heat Loss Gain, Inert Mass Fraction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.14
    lines: "#L74152-#L74247"
related: ["[[Fluent非预混燃烧-模型启用与求解全流程]]", "[[Fluent惰性Inert模型-启用与初始化流程]]", "[[FluentPDF查表-表参数与完全制表流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非预混后处理-变量类别与名称速查

> 覆盖：§20.1.14–§20.1.14.1（#L74152-#L74247）

## 查询对象与口径

对象：后处理对话框（Contours、Vectors、XY Plot 等）的变量下拉列表。非预混温度与组分浓度不由求解输运方程直接得到，而是由混合物分数/方差（及焓或标量耗散）场查 PDF 表得到；绝热非预混虽未解能量方程，仍可后处理温度与焓（均来自查表）#L74152-#L74202。

| 类别（手册名称） | 变量（手册英文名） | 说明 |
|:---|:---|:---|
| **Pdf...** | Mean Mixture Fraction | 平均燃料混合物分数 #L74156 |
| Pdf... | Secondary Mean Mixture Fraction | 次要流平均混合物分数（双分数时）#L74158 |
| Pdf... | Mixture Fraction Variance | 混合物分数方差 #L74160 |
| Pdf... | Secondary Mixture Fraction Variance | 次要流混合物分数方差 #L74162 |
| Pdf... | Fvar Prod | 混合物分数方差输运方程生成项 #L74164 |
| Pdf... | Fvar2 Prod | 第二方差生成项 #L74166 |
| Pdf... | Scalar Dissipation | 标量耗散 #L74168 |
| Pdf... | PDF Table Adiabatic Enthalpy | PDF 表绝热焓切片 #L74170 |
| Pdf... | PDF Table Heat Loss/Gain | PDF 表热损失/增益；亦用于稳健数值标记判定 #L74172、#L74142 |
| **Species...** | Mass fraction of species-n | 第 n 物种质量分数 #L74174 |
| Species... | Mole fraction of species-n | 第 n 物种摩尔分数 #L74176 |
| Species... | Molar Concentration of species-n | 第 n 物种摩尔浓度 #L74178 |
| Species... | RMS species-n Mass Fraction | 第 n 物种质量分数脉动均方根 #L74180 |
| **Temperature...** | Static Temperature | 静温（由查表得到）#L74182 |
| Temperature... | RMS Temperature | 温度脉动 RMS #L74184 |
| Temperature... | Enthalpy | 焓 #L74186 |
| **Unsteady Flamelet...** | Probability | 未燃小火焰标记概率 #L74188 |
| Unsteady Flamelet... | Mean Temperature | 非稳态小火焰平均温度 #L74190 |
| Unsteady Flamelet... | Mean Mass Fraction of species-n | 非稳态小火焰平均物种质量分数；**仅显示火焰动力学机制前 50 个物种** #L74192-#L74196 |
| **Inert...**（仅惰性模型） | Inert Mass Fraction | 惰性示踪剂质量分数 Y_I #L74222 |
| Inert... | Inert Specific Heat / Inert Density / Inert Enthalpy | 惰性流比热、密度、焓 #L74224-#L74228 |
| Inert... | Pdf Enthalpy / Pdf Fmean / Pdf Fvar | PDF 焓、平均混合物分数、方差 #L74230-#L74234 |
| Inert... | Mass Fraction of Inert Y_i | 第 i 个惰性物种质量分数；Y_i = Y_I · Y_i^I，Y_i^I 为 Inert 对话框定义的第 i 惰性物种质量分数 #L74236-#L74244 |

## 示例结果

![图20.32 甲烷扩散火焰混合物分数等值线](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图20.32%20Predicted%20Contours%20of%20Mixture%20Fraction%20in%20a%20Methane%20D.jpg)

*图 20.32：甲烷扩散火焰用非预混模型预测的混合物分数等值线，展示 Pdf... 类别中平均混合物分数场的典型后处理结果（#L74204-#L74208）。*

![图20.33 CO2 质量分数等值线](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图20.33%20Predicted%20Contours%20of%20CO2%20Mass%20Fraction%20Using%20the%20Non.jpg)

*图 20.33：同一甲烷扩散火焰由 PDF 查表反演得到的 CO2 质量分数等值线，体现 Species... 类别物种场来自混合物分数/方差与查表（#L74208-#L74214）。*

## 使用要点与边界

- 稳态/非稳态扩散小火焰的物种命名需与机制一致；非稳态小火焰的 Mean Mass Fraction 仅涵盖机制前 50 个物种，超出的物种应查看瞬时 Species... 场或改选其他模型 #L74194-#L74196。
- 绝热模型也能后处理 Static Temperature、Enthalpy，因为其由查表给出而非求解能量方程 #L74202。
- 惰性模型后处理变量只在 Inert... 类别出现；若启用 Inert Transport 却找不到变量，检查初始化/读数据后是否启用了 Inert Transport #L74216-#L74246。
- 查看分辨率是否足够时用 PDF Table 对话框（§20.1.7.4 #L73673-#L73679），不要仅凭云图判断查表网格 adequacy。

## 相关

- [[Fluent非预混燃烧-模型启用与求解全流程]]
- [[FluentPDF表-稳健数值自动稳定标记]]
- [[Fluent惰性Inert模型-启用与初始化流程]]
- [[FluentPDF查表-表参数与完全制表流程]]
