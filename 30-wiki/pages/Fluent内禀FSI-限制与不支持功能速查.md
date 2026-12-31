---
type: concept
title: Fluent内禀FSI-限制与不支持功能速查
question: Fluent 内禀 FSI 在网格更换、壁面对、动网格选项、UDF、单位制、Workbench、线弹性适用范围与周期边界方面有哪些限制或不支持项？
description: 用户指南 §28.1（P-04）：内禀 FSI 的限制与不支持项，覆盖结构模型与动网格约束、单元类型排除、UDF 与平台限制等触发条件。
aliases: [intrinsic FSI limitations, DEFINE_WALL_NODAL_DISP, DEFINE_WALL_NODAL_FORCE, Shell Conduction, 内禀FSI限制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §28.1
    lines: "#L93622-#L93681"
related:
  - "[[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]"
  - "[[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]]"
  - "[[Fluent内禀FSI-完整设置流程]]"
  - "[[Fluent内禀FSI-结构求解器与稳定性控制参数速查]]"
  - "[[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]"
  - "[[Fluent内禀FSI-非协调界面仅支持流固界面]]"
  - "[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent内禀FSI-限制与不支持功能速查

> 覆盖：《Ansys Fluent User's Guide》§28.1（#L93622-#L93681）

## 定义

内禀 FSI 的结构求解在 Fluent 内完成，因此受一组模型、网格、边界与平台限制。下表按类别汇总 §28.1 列出的限制（《Ansys Fluent User's Guide》§28.1，#L93626-#L93678）。单元类型限制另见 [[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]]。

## 限制与不支持项速查表

| 类别 | 限制 / 不支持项 | 规则或例外 | 出处 |
|---|---|---|---|
| 网格更换 | 一旦 FSI 解已初始化或已开始，不允许更换网格 | 因为新网格会被重新分区，而 FEA 情形不支持随后的数据迁移；允许重新分区**流体区**，因不影响固体区划分 | §28.1，#L93634 |
| 区域与壁面 | 流体区与固体区必须由双侧壁面（two-sided walls，即 wall / wall-shadow 对）隔开 | — | §28.1，#L93638 |
| 固体区数量 | 域内至少有一个固体区才能启用结构模型 | — | §28.1，#L93640 |
| 动网格选项 | 不支持 In-Cylinder、Six DOF、Contact Detection | — | §28.1，#L93642-#L93648 |
| Intrinsic FSI 类型选择位置 | 只能在 Dynamic Mesh Zones 对话框中为双侧壁面中**紧邻流体单元区**的那一侧（wall 或 wall-shadow）选择 | 由 Wall 对话框 Adjacent Cell Zone 字段判断 | §28.1，#L93650 |
| 固体相邻壁面的 UDF | 位移与力仅支持 `DEFINE_SOURCE_FE`、`DEFINE_WALL_NODAL_DISP`、`DEFINE_WALL_NODAL_FORCE` | 其他边界条件 profile/UDF（如 `DEFINE_PROFILE`）会产生报错信息 | §28.1，#L93652-#L93654 |
| 壁面壳导热 | Shell Conduction 不支持 | 适用于紧邻固体区的壁面或固/流之间壁面 | §28.1，#L93656 |
| 结构模型不兼容项 | 网格自适应（mesh adaption）、网格变形器/优化器（mesh morpher/optimizer）、British 或 CGS 单位制、FMG 初始化、自适应时间步（adaptive time stepping） | — | §28.1，#L93658-#L93668 |
| 运行平台 | 在 Ansys Workbench 下运行 Fluent 时结构模型不可用 | — | §28.1，#L93670 |
| Linear Elasticity 适用范围 | 仅当应力载荷不超过固体材料屈服强度时合适 | 该模型兼容 2D Axisymmetric 或 Axisymmetric Swirl 选项 | §28.1，#L93672-#L93674 |
| 后处理变量范围 | Structure... 下的变量仅在固体单元区可用；任何针对这些变量的计算都只应包含固体区 | — | §28.1，#L93676 |
| 周期边界 | 固体结构解对 periodic 边界条件没有特殊处理；结构求解器将其视为无应力（stress free）边界 | — | §28.1，#L93678 |

## 适用范围与边界

- 本页只汇总 §28.1 的“Overview and Limitations”；结构模型支持的单元类型（如 2D 四边形/三角形、3D 六面体/四面体/楔形/金字塔，排除多面体）见 [[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]]。
- 初始化/开始后不能换网格，但重新分区流体区是允许的（#L93634）；这不等于允许替换 FSI 固体区网格。
- 移动/旋转边界、动态网格其他可用选项等不在本节限制列表；对 UDF 的额外限制仅针对紧邻固体区或固/流之间的壁面（#L93652-#L93654）。
- 若壁面物理设置为周期边界，结构求解结果按无应力处理，不要期望周期对称约束（#L93678）。

## 相关

- [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]：耦合类型与时间依赖选择。
- [[Fluent内禀FSI-结构模型支持的单元类型与多面体排除]]：结构单元类型与 hexcore 排除。
- [[Fluent内禀FSI-完整设置流程]]：如何按限制设置壁面、动网格与 UDF。
- [[Fluent内禀FSI-结构求解器与稳定性控制参数速查]]：求解器控制、阻尼与剪切锁定。
- [[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]：文件格式限制。
- [[Fluent内禀FSI-非协调界面仅支持流固界面]]：非协调界面的额外限制。
- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]：extrinsic FSI 的动网格做法对照。
- [[Ansys Fluent User's Guide]]：出处原书。
