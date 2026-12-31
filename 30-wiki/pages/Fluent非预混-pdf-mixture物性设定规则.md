---
type: concept
title: Fluent非预混-pdf-mixture物性设定规则
question: 使用非预混燃烧模型时流体材料为什么自动变成 pdf-mixture，哪些物性由查表给出、哪些能由用户修改？
description: 非预混模型下全部流体区材料自动设为 pdf-mixture；各组分的比热、分子量与生成焓来自化学数据库不可改，平均密度与平均比热由PDF查表给出，用户只需改黏度导热等输运物性，且不得写为组分函数。
aliases: [pdf-mixture, 非预混物性, pdf 混合物材料, PDF mixture transport properties]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.11
    lines: "#L74014-#L74031"
related: ["[[Fluent非预混燃烧-模型启用与求解全流程]]", "[[Fluent非预混-操作压力与可压缩性密度修正]]", "[[Fluent非预混-求解欠松弛默认值与调整建议]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非预混-pdf-mixture物性设定规则

> 覆盖：§20.1.11 Defining Non-Premixed Physical Properties（#L74014-#L74031）

## 结论（单点断言）

一旦启用非预混燃烧模型，所有流体区的材料被自动指定为特殊的混合物材料 **pdf-mixture**；其组分就是 PDF 查表计算出的物种，用户不能直接改组分物性——比热、分子量、生成焓取自化学数据库，平均密度与平均比热取自 PDF 查表；用户在此模型中真正需要输入的只有 pdf-mixture 的**输运物性**（黏度、导热系数等）。

## 规则与依据

1. **材料自动指定**：§20.1.11 明确所有 fluid zones 的 Material 自动设为 `pdf-mixture`；其组分物种来自 PDF 查表创建，不可直接编辑 #L74016-#L74018。
2. **组分物性不可改**：每个组分的比热（heat capacity）、分子量、生成焓从化学数据库读取，不应在 PDF 混合物中修改；PDF 混合物的**平均密度与平均比热由查表决定** #L74016-#L74020。
3. **用户输入项 = 输运物性**：通过 Setup → Materials → Create/Edit Materials，Material Type 选 **mixture**，Mixture Materials 选 `pdf-mixture`（默认且唯一选择），填写黏度、导热系数等所需输运物性 #L74022-#L74024。
4. **不得写成组分函数**：输运物性可设为温度的函数（可选），但**不能设为组分的函数**；由于湍流效应通常占主导，即便计入层流输运物性的温度依赖也收益甚微 #L74026。
5. **辐射物性**：若模拟辐射换热，还需在 Radiation Properties 输入辐射物性；允许使用依赖组分的吸收系数（WSGGM）#L74028。
6. **真实气体模型**：在 Species Model 启用 Compressibility Effects 时，非预混模型可与 Fluent 的真实气体模型联用，密度方法基于四种真实气体状态方程之一（§20.1.2.2、§20.1.12.3）#L74030、#L74080。

## 边界与常见错误

- 不要尝试在 Create/Edit Materials 中逐个改 pdf-mixture 组分的比热或生成焓：这些值由数据库与查表接管，改了不生效或被忽略；要改变平均密度/温度/组分关系应修改化学模型或 PDF 表参数并重算查表 #L74016-#L74020。
- 若从旧 case 读入并打开非预混，与化学数据库冲突的物性输入会被忽略并提示 #L74062。
- 输运物性的温度函数是对**平均温度**或局部温度的单变量函数；写成组分依赖会导致设置报错/无效 #L74026。
- 使用真实气体时仅在 Compressibility Effects 启用后有效，且该选项只能在 Species Model 中设置（不能像其他模型在材料面板设 ideal-gas）#L74030、#L74080。
- 辐射吸收系数允许组分依赖的 WSGGM；不要与此处“输运物性不得为组分函数”的禁令混淆 #L74026-#L74028。

## 相关

- [[Fluent非预混燃烧-模型启用与求解全流程]]
- [[Fluent非预混-操作压力与可压缩性密度修正]]
- [[Fluent非预混-求解欠松弛默认值与调整建议]]
