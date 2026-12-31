---
type: concept
title: Fluent引导工作流-Overset-供体优先级与检查参数速查
question: Fluent 容忍网格工作流 Identify Orphans 中 Donor Priority Method 的 Cell Volume Based 与 Boundary Distance Based 各按什么依据确定供体优先级，Overlap Boundaries?、Enable Grid Priorities、Check Overset Interface Intersection 各是什么含义或默认行为？
description: "用户指南 §4.25 键值速查：Cell Volume Based 按单元体积倒数（与单元尺寸相关），Boundary Distance Based 按到最近边界距离的倒数；Enable Grid Priorities 默认全为 0、值越大优先级越高并传入求解器；Check Overset Interface Intersection 默认开启。"
aliases: ["Donor Priority Method", "Cell Volume Based", "Boundary Distance Based", "Overlap Boundaries?", "Enable Grid Priorities", "Check Overset Interface Intersection"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.25
    lines: "#L17375-#L17412"
related: ["[[Fluent引导工作流-孤儿单元的含义与成因]]", "[[Fluent引导工作流-Collar-Mesh的定位规则]]", "[[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]", "[[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]]", "[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Fluent重叠网格-最佳实践与限制兼容性]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Overset-供体优先级与检查参数速查

> 覆盖：《Ansys Fluent User's Guide》§4.25 Identifying Orphans（#L17375-#L17412）

## 查询对象与口径

- **对象**：Fluent 容忍网格工作流 **Identify Orphans** 任务选项（`#L17385`）。（《Ansys Fluent User's Guide》§4.25）
- **口径**：按键名→取值/含义/默认行为照录；原文未写明默认值或未定义的语义列为“未定项”。表中 `#L` 均在该节 `#L17375-#L17412` 内。
- orphan cells 本身的含义（重叠不足或分辨率不匹配）属单点断言，见 [[Fluent引导工作流-孤儿单元的含义与成因]]（P-01）。

## 键值表

| 键（界面字段/取值） | 值/含义/行为 | 默认或条件 | 依据 |
|:--|:--|:--|:--|
| **Donor Priority Method** → **Cell Volume Based** | 供体优先级依据单元尺寸确定：与**单元体积的倒数**成正比（cell size，proportional to inverse of cell volume） | 二选一；原文未写默认项 | `#L17391-#L17393` |
| **Donor Priority Method** → **Boundary Distance Based** | 供体优先级依据边界距离确定：与**到最近边界的距离的倒数**成正比（proportional to inverse of distance to closest boundary） | 二选一；原文未写默认项 | `#L17391`、`#L17395` |
| **Overlap Boundaries?** | 是否把重叠边界计入：选 **Yes** 表示考虑 overlapping boundaries；为提高 overset mesh 性能，建议设为 **No** | 原文未直接写默认 Yes/No；写“建议设为 No 以提升性能” | `#L17397` |
| **Enable Grid Priorities** | 显示网格优先级表：列 **Names** 与可编辑 **Grid Priority**。默认所有 component meshes 的优先级为 **0**；数值越大优先级越高。该优先级会被带入 Fluent 求解器，可用 `define/overset-interface/grid-priorities` 查看 | 默认优先级全为 0 | `#L17399` |
| **Check Overset Interface Intersection** | 是否检查重叠界面相交；**默认启用**；不想检查时可禁用，以跳过该检查并提高速度 | 默认开启；禁用可提速 | `#L17401` |

## 写法/使用注意

1. **两种 Donor Priority Method 的依据都取“倒数”**：体积越大 → `1/V` 越小；到最近边界距离越小 → `1/d` 越大。原文未给出按这两个倒数排序的具体数值阈值或权重量化式（`#L17391-#L17395`）。
2. **Grid Priority 是跨求解器的数据**：工作流里设定的优先级带入 Fluent 求解器；需在求解器侧确认时用 TUI `define/overset-interface/grid-priorities` 查看（`#L17399`）。
3. **性能开关的副作用**：Overlap Boundaries? 设 No、Check Overset Interface Intersection 禁用都能减少工作流开销，但分别放弃了重叠边界计入/相交检查（`#L17397`、`#L17401`）。

## 未定项

- Donor Priority Method 两取值、Overlap Boundaries? 的默认选中项：原文 `#L17391-#L17397` 未明写，本页不补猜。
- “cell size”与体积倒数的精确换算常数：原文只说明与单元体积的倒数成正比，未给系数（`#L17393`）。
- 本节其余界面元素（Identify Orphans 点击更新、选择 overset meshes 等）属于操作步骤，不在本查表页展开（`#L17385-#L17389`）。

## 相关

- [[Fluent引导工作流-孤儿单元的含义与成因]]：orphan cells 的两类成因单点结论（P-01）。
- [[Fluent引导工作流-Collar-Mesh的定位规则]]：Create Collar Mesh 的定位输入规则（P-01）。
- [[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]：Collar Mesh 总厚度默认值（P-01）。
- [[Fluent容忍网格工作流-周期或阴影面区为何不能直接挤出]]：Extrude Volume Mesh 的周期/阴影面区处理（P-01）。
- [[Fluent重叠网格-拓扑约束与域连通性]]：重叠网格拓扑背景。
- [[Fluent重叠网格-最佳实践与限制兼容性]]：重叠网格实践限制背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
