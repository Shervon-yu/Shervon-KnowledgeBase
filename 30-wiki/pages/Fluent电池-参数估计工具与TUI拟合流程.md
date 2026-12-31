---
type: concept
title: Fluent电池-参数估计工具与TUI拟合流程
question: Fluent 电池参数估计工具在 GUI 与 TUI 如何进入？NTGK、ECM、单方程热滥用三种模型分别要准备什么数据、TUI 会询问哪些设置、热滥用拟合用哪个能量方程？
description: 参数估计工具（GUI/TUI）用于 NTGK、ECM 与单方程热滥用模型的电池特定参数；GUI 入口分别在各自 Model Parameters 页。
aliases: [Parameter Estimation Tools, NTGK Parameter Estimation, ECM Parameter Estimation, Thermal Abuse Parameter Estimation, Eq 31.1, TUI parameter estimation]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98268-#L98409"
related: ["[[Fluent电池-热滥用单方程模型设置]]", "[[FluentECM模型-HPPC参数估计与HPPC库结构]]", "[[FluentNTGK-DCIR模型-参数与查表速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-参数估计工具与TUI拟合流程

> 覆盖：§31.2.4 Using Parameter Estimation Tools（#L98268-#L98409）；§31.2.4.1 GUI 入口、§31.2.4.2 TUI 三小节

## 总览与 GUI 入口

- NTGK、ECM 与单方程热滥用模型的参数具有电池特异性，理论上可由标准电池测试数据拟合；Fluent 提供 GUI 与 TUI 两套参数估计工具入口 #L98270。
- **GUI**：NTGK/DCIR 与 ECM 在各自 Model Parameters 页点 **Parameter Estimation…**（对话框见图31.15、图31.17），详见 [[FluentNTGK-DCIR模型-参数与查表速查]]、[[FluentECM模型-参数与充放电系数设置]] #L98278-#L98282。
- **TUI**：发出文本命令后选模型选项，再按提示输入该模型专用信息 #L98286-#L98288。

## TUI：NTGK 参数估计（§31.2.4.2.1）

NTGK 参数按 DOD 与温度的函数拟合，需不同恒 C-rate 的放电曲线（可用不同温度数据）#L98302。

1. 在提示处输入测试数据文件名（文件格式见 Inputs for NTGK/DCIR Model）；注意：文件顺序无关；可用 `*`、`?` 通配；文件名输完后输入 `quit`（或子串如 `q`）或按回车退出文件指定循环 #L98306-#L98318。
2. 对每个温度层输入温度值并提供该温度下的测试数据文件 #L98320。
3. 输完不同 C-rate 测试文件名后回答 #L98322-#L98328：
   - **Battery capacity**：被测电池容量，自动传到并显示在 Battery Model 对话框（Model Parameters 页）的 Reference Capacity；
   - **Number of DOD-levels**：拟合所用 DOD 层数，默认 30 通常足够；
   - **Include capacity fade effect**：是否启用容量衰减模型。
4. 仅单一温度数据时，拟合结果同时以 Polynomial 与 Table 两种类型传到 Battery Model 与参数数据表对话框，默认选 Polynomial，可任选一种 #L98330。

## TUI：ECM 参数估计（§31.2.4.2.2）

ECM 参数拟合需要不同 SOC 层的 HPPC 测试数据，同样可用不同温度数据 #L98340；每个 SOC 一个文本文件，每温度至少一个有效 SOC，SOC 测试范围应覆盖 CFD 仿真 SOC 范围 #L98346。

1. 在提示处输入 HPPC 数据文件名；文件顺序无关、可用 `*`/`?` 通配、输完用 `quit` 或回车结束 #L98344-#L98360。
2. 输入文件名后回答 #L98362-#L98380：
   - **Battery capacity**：被测电池容量，自动传到 Reference Capacity；
   - **Circuit Model**：输 `1` 用 4P 参数模型（单 RC 回路）；输 `2` 用 6P 参数模型（双 RC 回路）；
   - **Fitting Method**：输 `1` 用 JH 法（仅用 HPPC 测试的松弛段数据）；输 `2` 用 LM 法（使用脉冲段与松弛段数据）。
3. 虽然参数估计工具本身不需要被测电池容量，仍必须指定该值 #L98382。
4. 指定是否考虑容量衰减效应；若选是，还须指定一组不同放电率的放电曲线测试文件（同 NTGK 拟合过程）#L98384。
5. 多温度数据时逐温度拟合，结果以 Table 类型传到参数表对话框并自动选中 Table；同 NTGK 的规则 #L98386。

## TUI：热滥用模型参数估计（§31.2.4.2.3）

- 热滥用动力学数据具电池特异性：式19.33 的反应动力学参数可由测试数据（如烘箱测试或 ARC）拟合；热滥用条件下采集的电池单体温度-时间数据可作为参数估计输入 #L98394。
- 拟合使用如下热平衡方程描述升温过程（式31.1）#L98396-#L98398：

$$ V \rho C_p \frac{dT}{dt} = V H A \cdot \exp\Bigl[-\frac{E}{RT}\Bigr]\alpha^m(1-\alpha)^n - A_{ext} h (T-T_0) - A_{ext}\sigma\varepsilon(T^4 - T_{inf}^4) \tag{31.1} $$

  其中 `V = volume`（#L98402）；其余符号见原文式31.1 说明。

- 程序会要求输入温度测试数据文件名及式31.1 中各变量的值；为获良好拟合，建议使用多组在不同加热条件（不同烘箱温度或不同电池初始温度）下得到的测试数据 #L98406。
- 拟合完成后，Ansys Fluent 得到并传给 Battery Model 对话框（Advanced Options 页）参数 **A、E、HW、m、n**，并打印到控制台 #L98408。

## 相关

- [[Fluent电池-热滥用单方程模型设置]]
- [[FluentECM模型-HPPC参数估计与HPPC库结构]]
- [[FluentNTGK-DCIR模型-参数与查表速查]]
