---
type: concept
title: Fluent对象表面网格-Sew与间隙厚度判别
question: Remove Gaps 对话框中，间隙（gap）与厚度（thickness）按什么区分？厚度移除做了什么？
description: 依据 §7.4.5.3，间隙两侧面法向相向、厚度两侧面法向相背；厚度移除将相近表面投影到中面并先分离后合并对象 face zones，可能影响质量，建议先保存。
aliases: [Sew, Remove Gaps, 间隙与厚度判别]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.4.5
    lines: "#L21626-#L22447"
related: ["[[Fluent对象表面网格-Sew缝合流程与薄区选项]]", "[[Fluent对象表面网格-Join与Intersect的执行顺序与限制]]", "[[Fluent对象表面网格-两条建网工作流]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent对象表面网格-Sew与间隙厚度判别

> 覆盖：《Ansys Fluent User's Guide》§7.4.5（`#L21626-#L22447`）

## 单点断言

在 Mesh 对象的 Remove Gaps 对话框中：**间隙**两侧面的法向**相向**，**厚度**两侧面的法向**相背**；厚度移除是把相近表面投影到中面，对象 face zones 先分离、投影后再合并。

## 依据

- 法向朝向是区分 gap 与 thickness 的判据（`#L22350-#L22352`）。
- 移除厚度（Remove Thickness In Objects）需要 Max. Gap Distance、Percentage Margin、Critical Angle、特征边提取选项与 Extract Angle；因涉及 face zones 分离再合并、可能降低质量，**建议先保存网格**（`#L22362-#L22378`）。
- 间隙与厚度是两个不同 Operation；误用会把本应保留的壁厚当间隙删掉或反之（`#L22360`）。

## 边界

- 仅适用于 mesh 对象的 Remove Gaps；Sew 与薄区/挡板选项见 [[Fluent对象表面网格-Sew缝合流程与薄区选项]]。
- 与 §7.6 边界网格 Faceted Stitch 等工具不在同一层级。
- [[Fluent对象表面网格-Join与Intersect参数与限制]]
