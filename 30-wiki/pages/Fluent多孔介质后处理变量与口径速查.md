---
type: concept
title: Fluent多孔介质后处理变量与口径速查
question: Fluent 多孔介质后处理可看哪些速度、压力、热与反应变量，keff 怎么算，体积/质量积分与表面反应率有哪些口径陷阱？
description: 多孔介质后处理查 X/Y/Z Velocity、Static Pressure 及云图/矢量/XY/力报告；热报告 keff=γkf+(1−γ)ks（kf 含湍流）；Important 体积/质量积分报告不计孔隙率，表面反应用 Arrhenius Rate of Reaction-n，非平衡热须小心。
aliases: [Fluent多孔后处理, Fluent多孔keff, porous postprocessing, 多孔介质后处理]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.10
    lines: "#L42933-#L42965"
related: ["[[Fluent多孔介质能量源项不按孔隙率折算]]", "[[Fluent多孔介质非平衡热模型设置流程]]", "[[Fluent多孔介质收敛困难排查树]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质后处理变量与口径速查

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.10（#L42933-#L42965）。页型：P-04 查表页。

## 查询对象与口径

判断多孔区对流动的影响：查速度分量或压力值，可用图形（力|升力|阻力|力矩报告定义的 report plots、XY plots、累积力/力矩云图或矢量图）或数值报告（《Ansys Fluent User's Guide》#L42935）。变量下拉中位于所列类别内（#L42941）。

## 键值表

| 键/变量/报表 | 类别与含义 | 口径与注意 | 出处 |
|:---|:---|:---|:---|
| X, Y, Z Velocity | Velocity... 类；速度分量 | 后处理对话框变量下拉出现 | #L42937、#L42941 |
| Static Pressure | Pressure... 类；静压 | 同上 | #L42939、#L42941 |
| Force/Lift/Drag/Moment report definitions | 力与力矩报告定义；report plots/XY plots/累积力与力矩云图、contour、vector | XY Plots of Solution Data p.4094；Cumulative Force, Moment, and Coefficients Plots p.4128；Contours p.3930；Vectors p.3946 | #L42935 |
| 热报告 $k_{eff}$ | $\gamma$ 多孔介质孔隙率；$k_f$ 流体相导热系数（含湍流贡献 $k_t$）；$k_s$ 固体介质导热系数 | 式7.56：$k_{eff}=\gamma k_f+(1-\gamma)k_s$ | #L42945-#L42955 |
| Volume and mass integral reports | 体积分与质量分报告 | Important：不计多孔介质中的孔隙率效应 | #L42957-#L42959 |
| Arrhenius Rate of Reaction-n | Reactions... 类；表面反应速率 | 多孔介质含表面反应时用该变量显示/报告表面反应率 | #L42961 |
| 非平衡热后处理 | 重叠流/固两个 cell zone 的结果 | Important：须特别小心，见 Non-Equilibrium Thermal Model（p.1355）与 [[Fluent多孔介质非平衡热模型设置流程]]（不叠加同时选流固重叠区、导热显示 γkf 与 (1−γ)ks、可查 Non-Equilibrium Thermal Model Source） | #L42963-#L42965、§7.2.3.8.14.2 #L42504-#L42510 |
| 能量源项后处理 | 多孔介质生热影响 | 能量源项不按孔隙率折算，见 §7.2.3.8.18 | #L42905 |

## 例外与未定项

- 原文 Important 只点名体积分/质量分报告“不计孔隙率效应”；其他积分（面积分/通量）未在 §7.2.3.10 说明（#L42959）。
- “Figure 6.99: The Activate Cell Zones Dialog Box”被 §7.2.3.8.17.6 引用描述毛细压力渐近图，疑原文笔误（#L42829）。
- 非平衡热的具体后处理禁忌不重复列，见专页。

## 相关

- [[Fluent多孔介质能量源项不按孔隙率折算]]
- [[Fluent多孔介质非平衡热模型设置流程]]
- [[Fluent多孔介质收敛困难排查树]]
- [[Ansys Fluent User's Guide]]
