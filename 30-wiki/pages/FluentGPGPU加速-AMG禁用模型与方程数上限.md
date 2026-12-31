---
type: concept
title: FluentGPGPU加速-AMG禁用模型与方程数上限
question: Fluent 用 GPGPU offload 加速 AMG 时最多支持几个耦合方程，哪些模型激活后不能使用，如何启用/查看/选择 GPU？
description: 依据 Fluent 2024 R2 §43.6，AMG GPGPU offload 支持 5 个 coupled equations、需 HPC licenses，population balance 或 Eulerian multiphase 激活时禁用；-gpgpu 与 parallel/gpgpu 命令启用，默认只加速 coupled systems，coupled/scalar 不可混用。
aliases: [AMG GPGPU, GPGPU offload, parallel/gpgpu, Fluent GPU加速, HPC licenses]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §43.6
    lines: "#L123784-#L123853"
related: ["[[Fluent并行启动-GPGPU数与进程数整除条件]]", "[[Fluent并行性能-计时器指标与缓存报告规则]]", "[[Fluent并行计算与平台MPI限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentGPGPU加速-AMG禁用模型与方程数上限

> 覆盖：《Ansys Fluent User's Guide》§43.6 Using GPGPUs With the AMG Solver（#L123784-#L123853）

## 定义与支持范围

- GPGPU offload 用 GPU 加速 Fluent 的 **AMG 线性求解**；每个线性系统最多 **5 个耦合方程（coupled equations）**；需相应 **HPC licenses**（#L123784-#L123800）。
- 支持的 GPU 型号以 Ansys 官方在线列表为准；启动并行时各机器 solver processes 数必须相同，且每机进程数能被每机 GPGPUs 数整除（#L123800-#L123820；公式见 `[[Fluent并行启动-GPGPU数与进程数整除条件]]`）。

## 禁用与限制

以下情况 **不使用 AMG GPGPU**（#L123800-#L123825）：

| 条件 | 说明 |
|---|---|
| Population balance model 激活 | 即使方程数≤5 也禁用 |
| Eulerian multiphase 激活 | 禁用 |
| 耦合方程数 >5 | 超出支持上限 |

- Workbench 中不能通过 Setup Cells、Solution Cells、RSM 更新或 Parameter Sets 更新来设置 GPGPUs（#L123810-#L123825）。

## 启用方式

1. Launcher：`Solver GPGPUs per Machine (Offload Mode)`，或命令行 `-gpgpu=ngpgpus`（各机进程数相等；#L123820-#L123840）。
2. TUI：`parallel/gpgpu/show` 列出可用 GPU；`parallel/gpgpu/select` 选择 offload 用 GPU，数量最多为启动时指定的 GPGPU 数（#L123830-#L123853）。
3. 默认 GPGPU 加速**自动用于 coupled systems**，不用于 scalar systems（scalar 通常不昂贵）；可经 `solve/set/amg-options/amg-gpgpu-options/` 对 coupled 或 scalar 系统分别启停、选择 AMG 或 FGMRES 及求解器选项（#L123840-#L123853）。
4. **互斥规则**：用上述菜单时只能对 coupled 或只对 scalar 系统启用 GPGPU，二者不能混用（#L123840-#L123853）。

## 适用范围与边界

- Offload 模式只覆盖 AMG 线性求解，不表示所有求解器/模型都获得 GPU 加速；压力-速度耦合之外的标量输运默认不卸载。
- 方程数上限按每个线性系统计；多相模型激活状态优先于方程数判定。
- Arm 平台不支持 GPGPU offload，见 Arm 页。

## 相关

- [[Fluent并行启动-GPGPU数与进程数整除条件]]
- [[Fluent并行性能-计时器指标与缓存报告规则]]
- [[Fluent并行计算与平台MPI限制]]
- [[Ansys Fluent User's Guide]]
