---
type: concept
title: Fluent金字塔过渡层-生成选项与新Zone命名
question: Pyramid 生成用哪种 Options 方法、高度如何设？生成的 pyramid-cells、cap、side 各如何命名？常见问题有哪些？
description: 依据 §7.8.4：Options 默认 skewness、高度由 Offset Scaling 定；新 zone 命名 pyramid-cells-n、base-zone-pyramid-cap:n、base-zone-pyramid-side:n；长错侧、长宽比过高、尺寸骤变与相交各有对应处置。
aliases: [Pyramid Options, Offset Scaling, pyramid-cap命名, 金字塔新zone]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.8.4
    lines: "#L25538-#L25672"
related: ["[[Fluent金字塔过渡层-高长宽比四边形须先重建]]", "[[Fluent金字塔过渡层-pyramid-side不得纳入四面体域]]", "[[Fluent网格质量评价指标]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent金字塔过渡层-生成选项与新Zone命名

> 覆盖：《Ansys Fluent User's Guide》§7.8.4（`#L25538-#L25672`）

## 查询对象与口径

生成金字塔需指定：生长金字塔的边界、确定顶点的方法、金字塔高度（`#L25550`）。

| 项目 | 取值/命名 | 说明 | 出处 |
|:--|:--|:--|:--|
| Options 方法 | **skewness（默认）**，适合多数情况 | 基于偏斜度的方法会利用已有三角面避免相交 | `#L25584`、`#L25656` |
| 高度设定 | **Offset Scaling** | 控制金字塔高度 | `#L25584-#L25586` |
| 单元区 | `pyramid-cells-n` | 含金字塔单元 | `#L25614-#L25626` |
| 金字塔三角顶面（cap） | `base-zone-pyramid-cap:n` | 如 wall-4 生成 → `wall-4-pyramid-cap-9` | 同上 |
| 金字塔侧面（side） | `base-zone-pyramid-side:n` | 如 wall-3 的三角面生成 → `wall-3-pyramid-side-6` | 同上 |

## 生成后的检查与处置速查

| 检查项 | 处置 |
|:--|:--|
| 底面四边形 zone 类型 | 建完后四边形的原类型不再适用，改为适当类型（`#L25592-#L25598`） |
| Quad 不在 Boundary Zones 列表 | `/boundary/resetelement-type` 重置类型（`#L25580-#L25582`） |
| 金字塔长错侧 | 删新建 pyramid zones → Flip Normals → 重建（`#L25602-#L25610`） |
| 长宽比远大于 10 | 先重建四边形面或改缓棱柱增长（`#L25568-#L25572`） |
| 凹角刺穿 | 提分辨率/改策略/分 zone 后三角化（`#L25650-#L25658`） |
| 金字塔侧面纳入待划域 | 不得纳入，否则四面体失败（`#L25630`） |

## 边界

- “skewness 默认”指 Base Method 的 Options；Rapid Octree 的 ortho skew 是体网格质量评价，两者无关。
- [[Fluent金字塔过渡层-pyramid-side不得纳入四面体域]]
- [[Fluent金字塔过渡层-高长宽比四边形须先重建]]
