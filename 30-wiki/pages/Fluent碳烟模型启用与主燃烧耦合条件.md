---
type: concept
title: Fluent碳烟模型启用与主燃烧耦合条件
question: 什么时候 Fluent 的碳烟（soot）生成必须与主燃烧解一起求解而不能像 NOx 那样后处理？
description: 当碳烟质量分数较大（如 10%）或问题涉及辐射效应时应把碳烟生成作为主燃烧解的一部分求解；所有碳烟模型都不兼容预混燃烧，one-step/two-step 仅用于湍流；开启 Soot-Radiation Interaction 时 soot/nuclei/tar 方程必须与燃烧解一起解，不能作为污染物后处理。
aliases: [Soot modeling procedure, 碳烟形成设置步骤, Soot-Radiation Interaction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §22.2
    lines: "#L76036-#L76553"
  - book: Ansys Fluent User's Guide
    section: §22.2.1
    lines: "#L76044-#L76074"
  - book: Ansys Fluent User's Guide
    section: §22.2.1.5
    lines: "#L76502-#L76508"
related: ["[[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]]", "[[Fluent碳烟后处理变量与入口边界速查]]", "[[FluentNOx模型后处理流程]]", "[[Ansys Fluent User's Guide]]", "[[Fluent解耦详细化学污染物后处理流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent碳烟模型启用与主燃烧耦合条件

> 覆盖：《Ansys Fluent User's Guide》§22.2（#L76036-#L76553）的 §22.2.1、§22.2.1.5（#L76044-#L76074、#L76502-#L76508）

## 定义

Soot 模型入口：`Setup → Models → Species → Soot Edit...`；各模型参数标签与后处理变量在 Soot Model 对话框与 `Soot...` 变量类别中（《Ansys Fluent User's Guide》§22.2.1 #L76056、§22.2.1.6 #L76552）。

## 判据/规则（P-01 断言）

- 当碳烟质量分数相对较大（例如 10%）或问题涉及辐射效应时，**soot 生成应作为主燃烧解的一部分求解，而不是像 NOx 模型那样走后处理**（§22.2.1 #L76046）。
- 兼容性限制：**没有任何 soot 模型兼容预混燃烧**；one-step 与 two-step 模型**仅适用于湍流**（#L76050-#L76052）。
- 开启 **Soot-Radiation Interaction** 后，soot 方程（soot、nuclei 以及若有 tar species）必须与燃烧解一起求解才能得到正确的辐射耦合；因此此时 soot 方程不可用于污染物后处理，而是随燃烧解一起求解；若同时还有其他污染物需要求解，这些污染物方程仍可后处理（#76070）。
- 入口边界须给 soot（以及不使用 one-step 模型时的 nuclei）边界条件：**Soot Mass Fraction** 与（非 one-step）**Nuclei mass concentration**，默认入口值为 0，可按燃烧系统给非零值（§22.2.1.5 #L76504-#L76508）。

## 求解步骤（摘要）

1. 照常设置燃烧问题（遵守上面兼容性限制）（#L76048-#L76052）。
2. 启用所需 soot 模型并设参数：`Setup → Models → Species → Soot Edit...`（#L76054-#L76056）。
3. 给流入口定义 soot（及非 one-step 的 nuclei）边界条件（#L76058-#L76060）。
4. 在 Solution Controls 页设 soot（及 nuclei）欠松弛因子：**默认 0.9**；该值不收敛时改小（#L76062）。
5. 计算到收敛：soot/nuclei 残差低于 $10^{-6}$（#L76066）。
6. 按常规方式用图形或文字报告查看 soot（及 nuclei）质量分数，按需保存新 case 与 data（#L76072-#L76074）。

## 适用范围与边界

- 模型选型（one-step、two-step、Moss-Brookes/Hall、Method of Moments）与各自参数见 [[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]]。
- Moss-Brookes 默认前驱体关联仅适用甲烷扩散火焰（空气与燃料初始温度 290 K、乙炔为前驱体）：见 [[FluentMoss-Brookes碳烟前驱体关联-默认曲线仅适用甲烷290K火焰]]。
- 全部后处理变量与入口边界变量清单见 [[Fluent碳烟后处理变量与入口边界速查]]。

## 相关

- [[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]]
- [[FluentMoss-Brookes碳烟前驱体关联-默认曲线仅适用甲烷290K火焰]]
- [[Fluent碳烟后处理变量与入口边界速查]]
- [[FluentNOx模型后处理流程]]
- [[Ansys Fluent User's Guide]]
