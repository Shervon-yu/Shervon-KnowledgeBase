---
type: howto
title: Fluent传导管理器-壳体导热设置流程
question: 如何用 Conduction Manager 对话框批量设置或修改多个壁面的壳导热层，并导入导出 CSV 设置？
description: 依据 §16.2.5.4，Physics → Model Specific → Conduction Manager 可统一显示壁面、启停壳导热、设各层厚度/材料/发热率；载荷步骤为可选 Read CSV → 选壁面 Settings → 勾 Shell Conduction → 选 Primary Zone → 设层数及各层参数（每层厚度非零）→ OK → 可选 Write CSV；
aliases: [Conduction Manager, 传导管理器, Conduction Layers 对话框, 壳导热批量设置, delete-all-shells]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.5.4 Managing Conduction Walls
    lines: "#L64555-#L64613"
related:
  - "[[Fluent壳体导热-启用与层物理处理]]"
  - "[[Fluent壳体导热-限制条件速查]]"
  - "[[Fluent导热与对流传热求解设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent传导管理器-壳体导热设置流程

## 前提与定位

- Conduction Manager 可在单一对话框中对所有壁面管理、定义、显示多个导热区：显示任一壁面区、启/停某壁面的壳导热、定义导热壁或壳层的厚度/材料/发热率（`#L64557-#L64565`）。
- 仍可在单个 Wall 对话框启用壳导热并设参数；管理器只是把多壁面操作集中（`#L64567`）。
- 入口：`Physics → Model Specific → Conduction Manager...`（`#L64569`；原文此处 OCR 前缀显示为 1000/41000 等，实际路径以该项为准）。

## 步骤

1. （可选）若已有包含各壁面壳层设置的 CSV 文件，点击底部 `Read...` 读入；层和壁面很多时用 CSV 有用。可先用 `Write...` 生成带示例值的简化 CSV，再用电子表格修改；格式见 §44.2 Conduction Settings File Format（`#L64577-#L64581`）。
2. 选择要转为壳导热的壁面，点击 `Settings...`，打开 **Conduction Layers** 对话框（`#L64583`；图 16.11）。
3. 勾选 `Shell Conduction` 为所选壁面启用；若不勾选却指定厚度，该壁面按薄壁（一维导热）处理（`#L64589-#L64593`）。
4. 若选了多个壁面，可指定其中一个为 **Primary Zone**；其设置会复制给当前选中的其余壁面（`#L64597`）。
5. 指定**层数**，并逐层定义厚度、材料、发热率；发热率可用基于 `DEFINE_PROFILE` 宏的 UDF 定义（`#L64599`）。**每一层的厚度必须非零**（`#L64601-#L64603`）。
6. 点击 `OK` 保存所选壁面设置并关闭 Conduction Layers 对话框；启用壳导热的壁面会列在 `3d-conduction-shellwalls` 下（`#L64605-#L64607`）。
7. （可选）点击 `Write...` 把 Conduction Manager 中所有设置存为 CSV：可用电子表格编辑后再读回本算例或另一算例；用 UDF 定义发热率的壁面**不会写出**其信息（`#L64609`）。

## 关闭与相关操作

- 一键禁用所有壁面的壳导热（串行/并行均可用）：`define → boundary-conditions → modify-zones → delete-all-shells`（`#L64611-#L64613`）。
- 壳区可用 Patch 对话框初始化（§16.2.5.5，`Solution → Initialization Patch...`，`#L64615-#L64619`）；可用 `solve/set/lock-solid-temperature?` 锁定壳与固体区所有单元温度（§16.2.5.6，`#L64621-#L64623`）。

## 相关

- [[Fluent壳体导热-启用与层物理处理]]
- [[Fluent壳体导热-限制条件速查]]
- [[Fluent导热与对流传热求解设置流程]]
