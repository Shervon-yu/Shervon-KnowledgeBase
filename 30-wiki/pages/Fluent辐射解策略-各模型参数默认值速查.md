---
type: concept
title: Fluent辐射解策略-各模型参数默认值速查
question: 按辐射模型查 P-1、DTRM、S2S、DO、MC、Rosseland 的求解参数默认值、推荐范围与设置位置分别是什么？
description: 依据 §16.3.9.1–16.3.9.5，按模型查参数：P-1 收敛判据默认 1e-6、欠松弛 0.9–1.0、光学厚度宜 0.01–10（最好≤5）；DTRM 与 S2S 最大辐射迭代默认 5、残差判据默认 0.001；DO 欠松弛默认 1.0，大光学厚度可对 energy 与 DO 取 0.9–1.0；MC 质量指标期望<30%；Rosseland 无专属求解参数。
aliases: [辐射求解参数, P1 欠松弛 0.9, DTRM Maximum Number of Radiation Iterations 5, 光学厚度范围, S2S Residual Convergence Criteria]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.9.1 P-1 Model Solution Parameters
    lines: "#L65646-#L65660"
  - book: Ansys Fluent User's Guide
    section: §16.3.9.2 DTRM Solution Parameters
    lines: "#L65662-#L65676"
  - book: Ansys Fluent User's Guide
    section: §16.3.9.3 S2S Solution Parameters
    lines: "#L65678-#L65686"
  - book: Ansys Fluent User's Guide
    section: §16.3.9.4 DO Solution Parameters
    lines: "#L65688-#L65692"
  - book: Ansys Fluent User's Guide
    section: §16.3.9.5 MC Solution Parameters
    lines: "#L65694-#L65710"
related:
  - "[[FluentDO能量耦合-光学厚度阈值与作用]]"
  - "[[FluentMC模型-解质量指标与收敛监控]]"
  - "[[Fluent辐射更新频率-稳态与瞬态间隔默认值]]"
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
supersedes: []
updated: 2026-12-31
---

# Fluent辐射解策略-各模型参数默认值速查

## 查询对象与口径

查询 §16.3.9：按「模型 × 求解参数」查默认值、推荐范围与设置位置。总体口径（`#L65640-#L65644`）：多数问题用默认求解参数即可；Rosseland 无求解参数需设（只通过能量方程起作用，`#L65640`）；若域内**只求解辐射模型**且其他方程全部禁用，辐射传输方程会在每次迭代自动求解（`#L65644`）。表中 $(a+\sigma_s)L$ 中 $a$ 为吸收系数、$\sigma_s$ 为散射系数、$L$ 为特征长度，按原文写法，本行段未展开单位。

## 键值表

| 键（模型 / 参数） | 对应值（默认 / 推荐范围） | 设置位置与备注 | 出处 |
|:---|:---|:---|:---|
| P-1：辐射收敛判据 | 默认 **1e-6**（与能量方程同） | Solution → Monitors → Residuals → Edit；控 `p1` | `#L65650` |
| P-1：辐射温度方程欠松弛 | 多数可安全用 **0.9–1.0** | 与其他变量一起设 | `#L65654-#L65658` |
| P-1：光学厚度 $(a+\sigma_s)L$ | 宜 **0.01–10**，最好 **≤5** | 过大/过小均不利；极小腔体（约 1 cm 级）可把吸收系数增大到 $(a+\sigma_s)L=0.01$（精度内不可分辨） | `#L65660` |
| DTRM：Maximum Number of Radiation Iterations | **5** | 每次全局迭代中 radiosity 最多更新 5 次；若中途残差达标实际次数更少 | `#L65674` |
| DTRM：Residual Convergence Criteria | **0.001** | 相邻两次 DTRM 辐射迭代表面强度最大归一化变化 | `#L65676` |
| S2S：Maximum Number of Radiation Iterations | **5** | radiosity 最多更新 5 次 | `#L65684` |
| S2S：Residual Convergence Criteria | **0.001** | 相邻两次 S2S 迭代 radiosity 最大归一化变化 | `#L65686` |
| DO：方程欠松弛 | 默认 **1.0**，对多数问题足够 | 光学厚度大时可能收敛慢或振荡，此时对 energy 与 DO 两方程欠松弛并推荐 **0.9–1.0** | `#L65692` |
| MC：解质量指标 | 归一化标准差期望 **<30%** | 详见 [[FluentMC模型-解质量指标与收敛监控]] | `#L65702-#L65704` |
| Rosseland：求解参数 | 无专属求解参数 | 只通过能量方程起作用 | `#L65640` |

## 未定项与边界

- **未定项**：原文对 P-1 欠松弛只给推荐范围 0.9–1.0，未给出按问题自动选择的公式；MC 指标定义与收敛监控另见专页。
- DTRM、DO、MC、S2S、P-1 的辐射求解频率不在本表，另见 [[Fluent辐射更新频率-稳态与瞬态间隔默认值]]。
- 求解参数之外的模型启用与边界设置在 [[Fluent辐射模型-启用入口与六种可选模型]]；DO 能量耦合阈值见 [[FluentDO能量耦合-光学厚度阈值与作用]]。

## 相关

- [[FluentDO能量耦合-光学厚度阈值与作用]]
- [[FluentMC模型-解质量指标与收敛监控]]
- [[Fluent辐射更新频率-稳态与瞬态间隔默认值]]
- [[Fluent辐射模型-启用入口与六种可选模型]]
