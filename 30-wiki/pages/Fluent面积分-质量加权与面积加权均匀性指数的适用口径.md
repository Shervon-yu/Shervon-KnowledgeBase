---
type: concept
title: Fluent面积分-质量加权与面积加权均匀性指数的适用口径
question: Fluent 的 Surface Integrals 中质量加权与面积加权的 Uniformity Index 各自反映什么的不均匀性，数值 1 代表什么？
description: §41.7：Uniformity Index 为 1 表示均匀性最高；面积加权指数反映场量本身（如组分浓度）的面内变化，质量加权指数反映通量型量（如组分通量）的变化；质量加权按流量权重计算，因而给高速区域更高权重。
aliases: [Uniformity Index, 均匀性指数, 面积加权均匀性, 质量加权均匀性, Surface Integrals]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.7 Surface Integration
  lines: "#L117950-#L118009"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent投影面积报告-MinFeatureSize减半至面积不变的收敛判据]]", "[[Fluent二维与轴对称积分量-单位深度与弧度口径]]", "[[Fluent通量报告-总热与显热口径及化学反应热源]]", "[[Fluent传热后处理-热平衡与平均换热系数报告]]", "[[Fluent体积分-报告类型与2D轴对称Sum2Pi速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent面积分-质量加权与面积加权均匀性指数的适用口径

## 单点断言

Surface Integrals 的 **Uniformity Index（均匀性指数）取值为 1 表示均匀性最高**。**面积加权**指数刻画场量本身（如组分浓度）的面内不均匀性；**质量加权**指数刻画通量型量（如组分通量）的不均匀性。选择哪一种取决于你要评估“浓度分布是否均匀”还是“通量分布是否均匀”（§41.7 #L118000-#L118006）。

## 两种加权的含义

| 加权方式 | 计算权重 | 适合评估的量 | 手册例子 | 出处 |
|---|---|---|---|---|
| **Area-Weighted** | 按面积权重 | 场量在面上的分布均匀性（标量场） | 组分浓度（species concentration）的面内变化 | §41.7 #L118000-#L118006 |
| **Mass-Weighted** | 按质量流量权重（速度高的区域权重更高） | 通量型量的分布均匀性 | 组分通量（species flux）的面内变化 | §41.7 #L118000-#L118006 |

- Uniformity Index **最大为 1**（1 = 最高均匀性）；数值越接近 1，所选量在该加权定义下越均匀（§41.7 #L118006）。
- 质量加权会赋予高流速区域更大的权重，所以它回答的是“通量在质量流加权的面上是否均匀”，不能与面积加权浓度均匀性互换引用（§41.7 #L118000-#L118006）。
- 报告入口：Results → Reports → Surface Integrals；Select Report Type 中选 **Uniformity Index**，再选 Field Variable、Surfaces（及适用时的 Phase），Compute 得到面积分结果（§41.7.1 #L117960-#L118004）。

## 其他 Surface Integrals 注意事项

- 要得到质量流量等**流量率**时，手册指出 Surface Integrals 的 Flow Rate 精度低于 **Flux Reports**；需要守恒通量时优先用 Flux Reports，口径见 [[Fluent通量报告-总热与显热口径及化学反应热源]]（§41.7 #L118002）。
- 对零面积表面或需要面心/顶点平均结果的情形，手册建议采用 facet/vertex average（§41.7 #L118004）。
- 面积/体积相关积分量的二维深度口径见 [[Fluent二维与轴对称积分量-单位深度与弧度口径]]；热平衡表面积分见 [[Fluent传热后处理-热平衡与平均换热系数报告]]。

## 相关

- [[Fluent投影面积报告-MinFeatureSize减半至面积不变的收敛判据]]
- [[Fluent二维与轴对称积分量-单位深度与弧度口径]]
- [[Fluent通量报告-总热与显热口径及化学反应热源]]
- [[Fluent传热后处理-热平衡与平均换热系数报告]]
- [[Fluent体积分-报告类型与2D轴对称Sum2Pi速查]]
