---
type: concept
title: Fluent通用NRBC设置流程
question: Fluent 通用非反射边界条件（general NRBC）在哪些求解器与边界可用、有哪些限制，压力出口对话框如何启用、Exit Pressure Specification 与 Backflow 规格怎么选，sigma/sigma2 与 CFL 怎么设？
description: General NRBC 无几何/网格限制；密度基仅压力出口（理想气体）；压力基用于压力/速度/质量流量入口及出口。Acoustic Wave Model 选 Non Reflecting；密度基选 Pressure at Infinity（sigma=0.15）或 Average Boundary Pressure（sigma2=5.0）；压力基固定 Pressure at Infinity。
aliases: [General NRBC设置, Fluent通用非反射边界, Non Reflecting Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7.2
    lines: "#L47938-#L48106"
related: ["[[Fluent声学边界无反射模型选型]]", "[[Fluent通用NRBC特征波幅与松弛系数公式]]", "[[FluentTurbo特定NRBC设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent通用NRBC设置流程

> 覆盖：《Ansys Fluent User's Guide》§7.7.2（#L47938-#L48106）。页型：P-02 操作流程页。

## 目标与前提

General NRBC 基于由 Euler 方程导出的特征波关系；密度基仅 pressure-outlet；压力基可用于 pressure-inlet、pressure-outlet、velocity-inlet、mass-flux 边界；为得原始流变量（P,u,v,w,T），在域边界上解重构 Euler 方程，算法类似域内流动方程（《Ansys Fluent User's Guide》#L47952）。与 turbo NRBC 不同，不受几何约束或网格类型限制，但边界附近 cell skewness 好利收敛（#L47954）。

适用前提（#L47960-#L47972）：
- 密度基：可压缩流、理想气体定律；不应用于 wet steam 或 real gas；不兼容 species transport 与 mixture fraction transport（预混/部分预混），主要解理想气体单组分。
- 压力基：仅瞬态；不兼容稳态工况或 Eulerian 多相模型；含可压缩气体/液体的 VOF 或 mixture 多相仅 pressure inlet/pressure outlet 可启 NRBC，边界次相体积分数非零时仍可能有小反射。
- pressure-outlet 对话框激活 target mass flow rate 时不可用。

## 有序步骤（以 Pressure Outlet 为例）

| 步 | 操作 | 说明 | 出处 |
|:---:|:---|:---|:---|
| 1 | Boundary Conditions 任务页选 pressure-outlet → Edit... | 其他类型步骤类似 | #L48074-#L48072 |
| 2 | Pressure Outlet 对话框 Acoustic Wave Model 选 Non Reflecting | 对密度基（理想气体）或压力基可压缩流动；Pressure Inlet、Mass-Flow Inlet、Velocity Inlet 仅压力基 | #L48070、#L48076 |
| 3 | 密度基：Exit Pressure Specification 二选一（Pressure at Infinity 或 Average Boundary Pressure）；压力基固定用 Pressure at Infinity，下拉不可用 | 见下表 sigma/ sigma2 | #L48084-#L48092 |
| 4 | 压力基：Backflow Pressure Specification 选 Static Pressure 或 Total Pressure；密度基不显示此项、默认用 Total Pressure | 压力/质量流量/速度入口不允许回流 | #L48032、#L48098 |
| 5 | 切向流边界：Backflow Direction Specification Method 选 Direction Vector 或 From Neighboring Cell | Important：勿选 Normal to Boundary，初始化时由通量算得面速度为 0，会导致求解器收敛失败 | #L48102 |
| 6 | 先得到良好稳定解（不必收敛）再启用 NRBC | 通常关 NRBC 可承受更高 CFL；启用后多须降 CFL，密度基隐式尤甚（边界更新显式）；典型 CFL：密度基隐式约 2.0、压力基约 4.0 | #L48106 |

## 参数表

| 控件 | 取值/默认 | 适用 | 出处 |
|:---|:---|:---|:---|
| Exit Pressure Specification: Pressure at Infinity | 边界压力向给定无穷远压力松弛；松弛速率由 sigma 控制（TUI set/ 子菜单设）；sigma 默认 0.15 | 密度基可选；压力基固定此选项 | #L48086-#L48084 |
| Exit Pressure Specification: Average Boundary Pressure | 强迫边界平均压力趋近出口压力值；由 sigma2 控制（TUI 设）；sigma2 默认 5.0 | 仅密度基；常稳态；Important：5.0 不保证所有流况达标，未达可调 sigma2 | #L48090-#L48096 |
| Backflow Pressure Specification | Static/Total；Static 时 P∞=对话框压力，Total 时 P∞=由对话框总值算得的总压 | 压力基可选；密度基固定 Total | #L48032、#L48098 |
| TUI sigma/sigma2 具体命令 | 原文“In the set/ submenu”命令串缺失（OCR 待核） | — | #L48086-#L48092 |

## 完成判据与注意

- 设置成功后边界对话框使用 Non Reflecting 模型（对话框见原文图7.89，整页图不引，#L48078）。
- 初次启用前先获得良好稳定解；若发散降 CFL 或调 sigma/sigma2（#L48096、#L48106）。
- 密度基 NRBC 边界在压力出口方程见 [[Fluent通用NRBC特征波幅与松弛系数公式]]。

## 相关

- [[Fluent声学边界无反射模型选型]]
- [[Fluent通用NRBC特征波幅与松弛系数公式]]
- [[FluentTurbo特定NRBC设置流程]]
- [[Ansys Fluent User's Guide]]
