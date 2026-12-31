---
type: concept
title: Fluent对象表面网格-两条建网工作流
question: 把不连通的 CAD 装配变成协调连通的表面网格，Wrapper 与 Join/Intersect 两条工作流分别适用于什么任务？
description: 依据 §7.4.1，两条对象表面网格路线：Wrapper 面向单一流体体（CAD Faceting 导入 geometry objects）；Join/Intersect 面向复杂拓扑如 CHT（CFD Surface Mesh 导入 mesh objects）。
aliases: [Wrapper 工作流, Join Intersect 工作流, object surface meshing workflow]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.4.1
    lines: "#L21626-#L22447"
related: ["[[Fluent对象表面网格-Join与Intersect的执行顺序与限制]]", "[[FluentWrapping-算法步骤与适用边界]]", "[[Fluent对象体网格-不支持的操作与限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent对象表面网格-两条建网工作流

> 覆盖：《Ansys Fluent User's Guide》§7.4.1（`#L21626-#L22447`）

## 选择任务与约束

两条工作流的目标都是把不连通装配处理为协调连通的表面网格，再进入对象体网格；选择取决于流体体数量与拓扑（`#L21650-#L21738`）。

| 准则 | Wrapper 工作流 | Join/Intersect 工作流 |
|:--|:--|:--|
| 适用拓扑 | 单一流体体 | 复杂拓扑，如共轭传热 CHT |
| CAD 导入方式 | CAD Faceting → geometry objects | CFD Surface Mesh → mesh objects |
| 主路径 | 尺寸与尺寸场 → 材料点 → 查修几何（尤其间隙）→ 周期 → Wrap → 查网格并改进 | 查连通性与几何 → Merge 成单对象 → Join/Intersect 连接全部体 →（可选）重划 → 周期 → 查质量 |
| 关键前提 | 材料点与足够尺寸函数 | 三角形面；先合并为单个 mesh object |

## 推荐分支与检查

- **已在 DesignModeler/SpaceClaim 中用 Share Topology 连接好的装配**：可直接用 One object per file + CFD Surface Mesh 导入，无需再做连接（`#L21704`）。
- Join/Intersect 路线仅在勾选 Remesh 时才需要先算尺寸场（`#L21722-#L21726`）。
- 两条路线都要求模型尺度合适，全局最小尺寸至少 0.01（`#L21634`）；表面网格合格后才进入体网格。
- [[FluentCAD-FMDB命名规则]]
