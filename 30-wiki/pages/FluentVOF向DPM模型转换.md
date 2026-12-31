---
type: concept
title: FluentVOF向DPM模型转换
question: Fluent 的 VOF-to-DPM 模型转换用于什么场景、依据什么机制判定，有哪些求解限制？
description: VOF-to-DPM 转换的目的、适用场景（离散液团/喷雾）、判定机制（非球度、拆分 parcels、气体体积源）与仅 3D、不支持稳态等的限制。
aliases: ["VOF转DPM", "VOF-to-DPM", "液团转换"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.3.13
    lines: "#L87809-#L87845"
related: ["[[FluentVOF-DPM模型转换设置流程]]", "[[FluentVOF-DPM模型转换设置流程]]", "[[FluentDPM向VOF模型转换]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVOF向DPM模型转换

> 覆盖：《Ansys Fluent User's Guide》（#L87809-#L87845）。页型：P-05 选型对照页。

## 选择任务与约束
适合需要把 VOF 解析的离散液团转为 DPM 颗粒追踪的场景；先核对求解器与维度限制。

## 候选×准则对照
原文对照了转换条件、代价与限制。

### 定义

VOF-to-DPM 模型转换是在一次模拟中把喷嘴近区的 VOF 计算与远场的 DPM 颗粒跟踪耦合起来：Fluent 自动把从连续液体中脱离出来的紧凑液团转换成拉格朗日 particle parcels（《Ansys Fluent User's Guide》§26.3.13 `#L87809`、`#L87815`）。

### 为什么需要转换（`#L87809-#L87813`）

- DPM 喷雾计算中液滴不置换气体体积、网格可较粗，二次破碎描述较好，但稠密喷雾区精度受损，且需要一次破碎模型。
- VOF 喷雾计算需要极细网格与极小时间步，但天然计入体积置换、稠密区表现好，代价高昂。
- VOF-to-DPM 用细网格 VOF 算出初始射流与一次破碎，待液体稀疏后再切换为 DPM。

### 机制（`#L87815-#L87827`）

- 算法自动寻找已从液芯脱离的紧凑液团，并按用户给定的液团尺寸与 **asphericity**（相对完美球形的归一化偏离程度）判据评估是否可转换（`#L87815`）。
- 符合条件的液团从 VOF 解析液相中移除，转为拉格朗日 parcel；局部解自适应加密自动回退，使 parcel 落在单个粗化的大单元中（`#L87815`）。
- 若液团体积远大于粗化单元体积，液团被拆分为与其跨越单元数相同的多个 parcel，每个 parcel 的体积等于对应单元体积；初期这些 parcel 一起运动，之后轨迹可能分开（`#L87815`）。
- 转换出的 parcel 不做体积置换；为保持体积守恒，Fluent 在 VOF 区域生成与液团等体积的气体，该等效体积质量源会影响总质量平衡（`#L87817`）。
- 每个被转换液团可在内置 transcript 文件写一行，格式同 DPM unsteady particle tracking sample file，可作为另一 DPM 算例的非定常注入文件读入，在相同位置与 flow-time 重现 parcel（`#L87819-#L87827`）。

### 适用场景与限制（`#L87819-#L87845`）

- 适用于液体雾化（燃气轮机、内燃机等）的喷嘴近区高分辨率计算；全喷雾计算建议把 parcel 采样到另一 Euler/Lagrange 分析（`#L87819-#L87825`）。
- **不支持**：steady-state flow；开启 Multi-Fluid VOF 的 Eulerian 多相模型；Steady DPM particle tracking；Level Set 模型（`#L87833-#L87839`）。
- 液团识别与属性计算不考虑 symmetry/periodicity 边界：碰对称边界的液团按壁面处理，穿周期边界的液团被当作多个独立液团，会影响液团属性尤其 asphericity（`#L87841-#L87843`）。
- **Important：仅 3D**（`#L87845`）。

## 推荐分支
仅当液团满足非球度/核心体积分数等判据时转换；具体设置见流程页。

## 相关
- [[FluentVOF-DPM模型转换设置流程]]]
- [[FluentVOF-DPM模型转换设置流程]]
- [[FluentDPM向VOF模型转换]]
- [[Ansys Fluent User's Guide]]
