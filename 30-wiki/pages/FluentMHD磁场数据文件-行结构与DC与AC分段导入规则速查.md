---
type: concept
title: FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查
question: Fluent MHD 导入外加磁场用的 ASCII 数据文件有哪些行、各字段顺序是什么，文件标志 nAC=0/1 如何决定 DC 或 AC，频率取哪个值？
description: §33.6 表：首行 MAG-DATA，第2行点数 nX nY nZ，随后 x/y/z 范围三行，第6行 nAC 与 Freq，其余行为各点磁场实部/虚部六分量；nAC=0 为静场、1 为 AC，DC+AC 混合时整段重复。
aliases: [MHD磁场文件格式, MAG-DATA, MHD外部磁场文件, magnetic field data file]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.6 External Magnetic Field Data Format
  lines: "#L101986-#L102025"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD外磁场施加-B0的Patch与Import选项速查]]", "[[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]", "[[FluentMHD外加磁场-正弦与方波磁场定义式]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查

## 查什么

在 MHD Model 的 External Field B0 标签选择 **Imported** 时，Fluent 读取一个纯文本 ASCII 文件来施加外部磁场。文件可由 MAGNA 等第三方程序生成；本页按 §33.6 逐行列出结构、字段与标志含义（#L101986-#L102020）。

## 文件行结构

| 行号（顺序） | 内容 | 字段/格式 | 含义与出处 |
|:---|:---|:---|:---|
| 第 1 行 | 标识标签 | `MAG-DATA` | 文件头标签（#L101988） |
| 第 2 行 | 数据点数 | `nX nY nZ` | 三个方向的点数；总点数 n = nX·nY·nZ（#L101990） |
| 第 3 行 | x 方向范围 | `X1 Xn` | x 方向点按此范围均匀分布（#L101990） |
| 第 4 行 | y 方向范围 | `Y1 Yn` | y 方向点按此范围均匀分布（#L101990） |
| 第 5 行 | z 方向范围 | `Z1 Zn` | z 方向点按此范围均匀分布（#L101990） |
| 第 6 行 | AC 标志与频率 | `nAC Freq` | `nAC=0`：静态磁场；`nAC=1`：AC 场，`Freq` 单位 Hz（#L101992） |
| 其后每行 | 一个数据点的磁场矢量 | 实部与虚部各三个分量（共 6 个分量） | 按点号 1..n 升序给出（#L101994） |

## 规则与注意

- **点序**：数据点按 `1, 2, ..., n`（n = nX·nY·nZ）排列，每个点一行，给出磁场矢量的实部和虚部各分量；手册式（33.3）的索引表达式在抽取文本中严重错乱，本页不转录其公式版，仅保留“按升序、逐点、每点 6 分量”的结构（#L101996-#L101998，OCR 待核）。
- **DC 与 AC 同时存在**：若导入场同时含 DC 与 AC 分量，则上述整个结构对 DC 场段与 AC 场段各重复一次；两段导入后分别存储，导入顺序/先后不重要（#L102002）。
- **AC 频率取值**：如果磁场数据文件含 AC 场，文件中的频率 `f` **覆盖**在图形界面中指定的频率值（#L102020）。
- **DC/AC 分量如何换算为平均矢量、幅值与相位**：见 [[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]（§33.6）。

## 待核对

- 式（33.3）点索引表达式在 OCR 中错乱，未作为公式收录；使用前请核对原书 §33.6 公式（#L101998）。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]
- [[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]
- [[FluentMHD外加磁场-正弦与方波磁场定义式]]
- [[Ansys Fluent User's Guide]]
