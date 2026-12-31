---
type: concept
title: Fluent伴随求解-适用模型与边界条件限制
question: Fluent 伴随求解允许哪些非恒定物性函数与边界条件类型，各类边界与壁面有哪些限制？
description: 依据用户指南 §48.2.1.1，以键值表列出各物性允许的非恒定函数、支持的边界条件类型与壁面/压力出口等限制项。
aliases: [adjoint property limits, adjoint boundary conditions, 伴随允许物性, 伴随边界条件]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.1.1
    lines: "#L128983-#L129137"
related: ["[[Fluent伴随求解-模型适用范围]]", "[[Fluent伴随求解-一致性检查-Warning与Error]]", "[[Fluent伴随求解-源项UDF的导数要求]]", "[[Fluent模型兼容性限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-适用模型与边界条件限制

> 覆盖：《Ansys Fluent User's Guide》§48.2.1.1 Basic Assumptions and Consistency Checks（`#L128983-#L129137`）。

## 查询对象与口径

本页按「物性/边界类型」查伴随求解允许的函数或边界类型。这些要求是**伴随求解器的建模限制**，不是常规流动求解器的严格条件（`#L129127`）；全部物性都支持常数值，非恒定函数仅以下清单受支持（`#L129021`）。

## 键值表：允许的非恒定物性函数

| 物性（键） | 允许的非恒定函数（值） | 行号 |
|:--|:--|:--|
| 密度 | ideal-gas、incompressible-ideal-gas、piecewise-linear、piecewise-polynomial、polynomial、只依赖温度的 expression | `#L129023-#L129035` |
| 定压比热 | piecewise-linear、piecewise-polynomial、polynomial、nasa-9-piecewise-polynomial、kinetic-theory | `#L129037-#L129047` |
| 导热系数 | piecewise-linear、piecewise-polynomial、polynomial、只依赖温度的 expression、kinetic-theory | `#L129049-#L129059` |
| 黏度 | piecewise-linear、piecewise-polynomial、polynomial、expression、power-law、sutherland、kinetic-theory | `#L129061-#L129077` |
| 质量扩散系数 | constant-dilute-appx、dilute-approx、unity-lewis-number | `#L129079-#L129085` |
| UDS 扩散系数 | polynomial、依赖温度或压力的 expression | `#L129087-#L129091` |

## 键值表：边界条件类型与限制

| 边界（键） | 允许情况/限制（值） |
|:--|:--|
| 壁面 | 不支持薄壁与壳体；热壁面只支持 Heat Flux、Temperature 和通过 System Coupling 传入；剪切条件只支持 No Slip（`#L129095-#L129101`） |
| 速度入口 | 支持（`#L129103`） |
| 质量流量入口 | 支持（`#L129105`） |
| 质量流量出口 | 支持（`#L129107`） |
| 压力入口 | 支持（`#L129109`） |
| 压力出口 | 支持；Prevent Reverse Flow 选项在伴随计算中不被考虑（`#L129111-#L129113`） |
| 压力远场 | 支持（`#L129115`） |
| 对称边界 | 支持（`#L129117`） |
| 旋转与平移周期 | 支持（`#L129119`） |
| profile 定义 | 上述边界条件大多可用 profile 定义，但初始化伴随求解器时不应出现警告（`#L129121`） |

## 未定项与例外

- 清单之外的物性函数会降低灵敏度精度，但多数情况下结果仍提供有用信息（`#L129021`）。
- 不支持项的 Warning/Error 后果见 [[Fluent伴随求解-一致性检查-Warning与Error]]；模型层面的基本假设与支持范围见 [[Fluent伴随求解-模型适用范围]]。

## 相关

- [[Fluent伴随求解-模型适用范围]]：湍流、标量、运动参考系等建模限制。
- [[Fluent伴随求解-一致性检查-Warning与Error]]：检查级别与处理方式。
- [[Fluent伴随求解-源项UDF的导数要求]]：UDF 源项的导数要求。
