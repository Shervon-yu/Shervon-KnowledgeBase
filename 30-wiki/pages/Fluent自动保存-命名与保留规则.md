---
type: concept
title: Fluent自动保存-命名与保留规则
question: Fluent 的 Autosave 每隔多久写一次 case/data、文件如何编号命名、保留最近几个文件以及何时同时写项目文件？
description: 说明 Calculation Activities→Autosave 的触发频次（迭代/时间步/曲轴角）、Save Associated Case Files 选项、Maximum Number of Data Files 的计数口径、根名+序号命名与 .flprj 项目文件写出规则。
aliases: [Fluent Autosave, Fluent自动保存, Fluent自动保存命名, Fluent Save Associated Case Files]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.3.5 Reading and Writing Files in the Legacy Format - Automatic Saving of Case and Data Files
    lines: "#L31879-#L31962"
related:
  - "[[Fluent文件读写-快捷约定与自动编号]]"
  - "[[Fluent自动保存解的管理-Solution Files对话框]]"
  - "[[Fluent瞬态计算-自动导出设置与限制]]"
  - "[[Fluent联动导出-CFD-Post与EnSight并行]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent自动保存-命名与保留规则

> 覆盖：《Ansys Fluent User's Guide》§3.3.5（#L31879-#L31962）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

自动保存（Autosave）在计算过程中按固定频次写出 case 与 data 文件，入口为 **Calculation Activities → Autosave Every → Edit...**（《Ansys Fluent User's Guide》§3.3.5，#L31879-#L31889）。

### 触发与选项

| 选项 | 规则 | 出处 |
|:---|:---|:---|
| Save Data File Every | 默认 **0 = 不自动保存**；数值为间隔频次（如 5 表示每 5 个迭代/时间步保存一次） | #L31887-#L31893 |
| 频次基准 | 稳态按迭代；瞬态显式步进按时间步（按迭代计步时）；内燃机算例可按曲轴角 | #L31891-#L31899 |
| Save Associated Case Files Only if Modified / Each Time | 选 Only if Modified 时仅当网格在保存时被修改才重写 case；选 Each Time 每次同时写 case | #L31899-#L31907 |
| 仅 data 的 TUI 选项 | 原文提示存在只保存 data 的文本命令（命令名 OCR 缺失，标「OCR 待核」） | #L31905-#L31907 |
| Maximum Number of Data Files | 只保留最近 N 个 data 文件；case 与 data **分别计数**（N=5 表示最多 5 个 case + 5 个 data）；超限时覆盖最旧文件 | #L31909-#L31917 |
| 保留数量设置的影响 | 勾选该选项会丢弃内存中当前解的历史并重置 | #L31913-#L31917 |

### 文件命名

- 文件名 = **根名（root）+ 序号 + `.cas.h5` / `.dat.h5`**；序号默认由 **steady iteration、time step、flow time 或 crank angle** 生成（取决于瞬态设置与所选项）（#L31919-#L31927）。
- 根名以 `.gz`/`.Z` 结尾时，在 legacy 模式下还会按对应压缩格式写出（#L31923-#L31927）。
- 对话框中 **Append File Name with** 控制追加的内容；**Decimal Places** 默认 6 位小数（#L31927-#L31937）。
- 示例（#L31931-#L31937）：稳态为 `my_file-0005`（迭代号）；瞬态流动时间为 `my_file-0.500000`；同时追加时间步与流动时间时形如 `filename-000.500000-0010`。
- 与 §3.1 自动编号占位符的关系：自动保存用编号后缀规则生成文件名；图片的 `%n`/`%i` 等见 [[Fluent文件读写-快捷约定与自动编号]]。

### 项目文件 `.flprj`

- 自动保存会写一个 **`.flprj` 项目文件**，其中包含当前结果的元数据，推荐供 CFD-Post、EnSight 等读取（#L31939-#L31945）。
- 若自动保存根名与 Automatic Export 中 **CFF-Post** 导出的根名相同，且启用了 CFF-Post 导出，两者可能写入同一个项目文件（#L31939-#L31945）。

### 路径与设置保存

- 点击 **OK** 后输入只保存在内存中，并随 case 一并保存（#L31945-#L31949）。
- 默认路径为 `./<filename>`，即当前会话工作目录；若填入硬编码路径则始终写到该目录（#L31949-#L31959）。
- 自动保存生成的文件可在 **Solution Files** 对话框中读取、删除或恢复，见 [[Fluent自动保存解的管理-Solution Files对话框]]。

### 适用范围与边界

- 自动保存只解决“定期落盘”，不改变计算步进；瞬态自动导出图形/数据文件（Automatic Export）是另一条链路，见 [[Fluent瞬态计算-自动导出设置与限制]]。
- 保留最近 N 个文件意味着**更早的自动保存结果会被覆盖**；需要保留全部历史时应改为手工保存或另设导出。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent文件读写-快捷约定与自动编号]]：文件后缀、压缩与占位符规则。
- [[Fluent自动保存解的管理-Solution Files对话框]]：读取/删除/恢复 Autosave 生成的解。
- [[Fluent瞬态计算-自动导出设置与限制]]：瞬态自动导出的频次与命名。
- [[Fluent联动导出-CFD-Post与EnSight并行]]：Autosave 与 CFF-Post 共用项目文件的条件。
- [[Ansys Fluent User's Guide]]：§3.3.5 原文。
