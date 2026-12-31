---
type: concept
title: FluentSystemCoupling耦合-Fluent侧设置要点
question: Fluent 作为 System Coupling 参与方时，求解器精度、动态网格、传热、HTC 参考温度、UDF 变量与 Run Calculation 各须怎样设置？
description: 依据用户指南 §49.5，以键值表列出双精度、System Coupling MDM、System Coupling 传热开关、HTC 参考温度 TUI、UDM 传变量 TUI，以及时间步与稳态迭代被 SC 接管的规则。
aliases: [Fluent settings for system coupling, htc calculation settings, system coupling run calculation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.5
    lines: "#L133356-#L133425"
related: ["[[FluentSystemCoupling耦合-运行方式与输入文件]]", "[[FluentSystemCoupling耦合-支持能力与限制]]", "[[FluentSystemCoupling耦合-可传递变量速查]]", "[[FluentSystemCoupling耦合-双向热耦合HTC常数参考温度口径]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-Fluent侧设置要点

> 覆盖：《Ansys Fluent User's Guide》§49.5（`#L133356-#L133425`）。

## 查询对象与口径

Fluent 侧在启动 SC 耦合前必须开的设置与会被 SC 接管的时间步/迭代口径（`#L133356-#L133425`）。

## 键值表

| 设置项 | 口径/操作 |
|:--|:--|
| 求解精度 | SC 案例建议 Double Precision；MDM 耦合最佳实践用双精度（Fluent Launcher 勾选 Double Precision） |
| 动态网格 | 对需要接收位移的 moving/deforming 壁面，开 System Coupling 选项；并在 Solver Options 页选合适解的稳定选项；对位移敏感（尤不可压 FSI）建议开启解的稳定性控制 |
| 传热 | 对需从其他参与方获得传热数据（温度、热流率、换热系数）的壁面，在 Thermal 页勾 System Coupling |
| HTC 计算 | Fluent 已扩展按壁面函数与 y+ 算 HTC，默认近壁法；近壁温接近壁温时双向热耦合可能收敛慢；选项见 [[FluentSystemCoupling耦合-双向热耦合HTC常数参考温度口径]] |
| UDF 传变量 | 用 Zone-Based Memory Allocation 建 UDM，并经 TUI `define/models/system-coupling-settings/user-defined-coupling-variablesvia-udm` 启用为 SC 变量 |
| 非稳态 Run Calculation | 时间步长与总时长由 SC 控制；Fluent Setup 中的 Time Step Size 与 Number of Time Steps 均被忽略；Max Iterations/Time Step 表示每个耦合迭代内非线性求解的最大迭代数 |
| 稳态 Run Calculation | Fluent 中指定的迭代数 = 每个耦合步内每次耦合迭代的最大求解迭代数（14.5 之前不同；用 `(rpsetvar 'sc/steady/default-iteration-method? #f)` 恢复旧行为） |

## 未定项与例外

- 个别 TUI 行与 OCR 空格只按可得文字转述；HTC 的 `use-tref-in-htc-calculation?` 见 [[FluentSystemCoupling耦合-双向热耦合HTC常数参考温度口径]]。
- 位移接收的 MDM 口径见 [[FluentSystemCoupling耦合-增量位移传递口径]]。

## 相关

- [[FluentSystemCoupling耦合-可传递变量速查]]：需要勾选哪些开关对应的变量。
- [[FluentSystemCoupling耦合-运行方式与输入文件]]：设置完成后的运行方式。
- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]：动网格与接触检测最佳实践。
