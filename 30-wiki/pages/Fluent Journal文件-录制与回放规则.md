---
type: concept
title: Fluent Journal文件-录制与回放规则
question: Fluent Journal 文件记录什么、回放时为什么会卡在覆盖确认，版本头与录制精度会怎样影响回放成功？
description: 说明 Journal 记录 GUI/TUI 命令（以 Scheme 代码行存盘）、同一次只能录一个；文件头自动插入 /file/set-tui-version 版本声明；回放是简单重放、不保存录制时状态，遇同名覆盖提示会卡住。列出开始/停止录制入口、版本兼容范围、成功命令才入库等细节。
aliases: [Fluent Journal, Fluent journal文件, Fluent录制journal, Fluent回放journal]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.11 Creating and Reading Journal Files
    lines: "#L32235-#L32350"
related:
  - "[[Fluent Transcript文件-录制规则与命名]]"
  - "[[Fluent Scheme源文件-载入方式与回显差异]]"
  - "[[Fluent批处理运行与ExitOnError]]"
  - "[[Fluent启动命令行关键选项与默认值]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Journal文件-录制与回放规则

> 覆盖：《Ansys Fluent User's Guide》§3.11（#L32235-#L32350）。页型：P-02 操作流程页。

## 目标与前提

**Journal 文件**记录 Fluent 会话中用户发出的一系列命令（GUI 与 TUI），以 Scheme 代码行的形式写入文本文件；它既可由 Fluent 录制生成，也可手写，用于自动重放操作（《Ansys Fluent User's Guide》§3.11，#L32235-#L32251）。以 `;` 开头的行是注释（#L32253-#L32257）。


## 有序步骤
### 录制与回放操作

| 操作 | 入口 | 出处 |
|:---|:---|:---|
| 开始录制 | `File → Write → Start Journal...`，在 Select File 中输入文件名 | #L32323-#L32337 |
| 正在录制 | 该菜单项变为 `Stop Journal` | #L32331-#L32337 |
| 停止 | 选择 `Stop Journal`，或退出程序 | #L32337-#L32343 |
| 回放 | `File → Read → Journal...`；journal 总是在 main/top-level text menu 加载 | #L32337-#L32345 |
| 同时录多个 | 同一时刻**只能录制一个 journal**；但可同时写一个 journal 与一个 transcript；录制 transcript 期间也可读 journal | #L32283-#L32289 |


### 录制内容规则

1. **只记录成功完成的命令**；因错误或按 Ctrl+C 中途取消的命令不会写入（#L32289-#L32295）。
2. GUI/TUI 命令在 journal 中记为 **Scheme 代码行**；TUI 命令全名与缩写最终都记为全名，所有默认值也显式记录（#L32287-#L32291）。
3. 若 TUI 命令执行中插入 GUI 事件，GUI 事件会被记录到该 TUI 命令之前（#L32295-#L32303）。
4. 录制时不要在会话中切换目录（#L32257-#L32263）。
5. 录制精度会影响在另一精度（单/双精度）会话中的回放（#L32259-#L32261）。


### 版本头与兼容性

- Fluent 在每次录制的 journal 开头自动插入 `/file/set-tui-version "XX.X"`；对于旧版本录制的 journal，该声明可屏蔽新版本新增的 TUI 提示或恢复已删除的提示（#L32303-#L32313）。
- 2024 R2 录制得到 `"24.2"`（#L32309-#L32313）。
- 手工编写 journal 时建议（原文"recommended"）写明版本号；**可运行版本头须处于运行版本前后两个完整发布版本之内**（#L32311-#L32317）。
- 手工编写的 journal 可包含 TUI 命令、Scheme 函数与注释，不受录制器自动加头限制（#L32251-#L32257）。


### 回放行为与陷阱

- Journal 是**简单重放**：只包含命令序列，不包含录制时的会话状态（除 Fluent 版本外，网格、材料、数据等需另行准备）（#L32257-#L32263）。
- 回放前应尽量恢复录制时的状态：若 journal 中的写入命令遇到**已存在的同名文件**，Fluent 会弹出覆盖确认而 journal 没有应答，回放会停在该处（#L32263-#L32269）。
- 若 journal 要创建表面或显示图形，回放前须先读入相应的 case/data（#L32269-#L32273）。
- **多 journal**：一次可读入多个 journal，按选择顺序执行；journal 可嵌套调用另一个 journal（#L32345-#L32350；原文示例 OCR 缺失，标「OCR 待核」）。


## 完成判据与注意

- Journal 是命令序列，**不能**替代数据文件或 case 保存求解状态；其回放依赖可重现的前置状态（#L32257-#L32263）。
- Transcript 是会话的完整输入/输出记录，含消息不能读回；两者区别见 [[Fluent Transcript文件-录制规则与命名]]。
- 批处理模式常用 journal 驱动计算（`-i` 等），见 [[Fluent批处理运行与ExitOnError]]。
- Scheme 源文件也可经 journal 路径加载，但回显与性能不同，见 [[Fluent Scheme源文件-载入方式与回显差异]]。


## 相关

- [[Fluent Transcript文件-录制规则与命名]]：会话记录与 journal 的区别。
- [[Fluent Scheme源文件-载入方式与回显差异]]：Scheme 文件的加载入口与回显。
- [[Fluent批处理运行与ExitOnError]]：批处理中驱动 journal 的用法。
- [[Fluent启动命令行关键选项与默认值]]：启动开关与 journal 配合。
- [[Ansys Fluent User's Guide]]：§3.11 原文。