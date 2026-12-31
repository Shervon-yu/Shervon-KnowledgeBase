---
type: concept
title: Fluent非预混-富燃可燃极限RFL规则
question: 非预混平衡化学中的 Rich Flammability Limit 是什么、如何设定，超出极限后 Fluent 如何处理化学与温度？
description: RFL 是假设富燃侧混合物分数超过该极限即冻结平衡化学并改用不可燃混合计算的阈值；默认1.0全程平衡，燃料流推荐约2倍化学计量值，经验燃料不可设。
aliases: [Rich Flammability Limit, RFL, 富燃可燃极限, Rich Flammability Limit Factor]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.2.5
    lines: "#L72797-#L72812"
related: ["[[Fluent非预混燃烧-化学模型选型对照]]", "[[Fluent非预混-次要流启用条件与开销]]", "[[Fluent非预混-经验燃料流的适用限制与输入]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非预混-富燃可燃极限RFL规则

> 覆盖：§20.1.2.5 Rich Flammability Limits（#L72797-#L72812）

## 结论（单点断言）

Rich Flammability Limit（RFL）是**在平衡化学下关闭过富区域平衡计算**的混合物分数阈值：默认 1.0 表示全范围（不存在富燃限制）；设为小于 1 的值后，当燃料流混合物分数 f 超过 RFL（对次要流则为 f_sec 超过 RFL）时，Fluent 暂停平衡化学，改按与 RFL 处组成的混合（视为不燃烧）计算物种与温度（#L72797-#L72806）。

## 判定与设置规则

- **定义**：Rich Flammability Limit 对应燃料流侧的富燃极限；判据以混合物分数 f（单混合分数）或次要流混合物分数 f_sec 相对于设定值 RFL 比较（#L72797-#L72806）。
- **默认值**：RFL = 1.0，即全部混合物分数范围都按平衡化学处理（#L72799-#L72801）。
- **推荐取值**：对燃料流，RFL ≈ **2 倍化学计量混合物分数**是合适起点；RFL 采用与燃料流混合物分数同一归一化口径，因此 2 倍化学计量值把过富侧的平衡解截断（#L72805-#L72808）。
- **次要流**：RFL 控制次要流参数 f_sec；若次要流不是燃料（如两股氧化剂），其 RFL 应设为 1（#L72805-#L72808）。
- **适用范围**：仅 Chemical Equilibrium 模型可用；经验燃料流（Empirical Fuel Stream）不可设置 RFL（#L72805-#L72809、#L72777-#L72786）。

## 物理动因与边界

- 富燃侧（尤其碳烟/重质中间物种区）的真实反应动力学远慢于平衡假设；在过富区强制用平衡会给偏高甚至非物理的温度/组分，因此对未用经验定义的燃料**强烈推荐**设 RFL，以替代富燃侧非平衡动力学（#L72803-#L72812）。
- 在 RFL 之外，Fluent 不是把物质“熄灭”为纯燃料，而是以 RFL 组成与当前组成做混合（混合段按不反应处理），从而保持温度与组分连续（#L72803-#L72806）。
- RFL 不改变化学机理、不能替代有限速率动力学；若真实熄火/非平衡效应贯穿宽阔区域，应改选扩散小火焰模型（§20.1.3 #L72813-#L72904）。

## 相关

- [[Fluent非预混燃烧-化学模型选型对照]]
- [[Fluent非预混-次要流启用条件与开销]]
- [[Fluent非预混-经验燃料流的适用限制与输入]]
