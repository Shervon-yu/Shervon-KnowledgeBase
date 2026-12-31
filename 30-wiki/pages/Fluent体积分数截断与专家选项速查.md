---
type: concept
title: Fluent体积分数截断与专家选项速查
question: Fluent 体积分数截断默认值与可调范围是多少，Expert Options 与 Expert Options 浮渣过滤如何设置？
description: 显式/隐式体积分数截断的默认值和允许范围、子时间步与每迭代求解选项、Cell/Node Based Flotsam 判据与默认阈值。
aliases: ["体积分数截断", "Flotsam过滤", "Expert Options多相流"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.2.2.3–26.2.2.4
    lines: "#L85271-#L85371"
related: ["[[Fluent多相流模型启用选项与体积分数离散格式速查]]", "[[Fluent多相流模型设置流程与体积分数格式]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent体积分数截断与专家选项速查

> 覆盖：《Ansys Fluent User's Guide》（#L85271-#L85371）。页型：P-04 查表页。

## 查询对象与口径
查询键为截断阈值、Expert Options 开关与 flotsam 过滤参数。

## 键值表


### 体积分数截断与专家选项（§26.2.2.3–26.2.2.4，`#L85271-#L85371`）

- **Volume Fraction Cutoff**：输值作下限，低于下限的体积分数置 0；上限自动为 1.0 − 下限，高于上限置 1.0；默认 **1e-6** 且推荐，取大值会增加体积不守恒（`#L85273`）。**仅显式格式可设**（`#L85277`）；隐式允许 0～1e-6，显式允许 0～1e-4——显式可用较大值是因为部分填充单元有局部再分配程序来弥补体积损失，隐式无此处理（`#L85281`）。
- 显式格式的 **Expert Options**：Sub-Time Step Calculation Method（子时间步算法，见 [[FluentVOF相局域紧致格式与显式时间步设置]]）、Solve VOF Every Iteration（每迭代还是每时间步解一次体积分数）（`#L85285-#L85299`）。
- **Advanced Volume Fraction Filtering**：过滤纯粹由数值原因产生的小体积分数（时间截断误差、子时间步不足、限制与归一化）（`#L85301-#L85307`）。flotsam 判据基于"单细胞内不能构造界面"：A 相邻单元全满而中心未满，B 相邻全空而中心非零，除非单单元有源汇否则不可能存在；识别出的 flotsam 体积分数从该单元移走并分给部分填充单元（0＜α＜1）（`#L85309-#L85326`）。
- 过滤选项：**Cell Based Flotsam**（仅面连通邻居，较激进，可能滤掉斜穿中心单元的液带）；**Node Based Flotsam**（节点连通，较保守，不会滤掉斜穿液带）；**Node Averaged Filtering Method**（节点平均体积分数低于截断值时过滤，默认截断 **0.001**，示例截断 0.01 的 A、B 两情形）（`#L85328-#L85371`）。

## 相关
- [[Fluent多相流模型启用选项与体积分数离散格式速查]]
- [[Fluent多相流模型设置流程与体积分数格式]]
- [[Ansys Fluent User's Guide]]
