---
type: concept
title: Fluent legacy附加量-Data File Quantities设置
question: 以 legacy 格式写 data 文件时，除默认标准量外如何追加派生量供 CFD-Post 等第三方后处理使用，又有哪些坑？
description: 说明 legacy data 默认只含标准量、CFD-Post 等可能需要以特定形式表示的附加量；步骤为读 case、初始化、File→Data File Quantities 选 Additional Quantities、保存 legacy case 带着该设置、计算并保存 legacy data（可分步或自动保存）；
aliases: [Fluent Data File Quantities, Fluent legacy附加量, Fluent CFD-Post data quantities, Fluent数据文件附加量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.24 Setting Data File Quantities
    lines: "#L34059-#L34100"
related:
  - "[[Fluent文件格式-CFF与legacy读写规则]]"
  - "[[Fluent后处理导出-一般限制与节点力口径]]"
  - "[[Fluent后处理数据导出-各格式选项与限制]]"
  - "[[Fluent联动导出-CFD-Post与EnSight并行]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent legacy附加量-Data File Quantities设置

> 覆盖：《Ansys Fluent User's Guide》§3.24（#L34059-#L34100）。页型：P-02 操作流程页。

## 目标与前提

以 legacy 格式写出的 data 文件**默认只包含标准量**（standard computed quantities），这些量足以在 Fluent 内做后处理或重启计算；但 CFD-Post 等第三方后处理器可能还需要一些**以特定形式表示的派生量**（additional quantities），需要在写 data 前显式选入（《Ansys Fluent User's Guide》§3.24，#L34059-#L34061）。


## 有序步骤
### 提示与限制

- 若目的是把数据交给 EnSight 后处理，应导出 **EnSight Case Gold** 或使用 **CFF-Post**，不要依赖带附加量的 legacy data 文件（#L34065-#L34065）。格式选择见 [[Fluent后处理数据导出-各格式选项与限制]]。
- CFD-Post 能读的部分标准量也列在附加量表里；若某个标准量在附加量列表中存在对应项，**应选择附加量项**，因为 CFD-Post 要求该派生量以特定形式写入（#L34065-#L34065）。
- 并非所有附加量在 CFD-Post 中都可用；原书举例 **Mach number 不在 CFD-Post 中用作场变量**（原文 “Mach number is not available as a field variable in CFD-Post, for example”，#L34067-#L34067）。实际交付前应在目标版本 CFD-Post 中核对可用变量。


### 操作步骤（§3.24）

| 步骤 | 操作 | 出处 |
|:---|:---|:---|
| 1 | 读入已有 case（`File → Read → Case...`） | #L34071-#L34071 |
| 2 | 初始化流场：在 Solution Initialization 任务页执行初始化（初始化会算出所选附加量依赖的量；未初始化直接保存时这些量可能为空） | #L34073-#L34073 |
| 3 | 打开 `File → Data File Quantities...`（图 3.21 界面截图不引） | #L34075-#L34079 |
| 3a | 对话框中 **Standard Quantities** 列出默认保存量，不能取消选择 | #L34081-#L34083 |
| 3b | 从 **Additional Quantities** 列表选择要额外写出的派生量 | #L34083-#L34085 |
| 3c | 点 `OK` | #L34087-#L34087 |
| 4 | 保存 legacy case 文件（例如 `File → Write → Case...` 写 `.cas`）；**上一步选择的附加量设置会作为 case 的一部分被保存** | #L34089-#L34089 |
| 5 | 运行计算并保存 legacy data（`.dat`）文件：可手动分步保存的 case/data，也可在 Calculation Activities 中设置自动保存（见 [[Fluent自动保存-命名与保留规则]]）；只有以 legacy 格式写出 data 时附加量才进入文件 | #L34091-#L34093 |

- 除 `File → Data File Quantities...` 外，也可在 Autosave Case/Data 对话框内点 **`Data File Quantities...`** 按钮打开同一对话框设置附加量（#L34095-#L34097）。


## 完成判据与注意

- 附加量机制只针对 **legacy data 文件（`.dat`）**；CFF 格式自身可保存所需派生量，格式差异见 [[Fluent文件格式-CFF与legacy读写规则]]。
- 设置跟随 case 保存，因此要在写 case 前选好附加量；重新读入旧 case 会丢失未保存的新选择（#L34089-#L34089）。
- 附加量需要先初始化/计算才能得到非默认状态；若仅做后处理导出，应确保已在含求解数据的 case 上操作（步骤 1–2）。
- 导出格式与一般限制见 [[Fluent后处理导出-一般限制与节点力口径]]；CFD-Post 联动导出见 [[Fluent联动导出-CFD-Post与EnSight并行]]。


## 相关

- [[Fluent文件格式-CFF与legacy读写规则]]：CFF 与 legacy 的能力差异。
- [[Fluent自动保存-命名与保留规则]]：自动保存 case/data 与 Data File Quantities 入口。
- [[Fluent后处理导出-一般限制与节点力口径]]：节点力与导出的一般注意。
- [[Fluent后处理数据导出-各格式选项与限制]]：EnSight/CFD-Post 等格式选择。
- [[Fluent联动导出-CFD-Post与EnSight并行]]：CFD-Post 与 EnSight 的联动导出。
- [[Ansys Fluent User's Guide]]：§3.24 原文。