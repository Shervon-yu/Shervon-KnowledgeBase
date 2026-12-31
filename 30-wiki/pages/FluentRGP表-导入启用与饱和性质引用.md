---
type: concept
title: FluentRGP表-导入启用与饱和性质引用
question: Fluent 的 Real Gas Property 表文件如何导入、创建 RGP 材料并设为密度/热物性，哪些相变模型可引用 RGP 饱和性质，有哪些优点？
description: 依据 §8.16.6，给出 RGP 表在预处理阶段生成、求解查表、二维 T-P 函数与 .rgp 文件、Create/update RGP material、Store in case file、rgp-table 与 rgp-table-sat 引用步骤及适用模型清单。
aliases: [RGP表, Real Gas Property, rgp-table, rgp-table-sat, 真实气体物性表]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.16.6
    lines: "#L53313-#L53390"
related: ["[[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]]", "[[Fluent组分相关密度与混合律-RGP物种压缩体积加权]]", "[[FluentUDRGM-限制与函数库编写编译加载流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentRGP表-导入启用与饱和性质引用

## 概述（§8.16.6.1，`#L53315-#L53322`）

Real Gas Property（RGP）表以温度、压力的函数提供热力学与输运物性；材料按真实流体处理，等效于立方 EOS 或 NIST 模型。亚临界时 RGP 表可含液、汽或两者数据；`.rgp` 为表格文件；支持二维（T、P 函数）表。与运行期执行 UDF 不同，RGP 在**预处理阶段**完成可能昂贵的物性计算并可处理计算错误，求解时查表、计算高效。

## 用 RGP 定义材料物性（§8.16.6.2，`#L53323-#L53358`）

1. **导入 RGP 表**（以表格格式读取文件，见手册 Tabular Format 读取节）。每个材料数据集按 access key 自动派生，名称出现在 Table File Manager 的 Tables 列表。
2. **自动建材料**：在 Table File Manager 选 RGP 表数据集 → Settings… → Table Settings 对话框勾 **Create/update RGP material** → OK；由此创建/更新同名材料并自动用 RGP 表设所有可用物性；对全部表重复。也可按常规方式建材料。
3. **嵌入 case**（便于后续会话或分享，代价是 case 变大）：勾 **Store in case file**。
4. OK 关闭 Table File Manager。
5. Create/Edit Materials 的 Density 下拉选 **rgp-table** → Edit… → 在 RGP Table Data Set 对话框选表；**Cp、Thermal Conductivity、Viscosity 自动设为 rgp-table** 并使用该数据集。

## 用 RGP 表定义饱和性质（§8.16.6.3，`#L53359-#L53390`）

在对应模型的饱和物性下拉选 **rgp-table-sat** → 在 RGP Table Saturation Data 对话框选饱和表 → OK。适用：

| 模型/用途 | 引用的饱和性质 |
|---|---|
| 空化模型（cavitation） | Vaporization Pressure |
| 蒸发-冷凝模型 | Saturation Temperature |
| 沸腾模型 | Saturation Temperature |
| 物种传质模型 | Raoult's law 的 Saturation Pressure |
| 相间作用力 | Surface Tension Coefficient（饱和条件下温度相关值） |
| DPM 液滴/颗粒蒸发 | Saturation Vapor Pressure |

## 边界提示

- 含 RGP 物种的可压缩多组分混合物，mixture 密度应选 compressible-volume-weighted（见 [[Fluent组分相关密度与混合律-RGP物种压缩体积加权]]）。
- 出处：[[Ansys Fluent User's Guide]] §8.16.6；模型选型见 [[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]]。
