---
type: concept
title: Fluent电势模型-启用与边界设置流程
question: 怎样在 Fluent 中启用电势模型、计入 Joule 热、设置材料电导率和电势边界？
description: 电势模型可在流体和固体区求解；Potential/Electrochemistry 中启用 Potential Equation 后材料出现 Electric Conductivity；可选计入 Joule 热；边界用 Specified Flux/Value 或双面壁 Coupled；shell conduction 壁面不可用。
aliases: [Electric Potential model setup, Potential Equation, 电势模型设置, Joule heating, 电势边界]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §30.1
    lines: "#L94732-#L94801"
related: ["[[Fluent电势边界-SpecifiedFlux与Coupled选项]]", "[[Fluent锂离子电池-启用与设置流程]]", "[[Fluent电势与锂电-后处理变量清单]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电势模型-启用与边界设置流程

> 覆盖：§30.1 Simulating the Electric Potential Field（#L94732-#L94801）

## 前提与适用

- 电势模型可单独使用（例如计算 DPM 带电颗粒的静电力），也可与其他 Fluent 模型联用；启用电化学时求解器会自动启用电势求解器，单独使用则须手动开启 #L94734-#L94736。
- 可同时模拟流体区与固体区的电势场；外壁边界可给定电势或电流密度 #L94738-#L94740。
- **限制**：不能用于带 shell conduction（壳传导）壁面边界条件的壁面 #L94752。

## 操作步骤

1. 在 Setup → Models → Potential/Electrochemistry 对话框勾选 **Potential Equation**；启用后 Create/Edit Materials 中流体、固体、混合物材料出现 **Electric Conductivity** 属性 #L94760-#94764。
2. 要把 Joule 热计入能量方程，在 **Model Option** 组勾选 **Include Joule Heating in Energy Equation**；仅当能量方程已启用时该选项才出现 #L94766-#94770。
3. 在 Setup → Materials → Create/Edit 中为导电材料设置 **Electric Conductivity** #L94772-#L94774。
4. 在 Setup → Boundary Conditions 中为导电壁设置条件：Potential Boundary Condition 下拉选 **Specified Flux + Current Density**、**Specified Value + Potential**，或（仅双面内壁）**Coupled**；并填 **Contact Resistance** #L94776-#L94796。Coupled 设在一侧会自动应用于 wall/wall-shadow 对；解耦条件（Flux 或 Value）可对 wall 与 wall-shadow 分别设置 #L94790-#L94794。
5. 其他边界可在其对话框 Potential 选项卡设置电势条件；默认**零电流通量**适合多数问题，不必更改 #L94798。
6. 需要固定电势或施加电势源时，在相应 cell zone 条件的 **Fixed Values** 或 **Source Terms** 中设置 #L94800。

## 出处图

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3300_1847.jpg)
上图为 §30.1.2 步骤 1 的整页界面截图（Potential/Electrochemistry 对话框入口），展示开启 Potential Equation 的位置。

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3301_1848.jpg)
上图为步骤 4 电势边界设置前的整页界面截图，对应边界条件对话框中的 Potential 选项。

## 边界与常见错误

- 在 shell conduction 壁面使用电势模型是明确禁止的 #L94752。
- 只开电势方程但未启用能量方程时，Include Joule Heating 选项不可见，不能误以为选项丢失 #L94768-#L94770。
- 双面内壁只有 Coupled 能自动同步两侧；要用不同边界条件必须选择解耦的 Specified Flux/Value #L94790-#L94794。

## 相关

- [[Fluent电势边界-SpecifiedFlux与Coupled选项]]
- [[Fluent锂离子电池-启用与设置流程]]
- [[Fluent电势与锂电-后处理变量清单]]
