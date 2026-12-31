---
type: concept
title: FluentWrapping-FixHoles孔洞探测与修补选项
question: Fix Holes 在什么时机使用？对话框里 Resolution Factor、Wetted Holes、Next、Patch、Patch All 各做什么？
description: 依据 §7.7.1：细化区域或增加尺寸函数使最小尺寸减小后，Fix Holes 可自动探测已有几何/网格对象中的孔洞；可查看 Wetted Holes 计数、逐孔 Next、Patch/Patch All，自动修补不可用时改用手动闭合。
aliases: [Fix Holes, Wetted Holes, Patch All, 孔洞修补]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7.1
    lines: "#L24834-#L24960"
related: ["[[FluentWrapping-尺寸下限与孔洞薄缝规则]]", "[[FluentWrapping-几何恢复等级与分辨率因子]]"]
supersedes: []
updated: 2026-12-31
---

# FluentWrapping-FixHoles孔洞探测与修补选项

> 覆盖：《Ansys Fluent User's Guide》§7.7.1（`#L24834-#L24960`）

## 查询对象与口径

Wrapping 的 Fix Holes 工具用于在细化后探测并修补输入对象中的孔洞（`#L24834-#L24960`）。

| 控件/显示 | 作用 |
|:--|:--|
| Resolution Factor | 当孔洞最小尺寸大于 size field 最小尺寸时，可在不改尺寸函数的前提下帮助找出孔洞（`#L24848` 附近） |
| Wetted Holes 计数 | 显示探测到的湿/可湿润孔洞数量，供判断是否有孔 |
| Next | 逐孔定位查看 |
| Patch / Patch All | 修补当前孔或全部可修补孔 |
| Selected Holes / Create Patch | 自动修补不可用时改用手动选择或 Create Patch 组闭合（`#L24956-#L24958`） |

## 何时使用与边界

- 触发时机：已细化区域或新增 size function 使最小尺寸变小，原先不显眼的孔洞需要在新分辨率下被探测（`#L24834`）。
- 自动修补并非总能使用，取决于孔缘与尺寸场（`#L24956-#L24958`）。
- 本页不列源文未展开的按钮级全部选项；以对话框实际显示为准。
- [[FluentWrapping-算法步骤与适用边界]]
