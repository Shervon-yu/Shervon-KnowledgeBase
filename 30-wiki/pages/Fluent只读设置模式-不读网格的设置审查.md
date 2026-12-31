---
type: concept
title: Fluent只读设置模式-不读网格的设置审查
question: Fluent 的“只读设置”模式（Read Case/Mesh Settings Only）不读网格时能看什么、不能做什么，支持哪些文件格式？
description: 说明不读网格数据仅读 case/mesh 设置的审查模式：可查看和修改设置、可初始化以访问后置选项，但不能操作网格、不能计算；仅支持 CFF 的 .msh.h5/.cas.h5，并可用 -post 或 -t1 省内存。
aliases: [Fluent -post, Fluent Read Case Settings Only, Fluent只读设置, Fluent不读网格]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.4 Reading Case or Mesh Settings Only
    lines: "#L31963-#L32002"
related:
  - "[[Fluent文件格式-CFF与legacy读写规则]]"
  - "[[Fluent启动命令行关键选项与默认值]]"
  - "[[Fluent批处理运行与ExitOnError]]"
  - "[[Fluent网格读入-格式选择与替换规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent只读设置模式-不读网格的设置审查

> 覆盖：《Ansys Fluent User's Guide》§3.4（#L31963-#L32002）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

“只读设置”模式只读 case/mesh 文件中的**设置数据**而不读网格数据（《Ansys Fluent User's Guide》§3.4，#L31963-#L31967）。用于内存不足的机器上审查或修改设置：不需要把整个网格载入内存。

### 启用方式

| 方式 | 说明 | 出处 |
|:---|:---|:---|
| Fluent Launcher → **Pre/Post Only** | 以只读设置/后处理模式启动 | #L31969-#L31975 |
| 命令行 `-post` | 等价启动开关 | #L31971-#L31975 |
| 推荐加 `-t1` | 单处理器启动以进一步省内存 | #L31971-#L31975 |

只支持 **CFF** 格式的 `.msh.h5`、`.cas.h5`（#L31967-#L31971）。

### 能做什么

- 可读取 mesh/case 的设置并查看当前模型、边界条件、求解参数等设置项（#L31967-#L31969）。
- 可修改设置后保存（#L31967-#L31969）。
- 为访问某些“初始化后才出现”的设置，可以执行初始化以消除相关选项的警告/限制；但该模式不生成数据（#L31971-#L31975）。
- 若只修改设置并以**同名覆盖**写回，可在不把网格读入内存的情况下完成（#L31987-#L31991）。
- 以**新文件名**另存时，拷贝该 case 需要写出完整 mesh 数据，因此仍消耗内存与磁盘（#L31991-#L32002）。

### 不能做什么

| 限制 | 说明 | 出处 |
|:---|:---|:---|
| 网格操作 | 不能操作网格（显示、缩放、区域编辑等） | #L31967-#L31969 |
| 运行计算 | 不能开始求解 | #L31967-#L31969 |
| add-on 模块 | 不能设置 add-on 模块；原文列出的例外需核对（原文句：with the exception of the adjoint solver and the population balance model，标「OCR/语义待核」） | #L31969-#L31971 |
| 文件格式 | 不支持 legacy `.cas`/`.msh` | #L31967-#L31971 |

部分菜单项会灰显，相应 TUI 命令不可用（#L31971-#L31975）。

### 适用范围与边界

- 该模式面向**审查和编辑设置**，不是计算模式；要检查网格质量或运行求解需正常读入网格（见 [[Fluent网格读入-格式选择与替换规则]]）。
- CFF 文件格式与后缀见 [[Fluent文件格式-CFF与legacy读写规则]]。
- 相关启动开关与命令行的完整组合见 [[Fluent启动命令行关键选项与默认值]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent文件格式-CFF与legacy读写规则]]：仅 CFF 可用的前提。
- [[Fluent启动命令行关键选项与默认值]]：`-post`、`-t1` 等命令行开关。
- [[Fluent批处理运行与ExitOnError]]：批处理环境下的启动与退出控制。
- [[Fluent网格读入-格式选择与替换规则]]：正常读网格的入口。
- [[Ansys Fluent User's Guide]]：§3.4 原文。