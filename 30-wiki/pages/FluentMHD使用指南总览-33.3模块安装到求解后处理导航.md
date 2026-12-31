---
type: concept
title: FluentMHD使用指南总览-33.3模块安装到求解后处理导航
question: Fluent 2024 R2 的 §33.3 MHD 使用指南覆盖哪些任务，模块安装与加载、MHD Model 设置、初始化、迭代和后处理各自应查哪一页？
description: §33.3 导航：MHD 模块位于 addons/mhd，加载后经 MHD Model 完成启用、方法选择、外场 B0、边界条件与求解控制；初始化只清 MHD 标量和多数内存而保留外场，迭代可由已收敛流场起步，后处理查向量场与 UDM。
aliases: [Using the Ansys Fluent MHD Module, MHD使用指南, MHD模块安装, MHD Model对话框, MHD后处理入口]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.3 Using the Ansys Fluent MHD Module
  lines: "#L101520-#L101849"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD模块加载-有效case前提与绝对路径重载]]", "[[FluentMHD模型-导电流体定义兼容范围与求解域]]", "[[FluentMHD方法-磁感应与电势法的UDS标量速查]]", "[[FluentMHD外磁场施加-B0的Patch与Import选项速查]]", "[[FluentMHD边界-壁面类型与材料可设置项速查]]", "[[FluentMHD求解控制-方程开关源项与比例因子速查]]", "[[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]", "[[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]", "[[FluentMHD后处理-向量场名称单位与UDM导出速查]]", "[[FluentMHD模型限制-足够导电常数物性与低频交流前提]]", "[[FluentMHD建模流程-从加载模块到后处理]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD使用指南总览-33.3模块安装到求解后处理导航

> P-04 导航速查页：覆盖 §33.3 Using the Ansys Fluent MHD Module（`#L101520-#L101849`）。本页回答“做 MHD 时下一步查哪页、各步骤管什么”；各参数值、单位与限制点入对应子页。§33.3 的前提是已熟悉 Fluent 标准功能（含 UDF 流程，`#L101522`）。

## 单点结论

§33.3 是一条 **加载模块 → 配置 MHD Model → 初始化 → 迭代 → 标准后处理** 的使用链，不推导 MHD 方程。模块是许可软件附带的 add-on，位于 `addons/mhd`，由 UDF library 与预编译 Scheme library 组成，计算前必须加载并激活（`#L101534-#L101536`）。模型设置统一从 **MHD Model** 进入：GUI 原文路径 `Setup → Models → MHD Model Edit...`，或 TUI `define → models → mhd-model`（`#L101598-#L101620`）。

## 全流程与查表入口

| 阶段 | §33.3 子节 | 做什么 / 关键对象 | 细分查表页 |
|:---|:---|:---|:---|
| 准备 | §33.3.1–§33.3.2 | 安装目录 `addons/mhd`；加载 UDF/Scheme 库并激活；加载前需有效 case、交互应答与路径变化重载 | [[FluentMHD模块加载-有效case前提与绝对路径重载]] |
| 启用 | §33.3.3.1 | 加载后若尚未启用，在 MHD Model 勾 **Enable MHD**，对话框展开为完整设置界面 | [[FluentMHD建模流程-从加载模块到后处理]] |
| 选法 | §33.3.3.2 | 在 **MHD Method** 中选择 Magnetic Induction 或 Electrical Potential | [[FluentMHD方法-磁感应与电势法的UDS标量速查]] |
| 外场 | §33.3.3.3 | 在 MHD Model 施加外部磁场 B0；可按字段形态查 Patch/Import 或正弦/方波定义 | [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]、[[FluentMHD外加磁场-正弦与方波磁场定义式]] |
| 边界 | §33.3.3.4 | 设置 MHD 相关边界条件类型与材料项 | [[FluentMHD边界-壁面类型与材料可设置项速查]] |
| 控制 | §33.3.3.5 | 方程开关、源项、欠松弛与 **B0 Scale Factor** 等 | [[FluentMHD求解控制-方程开关源项与比例因子速查]] |
| 初始化 | §33.3.4.1 | Fluent 初始化把 UDS/UDM 清零；**Initialize MHD** 重新清 MHD 标量与多数内存变量 | [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]] |
| 迭代 | §33.3.4.2 | 由已收敛流场启动；按方程调欠松弛；强外场可用 B0 Scale Factor 分步加载 | [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]] |
| 后处理 | §33.3.4.3 | 用标准 Contours/Vectors 显示 MHD 变量；UDM/UDS 走对应变量名 | [[FluentMHD后处理-向量场名称单位与UDM导出速查]] |
| 边界 | §33.3.5 | 模块适用的导电物性与磁场频率等限制 | [[FluentMHD模型限制-足够导电常数物性与低频交流前提]] |

## 关键操作口径速查

| 问题 | 手册口径 | 出处 |
|:---|:---|:---|
| MHD Model 一次管理哪五类任务 | 启停模型、选 MHD 方法、施加外场、设边界条件、设求解控制参数 | `#L101608-#L101620` |
| Initialize MHD 何时用 | 给已完全或部分求解的流场加 MHD 效应，或 MHD 计算中改了模型参数；清 MHD 标量与多数内存变量，**保留外磁场数据内存** | `#L101792-#L101796` |
| 迭代起步策略 | 可从先前已收敛的流场开始；感应方程一般易收敛，电势方程通常较慢 | `#L101798-#L101800` |
| 感应方程欠松弛参考 | 0.8–0.9；强磁场下可用更小值 | `#L101800` |
| 电势方程欠松弛禁区 | 收敛通常慢，但**不应设为 1** | `#L101800` |
| 加源项后的动量/能量 | 随 MHD 源项加入，一般应降低这些方程的欠松弛以改善收敛 | `#L101800` |
| 强外场收敛困难 | 用 B0 Scale Factor 从较小外场强度起算，接近收敛后逐级增到目标值 | `#L101800` |
| 后处理入口 | 云图 `Results → Graphics → Contours Edit...`；矢量 `Results → Graphics → Vectors Edit...`；MHD 变量从列表选 | `#L101802-#L101818` |
| UDM 与 CFD-Post | 存于 UDM 的量用对应场变量后处理，不建议直接后处理 UDM；需 CFD-Post 时导出 `.cdat` 后载入 | `#L101830-#L101834` |

## 边界与下一步

- §33.3 只讲使用步骤；MHD 实现与 UDF 钩子见 [[FluentMHD实现-UDF钩子与方程变量分工速查]]，完整流程清单见 [[FluentMHD建模流程-从加载模块到后处理]]。
- 模块能算不代表物性/频率一定在适用范围内；先看 [[FluentMHD模型限制-足够导电常数物性与低频交流前提]]，再进入计算。
- 外场数据文件格式不属 §33.3；导入前查 [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]。

## 相关

- [[FluentMHD模块加载-有效case前提与绝对路径重载]]
- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD方法-磁感应与电势法的UDS标量速查]]
- [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]
- [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]
- [[FluentMHD后处理-向量场名称单位与UDM导出速查]]
