---
type: concept
title: Fluent高超声速空气解离-Damkohler数与温度区间
question: 化学 Damkohler 数如何判定高超声速流动的化学非平衡，空气在 1 atm 下 O2 与 N2 的解离温度区间以及推荐化学求解器是什么？
description: §17.3：Da=流动特征时间/化学时间，Da 近 0 为冻结流、很大为化学平衡、高超声速常为 O(1) 局部化学非平衡。1 atm 空气 O2 约 2000–4000 K 解离，N2 约 4000–9000 K；DBNS 下推荐 None-Direct Source 化学求解器。
aliases: [Damkohler Number, 化学非平衡, Oxygen Dissociation, Nitrogen Dissociation, None-Direct Source]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.3 Modeling Non-Equilibrium Gas Dissociation Using Finite Rate Chemistry
  lines: "#L68071-#L68108"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent化学求解器-可用条件与选型]]", "[[Fluent高超声速预定义混合气-大气类型与物种清单]]", "[[Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent高超声速空气解离-Damkohler数与温度区间

## Damkohler 数判据

化学 Damkohler 数定义为特征流动时间与化学时间之比（§17.3 #L68073）。手册给出三个极限：

| Da 量级 | 化学状态 | 含义 |
|---|---|---|
| Da≈0 | 化学冻结（chemically frozen） | 化学反应可忽略 |
| Da 很大 | 化学平衡（chemical equilibrium） | 反应远快于流动速度 |
| Da≈1 | 局部化学非平衡 | 高超声速流常取此量级 |

激波层在高温下可发生化学反应（#L68073）。

## 1 atm 空气解离温度窗口

- **O2（氧）**：约 **2000 K 开始解离，4000 K 完成**（#L68073）。
- **N2（氮）**：约 **4000 K 开始解离，9000 K 完成**（#L68073）。
- 更高温度下可因电离出现离子与自由电子；气体组成预测重要，因为对输运物性影响很大（#L68073）。

## 模型与求解器选择

- 有限速率化学（Finite Rate Chemistry）适合模拟该类高超声速流动（#L68073）。
- 可选择 **Stiff Chemistry Solver** 或 **None - Direct Source** 化学求解器；但对**密度基求解器推荐 None - Direct Source**，因为化学源项与组分质量方程之间强耦合（#L68073）。
- 使用有限速率化学前必须先定义物种集合与相关化学机理；预定义混合气清单见 [[Fluent高超声速预定义混合气-大气类型与物种清单]]。

## 适用范围与边界

- 上述 O2/N2 起始/完成温度为手册给出的 1 atm 空气示例，不是所有压力/混合气通用的固定阈值。
- Da 判据用于定性判断化学冻结/平衡/非平衡；本页不推导反应速率常数。

## 相关

- [[Fluent高超声速预定义混合气-大气类型与物种清单]]
- [[Fluent化学求解器-可用条件与选型]]
- [[Fluent高超声速流动-DBNS强耦合首选与热化学非平衡判据]]
- [[Ansys Fluent User's Guide]]
