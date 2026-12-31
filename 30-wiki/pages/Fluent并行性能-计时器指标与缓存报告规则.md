---
type: concept
title: Fluent并行性能-计时器指标与缓存报告规则
question: Fluent 并行性能应看哪些计时器指标与网络延迟/带宽表，报告间隔如何影响性能与中断，Linux 文件缓存用什么命令清理？
description: 依据 Fluent 2024 R2 §43.9，说明 Total 与 Simulation wall-clock 的区别、Global reductions/LE solves/AMG cycles 等计时器指标、Latency 与 Bandwidth 表星号含义、增大 Reporting Interval 的代价，以及 Linux -cflush 与 (drop-cache) 的权限要求。
aliases: [Fluent并行计时器, Total wall-clock time, Network Latency, Network Bandwidth, Reporting Interval, -cflush, drop-cache]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §43.9.1–§43.9.2, §43.9.4
    lines: "#L123908-#L124183"
related: ["[[Fluent并行架构-主机与计算节点职责及扩展性边界]]", "[[FluentGPGPU加速-AMG禁用模型与方程数上限]]", "[[FluentS2S视角因子-GPU加速限制与CFF不支持]]", "[[Fluent加速DO辐射-适用限制与一阶迎风约束]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent并行性能-计时器指标与缓存报告规则

> 覆盖：《Ansys Fluent User's Guide》§43.9.1 Checking and Improving Parallel Performance、§43.9.2 Parallel Performance Checks、§43.9.4 Linux file cache buffers（#L123908-#L124183）

## 检查与计时器入口

- `Parallel → Check`（Parallel 选项卡）识别：CPU cores 过载、CPU 时钟被 throttle、系统内存使用过高、有更快互联可用、partitions 不平衡（载入有效 mesh 时）（#L123908-#L123940）。
- Performance meter 默认始终启用；`Parallel → Timer → Usage` 看统计，`Parallel → Timer → Reset` 清历史（#L123940-#L123970）。

## 指标口径

| 指标 | 含义 | 判读要点 |
|---|---|---|
| Total wall-clock time | 总墙钟时间，含所有 solver 计时与通信 | **最关键**，用于对比串行求 speedup/efficiency（#L124000-#L124080） |
| Simulation wall-clock time | Total + 后处理（动画、monitors、文件 IO、用户交互） | 与 Total 有差时额外时间在后处理/IO（#L124040-#L124100） |
| Average wall-clock per iteration | 每迭代平均墙钟 | 观察迭代速度（#L123960-#L124040） |
| Global reductions per iteration / time | 全进程归约（求和、最大值等）次数与耗时 | 依赖算法/问题，不能由已知量直接算（#L123960-#L124040） |
| Message count per iteration | 点对点 send/receive 总数，不含 collective/global reductions | 高延迟网络更敏感；Ethernet 延迟高于 InfiniBand（#L123960-#L124040） |
| Data transfer per iteration | 每迭代传输字节 | 随问题规模、分区数、物理复杂度增；评估带宽（#L123960-#L124040） |
| LE solves per iteration | 线性系统求解次数 | 依赖物理/算法、不依赖网格；pressure-based 通常等于输运方程数（#L123960-#L124040） |
| LE global solves / time | AMG 最粗层推到单处理器的求解次数与耗时 | 未知数少，通常不损加速（#L123960-#L124040） |
| AMG cycles per iteration | 平均多重网格循环数 | 判断 AMG 收敛负担（#L123960-#L124040） |
| Relaxation sweeps / exchanges | 各层各方程松弛扫描次数 / 松弛通信次数 | exchanges 可少于 sweeps，因粗层移到单节点（#L123960-#L124040） |
| Time-step updates per iteration | 每迭代的时间步子迭代数 | —（#L124040-#L124080） |

## 网络 Latency 与 Bandwidth

- 入口：`Parallel → Network → Latency` / `Bandwidth`；控制台给出节点间矩阵及 min/max（#L124100-#L124140）。
- **Latency 表**：星号 `*` 标出**每行最大值**，延迟**越小越好**；无 speedup 时先查延迟（#L124100-#L124140）。
- **Bandwidth 表**：星号 `*` 标出**每行最小值**，带宽**越大越好**；大案例扩展差时查带宽（#L124100-#L124140）。
- 原书示例：延迟 n0-n1=48.0，行最大值出现在 n2-n5；带宽 n0-n1=111.8 MB/s，行最小值在 n3-n5，最大在 n0-n3（#L124100-#L124140）。

## 报告间隔与 Linux 文件缓存

- 增大 `Run Calculation` 的 `Reporting Interval` 可减少通信、提高性能；但**每个 report interval 结束前无法中断迭代**（#L124140-#L124160）。
- Linux 文件缓存占满会显著拖慢并行（大型算例尤其 AMD 平台）；即使退出 session，OS 也不立即释放，分配内存可能跨 NUMA 域。清理前须确保相关机器 idle（#L124160-#L124183）。
- 启动加 `-cflush`：仅 flush，可能耗时数分钟（取决于总内存），**不需 root**（#L124160-#L124183）。
- 启动后读 case 前执行 Scheme `(drop-cache)`：立即清 pagecache、dentries、inodes；需 sudo 权限执行 `/sbin/sysctl vm.drop_caches=3`（#L124160-#L124183）。

## 适用范围与边界

- 计时器数值受硬件、网络、算例共同影响，原书只定义口径不承诺阈值；应先用 `Parallel Check` 排除过载/throttle。
- `(drop-cache)` 是系统级清缓存，影响整机其他进程，生产集群使用前须确认无其他任务依赖缓存与内存。

## 相关

- [[Fluent并行架构-主机与计算节点职责及扩展性边界]]
- [[FluentGPGPU加速-AMG禁用模型与方程数上限]]
- [[FluentS2S视角因子-GPU加速限制与CFF不支持]]
- [[Fluent加速DO辐射-适用限制与一阶迎风约束]]
- [[Ansys Fluent User's Guide]]
