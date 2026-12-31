---
type: concept
title: FluentPDF表-稳健数值自动稳定标记
question: PDF 表燃烧中当焓低于表下限时，Fluent 自动创建的 pdf_stability_marker 与 pmn_pdf_stability_marker 是什么、默认是否启用、如何为当前会话和所有未来会话启用？
description: 非预混/部分预混初始化或读数据后 Fluent 自动建 pdf_stability_marker 单元注册器与 pmn_pdf_stability_marker 基于注册器的稳健数值定义（稳态每5迭代、非稳态每2时间步），默认停用，可用 TUI 命令或 Preferences 启用。
aliases: [Robust Numerics for Combustion with PDF Tables, pdf_stability_marker, pmn_pdf_stability_marker, 焓低于PDF表下限]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.13
    lines: "#L74140-#L74151"
related: ["[[Fluent非预混燃烧-模型启用与求解全流程]]", "[[FluentPDF查表-表参数与完全制表流程]]", "[[Fluent非预混-求解欠松弛默认值与调整建议]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPDF表-稳健数值自动稳定标记

> 覆盖：§20.1.13 Enabling Robust Numerics for Combustion with a PDF Table（#L74140-#L74151）

## 结论（单点断言）

当含非预混或部分预混燃烧的 case 初始化或读入数据时，Fluent 自动创建名为 `pdf_stability_marker` 的单元注册器（标记 PDF 表 Heat Loss/Gain 场变量定义的焓低于 PDF 表最小值的单元），并基于它创建名为 `pmn_pdf_stability_marker` 的 register-based 定义，用 poor mesh numerics 方式处理这些单元；该定义**自动创建但默认停用**，必须在计算前显式启用才生效（#L74140-#L74144）。

## 自动创建的对象与触发频率

| 对象 | 类型 | 判定 / 作用 | 默认状态 |
|:---|:---|:---|:---|
| `pdf_stability_marker` | Cell Register | 标记焓（由 PDF Table Heat Loss/Gain 场变量定义）**低于 PDF 表最小值**的单元 #L74142 | 自动创建 |
| `pmn_pdf_stability_marker` | Register-based definition of poor mesh numerics | 对上述单元施加 poor mesh numerics 稳健处理；**稳态每 5 次迭代**、**非稳态每 2 个时间步**执行一次 #L74142 | **Deactivated by default** #L74142 |

依据 #L74140-#L74151。

## 启用方式

1. **仅当前 Fluent 会话**：在运行计算前于 TUI 输入（原文命令）#L74144：
   `solve/set/poor-mesh-numerics/register-based/edit pmn_pdf_stability_marker active? yes`
2. **所有未来 Fluent 会话持久生效**：File → Preferences → Simulation 分支勾选 **Robust Numerics for Combustion with PDF Tables** #L74146。
3. **默认设置不适合时**：可编辑单元注册器与/或 poor mesh numerics 的 register-based 定义（Manage Cell Registers、Robustness with Meshes of Poor Quality 章节）#L74150。

## 适用边界与故障提示

- 触发条件来自“焓低于 PDF 表最小值”这一越界状态（例如强热损失或非绝热焓网格下限设得不够低）；启用该选项是数值保护，**不能替代修正 PDF 表温度/焓范围**，根因仍是表覆盖不足的单元（#L74142）。
- 该机制针对使用 PDF 表的燃烧模型（non-premixed/partially premixed）；对纯预混 G 方程或有限速率模型无需设置 #L74140-#L74142。
- 命令关键字带问号 `active? yes` 必须按原文输入；只创建不激活时控制台仍可能出现焓超下限警告但无数值处理（#L74142-#L74146）。

## 相关

- [[Fluent非预混燃烧-模型启用与求解全流程]]
- [[FluentPDF查表-表参数与完全制表流程]]
- [[Fluent非预混-求解欠松弛默认值与调整建议]]
