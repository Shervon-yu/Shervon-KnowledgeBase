---
type: concept
title: Fluent声学波方程后处理场变量
question: 声学波方程模型在 Acoustics… 变量组提供哪些后处理场，它们各自的物理含义与数值特点是什么？
description: 变量：Sound Pressure、Sound Potential（主解）、Sound DP/Dt（声压时间导数）、Sound WaveEq Model Source 与 Smoothed（不含掩模与斜坡）、Source Mask、Sponge Layer Marker。看掩模/斜坡后源场须启高级输出 Sound WaveEq Source。
aliases: [wave equation postprocessing variables, Sound Potential, Sound WaveEq Model Source]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.3.4
    lines: "#L77362-#L77400"
related: ["[[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]]", "[[Fluent声学波方程求解控制与初始化]]", "[[Fluent声学波方程-源掩模与海绵区设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent声学波方程后处理场变量

> 覆盖：《Ansys Fluent User's Guide》§23.3.4（#L77362-#L77400）

## 后处理场变量速查（P-04）

| 变量（Acoustics… 组） | 物理含义/数值特点 | 出处 |
|:---|:---|:---|
| Sound Pressure | 最主要实用量，由式11.12与声势相联系；因经过数值微分，声压场不如声势场光滑 | #L77366-#L77368 |
| Sound Potential | 主解变量（primary solution variable） | #L77370-#L77372 |
| Sound DP/Dt | 声压的时间导数（主解变量的二阶时间导数）；该场可能出现很多噪声 | #L77374-#L77376 |
| Sound WaveEq Model Source | 原始模型源项 | #L77378-#L77380 |
| Sound WaveEq Model Source Smoothed | 经时间滤波器平滑后的源项 | #L77382-#L77384 |
| Sound WaveEq Model Source Mask | 源掩模标记 | #L77386-#L77388 |
| Sound Sponge Layer Marker | 海绵层标记 | #L77390-#L77392 |

## 关键边界

- `Sound WaveEq Model Source` 与 `Sound WaveEq Model Source Smoothed` **均不含源掩模与斜坡（ramping）的效应**。若要看应用掩模与斜坡之后的源场，可用 Acoustics… 组的高级输出场 `Sound WaveEq Source`：对文本命令 `/solve/set/advanced/retain-temporarysolver-mem` 输入 yes 以启用（#L77400）。
- 也可用 Ansys Sound Analysis 对话框对结果作后处理（#L77396）。

## 相关

- [[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]]
- [[Fluent声学波方程求解控制与初始化]]
- [[Fluent声学波方程-源掩模与海绵区设置]]
- [[Ansys Fluent User's Guide]]
