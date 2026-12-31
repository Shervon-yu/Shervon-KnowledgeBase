---
type: concept
title: Fluent瞬态单元区与边界条件Profile-格式与读取速查
question: Fluent 里随时间变化的单元区/边界条件有哪三种 profile 指定方式，各有什么格式与读取规则？
description: 瞬态单元区与边界条件可用标准 transient profile、tabular transient profile（read-transient-table 读入）或 CSV 格式 transient profile 指定；三种都只在时间上变化、须空间均匀，启用 in-cylinder 模型可用曲轴转角代替时间；单位一律 SI、profile 名必须全小写、字段名不含空格或括号。
aliases: [transient profile, 瞬态profile格式, transient table]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.6
    lines: "#L47516-#L47591"
related: ["[[Fluent边界Profile-读写规则与限制]]", "[[Fluent单元区与边界条件设置流程]]", "[[Fluent多边界一次编辑流程-MultiEdit]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent瞬态单元区与边界条件Profile-格式与读取速查

> 覆盖：《Ansys Fluent User's Guide》§7.6（#L47516-#L47591）

## 查询对象

| 指定方式 | 要点 | 出处 |
|:---|:---|:---|
| 标准 transient profile | 格式与标准 profiles 类似（Profiles）；profile 名与字段名 < 64 字符；其中一字段为时间字段且时间必须升序；n 为每字段条目数 | #L47520、#L47536-#L47538 |
| tabular transient profile | 第一个字段名（如 field-name-1）为时间字段，表示流动时间且必须升序；用 `read-transient-table` 文本命令读入 | #L47522、#L47558、#L47578 |
| CSV 格式 transient profile | 见 CSV Profiles（p.1567） | #L47524 |

## 共同判据与写法

| 规则 | 内容 | 出处 |
|:---|:---|:---|
| 空间均匀 | 两种方式下 cell zone 或边界条件只随时间变化，必须空间均匀 | #L47528 |
| 曲轴转角 | 启用 in-cylinder 模型时可用 crank angle 代替 time；瞬态表与瞬态 profile 都可含曲轴转角 | #L47528 |
| 周期标志 | `periodic?` 条目：1 为时间周期，0 为非周期 | #L47538、#L47558 |
| 周期条目数 | periodicity=1 时，`n_data` 必须是闭合一个周期的条目数 | #L47564 |
| 单位 | 全部量（含坐标）须 SI 单位；Fluent 读 profile 文件不做单位换算 | #L47546、#L47574 |
| 名称 | profile 名必须全小写，含大写不接受 | #L47546、#L47574 |
| 字段名 | 不含空格或括号 | #L47574 |
| 文件编码 | 某些格式（如 UCS-2）可能读不对；读不对时用文本编辑器另存后再读 | #L47576 |
| 读入方式 | 标准 profile 经 Profiles Dialog Box 或 File/Read/Profile...；tabular 经 `read-transient-table` | #L47548、#L47578 |

## 动网格 profile（§7.6.3）

位置、速度、角速度可用 profiles 指定，动网格/变形网格有两种合法 profile 格式；变量名须：位置 `x`、`y`、`z`；速度 `v_x`、`v_y`、`v_z`；角速度 `omega_x`、`omega_y`、`omega_z`（#L47584-#L47588）。

## 相关

- [[Fluent边界Profile-读写规则与限制]]
- [[Fluent单元区与边界条件设置流程]]
- [[Fluent多边界一次编辑流程-MultiEdit]]
- [[Ansys Fluent User's Guide]]
