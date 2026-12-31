---
type: concept
title: Fluent区域补丁-Patch不改迭代计数与补丁对象
question: Fluent 的 Patch（区域补丁）能对哪些对象施加，速度和壳层温度的口径是什么，Patch 本身会改变迭代步数吗？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.9.2，Patch 可在初始化或计算之后修改选定单元区/register 的变量，支持常数、表达式、自定义场函数；速度可选绝对或相对单元区（默认相对），壳层仅可 patch 温度且各层同值；Patch 不影响迭代步数或时间步计数。
aliases: [Patch, Patching, 区域补丁, 场函数 patch, shell 温度 patch]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.9.2
    lines: "#L104984-#L105043"
related: ["[[Fluent标准初始化-初值来源与重置口径]]", "[[Fluent混合初始化-默认适用与多孔介质限制]]", "[[Fluent网格与求解模式切换限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent区域补丁-Patch不改迭代计数与补丁对象

## 单点断言

Patch（Patching）用于在初始化之后或计算过程中，对选定单元区（cell zones）与/或寄存器（registers）内的变量做局部赋值而不重算整个流场：值可为**常数**、**表达式（Fluent Expressions）**或**自定义场函数**；速度可指定绝对参考系或**相对单元区速度（默认相对）**；壳层区在 Zone 列表中显示为 `shell : <wall-name>`，**只能对壳层 patch 温度**，且同一值/场函数写入所有层；执行 Patch **不会改变迭代步数或时间步计数**（§36.9.2，`#L104984-#L105000`）。

## 依据

- **适用场景**：在求解前/后用某一变量的不同值初始化另一组单元；例如对燃烧计算先求冷态流场、再把高温产物 patch 到燃烧区以启动燃烧（`#L104986-#L104992`）。
- **步骤**（`#L104994-#L104998`）：
  1. 在 Variable 下拉框选要 patch 的变量；若模型含组分，点击 Species... 打开 Select Boundary Species 选边界组分。
  2. 在 Zones to Patch 列表选区域，或在 Registers to Patch 列表选寄存器；按住 Ctrl 多选或 Select All；Use Wildcards 可用通配符。
  3. 输入常数，或选 Expression 并点击 fx 按钮定义表达式；或启用 Use Field Function 并选已定义的自定义场函数。
  4. 若是速度，选参考系：绝对速度或相对单元区速度（默认相对）。
  5. 点击 Patch 执行；Patch 不改变迭代计数/时间步数。
- **寄存器**（§36.9.2.1，`#L105006-#L105008`）：用 cell register（按位置、体积、梯度、等值面等标记的单元集合）可对同一 zone 内不同单元 patch 不同值——先把单元划入 register 再分别 patch。
- **场函数**（§36.9.2.2，`#L105010-#L105012`）：通过 Custom Field Function Calculator 定义自定义场函数后，可 patch 非常数值；因先有场再 patch 其上的函数，允许按场函数给局部单元赋不同值（如组分质量分数）。
- **延后 Patching**（§36.9.2.3，`#L105040-#L105042`）：初始化后再 patch，仅改指定变量，其余流场保持原样、已算数据不丢失；因此可逐步修改设置（如先用一批 BC 计算冷态流场，再 patch 高温产物并切换燃烧模型/BC 继续）；相反，重新初始化会重置全部数据。
- **Workbench 自动更新**：Patch 不会在之后的自动更新中自动重新执行，除非把 `/solve/patch` 加入 Case Modification 标签页的 Original Settings 命令列表（§36.9.2，`#L105000`）。

## 适用范围与边界

- 必须先初始化整个流场，再对选定单元 patch（§36.9，`#L104914`）。
- 壳层区仅温度可 patch，且各层同值（`#L104998`）。
- 初始化会重置全部数据；要保留流场请用 patch（`#L105042`）。
- 对 UDS 默认初值 0 等需先赋值的变量，可在混合初始化后追加 patch（§36.11.2，`#L105174`）。

## 相关

- [[Fluent标准初始化-初值来源与重置口径]]
- [[Fluent混合初始化-默认适用与多孔介质限制]]
- [[Fluent网格与求解模式切换限制]]
