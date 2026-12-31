---
type: concept
title: Fluent稳态扩散小火焰-计算与自动网格加密流程
question: 如何在 Fluent 中设置稳态扩散小火焰参数、启用自动网格加密并执行 Calculate Flamelets，算完后如何保存或查看小火焰曲线？
description: 稳态扩散小火焰计算流程：在 Flamelet 选项卡填网格点数、最大火焰面数、初始标量耗散与乘子/步长或启用自动网格加密，点 Calculate Flamelets，再保存并后处理小火焰。
aliases: [稳态扩散小火焰计算, Calculate Flamelets, Automated Grid Refinement flamelet, Display Flamelets]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.1.6.1
    lines: "#L73383-#L73460"
related: ["[[Fluent扩散小火焰-生成与导入流程]]", "[[Fluent扩散小火焰标准文件-关键字与缺失物种规则]]", "[[FluentPDF查表-表参数与完全制表流程]]", "[[Fluent非稳态扩散小火焰-参数页键值速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent稳态扩散小火焰-计算与自动网格加密流程

> 覆盖：§20.1.6.1–§20.1.6.4（#L73383-#L73556）

## 前提

Species Model → Chemistry 已选 **Steady Diffusion Flamelet**，并已 Create Flamelet（导入 CHEMKIN 机制）或 Import Flamelet 读入小火焰文件；边界流与温度已设定（§20.1.3.3–§20.1.4 #L72843-#L73062）。

## 操作步骤

1. 打开 **Species Model → Flamelet** 选项卡（图 20.16）#L73397-#L73460。
2. 填写小火焰参数（不是自动网格加密模式时）：
   - **Number of Grid Points in Flamelet**：氧化剂端与燃料端之间分布的混合物分数网格点数；点数越多越准但求解时间与内存大幅增加 #L73407-#L73410。
   - **Maximum Number of Flamelets**：要计算的最大小火焰剖面数；若小火焰在达到该数前已熄火，生成会停止，库中小火焰数少于设定值 #L73411-#L73414。
   - **Initial Scalar Dissipation**：库中第一个小火焰的标量耗散（对应 Theory Guide 式 8.53 的 χ0）#L73417-#L73420。
   - **Scalar Dissipation Multiplier**：当标量耗散小于 1 s⁻¹ 时相邻小火焰标量耗散的比值（对应 χ<1 的 Δχ）#L73421-#L73424。
   - **Scalar Dissipation Step**：标量耗散不小于 1 s⁻¹ 时的间隔（单位 s⁻¹，对应 χ≥1 的 Δχ）#L73425-#L73432。
   - 例：初始标量耗散 1e-3 s⁻¹、乘子 10、步长 5 → 小火焰标量耗散依次为 1e-3、1e-2、0.1、1.0、6、11、16…… #L73429-#L73432。
   - **User Defined Flamelet Parameters**（可选）：挂接 UDF 自定义标量耗散与平均混合物分数（或进度变量）网格离散 #L73433-#L73436。
3. （可选）勾选 **Automated Grid Refinement**：自适应插入网格点，使相邻点变量值变化与斜率变化均小于给定容差。启用后可设：
   - Initial Number of Grid Points in Flamelet（在粗网格上先求稳态解）；
   - Maximum Number of Grid Points in Flamelet；
   - Maximum Change in Value Ratio（ε_v，式 8.28）；
   - Maximum Change in Slope Ratio（ε_s，式 8.29）；
   - 注：该节 Markdown 源文件未显示这四项的默认数字，以 Fluent 对话框实际显示为准；Theory Guide 式 8.54 给初始网格定义 #L73437-#L73456。
4. 点击 **Calculate Flamelets** 执行小火焰计算；控制台会打印每个标量耗散下的求解进度与最大温度等信息 #L73459-#L73460。
5. （可选，建 PDF 表前）**File → Write → Flamelet...** 保存小火焰表到文件，供以后导入或改变 PDF 表离散点数时重用 #L73497-#L73501。
6. （可选）查看小火焰曲线：
   - 单小火焰（非稳态扩散小火焰）：点击 **Display Unsteady Flamelet...** 打开 Flamelet 2D Curves 对话框，画标量耗散、混合物分数等曲线 #L73503-#L73510。
   - 稳态多小火焰：点击 **Display Flamelets...** 打开 Flamelet 3D Surfaces 对话框，Plot Variable 选物种/温度等，Plot Type 选 3D Surface 或 2D Curve on 3D Surface；2D 曲线需选横轴 Scalar Dissipation 或 Mixture Fraction，并对被固定的变量按 Index 或 Value 指定切片，可 Write To File 输出 #L73511-#L73544。

## 收敛与失败处理

- 稳态小火焰通过时间推进获得：**Flamelet Convergence Tolerance** 判据是任一点物种质量分数或温度的最大绝对变化小于设定容差；若时间步之间振荡导致永远达不到该容差，则在总耗时超过 **Maximum Integration Time** 后停止 #L73373-#L73374。
- 可在 **Species Model → Control** 选项卡调整控制参数：
  - **Initial Fourier Number**：首个时间步长 = 显式稳定性极限扩散时间步 × 此值；第一步未完成即发散则减小它 #L73353-#L73363。
  - **Fourier Number Multiplier**：第一步之后每步乘以该值放大时间步；第一步后发散则减小它 #L73363-#L73364。
  - **Relative Error Tolerance (ε_rel) 与 Absolute Error Tolerance (ε_abs)**：控制局部积分误差 error_loc,i = ε_rel φ_i + ε_abs（式 20.6）#L73365-#L73370。
- 控制选项卡还可设 **Species Excluded From Equilibrium**（排除 NOx 等慢化学平衡物种）与低浓度强制包含；用 TUI `define → models → species → non-premixed-combustion` 输入 Force Equilibrium Species to Include... 并先完成 fuel/oxidizer 输入 #L73331-#L73351。

## 完成判据

- Calculate Flamelets 正常结束并报告库中小火焰数；在 Display Flamelets 中温度峰、物种剖面与标量耗散单调合理；随后可进入 Table 选项卡生成 PDF 表（[[FluentPDF查表-表参数与完全制表流程]]）。

## 相关

- [[Fluent扩散小火焰-生成与导入流程]]
- [[Fluent扩散小火焰标准文件-关键字与缺失物种规则]]
- [[FluentPDF查表-表参数与完全制表流程]]
