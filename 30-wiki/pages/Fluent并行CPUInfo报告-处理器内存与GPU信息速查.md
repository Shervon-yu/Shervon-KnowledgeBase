---
type: concept
title: Fluent并行CPUInfo报告-处理器内存与GPU信息速查
question: Fluent 的 Parallel → CPU Info 报告提供处理器、GPU 与内存哪些信息，各字段用来判断什么，计时统计应看哪里？
description: §41.15：Parallel 功能区的 CPU Info 下可查看 CPU Info（各计算节点主机名、插槽×核心与超线程、时钟 MHz、负载、系统内存总量/可用量）、GPU Info（可用 GPU，合适 GPU 可加速 AMG）与 Memory Usage（各节点/主机的虚拟内存当前与峰值、Linux 的驻留内存及缺页数）；Time Usage 的计时口径另见并行性能页。
aliases: [CPU Info, GPU Info, Memory Usage, Fluent并行资源报告, CPU Info 报告]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.15 System Resource Usage
  lines: "#L118278-#L118402"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent并行性能-计时器指标与缓存报告规则]]", "[[Fluent求解摘要报告-两种输入摘要的内容与输出速查]]", "[[Fluent直方图-控制台报告内容与Print入口]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent并行CPUInfo报告-处理器内存与GPU信息速查

## 总览

Fluent 的 **Parallel** 功能区提供系统资源使用情况报告（§41.15 #L118278-#L118402）。它们不是求解结果，而是并行计算配置/性能诊断信息；CPU Info 与 Memory Usage 按计算节点/主机列出资源，GPU Info 列出可用 GPU。

| 报告入口 | 主要输出 | 典型用途 | 出处 |
|---|---|---|---|
| **CPU Info → CPU Info** | 每个计算进程所在机器：**Hostname、Sock × Core**（插槽数×每插槽核心数及超线程信息）、**Clock（MHz）**、**Load**、**System Mem（GB）Total / Available** | 核对各节点 CPU 核数/负载/系统内存是否足够，判断核数分配与机器是否匹配 | §41.15.1 #L118288-#L118326 |
| **CPU Info → GPU Info** | 列出**可用 GPU**；合适的 GPU 可用于加速 **AMG** 求解 | 确认 Fluent 是否看到 GPU，以及是否可启用 GPU 加速 AMG | §41.15.1 #L118288-#L118326 |
| **CPU Info → Memory Usage** | 按节点、按主机给出内存使用：**Current virtual memory usage**（报告时刻虚拟内存）、**Peak virtual memory usage**（峰值）；Linux 下另有 **Resident Mem Usage Current / Peak** 与 **Page Faults** 计数 | 评估作业内存需求、规划并行作业规模、诊断因内存/换页导致的性能下降 | §41.15.2 #L118328-#L118369 |
| **CPU Info → Time Usage** | CPU 计时器与求解器计时统计 | 定位时间花在何处的计时口径详见 §43.9 与既有页 [[Fluent并行性能-计时器指标与缓存报告规则]] | §41.15.3 #L118371 起 |

## 字段说明

- **CPU Info**：表中主机、插槽×核心、超线程信息反映分配给当前并行计算进程的机器硬件与进程布局；Load 与 System Mem Available 帮助判断节点是否被其它作业占用（§41.15.1）。
- **GPU Info**：列出 Fluent 可用的 GPU；合适的 GPU 可用于加速 AMG。是否实际启用 GPU 加速仍以 AMG/求解器相关设置为准（§41.15.1）。
- **Memory Usage**：
  - **Virtual Memory** 的当前值与峰值反映求解进程申请/达到的虚拟地址空间规模；**峰值（Peak）**对规划后续同规模作业所需内存更有参考意义（§41.15.2）。
  - **Resident Memory**（驻留物理内存）仅在 **Linux** 上报告当前与峰值；Windows 不提供该项（§41.15.2）。
  - **Page Faults** 是缺页计数，异常高时往往伴随物理内存不足/换页，是性能诊断线索（§41.15.2）。
- 以上报告用于**监控与诊断**，不改变求解器设置或计算结果（§41.15）。

## 与 Time Usage 的分工

- 本页覆盖处理器、GPU 与内存三类信息（§41.15.1–§41.15.2）。
- §41.15.3 **Process and Model Timers（Time Usage）** 报告 CPU timings、solver timings、全局归约、消息/数据传输、AMG 循环、求解步更新等计时指标；其字段口径与缓存报告规则已有专页 [[Fluent并行性能-计时器指标与缓存报告规则]]，此处不再重复。
- 需要把资源报告与性能计时结合排查时，先看 CPU Info/Memory Usage 确认核数、内存、GPU 与负载，再看 Time Usage 定位耗时项（§41.15）。

## 相关

- [[Fluent并行性能-计时器指标与缓存报告规则]]
- [[Fluent求解摘要报告-两种输入摘要的内容与输出速查]]
- [[Fluent直方图-控制台报告内容与Print入口]]
