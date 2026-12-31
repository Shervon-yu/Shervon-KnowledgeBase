---
type: concept
title: Fluent对象表面网格-Sew缝合流程与薄区选项
question: Sew 适合什么任务？在什么情况下需要使用薄区或挡板 slit 选项，启用后要检查什么？
description: 依据 §7.4.5，Sew 把不连通 mesh 对象缝合成协调三角表面并自动生成 _mesh_group 前缀面组；薄区恢复不足可用 include-thin-cut-edges-and-faces，挡板 slit 选项启用后须 merge-voids 检查。
aliases: [Sew 缝合, include-thin-cut-edges-and-faces, process-slits-as-baffles]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.4.5
    lines: "#L21626-#L22447"
related: ["[[Fluent对象表面网格-Sew与间隙厚度判别]]", "[[Fluent对象表面网格-两条建网工作流]]", "[[Fluent网格质量评价指标]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent对象表面网格-Sew缝合流程与薄区选项

> 覆盖：《Ansys Fluent User's Guide》§7.4.5（`#L21626-#L22447`）

## 操作定位与前提

**Sew** 是 mesh 对象的面对面连接操作：把不连通装配连成协调的三角表面网格，使体之间生成协调网格并得到拓扑验证的模型，同时适当重定向法向以便后续棱柱划分（`#L22390`）。

## 步骤与选项

1. 确认对象为 mesh object（已由 CFD Surface Mesh 或 wrapper 产生）；单个 mesh object 或只抽流体体时不需要 Sew（`#L22422`）。
2. 执行 Sew，将各体缝合；成功后自动创建以 `_mesh_group` 前缀命名的 face zone 组，供 improve、smooth 选择（`#L22418`）。
3. 检查连接质量；薄区（尖角、尾缘）恢复不足时启用 `/objects/sew/set/include-thin-cut-edges-and-faces`（`#L22428-#L22430`）。
4. 挡板近重叠面：可启用 `/objects/sew/set/process-slits-as-baffles?` 按挡板处理；启用后须用 `/objects/merge-voids` 检查并移除产生的 void/pocket（`#L22434-#L22444`）。

## 完成判据与边界

- 完成判据：表面协调连通、无自由边/空隙、拓扑验证通过、法向适于棱柱生长。
- 若需要缝合前移除小间隙/厚度，使用 Remove Gaps 而非 Sew，见 [[Fluent对象表面网格-Sew与间隙厚度判别]]。
