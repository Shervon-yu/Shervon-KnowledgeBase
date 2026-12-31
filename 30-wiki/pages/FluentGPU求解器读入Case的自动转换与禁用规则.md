---
type: concept
title: FluentGPU求解器读入Case的自动转换与禁用规则
question: 把 CPU 版 Fluent 的 case 读入 Fluent GPU 求解器时，不支持的特性会怎样处理，控制台会给出什么提示？
description: CPU 版 Solution 模式创建的 case 可读入 GPU 求解器；Fluent 会尝试转换 GPU 不支持的特性，不能转换的默认禁用，控制台打印类似“GPU solver defaults are activated for the following unsupported settings (5)”的表；
aliases: [Reading Fluent Case Files Into the Fluent GPU Solver, GPU case conversion, GPU solver unsupported settings]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §37.8
    lines: "#L108429-#L108438"
related: ["[[FluentGPU求解器支持的功能与设置范围速查]]", "[[FluentGPU求解器限制与口径偏差速查]]", "[[FluentGPU求解器基本分析流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentGPU求解器读入Case的自动转换与禁用规则

> 覆盖：《Ansys Fluent User's Guide》§37.8（#L108429-#L108438）。页型：P-01 单点断言页。

## 单点断言

在 Fluent Solution 模式中创建的 case 文件可以读入 Fluent GPU Solver；读入时 Fluent 会**尝试转换 GPU 求解器不支持的特性，不能转换的不支持特性默认被禁用**，并在控制台打印转换/禁用清单；但仍有部分设置可能既未被禁用/转换、也未在控制台打印，真正开始计算时若仍存在不支持特性会再打印消息（《Ansys Fluent User's Guide》§37.8 #L108431-#L108437）。

## 依据

| 阶段 | 原文机制 | 行号 |
|:---|:---|:---|
| 读 case | 按 Reading and Writing Case Files（p.956）读入；Fluent 尝试转换 GPU 求解器不支持的特性 | #L108431 |
| 不能转换者 | 默认禁用（disabled by default） | #L108431 |
| 读入后清单 | 控制台打印类似表格，列出已转换或禁用的特性；原文示例标题为 `GPU solver defaults are activated for the following unsupported settings (5)`（表格具体条目在 OCR 中缺失，OCR 待核） | #L108431-#L108433 |
| 计算启动时 | 仍有可能未被禁用/转换且未打印的设置；开始计算时若仍定义有不支持特性，控制台会打印类似消息（原文消息内容 OCR 缺失，OCR 待核） | #L108435-#L108437 |
| 用户责任 | 应确保 Fluent case 只包含 GPU 求解器支持的特性（Features Supported by the Fluent GPU Solver，p.3794），并对 case 做必要调整 | #L108437 |

## 适用范围与边界

- 自动转换/禁用 **不保证** 清除全部不支持设置：原文明确说可能存在未禁用/未转换且未出现在打印表中的设置（#L108435），因此不能把“读入无报错”当作 case 完全合规。
- 读入后的支持范围核对表见 [[FluentGPU求解器支持的功能与设置范围速查]]；已知限制与 CPU/GPU 结果口径差异见 [[FluentGPU求解器限制与口径偏差速查]]。
- 从 mesh 直接开始建模时同样适用 §37.9 的支持范围（§37.9 #L108441-#L108445）。

## 相关

- [[FluentGPU求解器支持的功能与设置范围速查]]
- [[FluentGPU求解器限制与口径偏差速查]]
- [[FluentGPU求解器基本分析流程]]
- [[Ansys Fluent User's Guide]]
