---
type: concept
title: Fluent预混-物种浓度自定义场函数公式
question: 纯预混燃烧模型不输运各物种时，如何用求解得到的进度变量 c 与已知未燃/已燃质量分数，通过自定义场函数算域内物种浓度？
description: 已知未燃与已燃混合物组成时，用 Custom Field Functions 定义两式：未燃混合物中物种浓度为 Y_u(1−c)，已燃混合物中为 Y_b·c，其中 Y_u、Y_b 为自定质量分数，c 为 Fluent 计算的进度变量。
aliases: [预混物种浓度, Y_u(1-c), Y_b c, 自定义场函数物种, computing species concentrations premixed]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.2.4.1
    lines: "#L74456-#L74464"
related: ["[[Fluent预混后处理-PremixedCombustion变量类别速查]]", "[[Fluent预混燃烧-启用与求解流程]]", "[[Fluent部分预混-FGM标量输运选择与后处理求解流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent预混-物种浓度自定义场函数公式

> 覆盖：§20.2.4.1 Computing Species Concentrations（#L74456-#L74464）

## 前提

- 使用纯预混燃烧模型（单一进度变量 c）；已通过外部计算或单独 Fluent 分析（化学平衡或一维预混火焰）得到**未燃混合物**与**已燃混合物**中目标物种的质量分数 $Y_u$、$Y_b$（由用户指定）#L74458-#L74462。
- 若要直接求各物种浓度场而不借助自定义场函数，手册建议改用 Partially Premixed 模型（§20.3，求解各组分并查表）#L74306。

## 公式（自定义场函数）

未燃侧贡献（式 20.2-1）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $Y=Y_u\left(1-c\right)$ | （20.2-1） |
| **文字式** | $\text{物种质量分数}=\text{未燃混合物中物种质量分数}\times\left(1-\text{反应进度}\right)$ |  |

已燃侧贡献（式 20.2-2）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $Y=Y_b\,c$ | （20.2-2） |
| **文字式** | $\text{物种质量分数}=\text{已燃混合物中物种质量分数}\times\text{反应进度}$ |  |

符号：$Y_u$ = 该物种在未燃混合物中的质量分数（用户给定常数）；$Y_b$ = 该物种在已燃混合物中的质量分数（用户给定常数）；$c$ = Fluent 求解的进度变量场（无量纲，0 未燃→1 已燃）。两式均为质量分数，单位 1：在 $c=0$ 纯未燃区只剩式（20.2-1）给出 $Y_u$，在 $c=1$ 纯已燃区只剩式（20.2-2）给出 $Y_b$ #L74460-#L74462。

> 原文把两式分别表述为“compute the species concentration in the unburnt mixture: $Y_u(1-c)$”与“in the burnt mixture: $Y_b c$”，并未写成单一线性混合 $Y=Y_u(1-c)+Y_b c$；两式分别用于表达未燃与已燃混合物的贡献。若需同时考虑两侧（火焰面内介于 0 与 1 的 c），可在线性叠加的自定义场函数中同时引用两项，但该叠加式不是本节的原文公式，属于后处理推断 #L74460-#L74462。

## 操作

1. 打开 **User-Defined → Custom Field Functions**（Custom Field Functions 节 #L74464）。
2. 定义新场函数（如 `y_unburned`）：在表达式/变量选择中选 Species → Progress Variable（即 c），输入常数 $Y_u$ 与括号，写成 `Y_u*(1-c)`；或直接以其他变量名输入 #L74460、#L74464。
3. 定义 `y_burned = Y_b*c` #L74462。
4. 在后处理对话框中选该 Custom Field Function 画云图或做报告；对每个目标物种按各自 $Y_u$、$Y_b$ 重复定义 #L74464。
5. 若需体积/质量分数形式，质量分数场 $Y$ 在材料物性中乘当地密度即得质量浓度；手册原文只给质量分数表达式，未提供摩尔浓度/摩尔分数转换公式（推断：需自行除以分子量等）。

## 边界与限制

- 仅适用于**已知**未燃/已燃组成的纯预混模型；若组成未知或沿火焰面变化，应改用 Partially Premixed/FGM 求解组分或标量输运 #L74304-#L74306、#L74458。
- 自定义场函数只做后处理代数运算，不反作用于流场；若需参与求解须用 UDF 源项等其他机制（非本节范围）。
- $Y_u$、$Y_b$ 是常数近似（两区模型），忽略火焰面内部有限厚度真实组成分布；高阶 accuracy 需求可用 FGM 或 1D flamelet 组分后处理（§20.3）#L74458。

## 相关

- [[Fluent预混后处理-PremixedCombustion变量类别速查]]
- [[Fluent预混燃烧-启用与求解流程]]
- [[Fluent部分预混-FGM标量输运选择与后处理求解流程]]
