---
type: concept
title: FluentDPM-UseDPMDomain与并行负载均衡
question: Fluent 在 Hybrid 并行下何时应启用 Use DPM Domain，它带来什么收益与代价，配合 dpm-load-balancing 与 partition-method-hybrid-2domain 两个 TUI 命令各做什么？
description: 依据 Fluent 2024 R2 用户指南 §24.10（P-04 查表页，#L84250-#L84268）：Use DPM Domain 在 Hybrid 下用单独域做颗粒追踪（与 root 计算域分离，求解过程在域间复制流场与 DPM 变量），可独立平衡连续相与离散相负载，颗粒分布不均时显著改善负载均衡与可扩展性，代价是额外内存；
aliases: [Use DPM Domain, dpm-load-balancing, partition-method-hybrid-2domain, Hybrid Options, DPM Domain]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.10
    lines: "#L84250-#L84268"
related: ["[[FluentDPM-并行追踪模式选择与使用限制]]", "[[FluentDPM-Hybrid并行结果复现性与源项累加顺序]]", "[[FluentDPM-与其他模型及并行方法的兼容性限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-UseDPMDomain与并行负载均衡

> 覆盖：《Ansys Fluent User's Guide》§24.10（#L84250-#L84268）。页型：P-04 查表页。

## Use DPM Domain

- **位置**：Hybrid 下的 **Hybrid Options**（DPM 对话框），选项名 **Use DPM Domain**（`#L84252`）。
- **做法**：用单独的域做颗粒追踪，与 **root 计算域**分离；求解过程在域间复制流场与 DPM 变量（`#L84252`）。
- **收益**：连续相与离散相负载可独立平衡；**颗粒分布不均时**显著改善负载均衡与可扩展性（`#L84252`）。
- **代价**：额外内存（`#L84252`）。
- **限制**：见 Limitations on Using the Hybrid Parallel Method（p.2710）；兼容性另见 [[FluentDPM-与其他模型及并行方法的兼容性限制]]（`#L84254`）。

## 配套 TUI 命令（`#L84256-#L84266`）

| 命令路径 | 作用 | 输入与建议 |
|:--|:--|:--|
| `parallel → partition → set → dpm-load-balancing` | 启用动态负载均衡 | 提示输入负载不均衡阈值百分比与每隔多少 DPM 迭代尝试负载均衡；建议保留默认值 |
| `define → models → dpm → parallel → expert → partition-method-hybrid-2domain` | 启用更细粒度分区方法 | 可更快，尤其在低到中等处理器数时 |

## 选用判据

- 颗粒空间分布明显不均、Hybrid 并行可扩展性受限时考虑启用 Use DPM Domain 与 dpm-load-balancing（`#L84252-#L84256`）。
- 内存紧张时注意 Use DPM Domain 的额外内存代价（`#L84252`）。
- 处理器数低到中等且想加速分区时用 `partition-method-hybrid-2domain`（`#L84266`）。

## 相关

- [[FluentDPM-并行追踪模式选择与使用限制]]：Hybrid 等三种模式总览。
- [[FluentDPM-Hybrid并行结果复现性与源项累加顺序]]：Hybrid 源项顺序复现性。
- [[FluentDPM-与其他模型及并行方法的兼容性限制]]：Use DPM Domain 被抑制等兼容性限制。
