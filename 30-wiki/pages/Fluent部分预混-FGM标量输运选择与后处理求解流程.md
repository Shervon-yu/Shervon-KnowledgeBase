---
type: concept
title: Fluent部分预混-FGM标量输运选择与后处理求解流程
question: 用 FGM 时如何额外求解选定物种的 FGM 标量输运方程，标量必须在何时选择、边界条件在哪里给、算表后还能改吗，稳态后处理模式如何只算标量？
description: 操作流程：Table 页点 FGM Scalar Transport→Select Transported Scalars 用 Add/Remove 选物种→在流动边界 Species 页给 Scalar Mass Fractions→算 PDF 表；标量须在算表前选好、算表后不可改（要改须重导或重算小火焰）；标量不反耦合，可待稳态流场收敛后在 Equations 重选求解。
aliases: [FGM Scalar Transport, Select Transported Scalars, FGM 标量输运, FGM标量后处理]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.4
    lines: "#L74870-#L74896"
  - book: Ansys Fluent User's Guide
    section: §20.3.2.10
    lines: "#L75176-#L75178"
related: ["[[Fluent部分预混-FGM查表参数与物种上限速查]]", "[[Fluent部分预混-FGM PDF表维度与查表后处理流程]]", "[[Fluent部分预混-启用与求解流程]]", "[[Fluent预混-物种浓度自定义场函数公式]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-FGM标量输运选择与后处理求解流程

> 覆盖：§20.3.2.4 FGM Scalar Transport 段（#L74870-#L74896）与 §20.3.2.10（#L75176-#L75178）

## 前提

- 已选部分预混 + FGM（Flamelet Generated Manifold）且小火焰已生成/可生成；已将小火焰与查表设置完毕，准备点 Calculate PDF Table #L74792、#L74896。
- 熟悉所选物种在流场中的边界值；FGM 默认只解 f、c 及其方差，选定 FGM 标量后才额外解其质量分数方程 #L74870、#L74884。

## 操作步骤

1. 在 Species Model → **Table** 页点击 **FGM Scalar Transport** 按钮，打开 **Select Transported Scalars** 对话框（图 20.43）#L74870-#L74874。
2. 添加标量：在 **Available Species** 多选列表选中目标物种，点 **Add** 加入 **Transported Scalars** 列表 #L74878。
3. 移除标量：在 Transported Scalars 列表选中，点 **Remove** 退回 Available Species #L74880。
4. 为流动边界设标量边界：到对应边界条件对话框的 **Species** 页，给所选标量的 **Scalar Mass Fractions** 数值 #L74882。
5. 点 **Calculate PDF Table** 生成查表：Fluent 将算入所选标量的预计算平均反应速率 #L74884、#L74896。
6. 求解时 Fluent 额外求解这些标量（FGM scalars）的输运方程，其反应速率取自 PDF 查表的预计算平均反应速率 #L74870、#L74884。
7. 后处理：FGM 标量质量分数在 **Premixed Combustion…** 类别中报告（§20.3.2.10）#L75176-#L75178。

## 关键时序与不可逆规则

| 规则 | 说明 | 依据 |
|:---|:---|:---|
| 必须在 **Calculate PDF Table 之前**选定 FGM 输运标量 | 表算完后不能再修改已输运 FGM 标量的定义 | #L74886-#L74890 |
| 表算出后若一定要改标量集合 | 必须**重新导入或重新生成小火焰**，再重算表 | #L74890-#L74892 |
| 标量方程不反耦合回流场/混合物性 | 稳态模拟可把 FGM 标量当后处理求解：先从 Equations 取消勾选它们，待稳态流场收敛后再重新勾选求解 | #L74894 |

## 稳态后处理模式操作

1. 完成流动（及所需燃烧进度等）方程收敛；在 **Equations** 对话框从求解列表中取消选择 **FGM Scalar Transport**（及其所含标量）#L74894。
2. 让流动收敛到定常。
3. 回到 **Equations** 对话框重新勾选这些 FGM 标量方程，继续迭代至标量残差收敛 #L74894。
4. 在 Results 后处理中选择 Premixed Combustion… → 对应 FGM 标量质量分数查看分布 #L75176-#L75178。

## 边界与常见问题

- 漏给边界标量质量分数：对应边界 Species 页 Scalar Mass Fractions 必须有合理值，否则标量方程无正确边界驱动 #L74882。
- 算表后才想起加标量：不能直接改；须重导/重算小火焰（会丢弃旧表）#L74888-#L74892。
- FGM 标量只在 FGM 模型下存在；非 FGM 部分预混或纯预混无此选择 #L74870、#L74482。
- 标量方程不改变流场解，因此可用后处理模式省时；若把标量方程与其他方程同时迭代亦无不可，只是耗时可观 #L74894。

## 相关

- [[Fluent部分预混-FGM查表参数与物种上限速查]]
- [[Fluent部分预混-FGM PDF表维度与查表后处理流程]]
- [[Fluent部分预混-启用与求解流程]]
- [[Fluent预混-物种浓度自定义场函数公式]]
