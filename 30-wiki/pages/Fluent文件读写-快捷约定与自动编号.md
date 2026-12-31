---
type: concept
title: Fluent文件读写-快捷约定与自动编号
question: Fluent 读写 case/data/picture 时如何省略后缀、自动识别格式，文件名里的 %t、%f、%i、%n 各代表什么？
description: 汇总 Fluent 文件读写的默认后缀与格式检测、最近文件列表行为、压缩与波浪号路径规则、覆盖确认开关，以及 %t/%f/%i/%n 自动编号占位符的取值与默认位宽。
aliases: [Fluent文件读写约定, Fluent自动编号, Fluent %t %f %i %n, Fluent压缩文件读写]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.1 Reading and Writing Files
    lines: "#L31545-#L31700"
related:
  - "[[Fluent文件格式-CFF与legacy读写规则]]"
  - "[[Fluent自动保存-命名与保留规则]]"
  - "[[Fluent图片保存-格式选择与限制]]"
  - "[[Fluent批处理运行与ExitOnError]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent文件读写-快捷约定与自动编号

> 覆盖：《Ansys Fluent User's Guide》§3.1（#L31545-#L31700）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

Fluent 对 case、data、profile、picture 等文件的读写提供一组快捷约定：省略后缀时按默认格式自动补全，读入时按内容检测文本/二进制，文件名支持 `%t`、`%f`、`%i`、`%n` 等自动编号占位符（《Ansys Fluent User's Guide》§3.1，#L31545-#L31549）。这些约定同时被自动保存、自动导出和图片保存复用。

### 后缀、格式与压缩

| 主题 | 规则 | 出处 |
|:---|:---|:---|
| 写文件省略后缀 | 写 case 时输入 `myfile` 会写成 `myfile.cas.h5`；其他可写类型按默认后缀补全 | #L31555-#L31563 |
| 读文件省略后缀 | Fluent 按类型搜索并附加相应后缀（case、data、PDF、DTRM ray、profile、Scheme、journal 等）；`Files of type` 可切 `CFF` 或 `All Files` | #L31565-#L31577 |
| 默认读写格式 | 由 Preferences 的 `Default Format for I/O`（或 TUI `file/cff-files?`）控制 CFF 与 legacy 的优先级 | #L31571-#L31577 |
| 二进制/文本检测 | case、data、ray 默认二进制；读入时 Fluent 自动检测文本或二进制，不需要用户指定 | #L31579-#L31589 |
| 二进制文件编辑 | 二进制 case/data 不可用文本编辑器修改；要可编辑需写文本格式（legacy） | #L31579-#L31585 |
| 压缩格式 | 支持 `.Z`（zcat）、`.gz`（gunzip）、`.bz2`；Linux 上写 `.Z`/`.gz` 会边写边压缩，读时自动解压 | #L31605-#L31620 |
| 压缩限制 | Windows 只能读 `.gz`、不能读 `.Z`；ray 文件不能压缩读写；CFF 文件不压缩，`.Z`/`.gz` 只作为文件名一部分（除非把 `file/cff-files?` 设为 no 使用 legacy）；Windows 写压缩文件只能用 gzip（追加 `.gz`），追加 `.Z` 不会压缩 | #L31615-#L31635 |
| 波浪号路径 | Linux 下文件名开头 `~` 展开为用户主目录，`~username/` 展开为该用户主目录 | #L31637-#L31641 |
| 覆盖确认 | 默认弹出是否覆盖已有文件的确认；可在 Batch Options 或 TUI `file/confirm-overwrite?` 置 no 关闭 | #L31699-#L31700 |

### 最近文件

- 启动时 `File/Read` 功能区最多列出最近 4 个 case；偏好设置可改最近文件数（#L31591-#L31595）。
- 从列表选 case 时，只有当同基名的 data 与 case 上一次是一起读/写的，才同时读入该 data；否则只读 case（#L31591-#L31595）。
- Fluent Launcher 的最近文件列表只读 case，不带 data（#L31595-#L31599）。

### 自动编号占位符

占位符用于写出文件名中自动替换的序号/时间（#L31643-#L31697）：

| 占位符 | 代表值 | 示例/默认 | 出处 |
|:---|:---|:---|:---|
| `%t` | 瞬态时间步号（time step number） | `contours-0001.ps` | #L31645-#L31655 |
| `%f` | 流动时间（flow time），按浮点格式 | `filename-005.000000.ps`（默认宽 10、6 位小数） | #L31657-#L31669 |
| `%i` | 迭代步号（iteration number） | `contours-0010.ps` | #L31671-#L31677 |
| `%n` | 当前会话累计保存的图片序号 | 仅 picture 文件可用 | #L31679-#L31683 |
| `%xi` / `%xt` / `%xn` | 把 `%i`/`%t`/`%n` 的字段宽改为 x | 默认字段宽 4 | #L31685-#L31697 |
| `%x.yf` | 指定 `%f` 的字段宽 x 与小数位 y | 如 `%10.6f` | #L31657-#L31669 |
| `%-x.yf` | `%f` 左对齐、无前导零 | — | #L31657-#L31669 |

- 稳态计算没有流动时间/时间步；原文提示稳态下不要使用 `%f`、`%t`（值为 0），应改用 `%i`（#L31655-#L31669）。

### 适用范围与边界

- 占位符的自动编号行为在 **Save Picture** 与 **Automatic Export / Autosave** 中的作用对象不同：`%n` 只对图片计数，自动保存使用 iteration/time step/flow time 拼接序号，详见 [[Fluent自动保存-命名与保留规则]]。
- CFF 与 legacy 的后缀、二进制和压缩差异见 [[Fluent文件格式-CFF与legacy读写规则]]。
- 静默覆盖（关闭确认）在批处理中可能直接覆盖旧结果，批处理行为见 [[Fluent批处理运行与ExitOnError]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent文件格式-CFF与legacy读写规则]]：`.cas.h5`/`.dat.h5` 与 `.cas`/`.dat` 的存储和读写规则。
- [[Fluent自动保存-命名与保留规则]]：自动保存的文件名根、序号与保留个数。
- [[Fluent图片保存-格式选择与限制]]：`%n` 在图片保存中的使用及格式限制。
- [[Fluent批处理运行与ExitOnError]]：批处理下覆盖确认的关闭。
- [[Ansys Fluent User's Guide]]：§3.1 原文。