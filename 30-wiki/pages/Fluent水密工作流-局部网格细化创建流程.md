---
type: concept
title: Fluent水密工作流-局部网格细化创建流程
question: Fluent 水密几何工作流中 Modify Mesh Refinement 与 Create Local Refinement Regions 如何操作，局部细化区域用什么参数定义？
description: 依据 Fluent 2024 R2 用户指南 §3.25–§3.26，列出 Modify Mesh Refinement 的 Operation、Target Mesh Size 与特征角设置，以及 Create Local Refinement Regions 的 Box、Offset Surface、坐标定义、延伸比、尾迹增长因子与自动生成尺寸示例。
aliases: [Modify Mesh Refinement, Create Local Refinement Regions, local refinement region, 局部细化区域, 水密细化控制]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.25
    lines: "#L14632-#L14667"
  - book: Ansys Fluent User's Guide
    section: §3.26
    lines: "#L14668-#L14773"
related: ["[[Fluent水密工作流-表面网格生成流程]]", "[[Fluent水密工作流-几何与局部尺寸导入流程]]", "[[Fluent水密工作流-任务限制速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-局部网格细化创建流程

> 覆盖：《Ansys Fluent User's Guide》§3.25 Modifying Mesh Refinement（#L14632-#L14667）、§3.26 Creating Local Refinement Regions（#L14668-#L14773）

## 目标与前提

目标：对已有表面网格增加/修改局部细化控制（§3.25），或在几何没有现成 refinement region/BOI 时手动创建封闭的局部细化区域体（§3.26）。

前提与边界：Modify Mesh Refinement 以**现有网格**而非几何为细化基准，几何本身未捕捉好的特征无法靠它改善（#L12154）。不推荐用本任务做局部 coarsen（尤其曲面），需要粗化时改用 Add Local Sizing（#L14634）。Create Local Refinement Regions 适用于体区域需要细化但几何没有完整定义的 refinement region 或 BOI 的情况（#L14670）。

## 流程 A：Modify Mesh Refinement（§3.25）

| 步骤 | 操作 | 选项与说明 |
|:---:|:---|:---|
| 1 | 选 Operation(s) | Add：仅加入网格细化控制，在该任务完成并更新时再重划；Add & Remesh：加入控制并同时执行重划（#L14638-#L14640） |
| 2 | 填 Name 或默认名 | 默认名 `labelsize_1`（#L14644） |
| 3 | 填 Target Mesh Size | 目标面网格尺寸（#L14646） |
| 4 | 选 Select By 与目标对象 | By label 或 zone；可用 Filter Text/通配符（#L14648-#L14654） |
| 5 | （可选）Advanced Options | Remesh Feature Min Angle（重划保留特征最小角）、Remesh Feature Max Angle（最大角）、Remesh Corner Angle（角点角）（#L14656-#L14662） |
| 6 | 点 Modify Mesh Refinement | 新的网格细化设置生效并可见；可 Revert and Edit → Update 或 Cancel（#L14664-#L14666） |

规则：Add & Remesh 时，若只选择一个 label，不会创建额外 labels；否则会创建一个新 label，代表所选的 zones/labels（#L14642）。

## 流程 B：Create Local Refinement Regions（§3.26）

| 步骤 | 操作 | 选项与说明 |
|:---:|:---|:---|
| 1 | 选 Type | Box（包围盒）或 Offset Surface（由已有选中对象/zone 表面偏移形成细化区；须选择封闭体）（#L14680-#L14682） |
| 2 | 填 Name 或默认名 | 默认 `local-refinement-1`（#L14684） |
| 3 | 若 Type=Box，选 Coordinate Specification Method | Ratio relative to geometry size（按所选对象/zone 相对尺寸定义）或 Directly specify coordinates（直接坐标，无需选对象）（#L14686-#L14690） |
| 4 | 填 Mesh Size | 细化区域的目标网格尺寸（#L14692） |
| 5 | 选 Select By 与对象/zone | By label 或 zone；可用 Filter Text/通配符（#L14694-#L14700） |
| 6 | 定义包围盒范围（Box） | 选好对象后，通过包围盒定义细化区范围（#L14702） |
| 7 | 填额外参数（见下表） | 按 Type 而定（#L14704-#L14738） |
| 8 | 点 Create Local Refinement Regions | 进入下一任务；可 Revert and Edit → Update 或 Cancel（#L14770-#L14772） |

## 细化区域参数键

| 参数 | 取值 / 默认与行为 |
|:---|:---|
| Box Parameters（Ratio 模式） | min/max extension ratios（X、Y、Z）；默认把所选对象/zone 的包围盒在各方向扩展相当于几何总单尺度（total singular length）的因子；修改后图形显示随之变化（#L14710） |
| Box Parameters（Direct 模式） | min/max extension distance（X、Y、Z）；默认值对应前述 ratios，可改成更合适值（#L14718） |
| Flow Direction | Offset Surface 时使用；决定尾迹方向，尾迹位于所选几何对象的下游（#L14722） |
| Flip | 流方向相反时翻转（#L14724） |
| Defeaturing Size | 默认值；对所选对象做包裹，得到粗糙外形（#L14728） |
| Total Thickness | 默认值；粗糙形状从对象向外偏移的距离（#L14730） |
| Boundary Layer Levels | 默认值；决定创建的 offset surfaces 数量（#L14732） |
| Wake Growth Factor | 默认值；每个缩放后的 offset 表面沿尾迹方向相对前一层放大的因子（#L14734） |
| Cross Wake Growth Factor | 默认值；每个缩放 offset 在横尾迹方向相对前一层放大的因子（#L14736） |
| Wake Levels | 默认值；粗糙外形同时在尾迹与横尾迹方向缩放，决定创建多少个缩放 offset（#L14738） |

## 自动生成尺寸示例（Offset Surface）

原书以汽车几何为例：底面（车表）最大尺寸 8 mm，Boundary Layer Levels=2、Wake Levels=4 时自动生成以下控制（#L14742-#L14752）：

| 名称 | Size Function | Max Size |
|:---|:---|:---:|
| name | soft | 8 |
| name-1 | boi | 16 |
| name-2 | boi | 32 |
| name-wake-1 | boi | 64 |
| name-wake-2 | boi | 128 |
| name-wake-3 | boi | 256 |
| name-wake-4 | boi | 512 |

工作流用赋予的尺寸创建 wrapper，再由 wrapper 在所选对象周围创建细化区域 bodies（#L14740）。

## 完成判据与注意

- Modify Mesh Refinement：点 Modify Mesh Refinement 后新增控制生效、可见（Add & Remesh 时同时重划）；可 Revert and Edit → Update 或 Cancel（#L14664-#L14666）。
- Create Local Refinement Regions：点 Create Local Refinement Regions 后完成并进入下一任务（#L14770）。
- Offset Surface 必须选择封闭体才能正确偏移（#L14682）；Box 可通过选择对象后自动生成包围盒，也可直接输入坐标（#L14686-#L14690）。
- 更多 BOI 一般规则见 §3.4 与原文 p592（#L14770）。

## 相关

- [[Fluent水密工作流-表面网格生成流程]]：Remove Steps、自动重网格与表面网格质量。
- [[Fluent水密工作流-几何与局部尺寸导入流程]]：Add Local Sizing 中 BOI 的规则。
- [[Fluent水密工作流-任务限制速查]]：局部细化的限制索引。
