---
type: concept
title: Fluent非牛顿黏度-四模型公式与适用限制
question: Fluent 提供哪四种非牛顿黏度模型，各公式与输入参数是什么，温度依赖如何计入，哪些流动不能用？
description: 依据 §8.4.6，对比非牛顿幂律、Carreau、Cross、Herschel-Bulkley 的黏度公式与参数，给出剪切速率定义、Arrhenius 温度项 H(T) 及湍流不可用等限制。
aliases: [非牛顿黏度, Carreau, Cross, Herschel-Bulkley, 非牛顿幂律]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.4.6
    lines: "#L50602-#L50759"
related: ["[[Fluent黏度模型选型-温度函数动能理论与非牛顿]]", "[[FluentSutherland与幂律黏度-系数与默认空气值]]", "[[Fluent多相流浮力可压与相间反应设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非牛顿黏度-四模型公式与适用限制

## 基础口径（§8.4.6，`#L50602-#L50657`）

非牛顿流体写法 $\overline{\overline{\tau}}=\eta(\overline{\overline D})\overline{\overline D}$（8.35），Fluent 中 η 只作为剪切速率 $\dot\gamma=\sqrt{\tfrac12\overline{\overline D}:\overline{\overline D}}$（8.36）的函数。非等温时 $\mu=\eta(\dot\gamma)H(T)$（8.37），$H(T)=\exp\left[\alpha\left(\frac{1}{T-T_0}-\frac{1}{T_\alpha-T_0}\right)\right]$（8.38），α=活化能/热力学常数，T_α 为 H=1 的参考温度，T₀ 默认 0（热力学最低可接受温度）；只有能量方程开启才计温度依赖，α 设 0 可忽略。

## 四模型对照（Viscosity 下拉与对话框）

| 模型（下拉值） | 黏度公式 | 输入参数与适用 |
|---|---|---|
| non-newtonian-power-law（§8.4.6.2，`#L50658-#L50675`） | η=k γ̇^(n−1) H(T)（8.39） | Consistency Index k、Power-Law Index n（n=1 牛顿；n>1 剪切增稠；n<1 剪切变稀）、最小/最大黏度限、T_alpha、Activation Energy/R；可选 Shear Rate Dependent 或 Shear Rate and Temperature Dependent |
| carreau（伪塑性，§8.4.6.3，`#L50676-#L50697`） | η=H(T){η_∞+(η_0−η_∞)[1+γ̇²λ²]^((n−1)/2)}（8.40） | 时间常数 λ、幂律指数 n、零剪切黏度 η_0、无限剪切黏度 η_∞、T_α、α；把牛顿与剪切变稀两段拼合 |
| cross（§8.4.6.4，`#L50698-#L50719`） | η=H(T)·η_0/[1+(λγ̇)^(1−n)]（8.41） | 零剪切黏度 η_0、时间常数 λ（牛顿→幂律转变剪切率的倒数）、幂律指数 n、T_α、α；常用于低剪切速率行为 |
| herschel-bulkley（宾汉塑性，§8.4.6.5，`#L50720-#L50759`） | γ̇>γ̇_c：η=τ_0/γ̇+kγ̇^(n−1)（8.43）；γ̇≤γ̇_c：η=τ_0(2−γ̇/γ̇_c)/γ̇_c + kγ̇_c^(n−1)[(2−n)+(n−1)γ̇/γ̇_c]（8.44） | 屈服应力阈值 τ_0、临界剪切速率 γ̇_c、k、n、T_α、α；适用于混凝土、泥浆、面团、牙膏；低剪切速率下是黏度 μ₀ 的“刚性”流体，超屈服后按幂律流动；随 n 可剪切变稀或增稠 |

## 适用限制

- **四种非牛顿模型均不适用于湍流**（`#L50716-#L50719`）。
- 非牛顿幂律 ≠ 气体黏度 power-law（§8.4.2.2）。
- 基于单流体公式的非牛顿模型可用于 mixture 模型，推荐挂在 primary phase 上（`#L50700`）。
- 出处：[[Ansys Fluent User's Guide]] §8.4.6；总览见 [[Fluent黏度模型选型-温度函数动能理论与非牛顿]]。
