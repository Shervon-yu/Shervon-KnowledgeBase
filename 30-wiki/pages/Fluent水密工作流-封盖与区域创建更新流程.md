---
type: concept
title: Fluent水密工作流-封盖与区域创建更新流程
question: Fluent 水密几何工作流中如何用 Enclose Fluid Regions 封盖开口，再经 Create Regions 与 Update Regions 得到正确的流体、固体和 dead 区域？
description: 依据 Fluent 2024 R2 用户指南 §3.9–§3.11，按顺序列出封盖类型选择、环形/倾斜开口处理、区域估算与自动流体判定、dead 区命名及 Update Regions 的类型批量修改与检查。
aliases: [Enclose Fluid Regions capping, Create Regions watertight, Update Regions, 水密工作流封盖, 死区创建]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.9–§3.11
    lines: "#L13018-#L13193"
related: ["[[Fluent水密工作流-几何描述与共享拓扑应用流程]]", "[[Fluent水密工作流-体网格生成与改进流程]]", "[[Fluent水密工作流-任务限制速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-封盖与区域创建更新流程

> 覆盖：《Ansys Fluent User's Guide》§3.9 Enclosing Fluid Regions（#L13018-#L13111）、§3.10 Creating Regions（#L13112-#L13151）、§3.11 Updating Regions（#L13152-#L13193）

## 目标与前提

目标：对固体模型几何的所有开口创建封盖（cap），随后计算/识别流体区域与 dead（void/pocket）区域，并可按需调整区域名称与类型（#L13020、#L13114、#L13154）。

前提：几何描述选择了仅固体、或同时含固体与流体/voids 的分支时，工作流才提供 capping 与 region 子任务（#L12826-#L12830）。对于 solid models，也可在区域确认后直接进入 Generate the Volume Mesh（#L13146）。

## 有序步骤 A：Enclose Fluid Regions（Capping）

| 步骤 | 操作 | 选项与注意 |
|:---:|:---|:---|
| 1 | 填 Name | 默认名随 Zone Type 改变（#L13022） |
| 2 | 选 Zone Type | velocity-inlet、pressure-outlet、pressure-inlet、pressure-far-field、mass-flow-inlet、outflow、symmetry、wall（#L13024-#L13042） |
| 3 | 选 Cap Type | single surface opening，或 annular opening（两表面）（#L13044） |
| 4 | Select By 与选择表面 | By label 或 zone；可用 Filter Text/通配符（#L13082-#L13088） |
| 5 | 可选 Advanced Options | Check Cap Self-Intersection?：检测 cap 是否与模型其他面相交，发现相交面会自动删除；为效率可设 No。Max Cap Edge Count Limit：限制 cap surface 可包含的边数（#L13090-#L13098） |
| 6 | 点 Create Cap(s) | 新 capping 对象出现在工作流与图形窗；一个面有多个孔而仅部分用于流体提取时，Fluent 会封所有孔，但只用提取流体区所需的开口（#L13100-#L13102） |
| 7 | 对其它 inlet/outlet 重复 | 直到所有开口都赋了类型并创建封盖；完成后进入下一任务（#L13106-#L13110） |

封盖选择判据：
- single surface opening 可包含同一表面上的多个 faces，也可选择多个彼此分离的表面共同组成一个 cap（#L13048-#L13062）。
- annular opening 用 labels 时，唯一合法选择是同一个 named selection 同时包含内、外两侧面（#L13064-#L13066）。
- 工作流不支持倾斜（tilted）环形面封盖；此时会生成两个 cap，相交的 cap 必须手动删除（#L13074）。
- 修改设置用 Revert and Edit → Update，或 Cancel（#L13104）。

## 有序步骤 B：Create Regions

| 步骤 | 操作 | 说明 |
|:---:|:---|:---|
| 1 | 填 Estimated Number of Fluid Regions | 可用默认值；系统可检测额外 regions，但只检测与 capping surfaces 相连的流体区（#L13116-#L13120） |
| 2 | 设 Do you want to retain dead region names? | No（默认，dead 区仍命名 dead0、dead1、dead2…）或 Yes（在 dead0、dead1… 前加原 dead region 名，通常来自相邻区域，如 dead0-fluid:1、dead1-fluid:2）（#L13132） |
| 3 | 点 Create Regions | 需要流体提取时显示新建流体区域；可 Edit → Update（#L13136-#L13140） |
| 4 | Draw Regions 显示并进入下一任务 | flow volume 生成后继续；solid models 可直接进入 Generate the Volume Mesh（#L13142-#L13146） |

区域成流体的判定（默认所有 bodies 为 solid regions，所有 voids 为 dead regions）（#L13122）：
1. 存在匹配 `*fluid*`、`*enclosure*` 或 `air*` 的 named selection（#L13124）；
2. 任何与 inlet 或 outlet 类型边界共享边界的 region 自动变为 fluid region（#L13126）；
3. 任何共享 internal 边界的 region 自动变为 fluid region（#L13128）。
Compute regions 的估计值以现有流体区为基础（#L13130）。

## 有序步骤 C：Update Regions（可选多次）

| 步骤 | 操作 | 说明 |
|:---:|:---|:---|
| 1 | （可选）Filter 表 | 按某一列过滤所有已定义 regions 与类型（#L13156-#L13158） |
| 2 | 改 Region Name | 双击原名输入新名；或多选后右键 Set Region Name（#L13160-#L13162） |
| 3 | 改 Region Type | 下拉选 fluid / solid / dead；多选可右键 Set Region Type 批量赋值（#L13166-#L13178） |
| 4 | （可选）Print Summary | 在控制台列出各类型区域的数量与类型（#L13180） |
| 5 | 显示检查 | Draw Regions 显示可用区域；多选后可右键 Draw Selections 一次显示多个（#L13182-#L13184） |
| 6 | 点 Update Regions | 之后可 Revert and Edit → Update，或 Cancel；完成后进入下一任务（#L13186-#L13192） |

## 完成判据与注意

- 成功判据：所有开口均被正确类型封盖；Create Regions 后已知流体区域与 dead 区域符合预期；Update Regions 后每区类型正确（#L13106、#L13140、#L13186）。
- dead 区域等同 void 或 pocket，不会传给 Fluent solver（#L13176）。
- 如果导入 CAD 含 body labels 且 Use Body Labels=Yes，Update Regions 表会并列显示 body label 名，但这些 label 名不可编辑（#L13164）。
- 倾斜环形开口会产生两个相交 cap，需要手动删除后再继续（#L13074）。

## 相关

- [[Fluent水密工作流-几何描述与共享拓扑应用流程]]：Describe Geometry 中决定是否进入 capping/regions 分支。
- [[Fluent水密工作流-体网格生成与改进流程]]：区域确认后的体网格生成。
- [[Fluent水密工作流-任务限制速查]]：整体工作流限制。
