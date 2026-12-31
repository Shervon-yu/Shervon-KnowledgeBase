---
type: concept
title: FluentPrism-ZoneBasedPrisms生成流程
question: 用 zone-specific 参数生成棱柱（Mesh → Prisms...）从检查边界到生成完毕的完整步骤与完成判据是什么？
description: 依据 §7.9.2：先查边界自由节点与高偏斜；Prisms 对话框选边界 zones，Growth 页设 Offset/Growth 方法、首层高度、增长参数与层数并预览；Direction 页核法向并选 Normal/Uniform；Improve/Project 按需设置，Apply 保存，可存网格后 Create，最后查最大面偏斜度。
aliases: [Prisms对话框流程, zone-specific棱柱, Create prisms步骤, Prism生成完成判据]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.9.2
    lines: "#L26169-#L26270"
related: ["[[FluentPrism-多Zone同时生长的层数规则]]", "[[FluentPrism-相邻Zone作为棱柱侧面的判据]]", "[[FluentPrism网格生成问题排查树]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPrism-ZoneBasedPrisms生成流程

> 覆盖：《Ansys Fluent User's Guide》§7.9.2（`#L26169-#L26270`）

## 适用场景与前提

用 zone-specific 参数生成棱柱：独立从 Mesh → Prisms... 进入，或在 Auto Mesh 中 Grow Prisms 选 zone-specific 再点 Set...（`#L26171-#L26179`）。

- 边界网格无自由节点、无高偏斜面（`#L26173`）。
- 读入旧版本创建的网格时，建议先用 `/mesh/prism/reset-parameters` 重置全部棱柱参数（`#L26181-#L26183`）。

## 操作步骤（`#L26185-#L26270`）

1. 在 **Boundary Zones** 列表选择要生长棱柱的边界 zones（`#L26175`）。
2. **Growth** 页：选 Offset Method 与 Growth Method；定义首层高度（First Height / First Aspect Ratio）；设增长参数（Slope、Rate 或 Exponent）与 Number of Layers（`#L26187-#L26201`）。
3. 按需点 Growth Options... 设 proximity detection、层分裂等；点 **Plot** 预览高度分布（`#L26203-#L26205`）。
4. **Direction** 页：核对生长方向法向（Ctrl+Shift+C 后 Ctrl+N 的 Color by Normal 可着色）；法向反了用 Orient Normals... 按材料点或对象法向工具纠正；生成 `_prisms` 前缀的基面 zone groups（`#L26209-#L26231`）。
5. 选方向确定方法：**Normal** 用变方向（适合曲面、计入曲率方向变化）或 **Uniform** 用常方向（适合平坦棱柱区）（`#L26233-#L26237`）。
6. 按需设 Improve 与 Project 页参数（投影邻区作侧面见互链页）（`#L26239`）。
7. 点 **Apply** 保存设置；可用 Diagnostics Tools 检查 Exposed Quads（`#L26241-#L26243`）。
8. 建议先保存网格（File → Write → Mesh），不满意可读回此网格改参数重生成（`#L26245-#L26253`）。
9. 点 **Create**：只生成棱柱 cell zone；若从 Auto Mesh 进入，点 Apply 关闭 Prisms 后先生成棱柱、再自动继续体网格（`#L26255-#L26259`）。
10. 在控制台查看最后一层生成时报告的**最大面偏斜度**；过高则读回步骤 8 的网格改参数重试（`#L26261-#L26267`）。后续金字塔/四面体依赖该棱柱新边界，新 zone 不应有高偏斜三角/四边形（`#L26263-#L26265`）。

## 完成判据与注意

- 完成：生成 `prism-cells-#` 等新 zones，最大面偏斜度可接受；若用作金字塔，需按互链页检查四边形长宽比。
- `prism-cap-#` 默认 wall，按需改类型（见命名页）；新 zone 处理见命名页（`#L26269`）。
- [[FluentPrism-生成的新Zone命名与默认类型]]
- [[FluentScopedPrisms-控件选项与限制速查]]
- [[FluentPrism-多Zone同时生长的层数规则]]
- [[FluentPrism网格生成问题排查树]]
