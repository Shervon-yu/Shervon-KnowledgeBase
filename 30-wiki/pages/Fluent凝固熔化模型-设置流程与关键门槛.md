---
type: concept
title: Fluent凝固熔化模型-设置流程与关键门槛
question: 在 Fluent 中启用凝固/熔化（Solidification/Melting）模型后，从模型选项、材料物性到边界条件要依次完成哪些设置，各步骤有哪些关键门槛？
description: 用户指南 §27.1（P-02 操作流程页）：启用 Solidification/Melting 会自动开能量方程；依次设置糊状区参数、拉坯速度、Lever/Scheil 规则、凝固材料物性（纯溶剂熔化潜热须为正非零、固液相线温度、组分参数）及壁面接触热阻/Marangoni 应力边界。
aliases: [Solidification and Melting, Solidification/Melting, Mushy Zone Parameter, DEFINE_SOLIDIFICATION_PARAMS, 凝固熔化设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §27.1
    lines: "#L93438-#L93515"
related:
  - "[[Fluent凝固熔化-纯溶剂熔化潜热须为正非零]]"
  - "[[Fluent糊状区参数-阻尼曲线与振荡风险]]"
  - "[[Fluent连续铸造-拉坯速度的三种建模策略选择]]"
  - "[[Fluent液相分率欠松弛-更新公式与降低时机]]"
  - "[[Fluent空间离散格式的选择]]"
  - "[[Fluent压力速度耦合算法与欠松弛]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent凝固熔化模型-设置流程与关键门槛

> 覆盖：《Ansys Fluent User's Guide》§27.1（#L93438-#L93515）

## 定义

Fluent 的凝固/熔化（Solidification/Melting）模型设置流程只列出该模型自身所需的步骤；其他模型、边界条件等仍按常规设置（《Ansys Fluent User's Guide》§27.1，#L93440）。

## 设置流程

1. **启用模型**：`Setup → Models → Solidification & Melting Edit...`，勾选 Solidification/Melting（#L93442-#L93444）。Fluent 会自动启用能量方程，因此不必先去 Energy 对话框开启（#L93452）。
2. **糊状区参数**：在 Parameters 下以常数或 UDF（`DEFINE_SOLIDIFICATION_PARAMS`）指定 Mushy Zone Parameter（$A_{mush}$）。原文给出推荐下界 $10^4$（上界在源 md 中缺失），并提示取值越大阻尼曲线越陡、凝固时速度越快降到零，过大可能使解在液相分率微小扰动下发生控制体交替凝固/熔化的振荡（#L93454-#L93456）。详见 [[Fluent糊状区参数-阻尼曲线与振荡风险]]。
3. **拉坯速度**：若模拟包含拉坯速度，在 Parameters 下启用 Include Pull Velocities（#L93458）。若还要 Fluent 计算拉坯速度，启用 Compute Pull Velocities 并指定 Flow Iterations Per Pull Velocity Iteration（#L93460）；默认值 1 表示每次求解器迭代后都求解拉坯速度方程，增大则该方程求解频率降低；当液相分率方程接近收敛（液固界面位置变化不大）时可增大以加速，但拉坯速度更新时残差可能跳升（#L93466）。并非必须让 Fluent 计算拉坯速度（#L93464）。
4. **溶质分配规则**：在 Options 下选 Lever Rule 或 Scheil Rule（#L93468）；二者**仅当 Species Transport 已在 Species Model 对话框启用时可用**（#L93472）。
5. **反向扩散**：仅当选 Scheil Rule 时可启用 Back Diffusion，以常数或 UDF 指定 Back Diffusion Parameter；该参数值必须在 0 到 1 之间（#L93474）。
6. **定义材料物性**：在 Create/Edit Materials 对话框为所用材料指定 Pure Solvent Melting Heat、Solidus Temperature（$T_{solidus}$）与 Liquidus Temperature（$T_{liquidus}$）（#L93476-#L93480）。**发生凝固要求 Pure Solvent Melting Heat 为正的非零值**（#L93488），详见 [[Fluent凝固熔化-纯溶剂熔化潜热须为正非零]]。
   - 若求解组分输运，还需为混合物指定属性，包括 Solidus/Liquidus 温度的计算方法：默认 mixing-law（由各溶质参数如液相线斜率、分配系数计算），也可用 `DEFINE_PROPERTY` UDF 指定两者；强烈建议对固相线温度与液相线温度采用同一种指定方法（#L93490-#L93494）。
   - 定义混合物时还指定 Mass Diffusivity（$D_{i,m,liq}$）、Eutectic Temperature（$T_{Eut}$）、Pure Solvent Melting Heat 与 Pure Solvent Melting Temperature（$T_{melt}$）；溶剂是 Species 对话框中 Selected Species 下的最后一个物种（#L93498）。
   - 对每种溶质须指定 Slope of Liquidus Line（$m_i$）、Partition Coefficient（$K_i$）、Eutectic Mass Fraction（$Y_{i,Eut}$），若在 Solidification and Melting 对话框选了 Lever Rule，还须指定 Diffusion in Solid（$D_{i,m,sol}$）；溶剂不必指定 $m_i,K_i,Y_{i,Eut},D_{i,m,sol}$（#L93500）。
7. **边界条件**（`Setup → Boundary Conditions`），除常规边界条件外（#L93502-#L93506）：
   - 若要计入壁面与相邻凝固区之间的气隙（air gap），在 Wall 对话框 Thermal Conditions 下为 Contact Resistance（$R_c$）指定非零值、profile 或 UDF（#L93508）。
   - 若要指定壁面处表面张力随温度的梯度，可在 Wall 的 Shear Condition 选 Marangoni Stress（#L93510）。
   - 若让 Fluent 在计算中计算拉坯速度，需注意所给速度条件在该计算中的用法（#L93512）。

## 适用范围与边界

- 本流程只覆盖 Solidification/Melting 模型自身的步骤；湍流、多相、辐射等模型及常规边界条件另按各自章节设置（#L93440-#L93442）。
- Lever Rule 与 Scheil Rule 依赖 Species Transport；Back Diffusion 只在 Scheil Rule 下可启用；多组分固液相线温度的 mixing-law/UDF 仅适用于已求解组分输运的情形（#L93472-#L93494）。
- 源 md 在 #L93456（Mushy Zone Parameter 推荐区间上界）、#L93474（Back Diffusion Parameter 符号）及 #L93476（Pure Solvent Melting Heat 符号）处有 OCR 缺失；本页只写可核实文字，没有补造上界或符号。
- 连续铸造三种拉坯速度策略见 [[Fluent连续铸造-拉坯速度的三种建模策略选择]]；求解松弛见 [[Fluent液相分率欠松弛-更新公式与降低时机]]。

## 相关

- [[Fluent凝固熔化-纯溶剂熔化潜热须为正非零]]：发生凝固的材料前提。
- [[Fluent糊状区参数-阻尼曲线与振荡风险]]：$A_{mush}$ 取值对收敛的影响。
- [[Fluent连续铸造-拉坯速度的三种建模策略选择]]：手动 patch、全程计算与只算一次的策略。
- [[Fluent液相分率欠松弛-更新公式与降低时机]]：液相分率更新式与收敛困难时的处理。
- [[Fluent空间离散格式的选择]]、[[Fluent压力速度耦合算法与欠松弛]]：求解器通用数值设置。
- [[Ansys Fluent User's Guide]]：出处原书。
