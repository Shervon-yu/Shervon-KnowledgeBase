---
type: concept
title: Fluent检查点与保存退出流程
question: Fluent 运行中如何用 check-fluent 和 exit-fluent 做检查点保存或保存后退出，多会话、时间步与 Workbench 下如何配置，正常退出未保存时如何处理？
description: 依据用户指南 §4.4 与 §4.6 的操作流程页：工作目录放 check-fluent（存后继续）或 exit-fluent（存后退出），Windows 加 .txt；多会话共目录时在文件首行写 Cortex PID；瞬态用 Scheme (ckpt/time-step? #t) 在时间步末保存；Workbench 不建议检查点；File ribbon 的 Exit 可处理未保存确认。
aliases: [checkpointing, check-fluent, exit-fluent, 检查点, save and exit Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.4
    lines: "#L9386-#L9429"
  - book: Ansys Fluent User's Guide
    section: §4.6
    lines: "#L9456-#L9461"
  - book: Ansys Fluent User's Guide
    section: §1.3
    lines: "#L7948-#L7948"
related: ["[[Fluent异常残留进程清理流程]]", "[[Fluent批处理运行与ExitOnError]]", "[[Fluent启动命令行关键选项与默认值]]", "[[Fluent网格与求解模式切换流程]]", "[[Fluent求解控制与瞬态设置已知限制]]", "[[Fluent CFD分析流程与规划检查表]]", "[[FluentAutosave-控件默认值与文件命名速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent检查点与保存退出流程

## 目标与前提

在仿真运行中保存 case 与 data，可在未设置 autosave 时中途触发，也可保存后直接退出。前提：能向 Fluent 工作目录写入（或无写权限时定位到 home 目录）；明确当前是独立运行还是 LSF/SGE 调度。

## 操作步骤

1. **选择触发方式**：LSF 或 SGE 下直接用负载管理工具自带的 checkpoint 方法；独立运行用工作目录中的哨兵文件触发。
2. **放置哨兵文件**：`check-fluent`（Windows 为 `check-fluent.txt`）表示存 case+data 后继续计算；`exit-fluent`（Windows 为 `exit-fluent.txt`）表示存 case+data 后退出；两者都会在触发后自动删除该文件。保存的 case/data 文件名追加当前迭代号。
3. **多会话共用同一工作目录**：`check-fluent` 会让所有会话都保存；`exit-fluent` 会让所有会话保存但只有一个会话退出。要指定退出对象，须把该会话 **Cortex 进程的 PID 写在 exit-fluent 文件第一行**；PID 可从 transcript 文件名末段数字获得，或用 Linux `ps` 查 `cortex.24.2.0`、Windows `tasklist` 查 `cx2420.exe`。
4. **设置瞬态保存时刻**：默认在当前迭代末检查点；运行前执行 Scheme 命令 `(ckpt/time-step? #t)` 可改为完成当前时间步全部迭代后再保存并按时间步命名；该命令仅对瞬态仿真有效。恢复默认（按迭代末）的 Scheme 命令在原书 md 中缺失，OCR 待核，不补写。
5. **Workbench 环境**：手册**不建议**用检查点；必须用时，`exit-fluent` 文件放在默认位置（含 `*.set` 文件的 FFF/FLU 系统目录），计算中存在该文件等效于中断命令；`check-fluent` 可按需保存项目。
6. **正常退出**：在 File ribbon 标签选择 **Exit**；若当前程序状态尚未写入文件，会弹出 Question 对话框确认：可取消退出并保存相应文件，也可不保存 case/data 直接退出。

## 完成判据与注意

- 触发后应出现追加了当前迭代号（或设置 `(ckpt/time-step? #t)` 后的时间步编号）的 case/data 文件，且哨兵文件自动删除。
- 检查点在迭代/时间步推进过程中被响应，不是即时中断；需要精确到时间步边界时先设 `(ckpt/time-step? #t)`。
- 哨兵文件机制针对独立会话；LSF/SGE 下优先用调度工具自身的 checkpoint。
- Linux 下 Ctrl+C 可能无法中断求解（部分平台），手册建议即以检查点机制保存并退出。
- 异常残留进程清理见 [[Fluent异常残留进程清理流程]]。

## 相关

- [[Fluent异常残留进程清理流程]]：cleanup 脚本与 Windows taskkill。
- [[Fluent批处理运行与ExitOnError]]：无人值守计算的出错退出配置。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
