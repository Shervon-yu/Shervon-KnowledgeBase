---
type: concept
title: Fluent部分预混-未燃混合物性多项式与层流火焰速度速查
question: 部分预混 FGM 查表后，未燃混合物的密度、温度、比热、热扩散率多项式系数在哪改，层流火焰速度的适用范围和分段线性 20 点如何设置，哪些方法不可手改？
description: 查表：算表后四未燃物性（密度/温度/比热/热扩散率）自动拟合成平均混合物分数多项式，可 Edit Coefficient 1–4；层流火焰速度分段线性20点可改（prepdf-polynomial，首末为限、越界取常值），computed/library不可改；拟合仅适用 H2/CH4/C2H2/C2H4/C2H6/C3H8、空气、当量比贫限–1、298–800 K、1–40 bar，超出告警。
aliases: [unburnt mixture polynomials, Quadratic of Mixture Fraction, Piecewise Linear flame speed, prepdf-polynomial, laminar flame speed library]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.7
    lines: "#L75076-#L75121"
related: ["[[Fluent部分预混-Premix页火焰传播参数与FGM封闭设置速查]]", "[[Fluent部分预混-应变层流火焰速度建模流程]]", "[[Fluent部分预混-FGM启用与优势与进度变量定义]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-未燃混合物性多项式与层流火焰速度速查

> 覆盖：§20.3.2.7（#L75076-#L75121；图 20.47 Properties 页标签、图 20.48 Quadratic of Mixture Fraction、图 20.49 Piecewise Linear #L75084-#L75110）

![图20.47 Species Model 对话框 Properties 标签页](<../../20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024---图片/图20.47 The Species Model Dialog Box ·Properties Tab.jpg>)

图 20.47 显示 Properties 标签页中 Partially Premixed Mixture Properties 组列出四个未燃物性多项式及 Laminar Flame Speed 编辑入口，每项右侧带 Edit... 按钮 #L75084-#L75088。

![图20.48 Quadratic of Mixture Fraction 对话框](<../../20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024---图片/图20.48 The Quadratic of Mixture Fraction Dialog Box.jpg>)

图 20.48 的 Quadratic of Mixture Fraction 对话框提供 Coefficient 1 至 Coefficient 4 四个输入，即式 8.127 中平均混合物分数的多项式系数（原文标题写 Quadratic，实际给 4 个系数）#L75098-#L75102。

![图20.49 Piecewise Linear 对话框](<../../20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024---图片/图20.49 The Piecewise Linear Dialog Box.jpg>)

图 20.49 的 Piecewise Linear 对话框给出 20 组 Mixture Fraction 与对应 Flame Speed 的表格供编辑，首组为下限、末组为上限 #L75106-#L75110。

## 查询对象与口径

前提：**PDF 查表已建成**。Fluent 自动计算未燃混合物温度、密度、比热、热扩散率随平均混合物分数的多项式函数（Theory Guide 式 8.127）；层流火焰速度自动算为分段线性多项式 #L75078。

| 属性 / 选项 | 可否修改 | 规则 | 依据 |
|:---|:---|:---|:---|
| Adiabatic Unburnt Density；Adiabatic Unburnt Temperature；Unburnt Cp；Unburnt Thermal Diffusivity | **可改** | Properties 页 Partially Premixed Mixture Properties 组每项点 Edit...，在 Quadratic of Mixture Fraction 对话框填 Coefficient 1–4（式 8.127 系数） | #L75088-#L75102 |
| 层流火焰速度（Laminar Flame Speed），方法 = **prepdf-polynomial** | **可改** | 点 Laminar Flame Speed 旁 Edit... 打开 Piecewise Linear，给 20 组（Mixture Fraction, Flame Speed）；首个值=下限、末个=上限；**超出两端范围时火焰速度保持等于该端极限的常值** | #L75106 |
| 层流火焰速度，方法 = **laminar-flame-speed-computed** | **不可改** | Fluent 由计算得到的火焰速度自动算多项式系数 | #L75080 |
| 层流火焰速度，方法 = **laminar-flame-speed-library** | **不可改**（可显示） | 自动由库算系数；Piecewise Linear 表可显示查看但不可编辑 | #L75080、#L75106 |
| 用 UDF 定义层流火焰速度（Create/Edit Materials） | — | 此时 Piecewise Linear 拟合**失效/无关**（ignored） | #L75112-#L75114 |
| Non-Adiabatic Laminar Flame Speed（可选） | 开关 | 启用后把非绝热效应对层流火焰速度的影响制表存入 PDF 表（Theory Guide: Laminar Flame Speed） | #L75120 |
| 次要混合物分数模型启用时 | — | 未燃物性成为平均与次要两个混合物分数的函数；Piecewise Linear 对话框增加一列用于次要混合物分数未燃多项式系数 | #L75118 |

## prepdf-polynomial 方法适用条件（超出将告警）

Fluent 的自动曲线拟合（prepdf-polynomial）不直接由化学动力学和分子输运计算层流火焰速度，而是对详细模拟得到的火焰速度做拟合；其覆盖范围有限 #L75080：

| 参数 | 适用范围 |
|:---|:---|
| 燃料 | **H2、CH4、C2H2、C2H4、C2H6、C3H8** |
| 氧化剂 | **空气（air）** |
| 当量比 | **贫燃极限（lean limit）到 1（化学计量）** |
| 未燃温度 | **298 K – 800 K** |
| 压力 | **1 bar – 40 bar** |

参数超出上述范围时，Fluent 计算查表会给出**警告**；此时须在保存 PDF 文件**之前**到 Properties 页修改分段线性点（改成与工况匹配的值）#L75080。

## 操作步骤

1. 确认已生成 PDF 查表，进入 Species Model → **Properties** 页（图 20.47）#L75078、#L75084。
2. 修改未燃物性多项式：对 Adiabatic Unburnt Density / Adiabatic Unburnt Temperature / Unburnt Cp / Unburnt Thermal Diffusivity 分别点 Edit...，在 Quadratic of Mixture Fraction 填 Coefficient 1–4，确定 #L75088-#L75102。
3. 修改层流火焰速度：仅当 Flame Speed 方法为 **prepdf-polynomial** 时，点 Laminar Flame Speed 的 Edit... 打开 Piecewise Linear，录入（或从文件读入）20 组 Mixture Fraction–Flame Speed；确定 #L75106。
4. 若用次要混合物分数/非绝热选项：按需填新增次要混合物分数列或启用 Non-Adiabatic Laminar Flame Speed #L75118-#L75120。
5. 在**保存 PDF 文件之前**完成修改并重新核验/重算表（告警提示时必改）；若方法为 computed/library 或用了 UDF，不要去改系数（改不了或无效）#L75080、#L75112。

## 边界与易错点

- 修改时机：超出适用范围时须在**保存 PDF 文件之前**修改分段线性点，否则错误/越界拟合会随文件固化 #L75080。
- 系数个数：原文把对话框称 Quadratic（二次），但要求填 Coefficient 1、2、3、4 四个——按式 8.127 填齐四个，勿少填 #L75098。
- 越界外推规则不是外推多项式：层流火焰速度表在首/末点之外保持端值常值 #L75106。
- computed 与 library 两种自动方法都**不允许改层流火焰速度多项式系数**；library 仅可显示表查看 #L75080、#L75106。
- UDF 定义层流火焰速度会使分段线性表不起作用；两者不要混设并指望表值生效 #L75112-#L75114。

## 相关

- [[Fluent部分预混-Premix页火焰传播参数与FGM封闭设置速查]]
- [[Fluent部分预混-应变层流火焰速度建模流程]]
- [[Fluent部分预混-FGM启用与优势与进度变量定义]]
