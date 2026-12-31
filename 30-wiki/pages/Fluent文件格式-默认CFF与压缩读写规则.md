---
type: concept
title: Fluent文件格式-默认CFF与压缩读写规则
question: Fluent 2024 R2 读写 mesh/case/size-field 文件的默认格式是什么，.z 与 .gz 压缩对 CFF 和 legacy 格式分别如何处理？
description: 依据 §1.6：mesh/case/size-field 默认写二进制，case 与网格默认 CFF（HDF5 容器，.cas.h5/.msh.h5）；.z 自动调 zcat、.gz 自动调 gunzip，但 CFF case 的后缀只并入文件名不压缩，压缩仅 legacy 生效；Windows 只能 gzip 读写。
aliases: [CFF, HDF5, 二进制输出, 压缩文件, .z, .gz, legacy]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.6
    lines: "#L10688-#L11545"
related: ["[[Fluent文件格式-CFF与legacy读写规则]]", "[[Fluent文件读写-快捷约定与自动编号]]", "[[Fluent会话记录-journal与transcript的范围差异]]", "[[Fluent网格读入-悬挂节点自适应网格的限制]]", "[[Fluent几何导入-默认长度单位与尺度回退规则]]", "[[Fluent几何导入-多匝线圈类表面的切分对策]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent文件格式-默认CFF与压缩读写规则

> 覆盖：《Ansys Fluent User's Guide》§1.6 Reading and Writing Files 中 §1.6.1.1–§1.6.1.2 与 §1.6.2/§1.6.3 的格式、压缩要点（#L10688-#L11545）。页型：P-04 查表页。

## 查询对象与口径

- **查什么**：Fluent 写 mesh/case/size-field 文件时的默认磁盘格式（二进制/CFF/legacy）、文本输出开关、`.z`/`.gz` 压缩的读取与写入行为、Windows 特例。
- **在哪里用**：Fluent 2024 R2 的 Save/Write、File→Write、File→Read 及对应 TUI 文件命令；键为写入/读取场景或开关，值为行为。
- **口径**：行号来自 §1.6 的正文；CFF 内部的 I/O 模式、压缩级别、精度细节已有更专门的 [[Fluent文件格式-CFF与legacy读写规则]]，本页只列 §1.6 的默认格式与 `.z/.gz` 读写键。

## 键值表

| 键（场景/开关） | 对应值/行为 | 出处 |
|:--|:--|:--|
| 默认写出的磁盘类型 | mesh、case、size-field 文件默认以**二进制**写出（内存更省、速度更快）；要文本输出须在 Select File 对话框取消勾选 **Write Binary Files** | `#L10736` |
| CFF 容器与默认地位 | CFF 基于 HDF5，是 mesh/case 的默认格式；读取网格默认 CFF，网格文件自动追加 `.msh.h5` | `#L10814` |
| 写网格的 CFF 后缀 | 写 mesh 默认 CFF，自动追加 `.msh.h5` | `#L10906` |
| 读写 case 的 CFF 后缀 | 读/写 case 默认 CFF，自动追加 `.cas.h5` | `#L10956`、`#L11002` |
| 读取 `.z` 压缩文件 | 自动调用 `zcat` 解压读入 | `#L10750` |
| 读取 `.gz` 压缩文件 | 自动调用 `gunzip` 解压读入 | `#L10750` |
| 文本界面读压缩文件 | 只输入文件名；Fluent 首先按输入的原名查找文件 | `#L10752` |
| Windows 的读取限制 | Windows 上只有 gzip 的 `.gz` 可读；`.z` 压缩文件不能读 | `#L10756` |
| 写出压缩（通用规则） | 在文件名后追加 `.z` 或 `.gz` 即压缩写出；对 mesh 文件名会自动补 `.msh`（示例 `flow.gz`） | `#L10760`、`#L10764` |
| CFF case 的 `.z/.gz` | 默认 CFF 下对 case 文件**不施加压缩**：`.z`/`.gz` 只是并入文件名，例如 `.gz.cas.h5` | `#L10768` |
| 压缩格式的适用范围 | 上述 `.z/.gz` 压缩**只对 legacy 格式**生效（用 `file/cff-files? no` 切到 legacy 时）；CFF/HDF 始终二进制且自带内建压缩，不能用文本编辑器查看 | `#L10768`、`#L11014` |
| Windows 的写出限制 | Windows 只有 gzip：追加 `.gz` 会压缩，追加 `.z` 不会压缩 | `#L10772` |
| 切到 legacy（读） | 当前会话读 legacy 网格：`file/cff-files? no`；永久切换：Preferences → General → Default Format for I/O 选 Legacy | `#L10818`、`#L10822` |
| 写文件前清理 | 写 mesh/case 文件前删除 dead zones | `#L10926`、`#L11018` |

## 例外与未定项

- **只装饰名字、不压缩**：CFF case 名称中的 `.z/.gz` 不是压缩内容（`#L10768`）；CFF/HDF 自带内建压缩，始终二进制且不可文本编辑（`#L11014`）。
- **平台例外**：Windows 仅支持 gzip；`.z` 在 Windows 上既不能读也不能通过写扩展名压缩（`#L10756`、`#L10772`）。
- **legacy 的更多内容**（面值插值差异、I/O 模式、压缩级别 0–9 等）以及快捷读写约定，见 [[Fluent文件格式-CFF与legacy读写规则]] 与 [[Fluent文件读写-快捷约定与自动编号]]；本页不重复。
- 原文未给出 Windows 之外的压缩扩展组合例外；本页不外推。UI 截图不承载本表结论，不嵌入。

## 相关

- [[Fluent文件格式-CFF与legacy读写规则]]：§3.3 的 CFF/legacy 容器差异、I/O 模式、精度与面值限制。
- [[Fluent文件读写-快捷约定与自动编号]]：后缀补全、压缩与覆盖确认的快捷约定。
- [[Fluent会话记录-journal与transcript的范围差异]]：`.z/.gz` 读写之外的会话记录文件规则。
- [[Fluent网格读入-悬挂节点自适应网格的限制]]：读入网格时另一类来源限制。
- [[Fluent几何导入-默认长度单位与尺度回退规则]]：同章 §1.6 的 CAD 默认单位与尺度回退。
- [[Fluent几何导入-多匝线圈类表面的切分对策]]：同章 §1.6 的几何导入表面网格问题。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
