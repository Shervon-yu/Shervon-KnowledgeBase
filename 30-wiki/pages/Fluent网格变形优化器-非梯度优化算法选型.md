---
type: concept
title: Fluent网格变形优化器-非梯度优化算法选型
question: Fluent 网格变形/优化器内置的 Compass、NEWUOA、Simplex、Torczon、Powell、Rosenbrock 六种无梯度算法各按什么规则搜索，何时选 NEWUOA？
description: 依据用户指南 §48.4.3，说明网格变形优化器只用目标函数值的零阶直接搜索特性与优缺点，并以对照表给出六种算法的搜索规则与 NEWUOA（多参数快速稳健推荐）等选择分支。
aliases: [mesh morpher optimizer algorithms, compass, newuoa, simplex, torczon, powell, rosenbrock]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.4.3
    lines: "#L132336-#L132445"
related: ["[[Fluent网格变形优化器-变形区域控制点与优化设置]]", "[[Fluent网格变形优化器-优化器设置与文件默认值速查]]", "[[Fluent网格变形优化器-目标函数定义口径]]", "[[Fluent梯度优化器-设计迭代与步长策略]]", "[[Fluent网格变形优化器-任务范围与六算法速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格变形优化器-非梯度优化算法选型

> 覆盖：《Ansys Fluent User's Guide》§48.4.3（`#L132336-#L132445`）；与梯度优化器的区别见 [[Fluent梯度优化器-设置与运行流程]]。

## 选择任务与约束

Mesh Morpher/Optimizer 内置六种无梯度（零阶）优化器：只用目标函数值、不需导数；优点是无需导数、对不连续或导数不可靠的问题稳健，缺点是收敛性证明不明、收敛可能很慢（`#L132348-#L132366`）。不适用于动态/滑移网格与任意形状变形区域（`#L132336-#L132346`）。

## 候选×准则对照

| 候选 | 搜索规则（值） | 适用/提示 |
|:--|:--|:--|
| Compass | 逐个调参；从初值沿正负方向求值，有下降就接受，无改进则步长减半；步长低于容差终止 | 初期进展快；目标等值线极狭长时很慢（`#L132368-#L132378`） |
| NEWUOA | 每步构造二次模型，在信赖域内最小化；新最低值处继续，直到信赖域缩到收敛判据 | 高精度稳健；**参数多时推荐**；目标函数须为 UDF（`#L132380-#L132390`） |
| Simplex（耐尔得-米德） | 正多面体顶点=一次 CFD 求值；按顶点优劣做反射、扩张、收缩、缩小 | 光滑目标有效，但函数求值次数多（`#L132392-#L132408`） |
| Torczon | 改进的单纯形：每步试旋转、扩张、收缩；先算旋转，改进了才算扩张，否则收缩 | 属直接搜索类（`#L132410-#L132414`） |
| Powell | 一维用黄金分割；多维逐维最小化并构造共轭方向，重复 N 次一维极小化至收敛 | 适合近二次目标（`#L132416-#L132426`） |
| Rosenbrock | 沿改进方向多步前进；成功步长乘 α>1，失败乘 β（−1<β<0）；再逐参数试探沿步长方向 | 经典直接搜索（`#L132428-#L132444`） |

## 推荐分支

- 参数很多 → NEWUOA（且需 UDF 定义 objective_function，见 [[Fluent网格变形优化器-目标函数定义口径]]）。
- 参数少、目标较光滑 → Compass 或 Simplex；无特别偏好可先用 Compass 观察，再换 NEWUOA 精化。
- 不想用内置优化器 → Optimizer=none 手动设参数值并 Deform（[[Fluent网格变形优化器-参数值与运动口径]]）或交 Workbench Design Exploration。

## 相关

- [[Fluent网格变形优化器-变形区域控制点与优化设置]]：优化器外的区域/约束/变形设置。
- [[Fluent网格变形优化器-优化器设置与文件默认值速查]]：迭代与保存默认值。
- [[Fluent网格变形优化器-目标函数定义口径]]：六种算法共同使用的目标函数。
