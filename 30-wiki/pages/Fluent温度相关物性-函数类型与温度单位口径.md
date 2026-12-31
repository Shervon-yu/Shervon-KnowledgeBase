---
type: concept
title: Fluent温度相关物性-函数类型与温度单位口径
question: Fluent 物性的温度相关函数有哪几种形式，温度变量与多项式系数应按什么单位输入？
description: 依据 §8.2，说明 polynomial、piecewise-linear、piecewise-polynomial、nasa-9 四种温变函数形式；多项式与分段多项式温度变量恒用 K 或 Rankine，以及 Cp 的 NASA-9 适用场合。
aliases: [温度相关物性, 温变物性, 多项式物性, piecewise-linear, piecewise-polynomial, NASA-9]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.2
    lines: "#L49828-#L50011"
related: ["[[Fluent分段线性与多项式物性-点数范围与越界取值]]", "[[Fluent材料创建编辑与用户数据库流程]]", "[[Fluent比热容-定义方式与混合物混合律]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent温度相关物性-函数类型与温度单位口径

## 核心结论

物性可定义为温度的函数；多数物性支持 polynomial、piecewise-linear、piecewise-polynomial 三种形式，**比热 Cp 额外支持 nasa-9-piecewise-polynomial**（用于极高温、高超声速流，并可用于双温度模型，此时分段多项式温度剖面不适用）。**只要用多项式或分段多项式，函数里的温度恒以 Kelvin 若输入单位是 C/K，或 Rankine 若输入单位是 F/R 计**——系数必须按 K 或 Rankine 对应填写，与界面当前温度单位无关（§8.2，`#L49828-#L49869`）。具体各物性支持哪些函数以其所在小节为准。

## 四种函数形式（§8.2）

| 形式 | 定义 | 式号 |
|---|---|---|
| polynomial | $\phi(T)=A_1+A_2T+A_3T^2+\cdots$ | (8.1) |
| piecewise-linear | $\phi(T)=\phi_n+\dfrac{\phi_{n+1}-\phi_n}{T_{n+1}-T_n}(T-T_n)$，$1\le n\le N$ | (8.2) |
| piecewise-polynomial | 各温度区间 $T_{min,k}\le T<T_{max,k}$ 内分别用一组系数 $A_i$、$B_i$ 的多项式 | (8.3) |
| nasa-9-piecewise-polynomial（仅 Cp） | 每区间 $A_1T^{-2}+A_2T^{-1}+A_3+A_4T+A_5T^2+A_6T^3+A_7T^4$ | (8.4) |

## 操作与边界

- 在 Create/Edit Materials 对应物性名右侧下拉选择函数类型（如 Density 选 polynomial、Viscosity 选 piecewise-linear、Cp 选 nasa-9-piecewise-polynomial），会弹出模态 Profile 对话框，须立即完成（`#L49876-#L49880`、`#L49966-#L49970`）。
- 已定义 profile 的查看/修改：属性右侧 **Edit…**；在 Fluent Database Materials 对话框只能 **View…** 查看不能编辑（§8.2.5，`#L50004-#L50011`）。
- 用多项式定义物性时须设**求解限制**保证返回值物理有效（如温度上限使多项式密度恒非负），见 [[Fluent求解限制-绝对压力温度与正性速率限制]]（`#L49856-#L49860`）。
- 各形式的具体点数、区间数、系数量、越界取值规则见 [[Fluent分段线性与多项式物性-点数范围与越界取值]]。
- 出处：[[Ansys Fluent User's Guide]] §8.2。
