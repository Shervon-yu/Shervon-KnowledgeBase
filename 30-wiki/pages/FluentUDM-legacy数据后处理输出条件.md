---
type: concept
title: FluentUDM-legacy数据后处理输出条件
question: Fluent 以 legacy .dat 写数据时，用户自定义内存 UDM 要如何设置才能在 CFD-Post 中后处理？
description: 依据 §52.2.131：legacy .dat 写数据时必须在 Data File Quantities 对话框勾选 UDM 量才能在 CFD-Post 中后处理；替代方案是导出所需量为 .cdat，可确保全部 UDM 量可供 CFD-Post 后处理。
aliases: [UDM, User-Defined Memory, Data File Quantities, legacy .dat, cdat]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.131（User-Defined Memory）
    lines: "#L169156-#L169166"
related:
  - "[[Fluent数据文件不保存派生场变量]]"
  - "[[FluentUDF与表达式已知限制]]"
  - "[[FluentWorkbench集成与外部耦合限制]]"
  - "[[Fluent参数化与自定义任务页-右键分支入口速查]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentUDM-legacy数据后处理输出条件

《Ansys Fluent User's Guide》§52.2.131（#L169164-#L169166）说明 legacy `.dat` 写出数据时，User-Defined Memory（UDM）要进入 CFD-Post 后处理必须满足的输出条件。

## 定义

- **UDM（User-Defined Memory）**：供用户自定义存储变量使用的内存，由该对话框分配（§52.2.131 #L169142）。
- **Zone-Based Memory Allocation**：只在指定区域而非整个计算域分配该内存（#L169156-#L169158）。
- **legacy `.dat`**：与 CFF `.dat.h5` 相对的旧数据文件格式；此处只讨论写这种格式时的 UDM 后处理。

## 判据 / 计算

| 路径 | 必须满足的条件 / 结果 | 来源 |
|:---|:---|:---|
| **legacy `.dat` 后处理** | 写 legacy 格式数据文件时，必须在 **Data File Quantities** 对话框中选中 UDM 量，才能在 CFD-Post 中后处理这些 UDM 量 | §52.2.131 #L169166 |
| **`.cdat` 替代路径** | 把所需量导出为 `.cdat` 文件；手册称这可确保**全部 UDM 量**都可供 CFD-Post 后处理 | §52.2.131 #L169166 |

**判定顺序**：若工作流是“写 legacy `.dat` → 用 CFD-Post 读 UDM”，则输出前要到 Data File Quantities 选中 UDM 量；如果改为导出所需量为 `.cdat`，按手册该替代路径可让全部 UDM 量可供 CFD-Post 后处理（#L169166）。

## 适用范围与边界

- 上述“必须选中 UDM”条件明确限定于 **writing data files in legacy format (.dat files)**（§52.2.131 #L169166）。
- 手册此段没有说明 CFF `.dat.h5` 写数据是否自动包含 UDM，本页不把 legacy 的勾选要求外推为 CFF 的行为，也不声称 CFF 一定不需要选择。
- Zone-Based Memory Allocation 只影响 UDM 内存在哪些区域分配（#L169156-#L169158），与是否导出到后处理文件是两个问题；未分配到某区域的 UDM 不能由该设置凭空获得。
- `.cdat` 是手册给出的替代导出路径；其格式细节与跨版本兼容限制见相关页，不在此展开。

## 相关

- [[Fluent数据文件不保存派生场变量]]：数据文件与后处理输出中派生量的口径边界。
- [[FluentUDF与表达式已知限制]]：UDF 与 CFF/后处理相关的已知限制。
- [[FluentWorkbench集成与外部耦合限制]]：`.cdat` 后处理在 Workbench 中的兼容注意。
- [[Fluent参数化与自定义任务页-右键分支入口速查]]：Parameters and Customization 任务页的右键分支集合（含 User-Defined Memory 入口）。
- [[Ansys Fluent User's Guide]]
