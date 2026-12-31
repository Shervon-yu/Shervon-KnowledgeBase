---
type: concept
title: FluentWrapping-几何恢复等级与分辨率因子
question: Wrapping 的 Geometry Recovery 有哪些等级、默认是什么？Resolution Factor 有何推荐值？曲面不对齐间隙要细到多少？
description: 依据 §7.7.1.3/§7.7.1.5：Geometry Recovery 取 Low 或 High，全部 face zones 默认 High；高恢复工业问题 Resolution Factor 推荐≥0.7；不与轴对齐的曲面间隙可能需细化到间隙厚度的 3–4 倍。
aliases: [Geometry Recovery, Resolution Factor 0.7, Wrapping间隙3到4倍, Low High]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7.1.3、§7.7.1.5
    lines: "#L24600-#L25135"
related: ["[[FluentWrapping-算法步骤与适用边界]]", "[[FluentWrapping-尺寸下限与孔洞薄缝规则]]", "[[FluentWrapping-FixHoles孔洞探测与修补选项]]"]
supersedes: []
updated: 2026-12-31
---

# FluentWrapping-几何恢复等级与分辨率因子

> 覆盖：《Ansys Fluent User's Guide》§7.7.1.3、§7.7.1.5（`#L24600-#L25135`）

## 查询对象与口径

| 项目 | 选项/取值 | 含义与注意 | 出处 |
|:--|:--|:--|:--|
| Geometry Recovery | Low | 恢复较粗糙，特征不保留，质量不如高端 CFD 所需 | `#L24812-#L24816` |
| Geometry Recovery | **High（默认作用于全部 face zones）** | 更好捕捉特征，表面网格质量高 | `#L24818-#L24820` |
| Resolution Factor | 工业规模 + High 时推荐 **≥ 0.7** | 不改尺寸函数而得到更细采样单元；0.7 是推荐下限非硬阈值，过小显著增网格量 | `#L24694`、`#L25044-#L25048` |
| 曲面薄间隙 | 相交近似需细到**间隙厚度的 3–4 倍更细** | 当间隙曲面不与笛卡尔轴对齐时，设全局/局部最小尺寸与 proximity cells per gap 要计入 | `#L24688-#L24692` |

## 设置与查看入口

- 右键 geometry/mesh 对象 → Wrap → Geometry Recovery Options... → Geometry Recovery 组 Apply；Ctrl+Shift+C 后 Ctrl+G 可按几何恢复着色（`#L24822-#L24830`）。
- 对象/face zone 属性可从底层继承；Change Zone Properties 也可设 low/high（`#L24092`）。
- Resolution Factor 可在 Fix Holes 中用于探测孔洞，见互链页。

## 边界

Low/High 与分辨率因子只影响采样与恢复质量，不改变输入几何；不可用其替代薄缝的尺寸细化解。
- [[FluentWrapping-算法步骤与适用边界]]
