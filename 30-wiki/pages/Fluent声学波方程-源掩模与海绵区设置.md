---
type: concept
title: Fluent声学波方程-源掩模与海绵区设置
question: 声学波方程模型的源掩模（source mask）与海绵区几何在 Fluent 中怎么定义，UDF 与基本形状各有什么限制？
description: 用 Region 类型 cell register 或基本形状（长方体/圆柱/球）定义源掩模/海绵区；对应 UDF 每次仿真各只一个，结果写入 SV_SOUND_MODEL_SRC_MASK 或 SV_SOUND_SPONGE；Basic Shapes... 加入形状并给过渡厚度；改/删 register 不影响已指定几何。
aliases: [source mask, sponge regions, Acoustics Region, basic shapes acoustics]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.3.1
    lines: "#L77278-#L77318"
related: ["[[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]]", "[[Fluent声学波方程求解控制与初始化]]", "[[Fluent声学波方程后处理场变量]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent声学波方程-源掩模与海绵区设置

> 覆盖：《Ansys Fluent User's Guide》§23.3.1（#L77278-#L77318）

## 定义

Acoustics Model 对话框的 **Acoustics Region** 组用于设置源掩模与海绵区的几何（《Ansys Fluent User's Guide》§23.3.1 #L77280）。

## 两种几何定义方法（可组合）

1. **准备 UDF**（#L77284、#L77290）：
   - 源掩模与海绵层 UDF 用相应宏创建（原文示例函数名为 `src_mask_define`、`sponge_define`；`c` 为 cell 编号，`t` 为指向 cell thread 的指针）。
   - **每次仿真每种类型只能有一个 UDF**（both source mask and sponge layer UDFs 各一个）。
   - 每个 UDF 返回单个实数值，填入该 cell 的对应存储变量：`SV_SOUND_MODEL_SRC_MASK` 或 `SV_SOUND_SPONGE`（#L77292）。
2. **基本形状**（#L77288、#L77294-#L77298）：
   - 可用几何：长方体（rectangular hexahedron）、圆柱（cylinder）、球（sphere）；须先定义为 **Region 类型**的 cell register：`Solution → Cell Registers New → Region...`。
   - 建好一个或多个 cell register 后，在 Acoustics Model 对话框点 **Basic Shapes...** 打开 Basic Shapes 对话框；把 cell register 加到 **source mask** 或 **sponge layer** 的几何定义中，并为每个形状、每种用途分别指定各自的过渡厚度（individual transition thickness）。
   - **注意**：cell register 一旦用于源掩模/海绵层几何定义，之后编辑或删除这些 cell register **不会**影响已指定的几何（#L77300-#L77302）。

## TUI 与可视化（P-04 速查）

| 操作 | 命令/字段 | 出处 |
|:---|:---|:---|
| 创建/编辑源掩模与海绵区几何 | `/define/models/acoustics/wave-equation-options/basic-shapes/` | #L77308-#L77310 |
| 显示源掩模几何 | Acoustics… 变量组的 `Sound WaveEq Model Source Mask`，直接显示 `SV_SOUND_MODEL_SRC_MASK`，不做任何变换 | #L77312 |
| 显示海绵层几何 | 同组的 `Sound Sponge Layer Marker`，直接显示 `SV_SOUND_SPONGE` | #L77312 |

## 适用范围与边界

- 本节的 sponge layer 属于波方程模型、**基于粘性**；对可压缩流 + 压力基求解器另提供**基于密度**的替代海绵层（见 Sponge Layers，p.2701；即 §23.5）（#L77314-#L77316），设置见 [[Fluent密度基海绵层-压力基可压缩单相瞬态消除非物理压力波反射]]。
- 源掩模与海绵区几何的 UDF 数量限制（各一个）必须遵守，否则不得用多个 UDF 叠加定义。

## 相关

- [[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]]
- [[Fluent声学波方程求解控制与初始化]]
- [[Fluent声学波方程后处理场变量]]
- [[Ansys Fluent User's Guide]]
