---
type: concept
title: Fluent重叠网格-设置后处理与文件读写
question: 在 Fluent 中设置 overset interface、建立域连通性、后处理显示重叠单元并保存带连通性的 case 的完整流程是什么，何时打洞，写 CFF/legacy 有何区别？
description: 依据 §6.7.8–§6.7.10：先把 component 边界改 overset 再建 interface；打洞在初始化时，无接口自动建 default-overset-interface；后处理须已初始化且连通；Cell Type 值 2/1/0/-1/-2；可用 CFF 保存连通性。
aliases: [overset interface setup, Overset Cell Type, render-receptor-cells, default-overset-interface, CFF overset case]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.7.8–§6.7.10
    lines: "#L39050-#L39219"
related: ["[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Fluent重叠网格-设置后处理与连通性速查]]", "[[Fluent重叠网格-初始化故障诊断与自适应]]", "[[Fluent重叠网格-最佳实践与限制兼容性]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent重叠网格-设置后处理与文件读写

## 目标与前提

目标：定义 overset interfaces、在初始化时建立域连通性、检查单元类型并用 CFF 保存连通性。前提：网格已读入并合并；§6.7.1–§6.7.3 拓扑约束已满足；**所有 overset 边界类型须在创建 interface 前改好**（`#L39050-#L39058`）。

## 操作步骤

1. **改边界类型**：对每个 component 网格的边界，`Setup → Boundary Conditions → <boundary> → Type → overset`；可在 Overset 对话框改 Zone Name。建过 overset interfaces 后不能再把边界在 overset 与其他类型间互改（`#L39054-#L39064`）。
2. **创建 interface**：`Domain → Interfaces → Overset` → Create/Edit Overset Interfaces；输入 Overset Interface 名；选 Background Zones 与 Component Zones（可只含两个及以上 component zones 而不选 background）；点 Create。一个 case 可多个 interface，每个至少一个 background+component，或只含 component（`#L39066-#L39080`）。
3. **可选性能/控制**：无重叠边界且不需分析时用 `define/overset-interfaces/options/overlap-boundaries?` 禁用；需要时用 cut-control 限定哪些 boundary zones 切割哪些 zones、用 `cut-seeds-for-allcomponent-zones?` 给所有 component zones 生成 cut seeds；调 `donor-priority-method`、`grid-priorities` 或全局 `minimize-overlap?`（`#L39082-#L39106`）。
4. **初始化/建立连通**：以上只定义 interface；**打洞发生在求解初始化时**。若 case 含 overset face zones 但未定义 interface，初始化会自动创建 `default-overset-interface`（含域内所有 cell zones）；已知不需纳入的 zones 时手动建 interface 只选相关网格可提高性能（`#L39108-#L39110`）。
5. **后处理检查**（需已初始化且连通性已建立，`#L39114`）：
   - Mesh Display：启用 Overset 默认只显示 solve cells；禁用则显示完整表面；`render-receptor-cells?` 可连 receptor 一起显示（`#L39128-#L39138`）。
   - Contours → `Cell Info...` → `Overset Cell Type`，查看 donor/solve/receptor/orphan/dead；要显示 orphan 须开启 `render-receptor-cells?`；专家模式下可看 `Overset Donor Count`/`Overset Receptor Count`（`#L39146-#L39190`）。
   - 3D 难读时用 `define/overset-interfaces/mark-cells` 标记某一类单元并 `display-cells` 显示；`define/overset-interfaces/list` 列 interface，verbosity=1 会按 zone 打印各类单元数（`#L39192-#L39200`）。
6. **保存文件**：写 case 用默认 CFF（`.cas.h5`），domains connectivity 随文件保存，读入新会话无需重建且不同节点数读入连通性一致；legacy `.cas` 需重建。若 CFF 写前尚未初始化，默认会先建立连通性；专家工具下可用 `update-before-case-write?` 禁用（`#L39214-#L39219`）。

## 完成判据

- 初始化成功无 flood fill/供体搜索错误；Contours 的 Overset Cell Type 无意外 orphan/dead 区；list 的计数与预期网格角色一致。
- CFF 文件读入新会话（改并行节点数）后连通性一致、无需重新建。

## 注意

- 重叠网格后处理限制：体积分重复计数 solve cells；构造表面（plane/rake）上的面积分/力/力矩在重叠处有误差；直接在 boundary zones 和/或只在无重叠区做面积分才精确；积分误差随重叠区增大（`#L39202-#L39210`）。
- Overset Cell Type 整数值和其余显示/标记后处理选项见 [[Fluent重叠网格-设置后处理与连通性速查]]。

## 相关

- [[Fluent重叠网格-设置后处理与连通性速查]]
- [[Fluent重叠网格-拓扑约束与域连通性]]
- [[Ansys Fluent User's Guide]]
