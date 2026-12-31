---
type: concept
title: Fluent对象表面网格-Join与Intersect参数与限制
question: 对象表面网格 Join/Intersect 的 Angle、Tolerance、Skip Bad Joins、Parallel Angle 等关键参数的默认值是什么？
description: 依据 §7.4.4，Join/Intersect 默认 Angle 40°、相对 Tolerance 0.05；Skip Bad Joins 默认启用；Intersect 的 Parallel Angle 默认 5；只处理三角形面。
aliases: [Join Intersect 参数, Angle 40, Tolerance 0.05]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.4.4
    lines: "#L21626-#L22447"
related: ["[[Fluent对象表面网格-Join与Intersect的执行顺序与限制]]", "[[Fluent对象表面网格-两条建网工作流]]", "[[Fluent网格质量评价指标]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent对象表面网格-Join与Intersect参数与限制

> 覆盖：《Ansys Fluent User's Guide》§7.4.4（`#L21626-#L22447`）

## 查询对象与口径

对象级 **Join/Intersect** 对话框只处理**三角形面**（`#L22236`）。参数与缺省值如下（`#L22198-#L22208`、`#L22266-#L22268`）：

| 键/选项 | 缺省值或行为 |
|:--|:--|
| Angle | 默认 **40°**（连接用二面角判据） |
| Tolerance | 默认相对容差 **0.05**（局部三角形尺寸的 5%）；勾 Absolute Tolerance 后按几何长度单位给绝对值 |
| Skip Bad Joins | Join 时**默认启用**：检测到自相交或最小二面角小于给定值，则局部撤消该对连接 |
| Min. Dihedral Angle | Join 时需给定适当的最小二面角 |
| Ignore Parallel Faces | Intersect 时默认选中 |
| Parallel Angle | 默认 **5** |
| Separate | Intersect 时可启用：在交线边环处分离相交区域 |

## 边界

- Join 后会自动重划；可用 `/objects/join-intersect/controls/remesh-post-intersection? no` 关闭（`#L22150-#L22156`）。
- 四边形不支持 Join/Intersect；先 Merge 成单个 mesh object 再操作，规则见 [[Fluent对象表面网格-Join与Intersect的执行顺序与限制]]。
- [[Fluent对象表面网格-Sew与间隙厚度判别]]
- [[Fluent对象表面网格-Sew缝合流程与薄区选项]]
