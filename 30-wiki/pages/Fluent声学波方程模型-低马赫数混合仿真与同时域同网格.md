---
type: concept
title: Fluent声学波方程模型-低马赫数混合仿真与同时域同网格
question: Fluent 声学波方程模型适用于哪类流动和求解设置，对背景密度、声速、时间格式与维度有何限制？
description: 波方程模型推荐用于低马赫数湍流尺度解析仿真（LES、SBES、DES、SAS）；背景流动假设密度与声速为常数，不允许非均匀温度或组成引起二者显著变化；仅对启用二阶或有界二阶隐式时间格式的瞬态流仿真可用，不适用二维轴对称；经 TUI 启用；与 FW-H 不同，可用于封闭空间/管道，且同域同网格协同仿真无需跨软件交换数据。
aliases: [acoustics wave equation model, 声学波方程, wave equation model]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.3
    lines: "#L77248-#L77445"
related: ["[[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]", "[[Fluent声学波方程-源掩模与海绵区设置]]", "[[Fluent声学波方程求解控制与初始化]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent声学波方程模型-低马赫数混合仿真与同时域同网格

> 覆盖：《Ansys Fluent User's Guide》§23.3（#L77248-#L77444）

## 定义（断言）

声学波方程模型是混合仿真方法：用不可压缩流动模型计算声源，用微分波方程计算声源的传播，面向**低马赫数流动**；Fluent 实现的波方程由 Ewert 与 Schroeder [178] 的声学扰动方程在**常密度流**假设下导出（§23.1.3 #L76660）。与只能开放空间的 FW-H 积分法相比适用性更广；工作流无需跨软件磁盘文件数据交换、无需在另一网格插值声源；实现为同一域同一网格上流动与噪声传播的瞬态协同仿真（#L76662-#L76664）。

## 判据与前提

| 项 | 要求 | 出处 |
|:---|:---|:---|
| 适用流动 | 推荐与低马赫数湍流的尺度解析仿真一起用：LES、SBES、DES、SAS | §23.3 #L77250 |
| 背景介质限制 | 当前背景流体流动中密度与声速为常数；不允许因非均匀温度或混合物组成引起二者显著变化 | #L77250 |
| 时间格式 | 仅对启用了**二阶或有界二阶隐式时间格式**的瞬态流仿真可用 | #L77254 |
| 维度 | 不适用于 Fluent 的二维轴对称版本 | #L77254 |
| 启用方式 | TUI `/define/models/acoustics/wave-equation?`；选项在 `/define/models/acoustics/wave-equation-options` | #L77262-#L77268 |
| 人工粘性参数 | `Artificial Viscosity Factor for Sponge Layer` 指定式11.13中的参数 C；基础水平用 `/define/models/acoustics/wave-equation-options/sponge-layer-base-level` 改 | #L77270-#L77272 |
| 远场参数 | `/define/models/acoustics/far-field-parameters` | #L77274-#L77276 |

## 使用次序与相关要点

- 该模型应在时间相关流动解已形成之后才激活（§23.3.3 #L77342）。
- 强烈建议先读 Theory Guide 的 Preventing Non-Physical Reflections of Sound Waves（#L77252）；海绵区/源掩模见 [[Fluent声学波方程-源掩模与海绵区设置]]；求解控制与声学场初始化见 [[Fluent声学波方程求解控制与初始化]]。
- 与 Kirchhoff 积分联用远程接收点见 [[FluentKirchhoff积分模型-仅三维波方程同时在线算远程接收点]]；与 FW-H 的选择见 [[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]。

## 适用范围与边界

- 本页只覆盖模型适用性/限制（§23.3 开头 #L77248-#L77279）；子节细节分别见上列链接页。
- 密度基海绵层是另一类边界反射抑制手段，见 [[Fluent密度基海绵层-压力基可压缩单相瞬态消除非物理压力波反射]]。

## 相关

- [[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]
- [[Fluent声学波方程-源掩模与海绵区设置]]
- [[Fluent声学波方程求解控制与初始化]]
- [[Ansys Fluent User's Guide]]
