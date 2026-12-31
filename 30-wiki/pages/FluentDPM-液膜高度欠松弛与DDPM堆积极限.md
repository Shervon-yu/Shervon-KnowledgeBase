---
type: concept
title: FluentDPM-液膜高度欠松弛与DDPM堆积极限
question: Fluent DPM 中拉格朗日壁膜高度欠松弛因子的默认值与推荐区间是多少、过大或过小有什么表现，DDPM 瞬态颗粒异常堆积可用什么数值选项？
description: 依据 Fluent 2024 R2 用户指南 §24.2.7.8–24.2.7.9，给出 underrelax-film-height 默认 0.5、推荐 0.5–0.9；更小因子使膜外观更平滑（尤其膜边缘）但可能扭曲膜形（高速液滴撞击时尤甚）；
aliases: [underrelax-film-height, film height under-relaxation, Enhanced Numerics, packing limit, 液膜高度欠松弛]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.2
    lines: "#L78946-#L78956"
related: ["[[FluentDPM-节点基平均-核函数与默认项]]", "[[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]", "[[FluentEulerian模型DDPM与沸腾模型设置]]", "[[FluentDPM-追踪数值格式与AccuracyControl]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-液膜高度欠松弛与DDPM堆积极限

> 覆盖：《Ansys Fluent User's Guide》§24.2（#L77840-#L78957）

## 液膜高度欠松弛因子

壁膜在壁面上运动与铺展时，对膜高计算施加欠松弛；因子由 `define/models/dpm/numerics/underrelax-film-height` 指定（§24.2.7.9，`#L78950-#L78954`）。

- **默认 0.5，推荐区间 0.5–0.9**（`#L78956`）。
- **取值影响**：较低的欠松弛因子使膜外观更平滑（尤其在膜边缘附近）；但可能**扭曲膜形**，在高速液滴撞击膜的情形尤甚（`#L78956`）。

## DDPM 堆积极限的数值选项

瞬态颗粒相 DDPM 模拟中，DPM parcels 可能累积到超过颗粒相堆积极限的非物理值；可启用 **Enhanced Numerics** 避免此类行为，该选项可与相专属选项 **Volume Fraction Approaching Packing Limit** 组合使用（§24.2.7.8，`#L78948`）。

## 相关

- [[FluentEulerian模型DDPM与沸腾模型设置]]：DDPM 模型设置。
- [[FluentDPM-节点基平均-核函数与默认项]]：Numerics 页其他选项。
- [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]]：DPM 基本概念。
