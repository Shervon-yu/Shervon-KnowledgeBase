---
type: concept
title: FluentMHD建模流程-从加载模块到后处理
question: 在 Fluent 中求解 MHD 问题的完整步骤是什么，从启动、读网格、加载模块到设置模型、施加外磁场、迭代和后处理各做什么？
description: §33.4：MHD 标准流程 10 步——启动 Fluent、读网格/case、TUI 加载模块、进入 MHD Model、选方法、Patch 或 Import 外磁场、设材料与壁面边界、设求解控制并初始化、Run Calculation、Contours/Vectors 后处理。
aliases: [MHD使用流程, MHD建模步骤, Using the MHD Module, MHD指南]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.4 Guidelines For Using the Ansys Fluent MHD Model
  lines: "#L101850-#L101971"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD模型-导电流体定义兼容范围与求解域]]", "[[FluentMHD实现-UDF钩子与方程变量分工速查]]", "[[FluentMHD边界-壁面类型与材料可设置项速查]]", "[[FluentMHD模块加载-有效case前提与绝对路径重载]]", "[[FluentMHD方法-磁感应与电势法的UDS标量速查]]", "[[FluentMHD外磁场施加-B0的Patch与Import选项速查]]", "[[FluentMHD求解控制-方程开关源项与比例因子速查]]", "[[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]", "[[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]", "[[FluentMHD后处理-向量场名称单位与UDM导出速查]]", "[[FluentMHD模型限制-足够导电常数物性与低频交流前提]]", "[[FluentMHD外加磁场-正弦与方波磁场定义式]]", "[[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]", "[[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]", "[[FluentMHD使用指南总览-33.3模块安装到求解后处理导航]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD建模流程-从加载模块到后处理

## 目标与前提

目标：按手册 §33.4 的 10 步基本大纲，在 Fluent 中从启动会话走到显示 MHD 结果（#L101850-#L101852）。前提：MHD 模块随标准安装位于 `addons/mhd`，**只有已设置或读入有效 case 文件后才能通过 TUI 加载**（#L101864-#L101868）；若读入新网格文件，必须先做相应的网格检查与缩放（#L101888）。

## 操作步骤

| 步 | 做什么 | 入口/取值 | 出处 |
|:---|:---|:---|:---|
| 1 | 启动 Fluent | 按问题选择 2D、3D、双精度（Double Precision）或并行版本 | #L101878 |
| 2 | 读入网格或 case | 可读网格、先前保存的非 MHD case 或 MHD case；读新网格后做 mesh check 与 mesh scale | #L101884-#L101888 |
| 3 | 加载 MHD 模块 | TUI：`define → models → addon-module`，输入对应模块编号（MHD 为 1） | #L101892-#L101896 |
| 4 | 设置 MHD 模型 | GUI：`Setup → Models → MHD Model Edit...`（原文旧路径）或 Physics→Models→More→MHD Model...；若加载后未启用，点 `Enable MHD` 展开对话框 | #L101900-#L101904 |
| 5 | 选择 MHD 方法 | `MHD Method`：**Magnetic Induction** 或 **Electrical Potential** | #L101906-#L101912 |
| 6 | 施加外磁场 | 在 **External Field B0** 标签输入 B0 各分量；`B0 Input Options` 为 **Patched** 或 **Imported**；场类型为 DC Field 或 AC Field，导入时由数据文件决定 | #L101914-#L101922 |
| 7 | 设置边界条件 | 在 **Boundary Condition** 标签选 cell zones 与 wall boundaries；cell zone 选 `Material Name` 并可点 `Edit...` 改电导率/磁导率（材料须先加到一般 Fluent case：`Setup → Materials`）；壁面选 Insulating Wall、Conducting Wall、Coupled Wall 或 Thin Wall | #L101924-#L101936 |
| 8 | 设置求解控制 | 在 **Solution Control** 标签：启用/禁用 MHD 方程；启用/禁用 Lorentz force 与 Joule heat 源项；设欠松弛因子（MHD 方程合理值 **0.8～0.9**）；用 scale factors 调外场强度并随收敛逐步增大；初始化 MHD 模型 | #L101938-#L101950 |
| 9 | 运行 MHD 模拟 | `Solution → Run Calculation`，设置迭代数；常从先前已收敛流场启动；观察迭代与收敛 | #L101952-#L101956 |
| 10 | 后处理 | `Results → Graphics → Contours Edit...` 显示 MHD 变量云图；`Results → Graphics → Vectors Edit...` 显示磁场矢量、电流密度矢量等 | #L101958-#L101968 |

## 完成判据与注意

- 完成判据：MHD 方程、Lorentz 力/Joule 热源项已按物理需要启用，外场与边界已施加，迭代收敛，且能用云图/向量显示 MHD 变量（#L101938-#L101968）。
- 第 4 步原文的菜单写作 `Setup → Models → MHD Model Edit...`（#L101902）；Ribbon 加载入口的现行路径见 [[FluentMHD模块加载-有效case前提与绝对路径重载]]。
- 第 6 步的 Patch/Import 细节与 DC/AC 叠加规则见 [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]；导入文件格式见 [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]。
- 第 8 步的强磁场渐增加载策略与各方程松弛建议见 [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]；初始化清什么、留什么见 [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]。
- 第 7 步的壁面类型与材料可设置项见 [[FluentMHD边界-壁面类型与材料可设置项速查]]；模型适用边界见 [[FluentMHD模型限制-足够导电常数物性与低频交流前提]]。
- 本页不引用 §33.4 中无图号的界面截图。

## 相关

- [[FluentMHD模型-导电流体定义兼容范围与求解域]]
- [[FluentMHD实现-UDF钩子与方程变量分工速查]]
- [[FluentMHD边界-壁面类型与材料可设置项速查]]
- [[FluentMHD模块加载-有效case前提与绝对路径重载]]
- [[FluentMHD方法-磁感应与电势法的UDS标量速查]]
- [[FluentMHD外磁场施加-B0的Patch与Import选项速查]]
- [[FluentMHD求解控制-方程开关源项与比例因子速查]]
- [[FluentMHD初始化-InitializeMHD清理范围与外磁场保留]]
- [[FluentMHD迭代收敛-从已收敛流场启动与B0比例因子渐增]]
- [[FluentMHD后处理-向量场名称单位与UDM导出速查]]
- [[FluentMHD模型限制-足够导电常数物性与低频交流前提]]
- [[FluentMHD外加磁场-正弦与方波磁场定义式]]
- [[FluentMHD磁场数据文件-行结构与DC与AC分段导入规则速查]]
- [[FluentMHD导入磁场-复矢量表示与AC幅相换算公式]]
- [[Ansys Fluent User's Guide]]
