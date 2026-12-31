---
type: concept
title: Fluent网格文件长度按米假定
question: Fluent 读入网格文件时把网格坐标的长度单位当作什么，读入后如何变成正确尺寸？
description: 依据用户指南 §4.2：Fluent 网格文件无长度单位记录，读入时一律把坐标数值按米解释；若建模单位不是米，须在计算前用 Scale 换算，且缩放会使已有数据失效。
aliases: [grid files in meters, Fluent网格长度单位, 网格文件单位假定]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.2
    lines: "#L34269-#L34272"
related: ["[[Fluent单位制强制口径]]", "[[Fluent网格变换-缩放平移旋转的生效时机与限制]]", "[[Fluent内建单位制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格文件长度按米假定

## 单点断言

**网格文件本身不保存长度单位信息，Fluent 读入网格时一律把坐标数值视为米。**（`#L34269-#L34272`）

## 依据与后果

- 原文：`Grid files do not contain information about the length unit`；读入时坐标数值按 **meters** 解释（`#L34269-#L34272`）。
- 因此用 mm、cm、in 等非米制坐标导出的网格读入后尺寸会差 10³/10⁻² 等量级；必须在计算前换算为米。
- 换算入口与字段见 [[Fluent网格变换-缩放平移旋转的生效时机与限制]]：Scale 对话框的 `Convert Units` 或 `Specify Scaling Factors`，缩放后 `Domain Extents` 显示为米。

## 边界

- 本页只断言网格文件长度的米假定；单位制总规则见 [[Fluent单位制强制口径]]，内建单位制见 [[Fluent内建单位制]]。
- 网格检查中的尺寸/质量判据本身不改变此假定；缩放须在初始化/计算前完成，否则已有数据失效（见 [[Fluent网格变换-缩放平移旋转的生效时机与限制]]）。

## 相关

- [[Fluent单位制强制口径]]
- [[Fluent网格变换-缩放平移旋转的生效时机与限制]]
- [[Ansys Fluent User's Guide]]
