---
type: concept
title: Fluent写Case与Data文件-扩展名与压缩规则
question: Fluent 写 case 或 data 文件时，按 Write/Case...、Write/Data... 与压缩文件名写法分别对应什么后缀或前提？
description: 依据 §52.1.14–§52.1.15：写 case 自动补 .cas.h5（已以 .cas.h5 结尾除外），写 data 自动补 .dat.h5；文件名后加 .gz 或 .Z 可写压缩文件，前提是已请求 legacy 格式读写。
aliases: [Fluent case file extension, .cas.h5, .dat.h5, Fluent compressed file, legacy 格式, Write/Case, Write/Data]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.1（File 选项卡参考，整节）
    lines: "#L158375-#L159680"
  - book: Ansys Fluent User's Guide
    section: §52.1.14（Write/Case...）
    lines: "#L158617-#L158621"
  - book: Ansys Fluent User's Guide
    section: §52.1.15（Write/Data...）
    lines: "#L158629-#L158633"
related:
  - "[[Fluent文件IO网格与FluentMeshing限制]]"
  - "[[Fluent批处理运行与ExitOnError]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent写Case与Data文件-扩展名与压缩规则

《Ansys Fluent User's Guide》§52.1.14–§52.1.15（#L158617-#L158633）规定 File 功能区写出 case 与 data 文件时如何补后缀，以及压缩文件名的前提。本页为 **P-04 查表页**：按写出操作或文件名写法查对应规则。

## 查询对象与口径

- 查询键：File 菜单的 `Write/Case...`、`Write/Data...` 两个写出操作，以及 `.gz` / `.Z` 压缩文件名写法。
- 适用范围：仅手册本节的这两个写出条目，不是所有导出格式的通用文件命名规则。
- 口径：先列自动追加的 HDF5 CFF 后缀及例外，再单列压缩文件名写法及其 legacy 格式前提；默认 CFF 下写压缩文件的行为原文未述。

## 键值表

| 键（操作 / 写法） | 对应规则 / 行为 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| `Write/Case...` | 写出 case 文件时自动追加 HDF5 CFF 后缀 `.cas.h5` | 输入文件名已以 `.cas.h5` 结尾时不追加 | §52.1.14（#L158619） |
| `Write/Data...` | 写出 data 文件时自动追加 HDF5 CFF 后缀 `.dat.h5` | 输入文件名已以 `.dat.h5` 结尾时不追加 | §52.1.15（#L158631） |
| 压缩写法：在文件名后追加 `.gz` 或 `.Z` | 可写出压缩文件 | **前提**：已请求以 legacy 格式（legacy format）读写文件 | §52.1.14（#L158621）；§52.1.15（#L158633） |

## 未定项与边界

- 自动补后缀规则只针对 File 菜单的 **Write/Case...** 与 **Write/Data...** 两个条目；手册没有把它写成所有导出格式的通用命名规则。
- `.gz` 或 `.Z` 压缩写法附有明确前提：已请求以 legacy 格式读写文件；本页不推断默认 CFF 格式下写压缩文件的行为。
- 本页不展开压缩文件读写细节；手册在相应段指向 Reading/Writing Compressed Files 与 Legacy Format。

## 相关

- [[Fluent文件IO网格与FluentMeshing限制]]：文件导入导出与 CFF/legacy 兼容边界。
- [[Fluent批处理运行与ExitOnError]]：另一处涉及 case/data 写出的文件操作上下文。
- [[Ansys Fluent User's Guide]]
