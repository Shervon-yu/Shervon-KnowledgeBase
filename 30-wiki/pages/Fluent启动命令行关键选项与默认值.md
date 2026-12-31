---
type: concept
title: Fluent启动命令行关键选项与默认值
question: Fluent 命令行启动按选项名查 -g、-gr、-gu、-driver、-h、-t、-tm、-command 等各是什么语义，默认值与适用条件有哪些？
description: 依据用户指南 §4.1.3–§4.1.6 的启动选项查表页：三种无界面模式区别、图形驱动清单与自动选择、Cortex 堆默认 18000000 不可调低、-command 上限 10 条且先于 journal 执行、-tm≤-t、启动超时 600 s 及豁免与延长方式；Windows 切换进程数约束另见专页。
aliases: [fluent command line options, fluent -g, fluent -driver, FLUENT_START_COMPUTE_NODE_TIME_OUT, 启动选项]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.1
    lines: "#L8584-#L9247"
related: ["[[Fluent批处理运行与ExitOnError]]", "[[Fluent单精度与双精度求解器的选择]]", "[[Fluent网格与求解模式切换流程]]", "[[Fluent模式切换后的进程数约束]]", "[[Fluent检查点与保存退出流程]]", "[[Fluent界面显示与图形驱动已知限制]]", "[[Ansys Fluent User's Guide]]", "[[Fluent只读设置模式-不读网格的设置审查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent启动命令行关键选项与默认值

## 查询对象与口径

本页按“命令行选项或配置键 → 语义/默认值/适用条件”查 2024 R2 用户指南 §4.1.3–§4.1.6。启动形式 `fluent <version> [options]`，version 取 `2d/3d/2ddp/3ddp`；`fluent -help` 列出可用选项。完整选项表见原书表 4.1；本页收载有默认值、上限或平台条件者。

## 键值表

### 无界面三模式

| 选项 | GUI | 图形窗口 | 典型用途 |
|:--|:--|:--|:--|
| `-g` | 无 | 无 | 提交批处理作业 |
| `-gr` | 有 | 无 | 配合 `-i <journal>` 后台运行 |
| `-gu` | 无 | 有（显示但不可交互） | 批处理中仍出图 |

### 图形驱动 `-driver <name>`

| 键或条件 | 行为与默认 |
|:--|:--|
| 未显式指定驱动 | Fluent 自动选择最适合运行环境的驱动；Linux 检测不到所需图形支持时默认回退 X11 |
| 可选驱动 | Linux `opengl2/opengl/x11/null`；Windows `opengl2/opengl/dx11/msw/null`；`null` 禁用图形显示；会话内 `display/set/rendering-options/driver` 可列全部可用驱动 |
| Windows OpenGL | 已弃用（deprecated），某些情形致意外关闭 |
| 驱动 `x11/msw/null` | 显示图形或存图的渲染/保存速度显著变慢 |
| 环境变量 `HOOPS_PICTURE` | 可强制指定驱动 |

### 其余关键选项

| 选项 | 语义与默认值/条件 |
|:--|:--|
| `-h<heap size>` | Cortex（管理 GUI 与图形）堆空间；默认 18000000，**不可低于默认值**；调大增加内存占用 |
| `-t<x>` / `-tm<x>` | 求解/网格进程数；`-tm` 值必须 ≤ `-t` 值 |
| `-meshing` | 以网格模式启动，version 必须为 `3d` 或 `3ddp` |
| `-command="<TUI command>"` | 启动即执行完整文本命令（不能依赖后续交互输入）；**最多 10 条**、按输入顺序执行；与 `-i` 同用时先于 journal 执行 |
| `-i <journal>` | 启动即读 journal；可重复多个 `-i` 连读多个 journal |
| `-case <path> [-data]` | 启动即读 case；加 `-data` 时同名 data 须与 case 同目录同名（扩展名除外） |
| `-license=<x>` | 指定许可等级，`<x>`＝enterprise 或 premium |
| `-gpgpu=<n>` | 每机 GPGPU 数（AMG/DO 加速卸载模式）；仅并行可用，Linux 与 Win64 |
| `-gpu[=<n>]` | 原生 GPU 求解器；可指定设备号如 `-gpu=1,2,4`；实际用 GPU 数＝所选 GPU 数与 CPU 进程数的较小者 |
| `-post` | 仅前后处理版本，不能计算；等效 Launcher 的 Pre/Post Only |
| `-platform=intel` | 加载 AVX2 优化二进制，仅 Linux 且 CPU 支持 AVX2 |
| `-cflush` | 分配内存时确保刷新文件缓存缓冲，可能改善性能；仅 Linux |
| `-affinity=<x>` | 进程绑核：Linux `off`（默认，MPI 管理）/`core`/`sock`；Windows `1`（本地共享内存默认）/`off`（集群或微软调度器默认）/`numa` |
| `-setenv="<var>=<value>"` | 启动前显式设环境变量，可多次；`-setenv="<var>="` 为取消设置 |
| `-gui_machine=<hostname>` | 指定 Cortex 运行机器（默认与计算节点 0 同机）；仅 Linux；不带值则在提交命令的机器上运行 |
| `-scheduler=lsf/pbs/sge/slurm`、`-schost/-scport/-scname` | 调度器与 System Coupling 选项族；仅按原书表列，细节见对应章节 |

### 启动超时配置

| 键或条件 | 默认/行为 |
|:--|:--|
| 启动超时默认值 | 启动超过 **10 分钟（600 s）**未完成即自动中止 |
| 不中止的三种情形 | 向调度器提交时的 `-node_only` 模式；微软调度器非批处理模式；混合 Windows/Linux 且节点提交给调度器 |
| `FLUENT_START_COMPUTE_NODE_TIME_OUT` | 环境变量 `<x>`（秒，>600）可延长；或启动加 `-setenv="FLUENT_START_COMPUTE_NODE_TIME_OUT=<x>"` |

## 例外与未定项

- 工作目录不能设为 UNC 路径，Windows 须先映射驱动器；UNC 权限要求见文件 IO 页。
- Windows 切换后进程数约束不在本页展开，见 [[Fluent模式切换后的进程数约束]]。
- 部分原书示例命令行（System Coupling 初始化命令、窗口 geometry 语法行）在 md 中缺失，未重建（OCR 待核）。
- 调度器与 System Coupling 选项的专项限制见原书对应章节，本页不推演。

## 相关

- [[Fluent批处理运行与ExitOnError]]：`-g/-i` 与出错退出。
- [[Fluent单精度与双精度求解器的选择]]：version 参数中精度后缀。
- [[Fluent模式切换后的进程数约束]]：Windows 与 Linux 的切换进程数。
- [[Fluent检查点与保存退出流程]]：启动后的中断保存。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
