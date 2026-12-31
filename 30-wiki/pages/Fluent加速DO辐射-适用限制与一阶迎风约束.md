---
type: concept
title: Fluent加速DO辐射-适用限制与一阶迎风约束
question: Fluent 的 accelerated discrete ordinates (DO) 辐射求解器用什么离散格式与松弛因子，哪些模型/设置会触发回退标准 DO？
description: 依据 Fluent 2024 R2 用户指南 §43.9.3.3，说明 do-acceleration? 启用方式、加速时强制 first-order upwind 且 explicit relaxation=1.0、GPGPU 需 HPC licenses 和 NVIDIA MPS、Windows Ampere 不支持，并列出会回退标准 DO 的不兼容项。
aliases: [DO加速, accelerated DO, do-acceleration, discrete ordinates GPU, 离散坐标辐射加速]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §43.9.3.3
    lines: "#L124120-#L124183"
related: ["[[Fluent并行性能-计时器指标与缓存报告规则]]", "[[FluentS2S视角因子-GPU加速限制与CFF不支持]]", "[[FluentGPGPU加速-AMG禁用模型与方程数上限]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent加速DO辐射-适用限制与一阶迎风约束

> 覆盖：《Ansys Fluent User's Guide》§43.9.3 Acceleration of the Discrete Ordinates Radiation Solver（#L124120-#L124183）

## 启用与算法约束

- 加速 DO 比标准 DO 单次计算快，但可能需要更多迭代收敛；总仿真时间通常更短（#L124140-#L124160）。
- 启用文本命令：`define → models → radiation → do-acceleration?`（#L124140-#L124160）。
- **加速 DO 固定使用 first-order upwind**（忽略 DO Spatial Discretization 的原始选择），且 **explicit relaxation = 1.0**（#L124140-#L124160）。
- GPGPU offload 时用 GPU；没有 GPU 时也可用 CPU 核（#L124140-#L124160）。
- 用 GPGPU 建议先启动 NVIDIA MPS：`nvidia-cuda-mps-control -d`；用 Launcher 或 `-gpgpu=` 指定 GPU；需 HPC licenses；可用 `parallel/gpgpu/show`、`parallel/gpgpu/select`（#L124140-#L124160）。
- **Windows 上 Ampere GPU 不支持加速辐射求解**（#L124140-#L124160）。

## 自动回退标准 DO 的不兼容项

以下任一情形出现时，Fluent 自动回退标准 DO 并打印冲突信息（#L124140-#L124183）：

| 类别 | 不兼容设置/模型 |
|---|---|
| 几何/坐标 | Shells；Axisymmetric；Non-conformal interfaces |
| 多相 | Eulerian multiphase |
| 源项/UDF | UDF-specified DOM sources；UDF-specified emissivity weighting factor |
| 介质/物性缩放 | Porosity scaling of radiation；Non-participating medium |
| 离散/网格 | Pixelated interior；Non-isotropic scattering phase function |
| 格式 | 仅支持 upwind + explicit relaxation 1.0（其他组合不满足加速假设） |

## 适用范围与边界

- 加速 DO 是辐射求解器专用路径；与 AMG GPGPU offload、S2S 视角因子加速是不同机制，不能混为一谈。
- 采用加速 DO 时，解会因一阶迎风与显式松弛固定而与标准 DO 存在数值差异；验收需比较网格收敛与迭代数。

## 相关

- [[Fluent并行性能-计时器指标与缓存报告规则]]
- [[FluentS2S视角因子-GPU加速限制与CFF不支持]]
- [[FluentGPGPU加速-AMG禁用模型与方程数上限]]
- [[Ansys Fluent User's Guide]]
