---
type: concept
title: FluentGPU求解器启动与退出流程
question: 如何从 Fluent Launcher 或命令行启动 Fluent GPU 求解器，命令行 GPU/CPU 进程数如何分配，如何退出？
description: 仅 Enterprise 许可；Launcher 选 Solution、勾 Native GPU Solver 并选 GPU ID，CPU Processes 须≥GPU 数；命令行 `fluent 3d -tn -gpu`（单精度）或 3ddp（双精度），n 指定 CPU 进程并影响所用 GPU（少于可用数→用 n 个 GPU；≥→全用），可用 -gpu=ID 指定；
aliases: [Starting the Fluent GPU Solver, Fluent GPU求解器启动, GPU solver command line, fluent 3d -gpu]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §37.4
    lines: "#L108337-#L108412"
  - book: Ansys Fluent User's Guide
    section: §37.5
    lines: "#L108413-#L108416"
related: ["[[FluentGPU求解器定义与驱动要求]]", "[[FluentGPU求解器基本分析流程]]", "[[FluentGPU求解器CPU进程与界面规则]]", "[[Fluent启动命令行关键选项与默认值]]", "[[Fluent许可等级与功能边界]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentGPU求解器启动与退出流程

> 覆盖：《Ansys Fluent User's Guide》§37.4（#L108337-#L108412）、§37.5（#L108413-#L108416）。页型：P-02 操作流程页。

## 前提

- **许可**：Fluent GPU Solver 仅在 **Enterprise** 许可等级可用（§37.4.1 #L108357；§37.4.2 #L108387）。
- 先确认机器 GPU 与驱动：`nvidia-smi` 列出 GPU 及 ID（0–7）与当前使用情况（§37.4.2 #L108389）；驱动/软件版本见 [[FluentGPU求解器定义与驱动要求]]。

## 路线 A：Fluent Launcher 启动（§37.4.1）

| 步 | 操作 | 说明 |
|:---:|:---|:---|
| 1 | 打开 Fluent Launcher | 参见原文 Starting Ansys Fluent Using Fluent Launcher（p.180）（#L108351） |
| 2 | Capability Level 下拉选 **Enterprise** | 只有 Enterprise 许可等级可用 GPU 求解器（#L108353-#L108357） |
| 3 | 左上选择列表选 **Solution** | （#L108359） |
| 4 | Solver Options 下勾 **Native GPU Solver** | （#L108361）；界面为整页截图 `整页图-p3791_2090.jpg`，不引 |
| 5 | 多 GPU 时勾选要用的 GPU ID | 每个额外使用的 GPU 需额外一个 CPU 进程，且会自动加到 Parallel (Local Machine) 下（#L108365） |
| 6 | （可选）Parallel (Local Machine) 下增大 **CPU Processes** | 用多 CPU 进程并行进行 case setup 与 postprocessing；指定的 CPU Processes 数须 **≥ GPU 数**（#L108367） |
| 7 | （可选）选起始文件 Case / Case and Data / Mesh / Journal | 选中后启动会自动加载所选文件，Start 按钮变为 Start With Selected Options（#L108373） |
| 8 | 点 **Start** | （#L108375） |

CPU Processes **只用于 case setup 与 postprocessing，不参与 GPU 求解器计算**（§37.4.1 #L108369；§37.4.2 #L108399）；详见 [[FluentGPU求解器CPU进程与界面规则]]。

## 路线 B：命令行启动（§37.4.2）

### 启动前环境

- **Windows**：在命令行启动前，先执行 Ansys Fluent 目录下的 `setenv.exe`（例如 `C:\Program Files\ANSYS Inc\v242\fluent\ntbin\win64`），确保主目录路径在命令搜索路径环境变量中（#L108379）。
- **Linux**：最佳图形驱动自动选择；未检测到所需图形支持时默认用 X11 驱动；确需其他驱动可加 `-setenv="HOOPS_PICTURE=driver_name"`（driver_name 为期望的图形驱动）（#L108383）。
- 在命令提示符窗口运行 `nvidia-smi` 可显示可用 GPU 及当前占用；每块 GPU 的 ID 为 0 到 7（#L108389）。

### 启动命令与精度

| 目标 | 命令（原文格式） | 出处 |
|:---|:---|:---|
| 单精度 GPU 求解器（Solution 模式） | `fluent 3d -tn -gpu`（原文 `-tn` 实为 `-t<n>`，n 为进程数，OCR 待核） | #L108391-#L108393 |
| 双精度 GPU 求解器 | 把 `3d` 换成 `3ddp`：`fluent 3ddp -tn -gpu` | #L108395 |

### 参数 n 与 GPU 的分配规则（#L108399-#L108405）

| 机器 GPU 情况与 n | GPU 求解器实际使用 |
|:---|:---|
| 仅有 1 块 GPU | 使用该 1 块 GPU；n 只指定并行 CPU 进程数（#L108401） |
| 多块 GPU 且 **n < 可用 GPU 数** | 使用 n 个 CPU 进程和 n 个 GPU；默认按 `nvidia-smi` 列出顺序取前 n 个 GPU（#L108403） |
| 多块 GPU 且 **n ≥ 可用 GPU 数** | 使用 n 个 CPU 进程和机器上全部可用 GPU（#L108405） |

- **Linux 多节点**：多节点 GPU 配置下所选 GPU 数取决于 `-tn` 与 `-scheduler_ppn=m`（m 为每节点分配的进程数，`-tn` 为总 GPU/进程数）。例：共 32 进程、想跑 2 节点，输入 `-t32 -scheduler_ppn=16`（原文 `scheduler_ppn=16`），即 2 节点、每节点 16 进程（#L108409）。
- **手动指定 GPU**：把 `-gpu` 设为 GPU ID 列表。例：`fluent 3d -t3 -gpu=1,2,4` 使用第 2、3、5 块 GPU（ID 1、2、4）（#L108411）。
- 注意 CPU 进程只用于 setup/postprocessing，不参与 GPU 计算（#L108399）。

## 退出（§37.5）

- 在 **File** ribbon 标签选 **Exit**，或点应用窗口右上角按钮；点后者会弹出 Question 对话框确认是否继续（#L108415）。关闭后进程结束，无额外保存步骤原文说明；计算数据保存按常规 case/data 写出（§37.3 #L108333）。

## 相关

- [[FluentGPU求解器定义与驱动要求]]
- [[FluentGPU求解器基本分析流程]]
- [[FluentGPU求解器CPU进程与界面规则]]
- [[Fluent启动命令行关键选项与默认值]]
- [[Fluent许可等级与功能边界]]
- [[Ansys Fluent User's Guide]]
