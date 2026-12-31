---
type: concept
title: Fluent部分预混-扩散FGM小火焰参数速查
question: 扩散 Flamelet Generated Manifold（Diffusion Flamelet）在 Flamelet 页填哪些参数：初始标量耗散、乘子、步长、是否含平衡小火焰，它们与 χ 序列和熄火如何对应？
description: 查表：扩散 FGM 与稳态扩散小火焰生成类似，但多设 Initial Scalar Dissipation（χ0）、χ<1 的 Scalar Dissipation Multiplier 与 χ≥1 的 Scalar Dissipation Step；FGM 无最大火焰数参数，自动加密 χ 直到小火焰熄灭，步长约为熄火应变率 1/20；末个熄火非稳态小火焰用于建未燃态到最高稳态小火焰的流形。
aliases: [diffusion FGM parameters, Scalar Dissipation Multiplier, Scalar Dissipation Step, Include Equilibrium Flamelet, 扩散小火焰熄火]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.3.2
    lines: "#L74718-#L74754"
related: ["[[Fluent部分预混-预混FGM小火焰参数速查]]", "[[Fluent部分预混-FGM启用与优势与进度变量定义]]", "[[Fluent部分预混-非绝热预混FGM启用条件与焓参数]]", "[[Fluent部分预混-FGM标准文件关键字速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-扩散FGM小火焰参数速查

> 覆盖：§20.3.2.3.2（#L74718-#L74754，含图 20.39、20.40、20.41、20.42 等；其中图 20.39 标注见 #L74722-#L74724）

## 查询对象与口径

Species Model → Flamelet 页，Flamelet Type = **Diffusion Flamelet**（扩散 FGM）；生成方式与稳态扩散小火焰（§20.1.6.1）类似 #L74718-#L74720。扩散 FGM 参数与预混 FGM 略有不同；下表为**扩散 FGM 追加参数**。

| 参数 | 默认 | 含义 / 对应理论 | 使用要点 | 依据 |
|:---|:---|:---|:---|:---|
| Initial Scalar Dissipation（$\chi_0$） | 无固定默认（用户输入） | 小火焰库中第一个小火焰的标量耗散；对应 Theory Guide 式 8.53 的 $\chi_0$ | 示例见下 | #L74728-#L74730 |
| Scalar Dissipation Multiplier | 用户输入 | 连续小火焰在 **$\chi<1\ \mathrm{s^{-1}}$** 区间生成时标量耗散步进之比；对应式 8.53 中 $\chi<1$ 的 $\Delta\chi$ | 与下方 Step 分工：乘子管小于 1 的区间 | #L74734-#L74736 |
| Scalar Dissipation Step（$\mathrm{s^{-1}}$） | 用户输入 | **$\chi\geq1\ \mathrm{s^{-1}}$** 区间相邻小火焰标量耗散的间隔；对应式 8.53 中 $\chi\ge1$ 的 $\Delta\chi$ | 应设为约**反向流扩散小火焰熄火应变速率的 1/20**，从而总计约 20 个小火焰 | #L74738-#L74740、#L74744 |
| Include Equilibrium Flamelet | 未勾选（默认未选状态；勾选后按平衡算 progress variable） | 决定 progress variable（式 8.107）如何计算：勾选则用平衡计算；不勾选则用初始标量耗散生成的小火焰解作分母计算 | 影响 progress variable 归一化基准 | #L74748-#L74750 |
| Maximum Number of Flamelets | **FGM 不需要该参数** | Fluent 自动增大标量耗散直到小火焰熄灭 | 末个熄灭的非稳态扩散小火焰用于建模未燃态（c=0）与熄灭前最高标量耗散的最后一个稳态小火焰之间的流形 | #L74742-#L74744 |

## χ 序列示例（手册算例）

初始标量耗散 $\chi_0=1\times10^{-3}\ \mathrm{s^{-1}}$，Scalar Dissipation Multiplier = 10，Scalar Dissipation Step = 5 s⁻¹ 时，小火焰依次在以下标量耗散值生成 #L74746：

| 阶段 | 使用的参数 | 生成的 χ 序列（s⁻¹） |
|:---|:---|:---|
| χ < 1 | Multiplier=10 | 1e-3 → 1e-2 → 0.1 → **1.0** |
| χ ≥ 1 | Step=5 | 1.0 → **6 → 11 → 16 → …**（每次 +5） |

说明：达到 1.0 边界前按乘子放大（1e-3×10=1e-2；×10=0.1；×10=1.0）；从 1.0 起改为按 Step 5 等差递增（1+5=6，+5=11，+5=16…）至熄火 #L74746。

## 网格分布

- 默认网格分布对多数算例足够、不建议修改；与预混 FGM 类似，极特殊时可编辑 mixture fraction，以及无 AGR 时的 reaction progress variable 网格分布；操作见 §20.3.2.3.1.1 #L74752-#L74754、#L74692-#L74716。

## 边界与注意

- FGM 不填 Maximum Number of Flamelets；不要沿用稳态扩散小火焰页的该参数。熄灭靠自动增加 χ 实现 #L74742-#L74744。
- Scalar Dissipation Step 过大会导致小火焰库过稀、熄火前最后稳态小火焰间隔过大；太小则生成火焰数过多耗时；手册推荐取熄火应变率约 1/20 #L74744。
- Multiplier 与 Step 分别作用于 $\chi<1$ 与 $\chi\ge1$，不能相互替代 #L74736、#L74740、#L74746。
- Include Equilibrium Flamelet 只改变 progress variable 的参考命名（平衡态 vs 初始标量耗散小火焰解），不改 χ 序列生成 #L74748-#L74750。

## 相关

- [[Fluent部分预混-预混FGM小火焰参数速查]]
- [[Fluent部分预混-FGM启用与优势与进度变量定义]]
- [[Fluent部分预混-非绝热预混FGM启用条件与焓参数]]
- [[Fluent部分预混-FGM标准文件关键字速查]]
