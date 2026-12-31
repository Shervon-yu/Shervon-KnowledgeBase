---
type: concept
title: Fluent并行启动-主机文件格式与调度器远程规则
question: Fluent 并行启动时主机文件怎样写、调度器和远程 Linux 节点如何配置，线程控制与网络连通性检查各自有哪些固定规则？
description: 依据 Fluent 2024 R2 用户指南 §43.2–§43.4、§43.7、§43.8，整理 hosts 文件格式与 round-robin 块分配、Windows/Linux 的 MPI/互联默认、LSF/SGE/PBS/Slurm 与远程 Linux 启动步骤，以及线程控制默认和连通性报告字段。
aliases: [Fluent hosts文件, Fluent并行调度器, Fluent远程Linux节点, Thread Control, 网络连通性检查]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §43.2–§43.4, §43.7, §43.8
    lines: "#L122458-#L123073"
  - book: Ansys Fluent User's Guide
    section: §43.7–§43.8
    lines: "#L123854-#L123907"
related: ["[[Fluent并行启动-GPGPU数与进程数整除条件]]", "[[Fluent并行架构-主机与计算节点职责及扩展性边界]]", "[[Fluent Arm计算节点-支持模式与限制清单]]", "[[Fluent并行计算与平台MPI限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent并行启动-主机文件格式与调度器远程规则

> 覆盖：《Ansys Fluent User's Guide》§43.2–§43.4、§43.7、§43.8（#L122458-#L123073、#L123854-#L123907）

## 一、主机文件（hosts / -cnf）

- 机器名可用逗号或空格分隔，或用 hosts 文件；hosts 文件名**不得含空格**（`hosts.txt` 可以，`my hosts.txt` 不行）（#L122781-#L122790）。
- **最后一项后必须留空行**；多处理器机器可重复列名（如 machine1 两 CPU 写两次）（#L122781-#L122790）。
- 默认按连续块把进程尽量均分给机器；`machine X : Y` 指定该机取 Y 个进程块；块大小设 1 即完全 round-robin（#L122570-#L122590）。
- 不在当前工作目录的 hosts 文件必须写全路径，否则可报 `Error: file "hosts.txt" does not exist!`（#L122540-#L122570）。
- Launcher 选 `Select IP Interface` 等价命令行 `-host_ip=host:ip`；安全软件断 socket 可报 `The fl process could not be started.`，除加白名单外可改选合适 IP（#L122560-#L122600）。

## 二、命令行与 MPI/互联默认

| 平台 | 默认互联 | 默认 MPI 规则 | 关键注意 |
|---|---|---|---|
| Windows 64-bit | ethernet（可选 infiniband） | Intel MPI；>64 logical cores 用 Microsoft MPI；`-mpi=msmpi` / `-mpi=intel` | Intel 混合硬件设 `I_MPI_PLATFORM none`；Intel MPI 不支持 Microsoft Job Scheduler（#L122780-#L122850） |
| Linux lnamd64 | auto-select 最佳（ethernet / ethernet.efa / infiniband） | Ethernet、Ethernet.EFA、InfiniBand 默认 intel，也可 openmpi；Omni-Path 仅 intel | openmpi 需 OFED≥4.4 及兼容调度器；`-scheduler_tight_coupling` 启用调度器原生远程访问（#L122980-#L123040） |

- 命令行通用形式：`fluent version -t nprocs [-gpgpu=ngpgpus] [-p interconnect] [-mpi=mpi_type] [-cnf=hosts]`（#L122758-#L122790、#L122943-#L122990）。
- Linux 无图形集群若键盘输入异常，设 `QT_XKB_CONFIG_ROOT=/usr/share/X11/xkb`；启动会在 `/tmp` 建小文本文件，可用 `export FL_TMP-DIR=directory` 改位置（#L122943-#L122975）。
- Linux 集群多节点并行一般要求对全部节点无密码 ssh：`ssh-keygen` 生成密钥，SSH1 把 `~/.ssh/identity.pub`、SSH2 把 `~/.ssh/id_dsa.pub` 加入远端 `~/.ssh/authorized_keys`/`authorized_keys2`（#L123040-#L123073）。
- Windows Microsoft Job Scheduler：`-ccp head-node-name`（可加 `-jobid=job-id`）；资源未就绪用 `-jobid=-1`，取消提交的 pending job（#L122850-#L122930）。

## 三、Linux 调度器与远程 Linux 节点

1. Launcher 的 Scheduler 页选 LSF、SGE、PBSPro 或 Slurm（Windows 连 Linux 时同样可用）；Windows 还可用 Microsoft HPC Job Scheduler（#L122600-#L122700）。
2. LSF 可设 Checkpointing（目录默认当前工作目录；Period 单位为分钟，不填则仅调用 `bchkpnt` 才检查点）；SGE 填 qmaster/Queue/pe 或用 settings 文件；PBSPro/Slurm 填 Queue 或 partition；Slurm 的 GPUs Per Node 仅在启用 Native GPU Solver 时可编辑（#L122620-#L122700）。
3. `Node Only` 只向调度器提交计算节点进程，cortex/host 在提交前启动；`Tight Coupling` 仅 SGE/PBSPro 且 Cortex 须在调度环境内（Node Only 或 First Allocated Node 时可用）（#L122660-#L122700）。
4. Remote 页：勾 `Use Remote Linux Nodes`，填 Remote Fluent Root Path（如 `.../ansys_inc/v242/fluent`）与 Working Directory，Remote Spawn Commands 选 SSH（须无密码）或 Other（#L122700-#L122757）。
5. 命令行远程参数：`-nodepath=path`、`-node0=machine`、`-nodehomedir=directory`、`-rsh=command`（默认 ssh.exe，不可交互输密码）；混合 Windows/Linux 由 cygwin 启动有已知问题，建议 cmd.exe（#L122700-#L122757）。
6. 若 batch 下资源排队、GUI 保持打开，可用 `-scheduler=<scheduler>` 并用 `-gui_machine=<hostname>` 指定 Cortex 机器；Slurm 动态 spawn 及 Slurm+OpenMPI+distributed memory 也需 `-gui_machine`（#L122700-#L122757）。
7. 混合 OS 的 UDF：host 打开的文件远端节点不可见（反之亦然）；同一 session 不能加载多个 UDF library，可合并编译为一个（#L122730-#L122757）。

## 四、线程控制与网络连通性

- **Thread Control**（`Parallel → General → Thread Control`）控每机最大线程数：Node Processes on Machine（默认，等于该机 Fluent node processes 数）、Cores on Machine（等于 OS 报告核数，适合多线程部分主导耗时，如少 cell 多 particle）、Fixed Number（手填，仅细控用、通常不推荐）（#L123854-#L123879）。
- **Network Connectivity**（`Parallel → Network → Connectivity...`）：host 进程 ID 恒为 `host`，计算节点从 `node-0` 顺序编号；全部节点两两互连，node-0 与 host 相连；打印 hostname、architecture、PID 及所选 node 连接的所有机器 ID，所选节点以 `*` 标出（#L123880-#L123907）。

## 适用范围与边界

- 表格内默认值只对对应平台/版本成立；自定义互联需同时选兼容 MPI，否则回退平台默认甚至启动失败。
- 调度器模板（PBS/Slurm 脚本）语法按各自管理员配置，本节仅列 Launcher 字段与 Fluent 命令行选项。

## 相关

- [[Fluent并行启动-GPGPU数与进程数整除条件]]
- [[Fluent并行架构-主机与计算节点职责及扩展性边界]]
- [[Fluent并行计算与平台MPI限制]]
- [[Ansys Fluent User's Guide]]
