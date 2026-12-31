---
type: concept
title: Fluent伴随求解-观测导数后处理与场变量
question: Fluent 伴随解后处理中有哪些灵敏度场变量与向量场，各自代表什么物理含义与正负号约定？
description: 依据用户指南 §48.2.4，按场变量与向量场分列键值表：体动力、质量源、能量/湍流/标量源、形灵敏度、法向形灵敏度、最优位移、边界速度/压力/温度/热流、流动堵塞、GEKO 系数与残差等。
aliases: [adjoint postprocessing, shape sensitivity, 伴随后处理, adjoint field variables]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.4
    lines: "#L130130-#L130490"
related: ["[[Fluent伴随后处理-形灵敏度正方向与最优位移]]", "[[Fluent伴随后处理-形灵敏度重光滑方法选型]]", "[[Fluent伴随后处理-Adjoint Reporting标量报告流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-观测导数后处理与场变量

> 覆盖：《Ansys Fluent User's Guide》§48.2.4 Postprocessing of Adjoint Solutions（`#L130130-#L130490`）；正负号总则与重光滑选项另见 [[Fluent伴随后处理-形灵敏度正方向与最优位移]]、[[Fluent伴随后处理-形灵敏度重光滑方法选型]]。

## 查询对象与口径

离散伴随原始解是每单元一个值；为得到不受网格疏密影响的视图，手册建议把单元灵敏度除以单元体积来观察（`#L130132-#L130134`）。各类 Sensitivity 场回答“某类输入做单位改变时观测量变多少”，正负号由 Sensitivity Orientation 决定（Maximize 时沿正灵敏度方向改变增大观测量，`#L129594-#L129604`）。

## 键值表：场变量（Field Data）

| 场变量（键） | 含义/口径（值） |
|:--|:--|
| Sensitivity to Body Forces（分量与幅值） | 幅值即伴随速度场幅值；对单位体积体积力的灵敏度；阻力灵敏度常在上游较大（`#L130186-#L130196`） |
| Sensitivity to Mass Sources | 即伴随压力场；对单位体积质量源/汇的影响；不含随质量加入/移出的动量，故与边界速度灵敏度分开（`#L130198-#L130204`） |
| Sensitivity to Energy / TKE / Specific Dissipation Rate / Scalar-n / species-n Sources | 分别由伴随温度、伴随 k、伴随 ω、伴随标量、伴随组分给出（`#L130206-#L130224`） |
| Artificial Dissipation | 启用耗散稳定化时耗散作用的位置与量（`#L130226-#L130228`） |
| Sensitivity to Viscosity | 对湍流有效黏度或层流黏度的灵敏度，按单元体积归一化（`#L130230-#L130232`） |
| Shape Sensitivity Magnitude | 对网格变形的灵敏度（边界与内部都有）；数值可跨数量级，高值在小改变大效果处（尖边、角点）；大区域微小位移可累积成可观影响（`#L130234-#L130240`） |
| Normal Shape Sensitivity | 法向分量；**正号指向流域内、负号指向流域外**；去掉面内分量（`#L130242-#L130244`） |
| Normal Surface Shape Sensitivity | 累加周围节点灵敏度，比原始节点法向形灵敏度更准确，并经 RBF 光滑（光滑度在 Postprocess Options 设置）（`#L130246-#L130248`） |
| Normal Optimal Displacement / Optimal Displacement X/Y/Z | Design Tool 求得的最优位移，只作用于变形控制体积内壁面；**正号指向流动域内、负号向外**（`#L130250-#L130256`） |
| log10(Shape Sensitivity Magnitude)、Shape Sensitivity X/Y/Z、节点灵敏度 | 单元形灵敏度分量=各节点灵敏度按单元取平均后除以单元体积；边界内外都算；节点灵敏度用于变形（`#L130258-#L130266`） |
| Sensitivity to Boundary X/Y/Z-Velocity | 只在速度给定的边界（含无滑移壁）有定义；任意边界速度变化对观测量的线性估计由伴随速度与该变化的向量积积分得到（`#L130270-#L130272`） |
| Sensitivity to Boundary Pressure / Temperature / Heat Flux / Scalar-n Boundary Value、Flux / species-n Boundary Value、Flux | 边界压力、边界温度（壁面、速度/质量流量/压力入口、压力远场、带回流的压力出口，需解能量伴随）、壁面热流、标量/组分边界值或通量（`#L130274-#L130306`） |
| Sensitivity to Flow Blockage | 由流动速度与伴随速度的负点积给出（`#L130308`） |
| Sensitivity to GEKO CSEP、CNW、CMIX、Blending Function $F_\text{Blend}$、CCURV；Adjoint GEKO…；…(Trained) | 湍流模型调参：CSEP 主要影响光滑表面分离，CNW 影响近壁非平衡/传热/$C_f$，CMIX 影响自由剪切混合，$F_\text{Blend}$ 在边界层内使 GEKO 失效，CCURV 为曲率修正；另有优化后与训练后的变量（`#L130308-#L130336`） |
| Adjoint Local Solution Marker | 0–1 标记，配合 Node Values 关闭显示；可调下界（Mode Amplitude Cutoff）（`#L130338-#L130342`） |
| Adjoint X/Y/Z-Velocity Residual 及各伴随残差 | 诊断残差集中区域（`#L130344-#L130426`） |

## 键值表：向量场（Vectors 对话框）

| 向量（键） | 含义（值） |
|:--|:--|
| Sensitivity to Body Forces | 体积力灵敏度矢量（`#L130336-#L130470`） |
| Sensitivity to Shape | 后处理后场，与变形设置无关 |
| Sensitivity to Surface Shape | 累加节点灵敏度，RBF 光滑 |
| Optimal Displacement | Design Tool 求出；Auto Scale 关闭且 Scale=1 时箭头长度=绝对位移 |
| Sensitivity to Boundary Velocity | 含滑移壁、含面内移动 |
| Sensitivity to Boundary Mass Flux | 壁面法向吹吸的效应 |

## 未定项与例外

- 形灵敏度高既意味着改动效果好，也意味着对加工偏差敏感（`#L128817-#L128829`）；后处理场只对当前流场状态的伴随解有效。
- 标量报告入口与操作见 [[Fluent伴随后处理-Adjoint Reporting标量报告流程]]；重光滑方法见 [[Fluent伴随后处理-形灵敏度重光滑方法选型]]。

## 相关

- [[Fluent伴随后处理-形灵敏度正方向与最优位移]]：法向形灵敏度与最优位移的正方向。
- [[Fluent伴随后处理-Adjoint Reporting标量报告流程]]：单边界灵敏度报告。
- [[Fluent伴随求解器-离散伴随原理]]：伴随速度、伴随压力的含义。
