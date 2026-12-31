---
type: concept
title: Fluent涡轮转子轴向力与扭矩-定义公式
question: Fluent Turbo Report 中旋转部件所受轴向力与扭矩如何由表面总应力积分定义，公式中的面积、单位向量与位置向量各指什么？
description: §14.10.5.1.1.7–14.10.5.1.1.8：轴向力是所有旋转部件表面总应力通量在旋转轴方向的投影；扭矩是位置向量叉乘总应力通量沿轴投影的面积分。总应力张量包含压力与黏性应力。
aliases: [Axial Force, Torque, 轴向力, 扭矩, 旋转部件受力, total stress tensor]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §14.10（整节）
    lines: "#L60376-#L61336"
  - book: Ansys Fluent User's Guide
    section: §14.10.5.1.1.7–§14.10.5.1.1.8 Axial Force / Torque
    lines: "#L60890-#L60924"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent涡轮报告-质量流量旋流数与平均总参数公式]]", "[[Fluent泵压气机与透平效率-计算公式]]", "[[Fluent涡轮拓扑-边界类型与闭合域要求]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent涡轮转子轴向力与扭矩-定义公式

## 定义与共同符号

Turbo Report 中，旋转部件的轴向力与扭矩由流体作用在所有旋转部件表面上的总应力积分得到（§14.10.5.1.1.7–§14.10.5.1.1.8 #L60890-#L60922）。共同符号：$S$ 为构成所有旋转部件的表面；$\overline{\overline{\tau}}$ 为总应力张量（含压力与黏性应力）；$\hat n$ 为表面单位法向量；$\hat a$ 为平行于旋转轴的单位向量（#L60896-#L60922）。

## 旋转部件轴向力

|  |  |  |
|:---|:---:|---:|
| **符号式** | $F_a=\left(\int\limits_S \overline{\overline{\tau}}\cdot\hat n\,dS\right)\cdot\hat a$ | （14.10-1） |
| **文字式** | $\text{轴向力}=\left(\int\limits_{\text{所有旋转部件表面}}\text{总应力张量}\cdot\text{表面单位法向量}\,d\text{表面}\right)\cdot\text{平行旋转轴单位向量}$ |  |

解释：先计算流体对全部旋转部件表面总应力通量的面积分，再把该合力向量投影到旋转轴方向；文献原文为 Eq.14.31（#L60894）。$F_a$ 的符号取决于投影方向定义。

## 旋转部件扭矩

|  |  |  |
|:---|:---:|---:|
| **符号式** | $T=\left(\int\limits_S \vec r\times\left(\overline{\overline{\tau}}\cdot\hat n\right)dS\right)\cdot\hat a$ | （14.10-2） |
| **文字式** | $\text{扭矩}=\left(\int\limits_{\text{所有旋转部件表面}}\text{位置向量}\times\left(\text{总应力张量}\cdot\text{表面单位法向量}\right)\,d\text{表面}\right)\cdot\text{平行旋转轴单位向量}$ |  |

解释：$\vec r$ 为位置向量；先取表面总应力通量的扭矩（位置向量叉乘应力向量）并沿全部旋转部件表面面积分，再投影到旋转轴方向；文献原文为 Eq.14.32（#L60910）。该扭矩用于泵/压气机效率公式中的 $T\omega$（见效率页）。

## 适用范围与边界

- 手册明确 $S$ 为全部旋转部件表面的集合；不要只取单个叶片或部分表面后声称是整机转矩。
- 总应力含压力与黏性应力，不是仅压力积分。
- 本页为 Turbo Report 的后处理定义；不是结构强度 FEA 的应力计算。

## 相关

- [[Fluent涡轮报告-质量流量旋流数与平均总参数公式]]
- [[Fluent泵压气机与透平效率-计算公式]]
- [[Fluent涡轮拓扑-边界类型与闭合域要求]]
- [[Ansys Fluent User's Guide]]
