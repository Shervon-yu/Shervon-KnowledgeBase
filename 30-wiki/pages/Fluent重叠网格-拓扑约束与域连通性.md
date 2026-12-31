---
type: concept
title: Fluent重叠网格-拓扑约束与域连通性
question: Fluent 重叠网格中一个 cell zone 能属于几个 overset interface，哪些边界允许相交、哪些禁止，域连通由哪三步建立？
description: 依据 §6.7.1–§6.7.3：每个 cell zone 只属一个 overset interface；background 禁带 overset 边界，component 须带且禁周期 BC；物理边界互不相交；域连通按 hole cutting→overlap minimization→donor search。
aliases: [Overset meshes topology, Chimera, hole cutting, overlap minimization, donor search]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.7
    lines: "#L38462-#L39219"
related: ["[[Fluent重叠网格-单元类型与域连通速查]]", "[[Fluent重叠网格-初始化故障诊断与自适应]]", "[[Fluent重叠网格-最佳实践与限制兼容性]]", "[[Fluent重叠网格-设置后处理与文件读写]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent重叠网格-拓扑约束与域连通性

## 单点断言

**重叠网格的合法性取决于几条硬拓扑约束：一个 cell zone 只能属于一个 overset interface、background 不带 overset 边界而 component 必须带、物理边界 zones 之间不得相交；满足后由打洞、重叠最小化、供体搜索三步建立域连通。**（`#L38462-#L38661`）

## 规则依据

| 主题 | 规定 | 出处 |
|:---|:---|:---|
| 网格角色 | component 网格在其与 background 或其他 component 可能重叠处必须有 overset 边界；background 网格不能有 overset 边界 | `#L38495-#L38515` |
| interface 归属 | 一个 cell zone 只能属于一个 overset interface；interface 至少含一个 background + 一个 component，也可无 background 而由两个及以上 component 组成；同一 interface 可有多个 component/background，但各 background 之间不得重叠；可建多个 interface | `#L38530-#L38555` |
| 物理边界相交 | 物理边界 zones（wall、inlet 等）彼此不得相交（如 wall 不能穿 wall）；overset 边界可与物理边界相交；overset 边界之间也可相交；允许重合/接触的 wall 拼成物体时 Fluent 自动检测；collar mesh 可桥接相交边界 | `#L38556-#L38605` |
| 与非共形关系 | 非共形界面只允许位于 overset cell zones 内部且其边界不得与活动 overset interface 空间重叠；否则初始化/更新报分离不足警告且 mesh check 失败 | `#L38570-#L38580` |
| 流体单元类型 | 支持标准单元及 3D 多面体；同一 interface 两侧可混合单元类型 | `#L38480-#L38494` |

## 域连通三步

1. **Hole Cutting（打洞）**：把被 component 覆盖的 background 单元标为 dead；默认所有 overset 边界切割所有 cell zones；可用 cut-control 限定。对 refinement mesh 的 component，可按中心 cut seed 打引导孔，或让所有 component zones 生成 cut seeds；添加 cut control 会自动启用（`#L38610-#L38630`）。
2. **Overlap Minimization（重叠最小化）**：在能由更高 donor priority 的 solve cell 提供插值时，把受体降为 receptor；默认单元越小优先级越高（与体积反比）；并非严格全局最小，基于受体 flood fill；启用后插值不一定发生在 overset 边界；可用 `minimize-overlap?` 全局禁用（`#L38631-#L38644`）。
3. **Donor Search（供体搜索）**：每个 receptor 到其他网格找质心所在 solve cell 及相邻 solve cells 作为候选，至少一个有效 donor；重叠区至少 4 个单元，fringe layer 须充分重叠（`#L38645-#L38661`）。

## 边界

- 单元分类与 donor priority 查表见 [[Fluent重叠网格-单元类型与域连通速查]]；失败诊断与自适应见 [[Fluent重叠网格-初始化故障诊断与自适应]]。
- 原文图 6.56/6.58/6.59/6.62/6.66/6.69 为网格示意，本页文字转述其关系，不复制截图。

## 相关

- [[Fluent重叠网格-单元类型与域连通速查]]
- [[Fluent重叠网格-初始化故障诊断与自适应]]
- [[Ansys Fluent User's Guide]]
