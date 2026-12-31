---
type: concept
title: FluentDPM-并行追踪模式选择与使用限制
question: Fluent DPM 的三种并行追踪模式（Shared Memory、Message Passing、Hybrid）各适合什么硬件与场景、在 DPM 对话框哪里选、与多相流模型或串行 UDF 联用时有何限制、file 注射写文件有何前提、共享内存模式的线程与内存限制是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.10（P-05 选型对照页）：Shared Memory 仅 Linux 共享内存多处理器机，与 VOF/mixture/Eulerian 多相模型不兼容，18.2 起串行时不兼容 serial UDF，host 须容纳全网格，Windows 仅 host 串行；Message Passing 适合分布式内存集群；
aliases: [Shared Memory, Message Passing, Hybrid, Workpile Algorithm, DPM parallel, Thread Control, file injection parallel limit]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.10
    lines: "#L84180-#L84271"
related: ["[[FluentDPM-Hybrid并行结果复现性与源项累加顺序]]", "[[FluentDPM-UseDPMDomain与并行负载均衡]]", "[[FluentDPM-与其他模型及并行方法的兼容性限制]]", "[[FluentDPM-轨迹汇总报告设置与存储规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-并行追踪模式选择与使用限制

> 覆盖：《Ansys Fluent User's Guide》§24.10（#L84180-#L84241）。页型：P-05 选型对照页。

## 三种模式对照

| 模式 | 适用硬件/场景 | 实现与要点 | 限制 |
|:--|:--|:--|:--|
| **Shared Memory** | 仅 Linux；host 所在机器为足够大的共享内存多处理器机 | POSIX Threads；颗粒计算全由 host 管理；启用后可勾 Workpile Algorithm 与 Number of Threads（默认=并行指定的计算节点数，可增至可用处理器数，当颗粒计算量大于流动计算时） | 与 VOF、mixture、Eulerian 多相流模型联用时**不可选**；自 18.2 起在串行时与 serial UDF 不兼容；host 须有足够内存容纳全网格；Windows 无 POSIX Threads，只有 host 串行追踪；Workpile Algorithm 对壁膜边界不可用（选 wall film 自动禁用） |
| **Message Passing** | 通用分布式内存集群 | 计算节点在本地分区做颗粒功，颗粒迁移通过消息传递；host 无特殊要求 | pathline 默认在 host 串行计算；可在分布式内存并行算 pathline（选 Message Passing 并行选项） |
| **Hybrid**（默认） | 现代多核、内存充足集群 | Message Passing + OpenMP 动态负载均衡（不迁移单元），共享内存机亦可用；计算节点本地算颗粒，OpenMP 线程按颗粒负载派生，颗粒迁移用消息传递；每机最大线程数由 Thread Control 控制，默认=每机节点进程数 | pathline 默认 host 串行（可选并行）；完整限制见 Limitations on Using the Hybrid Parallel Method（p.2710） |

（`#L84182-#L84202`、`#L84204-#L84224`）

## 选择准则

1. **存在多相流模型（VOF、mixture、Eulerian）与 DPM 联用**：不能选 Shared Memory，只能用 Message Passing 或 Hybrid（`#L84186` 附近；并见 [[FluentDPM-与其他模型及并行方法的兼容性限制]]）。
2. **Linux 单机大共享内存多处理器 + 串行 UDF 需求**：Shared Memory 虽可多线程但受 serial UDF 不兼容限制（`#L84186`）。
3. **分布式内存集群**：Message Passing，或默认 Hybrid 以获得多核动态负载均衡（`#L84202-#L84224`）。
4. 三种并行模式可在会话中**随时无缝切换**（`#L84224` 附近）。

## 并行作业的文件前提

用 **file 注射**或把 DPM 汇总报告**直接写文件**（MPI 或 Hybrid 追踪）时要求：运行 compute-node zero 的机器与 host 机器相同或为同 OS 类型（Windows/Linux），两机以相同路径规范访问同一文件系统；否则可用 transcript 记录控制台输出，报告存为 transcript 文件（`#L84190-#L84192`）。DPM 专用并行 UDF 见 Fluent Customization Manual；MPI/Hybrid 可启用自动负载均衡并给单元内的颗粒步数适当权重（Using Partitioning and Load Balancing Dialog Box，p.4353）（`#L84236-#L84240`）。

## Thread Control

- 位置：Parallel → Thread Control（`#L84225` 附近）。
- 选项：Number of Node Processes on Machine、Number of Cores on Machine（默认）、Fixed Number（一般不推荐）（`#L84232-#L84234`）。

## 相关

- [[FluentDPM-Hybrid并行结果复现性与源项累加顺序]]：Hybrid 结果差异与 fix-source-term-accumulation-order。
- [[FluentDPM-UseDPMDomain与并行负载均衡]]：DPM Domain 与 dpm-load-balancing。
- [[FluentDPM-与其他模型及并行方法的兼容性限制]]：并行兼容性限制表（§24.1）。
- [[FluentDPM-轨迹汇总报告设置与存储规则]]：汇总报告写文件。
