---
type: concept
title: Fluent太阳辐射-光线追踪与太阳辐照选择
question: Solar Ray Tracing 与 Solar Irradiation 两种太阳负荷选项在作用方式、与辐射模型关系、所需输入和适用场合上如何对照，何时选哪一种？
description: 依据 §16.3.11 与 §16.3.11.1，对照两种太阳负荷选项：Solar Ray Tracing 把太阳光作为能量方程热源，可独立使用或与任一辐射模型联用，但本身不是参与性辐射模型；Solar Irradiation 仅在启用 DO 或 MC 时可用，把外部光束方向与强度直接作为半透明壁边界条件交给辐射模型求解。均仅限 3D 求解器。
aliases: [Solar Ray Tracing vs Solar Irradiation, 太阳负荷模型选择, solar load model, 太阳辐照选项]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.11 Solar Load Model
    lines: "#L65924-#L65942"
related:
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
  - "[[Fluent太阳辐射-光线追踪输入项与默认值]]"
  - "[[Fluent太阳辐射-模型启用与太阳计算器设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent太阳辐射-光线追踪与太阳辐照选择

## 选择任务与约束

任务：在太阳负荷模型（§16.3.11）中选择 Solar Ray Tracing 或 Solar Irradiation（`#L65924-#L65942`）。硬约束：
- 太阳负荷模型**仅 3D 求解器可用**，可模拟稳态与非瞬态/非稳态流动（`#L65930`）；
- 模型内含 **solar calculator**，可按给定时刻、日期与位置构造太阳在天空中的位置（`#L65930`）；
- 两个选项的差别在于：是只想把太阳得热作为热源计入能量方程，还是要用 DO/MC 的参与性辐射处理半透明壁透射与域内辐射传热（`#L65930`、`#L66056`）。
- 典型应用：汽车座舱气候控制（ACC，评估强日照浸泡后座舱降温时间及指定点/区域降温所需时间）；建筑人体舒适与得热分析（含玻璃幕墙透射随一天变化、多孔百叶传热与透光）（`#L65940-#L65942`）。

## 候选×准则对照

| 准则 | Solar Ray Tracing | Solar Irradiation | 出处 |
|:---|:---|:---|:---|
| 作用方式 | 由太阳位置向量与光照参数追踪光束，逐面遮挡分析求边界热流，作为**能量方程热源**加到边界相邻单元 | **不计算热流也不加热源**；把外部光束方向与辐照通量直接施加到指定半透明壁的**边界条件**，域内辐射传热由辐射模型求解 | `#L65930`、`#L66056` |
| 与辐射模型关系 | 可独立作为太阳负荷模型，也可与**任一辐射模型**联用；本身**不是参与性辐射模型**，不处理表面发射 | **仅当启用 DO 或 MC** 时可用；由 DO/MC 求域内辐射传热 | `#L65930`、`#L66056`、`#L66204` |
| 需要的输入 | 太阳方向向量、直接/漫射太阳辐照、spectral fraction、不透明壁/半透明壁/多孔跃层吸收率与透射率、太阳透射因子等（详见输入项页） | direct irradiation、diffuse irradiation、beam direction、beam width（仅 DO）、diffuse fraction（§16.3.11.3） | `#L66058-#L66068` |
| 适用场合 | 只想高效把太阳得热计入能量方程；或配合辐射模型同时考虑表面发射等 | 希望用 DO/MC 的参与性辐射计算域内辐射效应，并由模型给出半透明壁透射等 | `#L65930` |

## 推荐分支

- 只需要把太阳得热作为能量方程热源、追求高效；或运行其他任意辐射模型时希望额外计入太阳得热 → 选 **Solar Ray Tracing**（可独立使用，也可与任一辐射模型联用，`#L65930`）。
- 已在求解 **DO 或 MC**，并希望域内辐射效应（包括半透明壁透射等）由参与性辐射模型求解 → 选 **Solar Irradiation**（仅 DO/MC 下可用，`#L66056`）。
- 若表面发射重要而尚未启用辐射模型 → 不要只靠 Solar Ray Tracing；应与辐射模型（如 P-1）联用（`#L65964`）。
- 若网格含 Non-conformal interfaces 或并行时 host 进程 RAM 不足 → 按 Solar Ray Tracing 的限制处理：该选项不支持非协调界面、并行仅 host 进程计算，见 [[Fluent太阳辐射-光线追踪输入项与默认值]]。
- 选 Solar Irradiation 时半透明壁边界条件细节见 [[Fluent太阳辐射-SolarIrradiation半透明壁设置流程]]。

## 验证与检查要求

- 确认求解器为 3D（太阳负荷模型仅 3D 可用，`#L65930`）。
- 选 Solar Irradiation 前确认已启用 DO 或 MC（`#L65956`）；随后按 [[Fluent太阳辐射-SolarIrradiation半透明壁设置流程]] 设置半透明壁。
- 选 Solar Ray Tracing 前核对：与辐射模型联用关系（`#L65930`）、非协调界面不支持与 host RAM（`#L65968-#L65970`）、材质吸收率/透射率输入（`#L66020-#L66026`）。

## 相关

- [[Fluent辐射模型-启用入口与六种可选模型]]
- [[Fluent太阳辐射-光线追踪输入项与默认值]]
- [[Fluent太阳辐射-模型启用与太阳计算器设置流程]]
