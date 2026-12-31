---
type: concept
title: Fluent自定义单位的换算系数与偏置
question: 在 Fluent 的 Set Units 对话框里如何列出现有单位、为单个量换单位、用 New 新建自定义单位，Factor 与 Offset 的定义、方向和示例值是什么？
description: 依据 §4.4：List 列全部当前单位与系数；选量再选单位自动更新 Factor（in=0.0254 m、°C 的 Offset=273.15）；New 新建单位如 hr=3600；Factor=SI units/custom units，ft/min=0.0051。
aliases: [Customizing Units, Define Unit dialog, conversion factor SI units/custom units, New Unit, List button Set Units, Factor Offset]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.4
    lines: "#L34289-#L34346"
related: ["[[Fluent内建单位制]]", "[[Fluent单位制强制口径]]", "[[Fluent网格文件长度按米假定]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自定义单位的换算系数与偏置

## 单点断言

自定义单位的 **Factor 是"把自定义单位数值乘以它得到 SI 单位值"的系数，形式为 SI units/custom units**；Offset 是单位换算的偏置（如 °C 的 Offset=273.15）；在 Set Units → New... 的 Define Unit 中填 Unit、Factor、Offset 即可新建（`#L34331-#L34343`）。

## 操作与口径

| 操作/字段 | 原文规定与示例 | 出处 |
|:---|:---|:---|
| 何时自定义 | 需要混合单位制，或四套内建单位制之外的任何单位制，可为每个 quantity 选现有单位或指定自己的单位名与换算系数 | `#L34291` |
| List | 点 Set Units 底部 `List`，文本窗口打印所有 quantities 的当前单位、conversion factors、offsets | `#L34303` |
| 为单个量换单位 | ① 在 Quantities 列表（按字母序）选量；② 在 Units 列表选新单位；Factor 自动更新，有非零 Offset 时也更新 | `#L34309-#L34315` |
| 长度例 | SI 下把 length 的 m 改为 in：Factor 自动显示 **0.0254 meters/inch** | `#L34315` |
| 温度例 | SI 下把 temperature 的 K 改为 c：Factor 变 **1**、Offset 变 **273.15** | `#L34315` |
| 新建单位（§4.4.3） | Set Units 选 quantity → `New...` 打开 Define Unit（Quantity 已显示）→ 在 Unit 填新单位名、Factor 填换算系数、Offset 填偏置 → OK，新单位出现在 Units 列表且被选中 | `#L34323-#L34333` |
| 新建例 | quantity=time，Unit 填 `hr`，Factor 填 `3600` | `#L34335` |
| 换算系数含义 | Factor 告诉 Fluent 用自定义单位表示的值要乘以多少才能得到 SI 单位值；应写成 SI units/custom units | `#L34339` |
| 换算系数例 | 长度用 inches 填 0.0254 meters/inch；速度用 feet/min：1 ft/min×(0.3048 m/ft)×(min/60 s)=0.0051 m/s，故填 **0.0051**（=0.3048/60） | `#L34339-#L34343` |
| 偏置 | 存在非零 offset 时在 Offset 字段给出；温度例子 °C 相对 K 的 Offset=273.15 | `#L34315`、`#L34331` |

## 未定项

- 原文给出 Offset 字段的存在和温度示例，但未给 offset 的一般代数符号约定；本页不补写公式。
- 原文未说明 `automatic` 下拉项或表达式场景下的单位联动，本页不写。

## 相关

- [[Fluent内建单位制]]
- [[Fluent单位制强制口径]]
- [[Fluent网格文件长度按米假定]]
- [[Ansys Fluent User's Guide]]
