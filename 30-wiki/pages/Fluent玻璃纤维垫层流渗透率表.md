---
type: concept
title: Fluent玻璃纤维垫层流渗透率表
question: 层流穿玻璃棉纤维垫时，固体体积分数与无量纲渗透率的实验表值是多少，怎么换算成 Fluent 的渗透率 α？
description: 玻璃棉垫层流可用实验表：固体体积分数 0.262/0.258/0.221/0.218/0.172 对应无量纲渗透率 0.25/0.26/0.40/0.41/0.80；B=α/a²（a 为纤维直径），给定纤维直径与体积分数即可算 Fluent 式7.4 所需渗透率 α。
aliases: [纤维垫渗透率, Fluent玻璃棉多孔, fibrous mat permeability, 无量纲渗透率表]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.10
    lines: "#L42375-#L42389"
related: ["[[Fluent多孔介质动量源项公式与阻力系数定义]]", "[[FluentErgun方程推算填充床多孔阻力参数]]", "[[Fluent多孔介质用户输入设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent玻璃纤维垫层流渗透率表

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8.10（#L42375-#L42389）。页型：P-04 查表页。

## 查询对象与口径

层流穿随机取向玻璃棉纤维垫/滤垫时，可用实验表数据代替 Blake-Kozeny 方程（式7.30）；数据来源为多种纤维的数据汇编 [71]（《Ansys Fluent User's Guide》#L42375-#L42377）。表列：固体体积分数（Volume Fraction of Solid Material）与玻璃棉无量纲渗透率（Dimensionless Permeability of Glass Wool）。

## 键值表

| 固体体积分数 | 玻璃棉无量纲渗透率 B |
|---:|---:|
| 0.262 | 0.25 |
| 0.258 | 0.26 |
| 0.221 | 0.40 |
| 0.218 | 0.41 |
| 0.172 | 0.80 |

（#L42379-#L42385）

换算关系（#L42387）：

|  |  |
|:---|:---|
| **符号式** | $B=\alpha/a^{2}$ |
| **文字式** | $\text{无量纲渗透率}=\text{渗透率}_{\text{【m²】}}/\text{纤维直径}_{\text{【m】}}^{2}$ |

即 $\alpha=Ba^2$；$a$ 为纤维直径，给定纤维直径与固体体积分数即可由 $B$ 算得式7.4（Darcy 律）所需渗透率 $\alpha$（#L42387）。注意表列体积分数是固体份额，Fluent 孔隙率 $\gamma$ 是流体开孔体积份额（§7.2.3.8.13 #L42452），输入 Fluent 时勿混用。

## 例外与未定项

- 原表未给温度、气体种类、纤维直径范围；$B$ 的插值规则原文未说明，仅列 5 组表值（#L42379-#L42387）。
- 表内体积分数与 B 的对应方向为原文两列原样（#L42381-#L42385）。

## 相关

- [[Fluent多孔介质动量源项公式与阻力系数定义]]
- [[FluentErgun方程推算填充床多孔阻力参数]]
- [[Fluent多孔介质用户输入设置流程]]
- [[Ansys Fluent User's Guide]]
