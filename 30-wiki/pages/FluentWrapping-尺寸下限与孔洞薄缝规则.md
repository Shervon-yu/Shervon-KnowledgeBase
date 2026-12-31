---
type: concept
title: FluentWrapping-尺寸下限与孔洞薄缝规则
question: Wrapping 对尺寸解析、输入几何畸变与大孔洞有哪些硬性约束？各自失败时如何处置？
description: 依据 §7.7.1：最小尺寸解析失败会报错，须调尺寸并重算尺寸场；输入畸变（孔、间隙）尺寸必须小于 Wrapper 笛卡尔单元尺寸；初始大孔洞必须填补，否则包装时被忽略。
aliases: [Wrapping硬约束, 尺寸解析失败, 大孔洞忽略, 薄缝细化]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7.1
    lines: "#L24600-#L25135"
related: ["[[FluentWrapping-算法步骤与适用边界]]", "[[FluentWrapping-几何恢复等级与分辨率因子]]", "[[FluentWrapping-FixHoles孔洞探测与修补选项]]"]
supersedes: []
updated: 2026-12-31
---

# FluentWrapping-尺寸下限与孔洞薄缝规则

> 覆盖：《Ansys Fluent User's Guide》§7.7.1（`#L24600-#L25135`）

## 单点断言

Wrapping 成功的前提是尺寸场可解析且输入缺陷尺寸小于包裹笛卡尔单元；否则报错、孔洞被忽略或薄缝解析不足（`#L24684-#L24696`）。

## 依据与处置

| 硬约束/症状 | 规则 | 处置 |
|:--|:--|:--|
| 尺寸解析 | 全局/尺寸场最小尺寸无法解析时 Wrapping 直接报错（`#L24684-#L24686`） | 调整尺寸、提高最小尺寸并重算 size field 后再包装 |
| 几何畸变 | 输入中的孔、间隙等畸变尺寸必须**小于 wrapper 创建的笛卡尔单元尺寸**（`#L24696`） | 修复/加密到畸变小于单元尺寸 |
| 初始大孔洞 | 大孔洞在包装时被忽略，生成的面不会覆盖它（`#L24696`） | 包装前先填补；或用 Fix Holes 探测修补 |
| 薄间隙 | 阶梯笛卡尔网格需更细单元（`#L24688`） | 曲而非轴对齐间隙细到厚度 3–4 倍以上 |

## 边界

- 孔洞可探测不代表都能自动修补；可改用 Selected Holes 或 Create Patch 手动闭合（`#L24956-#L24958`）。
- 大孔洞被忽略会让流体域边界错误闭合，体网格虽成功但几何不对。
- [[FluentWrapping-FixHoles孔洞探测与修补选项]]
- [[FluentWrapping-几何恢复等级与分辨率因子]]
- [[FluentWrapping-算法步骤与适用边界]]
