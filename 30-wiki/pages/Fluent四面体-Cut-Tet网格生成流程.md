---
type: concept
title: Fluent四面体-Cut-Tet网格生成流程
question: 从已有 CutCell 网格生成四面体、六面体核心或棱柱网格时，Cut-Tet 工作流的操作步骤与命令顺序是什么？
description: 依据 Fluent 2024 R2 用户指南 §7.14.6，按顺序列出 Cut-Tet 工作流七步：保形化边界、清体网格、三角化、节点度数换边、表面改进、生成体网格、提高质量，并保留命令及注意事项。
aliases: [Cut-Tet workflow, CutTet工作流, Fluent Cut-Tet, 切割四面体网格生成]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.14.6
    lines: "#L28351-#L28427"
related: ["[[Fluent四面体-自动初始化流程与失败判据]]", "[[Fluent网格质量评价指标]]", "[[Fluent四面体-网格生成失败排查树]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent四面体-Cut-Tet网格生成流程

> 覆盖：《Ansys Fluent User's Guide》§7.14.6 The Cut-Tet Workflow（`#L28351-#L28427`）

## 适用前提

Cut-Tet 工作流从一个**已生成且表面已三角化的 CutCell 网格**出发，最终可生成四面体、六面体核心（hexcore）或棱柱体网格（§7.14.6，`#L28351-#L28353`）。

## 七步有序操作

| 步骤 | 做什么 | 命令 / 操作 | 关键结果与注意 |
|:---:|:---|:---|:---|
| 1 | 使 CutCell 边界保形，去悬挂节点 | `/mesh/cutcell/modify/split-boundary cutcell-*` | 复制指定边界区并在副本上使边界保形；新区分区名加前缀 `split-`（`#L28357-#L28361`） |
| 2 | 清空体网格 | `/mesh/clear-mesh` | 仅保留边界网格（`#L28363-#L28365`） |
| 3 | 三角化分割后的边界区 | `/boundary/remesh/triangulate split-* , yes` | `split-*` 边界区被对应三角化边界区替换（`#L28367-#L28371`） |
| 4 | 按节点度数换边改进边界网格 | `/boundary/improve/degree-swap` | 对节点度数不等于 6 的节点换边；**不要紧接着做** `/boundary/improve/swap`，否则恢复原度数配置（`#L28373-#L28383`） |
| 5 | 进一步提高三角化边界网格质量 | 三选一：wrapper 光顺、质量/光顺/换边、带尺寸函数的表面重划 | 见下节（`#L28385-#L28417`） |
| 6 | 生成四面体 / 六面体核心 / 棱柱网格 | 对应体网格工具或 `Auto Mesh` | 要用 CutCell 尺寸函数生成四面体时，先执行 `(tgsetvar! 'impose/cell-size-method 4)`；可按需合并死区（`#L28419-#L28425`） |
| 7 | 提高体网格质量 | 网格改进工具 | 可选节点移动、空腔重划等（`#L28427` 指向 Improving the Mesh） |

## 第 5 步的三种边界改进分支

1. **Wrapper 光顺**：把三角化边界网格类型改为 wrapper，再用 wrapper 后改进选项（`#L28387-#L28391`）。前提是生成 CutCell 网格时保留了原始几何，因为后改进的重投影需要它（`#L28393-#L28395`）。
2. **常规边界改进**：按边界网格质量改进、光顺和换边（`#L28397`）。
3. **带尺寸函数的表面重划**（`#L28399-#L28417`）：
   - 从三角化边界网格提取边；
   - 用 Scheme 命令 `(ti-refine-edge-threads-by-sf (get-edge-zones-of-filter 'split-*))` 分割大于尺寸函数定义的边；
   - 用 `(ti-remesh-multiple-threads (get-face-zones-of-filter 'split-*) #f #t "none" #t)` 多面一次重划；
   - 合并重划后边界区上的重复节点。

## 边界与注意

- 步骤 1 的 `split-*` 是对副本操作，原始区和副本并存；后续步骤 3、5 使用 `split-*` 选择三角化后的边界区（`#L28359-#L28369`）。
- 步骤 4 后不要立即 swap，否则回到原度数配置（`#L28381-#L28383`）。
- 步骤 5c 依赖为 CutCell 网格定义的尺寸函数；也可在提取边区的网格上添加尺寸函数以改进质量（`#L28413-#L28415`）。
- 第 6 步仅规定如何生成体网格与使用尺寸函数的开关，各类体网格的具体参数不在本流程页展开（`#L28419-#L28423`）。

## 相关

- [[Fluent四面体-自动初始化流程与失败判据]]：常规四面体初始化与细化流程。
- [[Fluent四面体-网格生成失败排查树]]：生成失败时的表面网格排查分支。
- [[Fluent网格质量评价指标]]：改进前后的质量度量。
- [[Ansys Fluent User's Guide]]：本书台账。
