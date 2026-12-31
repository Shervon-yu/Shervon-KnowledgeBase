---
type: concept
title: Fluent并行启动-GPGPU数与进程数整除条件
question: 在 Fluent 并行启动时，每台机器的求解进程数、机器数与 GPGPU 数量必须满足什么整除关系，何时 GPGPU 设置被忽略？
description: 依据 Fluent 2024 R2 用户指南 §43.2–§43.4，给出每机 solver processes 相同且可被机器数及每机 GPGPU 数整除的双重条件、表 43.1 的可配组合与失败示例，并汇总 Windows/Linux 命令行 -gpgpu 的计数口径。
aliases: [GPGPU整除, gpgpu per machine, nprocs mod M, offload GPGPU, Fluent GPGPU 启动条件]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §43.2–§43.4
    lines: "#L122458-#L123073"
related: ["[[Fluent并行架构-主机与计算节点职责及扩展性边界]]", "[[Fluent并行启动-主机文件格式与调度器远程规则]]", "[[Fluent并行计算与平台MPI限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent并行启动-GPGPU数与进程数整除条件

> 覆盖：《Ansys Fluent User's Guide》§43.2–§43.4（#L122458-#L123073）

## 判据

在 Launcher 的 `Solver GPGPUs per Machine (Offload Mode)` 或命令行 `-gpgpu=ngpgpus` 中启用 GPGPU offload 时，必须同时满足（#L122481-#L122498）：

1. 所有机器的 solver processes 数相同；
2. 每台机器的 solver processes 数能被该机器的机器数（每机共享的 solver 进程组数）整除；
3. 每组的进程数能被每台机器的 GPGPU 数整除。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $n_{\text{procs}}\bmod M=0,\quad \dfrac{n_{\text{procs}}}{M}\bmod n_{\text{GPU}}=0$ | （43-1） |
| **文字式** | $\text{每机求解进程数}\bmod\text{每机机器数}=0,\quad \dfrac{\text{每机求解进程数}}{\text{每机机器数}}\bmod\text{每机GPU数}=0$ |  |

变量：$n_{\text{procs}}$ 为每机 solver processes 数，$M$ 为每机机器数（Launcher 表 43.1 的 machine count），$n_{\text{GPU}}$ 为每机 GPGPUs 数；均为无量纲整数计数。#L122481-#L122498 给出的表 43.1 合法组合：

| 每机机器数 M | 每机进程数 nprocs | 可用 ngpgpus |
|---:|---:|---|
| 1 | 4 | 1、2、4 |
| 4 | 12 | 1、3 |
| 4 | 22 | 不整除：忽略 ngpgpus 并禁用 GPGPU |

- **忽略情形**：Launcher 示例 M=4、nprocs=22 时 22 不能被 4 整除，设置被忽略且 GPGPU 加速不可用（#L122498-#L122503）。
- **命令行口径**：Windows 与 Linux 的 `-gpgpu=ngpgpus` 均按上述同一条件检查；用 `-gpgpu` 时各机器上的进程数必须相等（#L122790-#L122800、#L123000-#L123015）。

## 其它启动计数规则

- `-t nprocs` 设定并行进程数；配有 `-cnf=hosts` 时，从文件/列表中的第一台机器开始取用（如列 8 台而 `-t4` 只用前 4 台；不适用于 CCS，Windows；#L122777-#L122790、#L122988-#L123000）。
- Linux 的 `-cnf` 也可直接给逗号分隔机器列表（#L122988-#L123000）。
- 主机文件列出的机器若多于 `-t`，多余机器不参与本次并行（#L122777-#L122790）。
- GPGPU 的 offload 加速仅面向 AMG 线性求解，不改变并行架构本身（#L123784-#L123800）。

## 适用范围与边界

- 本条只约束 Launcher/命令行启动并开启 GPGPU offload 的情形；关闭 GPGPU 时仍须满足主机列表与 `-t` 的匹配规则。
- GPU 型号支持列表、AMG 方程数上限与禁用模型见 `Fluent并行性能-计时器指标与检查项` 与 AMG GPGPU 相关专门说明。

## 相关

- [[Fluent并行架构-主机与计算节点职责及扩展性边界]]
- [[Fluent并行启动-主机文件格式与调度器远程规则]]
- [[Fluent并行计算与平台MPI限制]]
- [[Ansys Fluent User's Guide]]
