---
type: concept
title: Fluent预混-进度变量边界与初始化
question: 预混燃烧的进度变量在流动进出口取哪些合法值，初始化与 patch 怎样设才有利于火焰稳定，为什么推荐上游 0、下游 1？
description: 预混燃烧流动进出口进度变量合法值为 0（未燃）或 1（已燃）；可全場初始化 1 靠入口未燃混合物把火焰吹回稳定器，更佳做法是流场初始化后 patch 火焰稳定器上游为 0、下游为 1。
aliases: [Progress Variable 边界, 反应进度初始化, 预混 patch, 进度变量 0 1]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.2.3.5–§20.2.3.6
    lines: "#L74398-#L74412"
related: ["[[Fluent预混燃烧-启用与求解流程]]", "[[Fluent预混-未燃混合物物性设定速查]]", "[[Fluent预混后处理-PremixedCombustion变量类别速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent预混-进度变量边界与初始化

> 覆盖：§20.2.3.5–§20.2.3.6（#L74398-#L74412）

## 结论（单点断言）

预混燃烧模型在流动入口与出口必须额外给定**进度变量**边界值，合法输入只有 **0（未燃 mixture）** 与 **1（已燃 mixture）**；初始化推荐取 1（已燃）全場并让入口未燃流把火焰吹回稳定器，而**更好**的初始化是流场初始化后把火焰稳定器上游 patch 为 0、下游 patch 为 1（#L74398-#L74412）。

## 边界设置

| 项 | 合法值 | 含义 |
|:---|:---|:---|
| Progress Variable（Species 选项卡，流动入口与出口） | **0** | unburnt mixture（未燃混合物） |
| Progress Variable | **1** | burnt mixture（已燃混合物） |
| 其他值 | 不接受 | 手册明确只列 0 与 1 两个合法输入 |

依据 #L74400-#L74404；界面位置 Setup → Boundary Conditions，选择对应 inlet/outlet 边界的 Species 页。

## 初始化与 patch 步骤

1. 先完成流场初始化：**Solution → Initialization → Initialize**（如 Hybrid Initialization 或 Standard Initialization）#L74408-#L74410。
2. 打开 **Solution → Initialization → Patch...**（Patching Values in Selected Cells 节）#L74410。
3. 选择变量 **Progress Variable**，在火焰稳定器**上游**（含主流入口来流区）patch 值 **0**，在**下游**（稳定器后方及出口区）patch 值 **1** #L74408。
4. 初始化另一种常用做法：把进度变量全場初始化为 **1（burnt）**，让入口进入的未燃（0）混合物把火焰吹回稳定器；此法简单但对某些稳定器可能需更多迭代/时间步才能稳定 #L74408。
5. 若算例为部分预混（§20.3），还应同时设平均混合物分数及其方差入口边界、并 patch 进度变量（§20.3.2.1 第 8–9 步 #L74552-#L74580）。

## 选择理由与边界

- **为何 patch 上游 0、下游 1**：预混火焰是传播中的反应面，初始场必须给火焰面一个位置；全場 1 时火焰仅靠入口冷流“吹回”，可能先出现瞬态反向传播甚至熄火；给上下游 0/1 阶跃初始场相当于放置一个初始火焰面，更利于快速稳定 #L74408。
- **与绝热/非绝热无关**：进度变量边界均为 0/1，不随能量处理而变；绝热温度由 f 与 c 查表内插，非绝热还解能量方程 #L74400、#L74330。
- 初始化前须已完成物性与边界设定，否则 patch 的 c 不会与温度/密度自洽 #L74390-#L74410。
- 对 G 方程模型（仅非稳态），c 边界与初始化的原则相同但 G 方程另需监控火焰面位置（Dispersion 变量），见 §20.2.3.3 与理论指南 #L74374-#L74376。

## 相关

- [[Fluent预混燃烧-启用与求解流程]]
- [[Fluent预混-未燃混合物物性设定速查]]
- [[Fluent预混后处理-PremixedCombustion变量类别速查]]
