---
type: concept
title: Fluent部分预混-非绝热预混FGM启用条件与焓参数
question: 什么条件下才能用非绝热 FGM 火焰小火焰（Nonadiabatic Flamelets），焓空间网格点数与 Fully Premixed FGM 选项各控制什么？
description: 查表：只有同时选 Premixed Flamelet、Non-Adiabatic 能量处理、CHEMKIN Physical Space 解法的预混 FGM 才出现 Nonadiabatic Flamelets；需设焓空间网格点数、参考燃料/氧化剂温度分布焓层，Fully Premixed FGM 只生成单一混合物分数并自动把混合物分数空间点数设为1。
aliases: [Nonadiabatic Flamelets, 非绝热 FGM, Number of Grid Points in Enthalpy Space, Fully Premixed FGM]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.3.3
    lines: "#L74756-#L74786"
related: ["[[Fluent部分预混-预混FGM小火焰参数速查]]", "[[Fluent部分预混-FGM启用与优势与进度变量定义]]", "[[Fluent部分预混-FGM查表参数与物种上限速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-非绝热预混FGM启用条件与焓参数

> 覆盖：§20.3.2.3.3（#L74756-#L74786，含图 20.40 #L74770）

## 启用条件（三选同时满足）

| 位置 | 必须选的值 | 依据 |
|:---|:---|:---|
| Species Model → Chemistry | Flamelet Type = **Premixed Flamelet** | #L74760 |
| Species Model → Chemistry | Energy Treatment = **Non-Adiabatic** | #L74764 |
| Species Model → Chemistry / Flamelet | Flamelet Solution Method = **CHEMKIN Physical Space** | #L74766 |

三者同时满足后，**Flamelet** 页才出现 **Nonadiabatic Flamelets** 选项，用它可以生成非绝热小火焰（按 Theory Guide 的 Nonadiabatic Flamelet Generated Manifold 方法）#L74768。扩散 FGM 或 Progress Variable Space 预混 FGM 不提供此选项。

## 非绝热专用参数（Flamelet Parameters 组）

| 参数 | 作用 | 计算代价 / 默认 | 依据 |
|:---|:---|:---|:---|
| **Number of Grid Points in Enthalpy Space** | 指定生成小火焰的**焓层级数**；Fluent 按参考燃料温度与氧化剂温度自动分布焓层 | 点数越多焓空间分辨率越高，但每个焓点都会对**整个混合物分数空间**生成一套小火焰，计算时间显著增加 | #L74776-#L74778 |
| **Fully Premixed FGM** | 只对单一混合物分数生成非绝热小火焰（在 Mixture Fraction Value for Flamelet Generation 字段指定该 f） | 适合完全预混 CFD 问题（f 全局恒定）；启用后 **Number of Grid Points in Mixture Fraction Space 自动设为 1**；小火焰生成快，且生成的 flamelet 与 PDF 文件体积大幅减小 | #L74780-#L74782 |

其余参数（混合物分数空间点数、反应进度空间点数、AGR 等）与预混 FGM 相同，见 [[Fluent部分预混-预混FGM小火焰参数速查]] #L74774、#L74636-#L74676。

## 操作与后续

1. 在 Chemistry 页完成三条件选择并打开 Nonadiabatic Flamelets（或先在其页选 Flamelet Solution Method 为 CHEMKIN Physical Space 再回 Flamelet 页）#L74758-#L74768。
2. 在 Flamelet Parameters 输入焓空间点数与（如全预混）建 Fully Premixed FGM 及 Mixture Fraction Value for Flamelet Generation #L74776-#L74782。
3. 点 **Calculate Flamelets**，Fluent 生成预混非绝热小火焰（图 20.40 显示 Non-adiabatic Premixed Flamelet Generated Manifolds 的 Flamelet 页布局）#L74770、#L74786。
4. 随后到 Table 页设置非绝热查表参数：Number of Mean Enthalpy Points、Minimum Temperature（设为系统最低温以下 10–20 K）等，见 [[Fluent部分预混-FGM查表参数与物种上限速查]] #L74814-#L74820。
5. 小火焰计算还需正确的 CHEMKIN 机制与热力学数据；FGM 非绝热仅在 CHEMKIN Physical Space 下支持 #L74766-#L74768。

## 边界与提示

- 非绝热 FGM 增加焓维（PDF 表由 4 维变 5 维），见 §20.3.2.4.1；后处理需固定焓切片 #L74900、#L74930-#L74938。
- Fully Premixed FGM 只适用于混合物分数恒定的完全预混问题；若入口/域内 f 变化，不能用它，应保留多个混合物分数网格点 #L74780-#L74782。
- 焓空间点数不是越多越好：每增一个焓点即增一套完整 f 空间小火焰计算；常规预混非绝热可先用默认/较少点试算再评估 #L74778。
- 仅选 Non-Adiabatic 但用 Progress Variable Space 或 Diffusion Flamelet 时，Nonadiabatic Flamelets 选项不出现（条件不满足）#L74758-#L74768。

## 相关

- [[Fluent部分预混-预混FGM小火焰参数速查]]
- [[Fluent部分预混-FGM启用与优势与进度变量定义]]
- [[Fluent部分预混-FGM查表参数与物种上限速查]]
