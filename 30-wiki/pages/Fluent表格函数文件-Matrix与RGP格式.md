---
type: concept
title: Fluent表格函数文件-Matrix与RGP格式
question: Fluent 的表格函数文件支持哪些格式、Matrix 文本文件的表结构是什么，读入后数据存在哪里？
description: 说明表格函数可由一个或多个文本文件定义、通过二分查找加局部线性插值使用；Matrix 文件为制表/空格分隔文本（首行表名≤128字符、次行列名、其后数据点），RGP 为真实气体性质表，读入后表格数据写入 case 文件。
aliases: [Fluent Table Function, Fluent表格函数, Fluent Matrix Data File, Fluent RGP文件]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.7 Working with Table Files
    lines: "#L32127-#L32182"
related:
  - "[[Fluent边界Profile-读写规则与限制]]"
  - "[[Fluent文件格式-CFF与legacy读写规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent表格函数文件-Matrix与RGP格式

> 覆盖：《Ansys Fluent User's Guide》§3.7（#L32127-#L32182）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

表格函数（table function）用一个或多个通用文本文件给出某个量随一个或多个自变量变化的离散表，供带 tabular 输入选项的变量调用；查表采用**二分搜索 + 局部线性插值**（《Ansys Fluent User's Guide》§3.7，#L32127-#L32133）。

### 读入与查看

| 操作 | 路径/规则 | 出处 |
|:---|:---|:---|
| 读取表格 | `User-Defined → User-Defined → Read Table...` 或 `File → Table File Manager... → Read...` | #L32135-#L32145 |
| 文件类型过滤 | `Files of type` 默认 `Matrix Data Files`，会列出所有文件；只有 `Real Gas Property Table Files (*.rgp)` 过滤 RGP | #L32145-#L32151 |
| 管理器 | Table File Manager 列出 table name、type、行数/列数，可 Read/Delete | #L32149-#L32157 |
| 存储 | 读入后表格数据写入 case 文件，不依赖本地副本 | #L32175-#L32182 |

### Matrix 数据文件格式

- 任意 tab 或空格分隔的文本（#L32159-#L32165）。
- **第 1 行**：表名，最多 128 个字符，不能含空格（#L32163-#L32169）。
- **第 2 行**：各列名称（输入数据列名）（#L32165-#L32171）。
- **第 3 行起**：数据点（#L32165-#L32171）。
- 行/列数无硬限制，但表格存入 case，建议保持较小（数百行/列量级）（#L32167-#L32173）。
- 每行以换行/回车结束；最后一个数据项后不能有多余空格或 tab（#L32169-#L32175）。
- 首行与末行的值分别作为插值区间的下界与上界（#L32173-#L32182）。

### RGP（Real Gas Property）文件

- RGP 表给出真实气体**热力学与输运性质**随温度、压力的函数，可覆盖超临界、亚临界汽液两相及饱和性质（#L32179-#L32182）。
- RGP 文件的详细格式见《CFX-Solver Modeling Guide》中的 RGP File Contents/Format；在 Fluent 中的用法见 Using RGP Table Files（#L32179-#L32182）。

### 适用范围与边界

- 表格函数是对离散数据的**分段线性插值**，不是多项式拟合；首末数据点之外不定义（二分查找范围由首末行限定）（#L32127-#L32133）。
- 表格函数是变量/材料属性的输入方式，不是边界 profile；两者的区别见 [[Fluent边界Profile-读写规则与限制]]。
- 因为表格数据写入 case，写出的 CFF/legacy case 会携带该表格，见 [[Fluent文件格式-CFF与legacy读写规则]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent边界Profile-读写规则与限制]]：另一类外部表格/profile 的读写规则。
- [[Fluent文件格式-CFF与legacy读写规则]]：表格随 case 存储的格式载体。
- [[Ansys Fluent User's Guide]]：§3.7 原文。