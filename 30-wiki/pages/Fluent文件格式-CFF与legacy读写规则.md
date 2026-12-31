---
type: concept
title: Fluent文件格式-CFF与legacy读写规则
question: Fluent 的 CFF（.cas.h5/.dat.h5）与 legacy（.cas/.dat）两种文件格式在内容、压缩、并行 I/O 与精度上有哪些区别？
description: 对比 CFF（HDF5 默认格式）与 legacy 格式：CFF 的 I/O 模式与压缩级别、单精度写出选项和 case/data 内容；legacy 的文本/二进制与压缩、面值插值限制及切换到 legacy 的方法。
aliases: [Fluent CFF, Fluent legacy格式, Fluent cas.h5 dat.h5, Fluent文件格式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.3 Reading and Writing Files in the Common Fluids Format and in the Legacy Format
    lines: "#L31741-#L31962"
related:
  - "[[Fluent文件读写-快捷约定与自动编号]]"
  - "[[Fluent自动保存-命名与保留规则]]"
  - "[[Fluent单精度与双精度求解器的选择]]"
  - "[[Fluent legacy附加量-Data File Quantities设置]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent FMU联合仿真-限制与设置步骤]]"
  - "[[Fluent只读设置模式-不读网格的设置审查]]"
  - "[[Fluent旧case读入-UNS与RAMPANT的求解模式映射]]"
  - "[[Fluent表格函数文件-Matrix与RGP格式]]"
supersedes: []
updated: 2026-12-31
---

# Fluent文件格式-CFF与legacy读写规则

> 覆盖：《Ansys Fluent User's Guide》§3.3 全节（#L31741-#L31962，`sources` 按整节登记为主去向）。本页正文详述 §3.3–§3.3.4 的 CFF/legacy 文件读写、I/O 与格式切换；§3.3.5 Automatic Saving of Case and Data Files 的自动保存规则见 [[Fluent自动保存-命名与保留规则]]。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

Fluent 默认使用 **CFF（Common Fluids Format，基于 HDF5）** 读写 case/data，后缀 `.cas.h5`/`.dat.h5`；**legacy** 格式为 `.cas`/`.dat`，2020 R1 之前是默认格式（《Ansys Fluent User's Guide》§3.3，#L31741-#L31759）。

| 项目 | CFF（.h5） | legacy（.cas/.dat） |
|:---|:---|:---|
| 容器 | HDF5，始终二进制并带压缩，不可文本编辑 | 可选二进制或文本；可编辑 |
| 默认 | 是（2024 R2） | 否（需切换） |
| 压缩 | HDF5 内建压缩；不能靠 `.Z`/`.gz` 后缀压缩 | 可用 `.Z`/`.gz`/`.bz2`（平台限制见 §3.1.5） |
| 面值 | 保留 | 面值由单元中心插值得到、不落盘 |

出处：#L31755-#L31765。

### CFF 的 I/O 选项

#### I/O 模式与压缩级别

- CFF 的 I/O 模式和压缩级别由 TUI 文本命令设置（原文此处命令名 OCR 缺失，标「OCR 待核」）（#L31771-#L31779）。
- 压缩级别：**0 最快且不压缩，9 最慢且压缩最强，默认 1**；调高不一定按比例缩小文件（#L31775-#L31779）。
- 并行 I/O 不支持压缩；若在压缩级别非零时切到并行 I/O，压缩级别自动置 0（#L31777-#L31779）。

#### I/O 模式

| 模式 | 含义 | 默认条件 | 出处 |
|:---|:---|:---|:---|
| HOST | 由 host 进程串行读写 | 计算节点 0 无法访问目标路径时默认 | #L31779-#L31783 |
| NODE0 | 由计算节点 0 串行读写 | 路径对节点 0 可访问时默认 | #L31779-#L31783 |
| PARALLEL INDEPENDENT | MPI-2 独立并行 I/O | 需手动选择 | #L31779-#L31783 |
| PARALLEL COLLECTIVE | MPI-2 集合并行 I/O | 需手动选择 | #L31779-#L31783 |

#### 单精度写出

- 双精度 Fluent 可把 CFF data 写成单精度，通过 `file → cffio-options → single-precision-data?` 开启；以减小文件、便于可视化（#L31785-#L31791）。
- 单精度 Fluent 写 CFF 时节点坐标默认按双精度保存以保留网格精度；可通过 `file → single-precision-coordinates?` 降低坐标精度（#L31791-#L31793）。

### case 文件与 data 文件内容

- **case 文件**包含：网格、边界条件与单元区条件、求解参数、UI/图形环境设置。读取 case 后可通过 `Case File Info` 或 `Mesh Info`（原文位置）查看上次保存版本、精度、维度及 cell/face/node 数等；还含网格 ID（GUID）等可选信息（#L31751-#L31763）。
- **data 文件**包含流场变量值与收敛历史残差；默认 `.dat.h5`（#L31759-#L31763）。
- case/data 读写命令及后缀见 §3.3.3（#L31821-#L31855）；原文给出 `.cas.h5`/`.dat.h5` 为默认、`file/read-case`、`file/read-data`、`file/write-case`、`file/write-data` 等 TUI 入口（命令拼写以原文/OCR 为准）。

### 切换到 legacy

- 本次会话：TUI 设置 `file/cff-files? no`（OCR 待核）切到 legacy；永久：Preferences → General → `Default Format for I/O` 选 **Legacy**，同时影响 case 与 data（#L31831-#L31847）。
- legacy 默认二进制；取消 **Write Binary Files** 才写文本；读取时 Fluent 自动检测文本/二进制（#L31757-#L31765）。
- legacy 压缩按 §3.1.5：Linux 可写 `.Z`/`.gz`，Windows 仅 `.gz`（#L31615-#L31635）。
- **legacy 面值限制**：壁面、对称面等面值由相邻单元中心插值到表面得到，不写入 legacy data；没有内建求解器的第三方软件（如 EnSight）无法准确反插值回来，可能显示不一致。改为保存 HDF/CFF 可避免（#L31857-#L31865）。
- legacy data 可补写额外派生量，见 [[Fluent legacy附加量-Data File Quantities设置]]。

### 适用范围与边界

- CFF 与 legacy 的转换并不等价于“重新求解”；面值插值差异只影响 legacy。
- 网格读入后缀与替换选项见 [[Fluent网格读入-格式选择与替换规则]]。
- 双精度/单精度的求解影响见 [[Fluent单精度与双精度求解器的选择]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent文件读写-快捷约定与自动编号]]：后缀补全、压缩与覆盖确认。
- [[Fluent自动保存-命名与保留规则]]：自动保存的 `.cas.h5`/`.dat.h5` 命名与保留。
- [[Fluent单精度与双精度求解器的选择]]：精度选择对结果和 CFF 写出精度的影响。
- [[Fluent legacy附加量-Data File Quantities设置]]：legacy data 的额外量写入。
- [[Ansys Fluent User's Guide]]：§3.3 原文。
