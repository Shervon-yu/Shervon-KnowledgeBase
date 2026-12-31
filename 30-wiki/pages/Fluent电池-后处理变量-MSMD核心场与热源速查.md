---
type: concept
title: Fluent电池-后处理变量-MSMD核心场与热源速查
question: MSMD 求解方法下 Battery Variables 提供哪些核心变量（阴极电位、单体电压、SOH 等）与热源/电流源/电流密度分量，向量图 current-density-jp/jn/j、layer-nornal-direction 各在什么条件可用？
description: MSMD 方法始终可后处理 Battery Variables 类别下的：Cathode Potential、Cell Cluster ID、Cell Voltage、Current Magnitude、Cathode/Anode/Passive Zone 电导率、Passive Zone Potential、State of Charge、Joule Heat Source。
aliases: [MSMD postprocessing, Cathode Potential, Cell Voltage, Echem Heat Source, current-density-jp, layer-nornal-direction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98500-#L98637"
related: ["[[Fluent电池-后处理变量-CHT与电路网络速查]]", "[[Fluent电池-后处理变量-P2D膨胀与热滥用速查]]", "[[FluentMSMD电池模型-求解方法与ROM子步设置]]", "[[Fluent电池-熵热项与dUdT设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-后处理变量-MSMD核心场与热源速查

> 覆盖：§31.2.9 中 MSMD 方法与向量图说明（#L98500-#L98557、#L98620-#L98637）；P2D/膨胀/热滥用变量见 [[Fluent电池-后处理变量-P2D膨胀与热滥用速查]]。

## MSMD 求解方法的 Battery Variables

MSMD 下可后处理的变量（#L98500-#L98557）：

| 类别 | 变量 | 出处 |
|:---|:---|:---:|
| 电位与单体 | Cathode Potential、Cell Cluster ID、Cell Voltage、Passive Zone Potential、State of Charge | #L98502-#L98520 |
| 电导率与电流 | Current Magnitude、Cathode Electric Conductivity、Anode Electrical Conductivity、Passive Zone Electrical Conductivity | #L98508-#L98518 |
| 热源 | Joule Heat Source、Echem Heat Source、Entropic Heat Source、Short-Circuit Heat Source、Total Heat Source | #L98520-#L98530 |
| 电流源 | Short Current Source、Echem Current Source、Total Current Source | #L98532-#L98536 |
| 短路电阻 | Short-Circuit Resistance | #L98538 |
| 电流密度分量 | X/Y/Z Current Density for phi+；X/Y/Z Current Density for phi-；X/Y/Z Current Density in Battery | #L98540-#L98556 |
| P2D/膨胀/热滥用 | （见 P2D 后处理页） | #L98558-#L98618 |

## 向量图变量

| 变量名 | 含义 | 可用条件 | 出处 |
|:---|:---|:---|:---:|
| `current-density-jp` | 正极电势场的电流向量 | 仅 MSMD 求解方法 | #L98622 |
| `current-density-jn` | 负极电势场的电流向量 | 仅 MSMD 求解方法 | #L98624 |
| `current-density-j` | 电池导电区内的电流向量 | 至少求解一个电势方程时 | #L98626 |
| `layer-nornal-direction`（原文拼写） | 电池层法向向量 | 仅使用电池膨胀模型或正交各向异性导热模型（需层取向信息）时 | #L98630 |

## CFD-Post 注意

- 对含 UDS 的 case 要在 CFD-Post 中查看结果：在 Fluent 把解数据导出为 CFD-Post 兼容的 `.cdat` 文件，再载入 CFD-Post，以确保完整变量集可用于后处理 #L98632-#L98634。

## 相关

- [[Fluent电池-后处理变量-CHT与电路网络速查]]
- [[Fluent电池-后处理变量-P2D膨胀与热滥用速查]]
- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
