---
type: concept
title: Fluent Scheme源文件-载入方式与回显差异
question: Fluent 中加载 Scheme 源文件有哪几种方式，大文件与小文件分别该走哪条路径，回显行为有何不同？
description: 说明 Scheme 源文件可作为 Scheme 文件、journal 文件或通过 Scheme 自身加载；大文件用 File→Read→Scheme 或 Scheme load 函数，小文件用 File→Read→Journal 或 file/read-journal（source/句点别名），后者会逐字符回显到控制台。
aliases: [Fluent Scheme文件, Fluent加载Scheme, Fluent read scheme, Fluent source文件]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.10 Loading Scheme Source Files
    lines: "#L32221-#L32234"
  - book: Ansys Fluent User's Guide
    section: §1.6.5 Reading Scheme Source Files
    lines: "#L11062-#L11070"
related:
  - "[[Fluent Journal文件-录制与回放规则]]"
  - "[[Fluent Transcript文件-录制规则与命名]]"
  - "[[Fluent启动文件-fluent与tgrid加载规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Scheme源文件-载入方式与回显差异

> 覆盖：《Ansys Fluent User's Guide》§3.10（#L32221-#L32234）、§1.6.5（#L11062-#L11070）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

Scheme 源文件（`.scm`）可在 Fluent 中以三种身份加载：作为 Scheme 文件、作为 journal 文件、或通过 Scheme 自身的 `load` 函数（《Ansys Fluent User's Guide》§3.10，#L32223-#L32227）。

### 三种加载方式

| 方式 | 操作入口 | 适用规模与回显 | 出处 |
|:---|:---|:---|:---|
| Scheme 文件 | `File → Read → Scheme...`（Select File 选择） | 大文件推荐；走 Scheme 机制 | #L32223-#L32229 |
| Journal 文件 | `File → Read → Journal...` 或 TUI `file/read-journal` | 小文件；逐字符回显到控制台，如同手工键入 | #L32225-#L32233 |
| Scheme `load` | 在 Console/Scheme 中调用 `load` | 大文件推荐 | #L32223-#L32229 |

- TUI `file/read-journal` 的别名包括 `.` 与 `source`（原文列出 read-journal 命令及别名；#L32227-#L32233）。
- **回显差异**：journal 路径（含 `source`）把文件内容逐字符回显到控制台；大文件会因此产生大量输出，故推荐 `File → Read → Scheme...` 或 Scheme `load`（#L32223-#L32233）。

### 适用范围与边界

- 该页只涉及 Scheme 源文件的加载路径；journal 文件用于回放操作序列、Transcript 用于记录会话，两者规则见相应页面。
- 启动时自动加载的 `.fluent`/`.tgrid` 文件属于另一机制，见 [[Fluent启动文件-fluent与tgrid加载规则]]。
- Fluent 以 Scheme 作为 TUI/GUI 命令的底层语言，journal 中记录的命令即 Scheme 代码行，见 [[Fluent Journal文件-录制与回放规则]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent Journal文件-录制与回放规则]]：journal 的录制与回放规则。
- [[Fluent Transcript文件-录制规则与命名]]：Transcript 的记录范围与命名。
- [[Fluent启动文件-fluent与tgrid加载规则]]：启动时 `.fluent`/`.tgrid` 的自动加载。
- [[Ansys Fluent User's Guide]]：§3.10 原文。
