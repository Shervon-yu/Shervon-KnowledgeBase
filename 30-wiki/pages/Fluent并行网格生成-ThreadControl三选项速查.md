---
type: concept
title: Fluent并行网格生成-ThreadControl三选项速查
question: Thread Control 的 Number of Node Processes on Machine、Number of Cores on Machine、Fixed Number 各怎样设线程上限？默认是哪个？
description: 依据 §7.8.7：Thread Control 可选 Number of Node Processes on Machine（每机 node 进程数）、Number of Cores on Machine（默认，按 OS 获知核心数）、Fixed Number（手填上限，一般不建议）。
aliases: [Thread Control, Number of Cores on Machine, Fixed Number, 并行线程上限]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.8.7
    lines: "#L26043-#L26064"
related: ["[[Fluent并行网格生成-AutoPartition适用与线程控制]]", "[[FluentAutoMesh-体积填充与棱柱选项限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent并行网格生成-ThreadControl三选项速查

> 覆盖：《Ansys Fluent User's Guide》§7.8.7（`#L26043-#L26064`）

## 查询对象与口径

Thread Control 决定每台机器可启动的最大线程数（`#L26043-#L26064`）。

| 选项 | 每机最大线程数口径 | 评价 |
|:--|:--|:--|
| Number of Node Processes on Machine | = 该机 Fluent node 进程数；网格未分布时该 node 可启动全部 node 进程数 | 可提高未分布网格检查/质量检查速度 |
| **Number of Cores on Machine** | = 该机核心数（由操作系统获取） | **默认** |
| Fixed Number | 手填每机可启动上限 | 仅需精细控制时用，**一般不建议** |

## 未定项与边界

- 三选项只影响线程数上限，不改变 Auto Partition 是否启用；适用性见互链页。
- 关于多机/分布式环境的进一步说明源文未在此段展开，以实际界面为准。
