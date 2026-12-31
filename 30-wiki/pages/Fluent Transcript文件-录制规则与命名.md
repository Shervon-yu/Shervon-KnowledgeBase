---
type: concept
title: Fluent Transcript文件-录制规则与命名
question: Fluent Transcript 文件记录哪些内容、为什么不能读回程序，自动命名规则与存放路径是什么？
description: 说明 Transcript 完整记录标准输入输出（含起止时间、每迭代墙钟时间）并把 GUI 命令记为 Scheme 行；因含消息与输出不能读回。自动 Transcript 在 Preferences→General 启用，命名为 fluent-YYYYMMDD-HHMMSS-<processID>.trn，存工作目录或临时目录，路径打印在 Console。
aliases: [Fluent Transcript, Fluent transcript文件, Fluent会话记录, Fluent自动transcript]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.12 Creating Transcript Files
    lines: "#L32351-#L32382"
related:
  - "[[Fluent Journal文件-录制与回放规则]]"
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Fluent Scheme源文件-载入方式与回显差异]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Transcript文件-录制规则与命名

> 覆盖：《Ansys Fluent User's Guide》§3.12（#L32351-#L32382）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

**Transcript 文件**完整记录 Ansys Fluent 的全部标准输入与输出：通常包括所有键盘与 GUI 输入、所有屏幕输出，以及会话开始/结束/总耗时和每个迭代的墙钟时间；GUI 命令在 transcript 中记为 Scheme 代码行（《Ansys Fluent User's Guide》§3.12，#L32353-#L32353）。

### 用途与不可读回

- 用途是给程序会话留下事后可查的记录（#L32355-#L32355）。
- 与 journal 不同，transcript 含消息和其他输出，**不能读回程序**（#L32355-#L32355）。

### 自动 Transcript

| 项目 | 规则 | 出处 |
|:---|:---|:---|
| 启用 | `File → Preferences... → General → Automatic Transcript` | #L32357-#L32361 |
| 开始时机 | 每个新 Fluent 会话开始时自动开始记录 | #L32357-#L32357 |
| 命名 | `fluent-YYYYMMDD-HHMMSS-<processID>.trn`，YMD=年月日，HMS=时分秒 | #L32357-#L32357 |
| 保存位置 | 工作目录可写则写工作目录，否则写临时目录；实际绝对路径（因 Windows/Linux 而异）打印在 Console | #L32363-#L32363 |

### 手动开始/停止

1. `File → Write → Start Transcript...`（#L32369-#L32373）。
2. 在 Select File 中输入文件名后开始记录，菜单项变为 `Stop Transcript`（#L32375-#L32379）。
3. 选择 `Stop Transcript` 或退出程序结束记录（#L32377-#L32381）。

### 同时录制限制

- 同一时刻通常只能打开一个 transcript 录制；**例外**：启用 Automatic Transcript 时，仍可另建一个额外的 transcript（#L32365-#L32367）。
- 可同时写一个 transcript 与一个 journal；正在录 transcript 时也可读 journal（#L32367-#L32367）。

### 适用范围与边界

- Transcript 面向“留档/审计”，Journal 面向“重放命令”；两者虽都可含 Scheme 行，但 transcript 含输出消息不可回放，见 [[Fluent Journal文件-录制与回放规则]]。
- 自动 transcript 的命名不含版本号，但路径与进程号有关；Preferences 的存储位置见 [[Fluent偏好设置-作用范围与存储位置]]。
- 通过 journal 路径加载 Scheme 源文件会逐字符回显，影响 transcript 输出量，见 [[Fluent Scheme源文件-载入方式与回显差异]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent Journal文件-录制与回放规则]]：命令序列录制与回放。
- [[Fluent偏好设置-作用范围与存储位置]]：Preferences 中 Automatic Transcript 的归属。
- [[Fluent Scheme源文件-载入方式与回显差异]]：Scheme 加载的回显差异。
- [[Ansys Fluent User's Guide]]：§3.12 原文。