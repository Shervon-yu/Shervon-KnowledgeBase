---
type: concept
title: Fluent参数化研究-更新方式与并行更新
question: Fluent 参数化研究要更新当前或全部设计点时，应选顺序还是并行？并行更新的执行模型、提交端点与队列、许可证书、GPU 分配和 Save Journals 有哪些约束？
description: 依据用户指南 §46.6.2、§46.6.6、§46.4：顺序更新在 base 会话逐点求解；并发为每点独立 Fluent 批处理会话，可本地或分布式端点/队列；默认耗标准 solver 许可；CFD-Pro 不可并发或 Save Journals；Native GPU 仅本地且每点一张。
aliases: [Fluent Update Current Design Point, Fluent Update All Design Points, Concurrent Update, Fluent parallel parametric study, Save Journals parametric]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.4
    lines: "#L125150-#L125179"
  - book: Ansys Fluent User's Guide
    section: §46.2
    lines: "#L125108-#L125131"
  - book: Ansys Fluent User's Guide
    section: §46.6.2
    lines: "#L125311-#L125442"
  - book: Ansys Fluent User's Guide
    section: §46.6.2.1（GPU 分配示例）
    lines: "#L125443-#L125446"
  - book: Ansys Fluent User's Guide
    section: §46.6.2.2–§46.6.2.3
    lines: "#L125447-#L125498"
  - book: Ansys Fluent User's Guide
    section: §46.6.6
    lines: "#L125865-#L125894"
related:
  - "[[Fluent参数化研究-更新流程与数据初始化]]"
  - "[[Fluent参数化研究-设计点表与CSV导入导出]]"
  - "[[Fluent参数化研究-界面控件与状态]]"
  - "[[Fluent参数化研究-已声明的已知限制清单]]"
  - "[[Fluent参数化研究-偏好默认值与刷新间隔]]"
  - "[[Fluent并行计算与平台MPI限制]]"
  - "[[Fluent许可等级与功能边界]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-更新方式与并行更新

> 覆盖：《Ansys Fluent User's Guide》§46.6.2 Updating Design Points（`#L125311-#L125381`）、§46.6.6 Save Journals（`#L125865-#L125894`）；许可约束另引 §46.4（`#L125150-#L125179`）与 §46.2（`#L125108-#L125131`）。

## 选择任务与约束

**目标**：把待更新设计点的输入值应用到 case、求解并写回输出参数/报告数据，决定用串行还是并行调度。

**硬约束**：
- **Sequential（顺序）**：在**当前 base 会话**逐个更新，默认方式；更新期间会话 busy。
- **Concurrent（并行）**：每个设计点一个**独立 Fluent 批处理会话**（1:1），多个点并行；新会话物理模型/精度与当前会话一致；节点数设置与 base 相同；base 会话提交后仍可用。
- 并发可走**分布式集群**（Distributed Compute Gateway/HPC Configurations/队列）或**同一台机器上的共享内存并行**；默认消耗**标准 Fluent solver 许可**。
- **CFD-Pro 许可不能并行更新**；打开曾配置并行/远程的项目会警告并退回顺序。CFD-Pro 也不能 Save Journals（§46.4）。
- 分布式更新期间 **base Fluent 会话必须保持运行**直至全部点完成；同机共享内存可关闭 base。提交后一般可关闭当前会话，稍后重开项目点 Refresh Status。
- 分布式运行须开启偏好 **Auto Refresh of Design Point Status**（间隔见偏好页）。

## 候选更新方式 × 适用场景

| 候选 | 开关/入口 | 适用场景 | 关键代价/限制 |
|:---|:---|:---|:---|
| Sequential | `Update Current`/`Update All`，Method=Sequential | 单机、单点或少点、CFD-Pro | 占用 base 会话；中途 Stop 与普通 Fluent 中断相同；Update All 停止时可选只中断当前点或停全部 |
| Concurrent（本地共享内存） | Method=Concurrent；Concurrent Settings 设并发点数、每点核数、许可、端点；`Use Native GPU Solver` 条件出现 | 单台多核/多 GPU 主机批量刷点 | 受本机并发数限制；默认标准 solver 许可；GPU 仅本地且每点一张 |
| Concurrent（分布式集群） | 需部署 Distributed Compute Gateway 端点并配置 HPC Configurations；`Register a New Endpoint…` 填 Name/URL/Register Endpoint；首次访问输用户名密码；`Queues` 选队列 | 多点、集群资源 | 设计点先 `Queued`，按并发数分批；其余 `Queued in Fluent`；`Delete Endpoint` 不能删 localhost；须自动刷新 |
| Save Journals → Separate | Design Point → Save Journals → `Separate Journal…` | 每点一个 journal 交调度器/其他会话 | 数据存项目目录，须对执行机器可访问；CFD-Pro 不可用 |
| Save Journals → Single | 同上 `Single Journal…` | 所有待更新点合并一个 journal | 同上 |

## 并发设置与细节

- **Concurrent Settings**：Number of concurrent design points（同时更新点数）、Cores per design point（每点核数）、License type/licenses、Submission Endpoint、条件性 `Use Native GPU Solver`。
- **端点注册**：分布式运行需部署 Distributed Compute Gateway 并配 HPC Configurations；首次访问需输入用户名/密码，连接后 Queues 列表填充供选队列。
- **许可**：optiSLang 许可类型 `None` 用标准 HPC parametric；`Premium`/`Enterprise` 可用 Ansys optiSLang 许可并选数量。自 2024 R1 起 HPC services 证书不再随安装包 `\v241\RSM\bin\HPCServices\certificates` 提供，即使只做本地并行更新也必须先生成并安装 SSL 证书。可用 `Licensing Calculator` 估算许可，研究会按所选数量 checkout optiSLang 许可。
- **停止/监控**：设计点在 `Queued`/`Queued in Fluent`/`Updating…` 时可右键 `Stop Selected Design Point Update`、`Stop All Updating in Concurrent Session`、`Show Status in Web Browser`（HPC Web portal）；`Show` 可看 transcript、残差、监控图；界面禁用规则见 [[Fluent参数化研究-界面控件与状态]]。
- **本地 GPU 并行**：仅当 Native GPU Solver 启用时出现 `Use Native GPU Solver`；仅支持本地单台共享内存主机加 GPUs；每个设计点分配**一张 GPU**，不共享；多 GPU 逐张迭代启动（4 GPU、4 并发点依次到 GPU1…4）；并发点数超过 GPU 数时多出的点共享部分 GPU，加速受限。
- **触发入口**：Ribbon → Update Options → `Update Current`/`Update All`；Outline 右键 Parametric Studies/Design Point Table → 同名项。更新对话框可见 Method、Save Journals、Update Mesh Morphs。
- **Save Journals**：也可在表选多个 `Needs Update` 点后右键保存；更新数据存项目目录，交调度器时须保证目录对执行机可访问。

## 推荐分支与验证

- 想最快完成多点批量刷参且有 Python/企业级许可：选 Concurrent（本地或分布式），先确认每点核数×并发点数资源、许可数量、端点队列与 SSL 证书；分布式时保持 base 会话并开自动刷新。
- 只有 CFD-Pro：只能 Sequential，且不能用 Save Journals；若曾配并行，重新打开会退回顺序。
- 验证：提交后看 Status 是否 `Queued`→`Updating…`→`Updated`；失败点右键 Show 查 transcript；Update All 中途停止会提示只停当前点还是全部。

## 相关

- [[Fluent参数化研究-更新流程与数据初始化]]：每个点的数据来源（Case Settings/Base Data/Previous Updated）。
- [[Fluent参数化研究-设计点表与CSV导入导出]]：表列与触发更新上下文菜单。
- [[Fluent参数化研究-界面控件与状态]]：Queued/Updating/Failed 与刷新。
- [[Fluent参数化研究-已声明的已知限制清单]]：并行额外限制（路径、Linux 批处理、optiSLang 停止等）。
- [[Fluent参数化研究-偏好默认值与刷新间隔]]：自动刷新间隔。
- [[Fluent并行计算与平台MPI限制]]：集群/MPI 通用限制。
- [[Fluent许可等级与功能边界]]：许可等级。
- [[Ansys Fluent User's Guide]]：本页出处章。
