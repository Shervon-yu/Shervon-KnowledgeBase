---
type: concept
title: Fluent残差监控参数速查
question: Fluent 残差监控（Residual Monitors）里 Print to Console、Plot、Iterations to Store、Scale、Compute Local Scale、Normalize、Normalization Factor、Convergence Criterion 各键的默认值与行为是什么？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.15.1，按参数键查 Residual Monitors 的默认值与含义：历史存储 Iterations to Store 默认 1000（超出后隔点丢弃）…
aliases: [Residual Monitors, 残差监控参数, Iterations to Store, Compute Local Scale, Normalize, Renormalize]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.15.1
    lines: "#L106363-#L106689"
related: ["[[Fluent残差定义与收敛判据]]", "[[Fluent收敛条件-Res-m报告定义残差与停止判定]]", "[[Fluent收敛与稳定性-残差判读与逐方程开关]]", "[[Ansys Fluent User's Guide]]", "[[Fluent统计监控与求解量速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent残差监控参数速查

> 页型：P-04 查表页（键→默认值/行为）。覆盖 §36.15.1.3–§36.15.1.11（`#L106470-#L106662`）。

## 查询对象与口径

- **对象**：Solution → Reports → Residuals... 的 Residual Monitors 对话框（§36.15.1.3，`#L106470`）；选项需勾选 **Show Advanced Options** 后才显示完（`#L106492`）。
- **默认收敛判据口径**：全局缩放残差对 energy、DO、P-1 方程为 1e-6，其余方程 1e-3（§36.15.1.6，`#L106492-#L106496`）。
- **残差存储口径**：残差历史自动保存在数据文件中，无论是否开监控（`#L106484`）。

## 键值表

| 键（参数/控件） | 默认值 / 行为 |
|---|---|
| Print to Console | 默认开启；关闭则在 Options 中取消打印（`#L106482`） |
| Plot | Options 中的 Plot 勾选后每迭代绘图；Plot 按钮显示当前历史（`#L106482`） |
| Iterations to Store | 默认 1000；超出时每隔一点丢弃 → 保留 500 点后再存 500 点，再次到达 1000 再隔点丢弃；增大可保留更多历史，代价是内存更大、绘图更慢、数据文件更大（§36.15.1.5，`#L106484-#L106490`） |
| Iterations to Plot | 绘图显示的历史点数：显示最后 N 个点；坐标轴按全部绘图点最小/最大缩放，设小可放大尾段但早期跳变（如开启湍流）会拉宽范围（§36.15.1.10，`#L106608-#L106616`） |
| Show Advanced Options | 勾选后显示归一化、缩放、收敛判据、Check Convergence、Monitor 等高级选项（`#L106492`） |
| Scale（残差缩放） | 默认启用（全局缩放见式 36.28/36.32/36.35）；开启 Compute Local Scale 后可用 Reporting Option 选择绘图/打印局部或全局；默认绘图全局；局部缩放默认判据每方程 1e-5（稳态）/1e-4（瞬态）（§36.15.1.6，`#L106492-#L106500`） |
| Compute Local Scale | 同时计算并存储局部与全局缩放残差；Preferences（Simulation）中可启用 Local Residual Scaling 默认绘图局部残差；若关闭 Scale 而未关 Compute Local Scale，仍会计算两者但只打印/绘制未缩放残差（`#L106494-#L106504`） |
| Normalize | 归一化（把残差除以最初若干次迭代的最大残差）可用但默认关闭；与缩放/未缩放残差都可共用；若启用归一化，收敛判据可能要调整（`#L106504-#L106510`） |
| Normalization Factor / Iterations | 默认归一化因子 = 前 5 次迭代后的最大残差值，Iterations 可改；残差最大值可能出现在指定迭代之后 → 点 Renormalize 重设因子为该历史最大值；也可在 Normalization Factor 栏显式输入（`#L106512-#L106528`） |
| Renormalize | 切换缩放↔未缩放且同时归一化时，必须点击以重算归一化因子（`#L106510`） |
| 未归一化未缩放残差 | 同时关闭 Normalize 与 Scale 时报告；数据文件始终保存未归一化未缩放残差（`#L106528`） |
| Convergence Criterion | 下拉项：absolute（默认；仅绝对/无两种可选于稳态）、relative、relative or absolute、none（`#L106540-#L106556`） |
| Relative Criteria | 选 relative 或 relative or absolute 时可见；relative 与 relative or absolute 仅非稳态压力基、非稳态密度基求解器可用（`#L106558-#L106576`） |
| Check Convergence（逐方程） | 只对已监控（Monitor 勾选）的变量做收敛检查（§36.15.1.7–36.15.1.8，`#L106578-#L106588`） |
| Monitor（逐方程） | 取消勾选可只监控部分方程，避免方程过多绘图难读（§36.15.1.9，`#L106590`） |
| TUI 等效 | `solve → monitors → residual → criterion-type`：0 absolute、1 relative、2 relative or absolute、3 none；选 1/2 时在 residual 文本菜单出现 relative-conv-criteria（`#L106574`） |

## 未定项与例外

- **NITA**：启用非迭代时间推进时没有可选的收敛判据（§36.15.1.7，`#L106572`）。
- **后处理残差场**：默认只保留压力基的质量不平衡与密度基的时间步残差；要保留更多单元残差须先 `solve → set → advanced → retain-cell-residuals`、至少跑 1 次迭代，再在 Residuals... 类别查看；离散坐标辐射方程不提供；这些是未缩放值（§36.15.1.11，`#L106620-#L106662`）。
- **Iterations to Plot 计数口径**：计的是存储/采样的数据点，不一定等于已求解的迭代数；存储频率随求解迭代增加而降低，若存储迭代数大于已求解迭代数，绘图 n 个点会显示比 n 次求解迭代更早的历史（`#L106618`）。
- **局部残差准则**：原文提醒局部缩放的连续性残差判据可能需按具体应用调整（§36.21.1，`#L107850`）。
- **残差定义公式**（式 36.25–36.37 及含义）见既有页 [[Fluent残差定义与收敛判据]]，本页不重复。

## 相关

- [[Fluent残差定义与收敛判据]]
- [[Fluent收敛条件-Res-m报告定义残差与停止判定]]
- [[Fluent收敛与稳定性-残差判读与逐方程开关]]
- [[Fluent统计监控与求解量速查]]
