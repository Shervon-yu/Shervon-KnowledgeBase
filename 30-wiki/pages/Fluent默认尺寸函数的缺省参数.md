---
type: concept
title: Fluent默认尺寸函数的缺省参数
question: 使用 Create Defaults 创建默认尺寸函数时，四类函数各自的类型、角度和 Cells per Gap 缺省值是什么？
description: 依据 §7.2.1，Create Defaults 为边/面分别建曲率与邻近四类默认尺寸函数：曲率法向角默认 18°，邻近 Cells per Gap 默认 3，类型为软，重复执行只更新已有默认函数。
aliases: [Create Defaults, 默认尺寸函数, default size functions]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.1
    lines: "#L20864-#L20878"
related: ["[[Fluent尺寸函数-曲率与法向角]]", "[[Fluent尺寸函数-邻近间隙与面邻近选项]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent默认尺寸函数的缺省参数

> 覆盖：《Ansys Fluent User's Guide》§7.2.1（`#L20864-#L20878`）

## 查询对象与口径

**Create Defaults** 按钮一次生成四条默认尺寸函数：边、面 × 曲率、邻近；全部为 **Soft** 类型（`#L20864-#L20878`）。

| 默认函数 | 作用对象 | 关键参数默认值 |
|:--|:--|:--|
| Curvature（边） | edge zones | Normal Angle **18°** |
| Curvature（面） | face zones | Normal Angle **18°** |
| Proximity（边） | edge zones | Cells per Gap **3** |
| Proximity（面） | face zones | Cells per Gap **3** |

## 使用口径

- 可重复点击 Create Defaults：只更新已存在的默认函数（保留用户改动前先生成默认项再编辑）。
- 应先设好全局尺寸控制再创建默认函数，使函数默认值自动落在合理范围。

## 边界

- 四条默认函数均为软尺寸；若需强制局部尺寸，改为 Hard，优先级见 [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]。

## 相关

- [[Fluent尺寸函数-曲率与法向角]]
- [[Fluent尺寸函数-邻近间隙与面邻近选项]]
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]
- [[Fluent尺寸场-计算后的锁定与缩放周期滤镜]]
