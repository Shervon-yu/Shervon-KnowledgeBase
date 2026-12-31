---
type: concept
title: Fluent场变量分类-22类变量表与缩写标志速查
question: Fluent 后处理可选场变量按哪些类别归入 §42.3 的 22 张 Table 42.1–42.22，变量名括注的 2d/2da/3d/bnv/fv/seg/cpl 等缩写标志各表示什么可用条件？
description: §42.3：按类别列场变量的 22 张表（Table 42.1–42.22）主题速查；变量名括注的 2d/2da/2dasw/3d、bnv/cv/cve/fv/nv、seg/cpl、emm/mp、ke/kw/sa/les、trn/dm/fm/mm、uds/udm、adj/stat 等缩写标志是可用条件；按类别→变量→标志查表。
aliases: [Field Variables Listed by Category, Table 42.1–42.22, 场变量分类, 场变量缩写标志, bnv, cve, 22类场变量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §42.3 Field Variables Listed by Category
    lines: "#L118515-#L119033"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent场变量定义-字母序条目与命名族速查]]", "[[Fluent后处理值类型-单元值节点值与面值计算口径速查]]", "[[Fluent速度报告-柱坐标分量与相对速度参考系速查]]", "[[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]", "[[Fluent运行时DFT-单频与频带口径]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent场变量分类-22类变量表与缩写标志速查

## 查询对象与入口（§42.3 `#L118515-#L118534`）

§42.3 按**类别（category）**汇总 Fluent 中可选的场变量（field variables），共 **22 张表（Table 42.1–Table 42.22）**。每张表两列：`Category | Variable`；同一类别跨页时重复表头。**变量名后括注的缩写标志是该变量的可用条件**（原文："the following restrictions apply to marked variables"）。查表路径：按物理主题/模型找到类别表 → 核对变量名后的标志是否满足当前算例（维度、求解器、模型、值类型）→ 到 §42.4 按字母查该变量的定义与单位量纲（另见 [[Fluent场变量定义-字母序条目与命名族速查]]）。

## 一、22 张分类表索引（表题与主题）

| 编号 | 表题（原文） | 主题/入口提示 |
|---|---|---|
| Table 42.1 | Expressions Category | **Expressions...**：受支持的表达式须为 Double/Double Vector 类型（向量时分量与幅值可后处理）、须求值为场而非单值、须完全指定（如 `MassFraction(species='co2')`；多相须写 `Volume-Fraction(phase='water')`）（`#L118697-#L118702`） |
| Table 42.2 | Pressure and Density Categories | Pressure...（Static Pressure (bnv)、Pressure Coefficient、Dynamic Pressure、Absolute Pressure (bnv)、Total Pressure (bnv)、Relative Total Pressure、Capillary-Pressure (emm)、Pressure Discontinuity Sensor (cpl)）；Density...（Density、Density All、Schlieren 三个变体 (cmp)）（`#L118703-#L118715`） |
| Table 42.3 | Velocity Category | Velocity Magnitude (bnv)、X/Y/Z Velocity (bnv)、Swirl Velocity (2dasw, bnv)、Axial Velocity (2da or 3d)、Radial/Tangential Velocity、Mach Number (id or rg)、Relative * 速度族、Mesh X/Y/Z-Velocity、Vorticity、Q/Lambda 2 准则、Courant 数等（`#L118716-#L118733`） |
| Table 42.4 | Temperature, Radiation, Solidification/Melting, and Two-Temperature Model Categories | 温度、辐射、凝固/熔化、双温模型类别 |
| Table 42.5 | Turbulence Category | 湍流量（k、ε、ω、Reynolds 应力、湍流黏性比等，按湍流模型标志） |
| Table 42.6 | Runtime DFT Category | 运行时 DFT 的幅值/相位变量 |
| Table 42.7 | Species, Reactions, Pdf, and Premixed Combustion Categories | 组分、反应、PDF、预混燃烧 |
| Table 42.8 | NOx, Soot, and Steady\|Unsteady Statistics Categories | NOx、碳烟、稳态\|非稳态统计 |
| Table 42.9 | Phases, Discrete Phase Model, Granular Pressure, Granular Temperature, and Wall Film Categories | 相、DPM、颗粒压力/温度、壁面液膜 |
| Table 42.10 | Properties Category | 材料/混合物属性（黏度、导热、密度、比热、扩散系数等） |
| Table 42.11 | Eulerian Wall Film Category | Eulerian 壁面液膜（ewf） |
| Table 42.12 | Sensitivities Category | 伴随灵敏度（adj 族） |
| Table 42.13 | Wall Fluxes, User Defined Scalars, and User Defined Memory Categories | 壁面通量（w/fv）、UDS、UDM |
| Table 42.14 | Cell Info and Mesh Categories | 单元信息（Cell Id、Volume、体积分等）与网格坐标/面积（Mesh...） |
| Table 42.15 | Perforated Walls Category | 穿孔壁 |
| Table 42.16 | Mesh Category (Turbomachinery-Specific Variables) | 透平机械专用网格量（turbo 标志，如 Abs Pitchwise Coordinate、Abs Meridional Coordinate） |
| Table 42.17 | Residuals Category | 残差（按类别整体定义） |
| Table 42.18 | Derivatives Category | 导数 |
| Table 42.19 | Potential Category | 势方程解（pot） |
| Table 42.20 | Lithium Category | 锂离子电池模型 |
| Table 42.21 | Acoustics Category | 声学（bns、fwh、awe 等） |
| Table 42.22 | Structure Category | 结构/内禀 FSI（strc） |

## 二、缩写标志：常用项与含义

> 标志是**可用条件**，不是变量类型；同一变量可带多个标志（如 Compressible Wall Reynolds Number (e,fv,v,cmp)；Moving Mesh Courant Number (trn, fm or mm or dm)）。“or”表示任一满足即可（如 Axial Velocity (2da or 3d)；Mach Number (id or rg)）。以下为高频标志的速查摘录（`#L118540-#L118696`）；原表含更多模型专用标志，逐项以原表为准。

| 标志 | 含义（原文口径） | 标志 | 含义（原文口径） |
|---|---|---|---|
| 2d | 仅 2D 流 | 2da | 仅 2D 轴对称流（含或不含旋流） |
| 2dasw | 仅 2D 轴对称旋流 | 3d | 仅 3D 流 |
| bnv | 边界处提供节点值 | cv | 仅有单元值（Node Values 选项禁用） |
| cve | 仅有单元值且仅单元值导出到 Common Fluids Format - Post | fv | 面值可用 |
| nv | 使用显式节点值函数 | nvs | 使用显式节点值解 |
| seg | 仅压力基求解器 | cpl | 仅密度基求解器 |
| cmp | 仅可压缩流 | id | 仅密度启用理想气体定律 |
| rg | 仅真实气体模型 | e | 仅能量计算 |
| t | 仅湍流 | v | 仅黏性流 |
| w | 仅存在一个或多个壁面 | mp | 仅多相模型 |
| emm | 仅 Eulerian 多相 | mix | 仅多相 mixture 模型 |
| dpm | 仅耦合离散相计算 | ddpm | 仅 DDPM 模型 |
| ewf | 仅 Eulerian Wall Film | lwf | 仅 Lagrangian 壁膜 |
| uds | 仅使用 UDS | udm | 仅使用 UDM |
| melt | 仅启用熔化/凝固模型 | trn | 仅瞬态 |
| dm | 仅动态网格计算 | fm | 仅启用 Frame Motion |
| mm | 仅启用 Mesh Motion | os | 仅重叠网格 |
| ke / kw / sa | 仅 k-ε / k-ω / Spalart-Allmaras 湍流模型 | les / sst / rsm | 仅 LES / Transition SST / Reynolds 应力模型 |
| des / sdes / sas / sbes | 湍流模型含 DES / SDES / SAS / SBES | rad / do / s2s / p1 | 仅辐射计算 / 离散坐标 / S2S / P-1 模型 |
| sp | 仅组分计算 | rc / stcm / sr | 仅有限速率反应 / 刚性化学 / 表面反应 |
| pdf / pmx / ppmx | 仅非预混 / 预混 / 部分预混燃烧 | nox / soot | 仅 NOx / 碳烟计算 |
| adj | 仅伴随求解器数据 | adis / adt / adnn / adjtr | 仅耗散稳定化 / 湍流伴随 / 湍流优化神经网络 / 离线训练后的伴随数据 |
| aen | 仅能量伴随方程已求解 | stat | 仅瞬态统计的数据采样 |
| turbo | 仅定义透平机械拓扑 | pot | 仅势方程已求解 |
| strc | 仅启用结构模型 | th | 仅存在薄壁 |
| sol | 仅太阳辐射模型 | awe / bns / fwh / asfft | 仅声学波方程 / 宽带噪声源 / FWH / 声源 FFT 创建 |
| mc | 仅 Monte Carlo 模型 | hn | 仅悬挂节点自适应 |
| gran | 仅有颗粒相 | h2o | 仅混合物含水 |
| gap | 仅间隙模型创建了 gap region | edc / echem | 仅 EDC / 电化学反应模型 |
| dpmean / dprms | 仅 DPM 对话框启用 Mean / RMS 值 | ret | 仅启用 retain-cell-residuals |
| cgq / scq | 仅启用单元梯度质量 / 解与单元质量判据 | con | 仅接触检测（contact marks 法） |
| bcde | 仅 bounded central differencing 且有界性由表达式指定 | dil | 全多组分扩散时不可用 |

## 三、基本量与派生量（看表时的区分）

- **基本/直接解量**：坐标（X/Y/Z-Coordinate）、速度分量（X/Y/Z Velocity）、静压（Static Pressure）、温度（Temperature）、密度（Density）、组分质量分数/摩尔分数、湍动能 k 及其耗散率 ε、比耗散率 ω 等；多数以单元值存储、边界带 `bnv` 时可给节点值（值口径见 [[Fluent后处理值类型-单元值节点值与面值计算口径速查]]）。
- **派生/组合量**：Velocity Magnitude、Mach Number/Relative Mach Number、Total Pressure/Relative Total Pressure、Pressure Coefficient、Dynamic Pressure、Vorticity Magnitude、Helicity、Q Criterion/Normalized Q Criterion/Raw/Lambda 2 Criterion、Cell Reynolds Number、Cell Convective/Acoustic Courant Number 等——由基本量按定义或公式导出，带模型/求解器/维度标志（如 Vorticity (v,3d)、Q/Lambda 2 准则无标志但属速度类别）；具体定义与单位量纲查 §42.4。
- **表达式/DFT/自定义量**：Expressions 类（Table 42.1，须为 Double 或 Double Vector 且求值为场）、Runtime DFT 类（Table 42.6，名称含 `<dft-dataset-name>_<frequency>` 模式，见 [[Fluent运行时DFT-单频与频带口径]]）、自定义场函数（§42.5，见 [[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]）。

## 四、查表入口与口径（P-04 使用方法）

1. 在图、矢量、XY 图、报告、表达式或场函数浏览中先确定物理主题 → 选表中对应类别（如速度/压力/湍流/统计/网格/灵敏度）。
2. 对候选变量核对括注标志：维度（2d/2da/2dasw/3d）、值类型（bnv/cv/cve/fv/nv/nvs）、求解器（seg/cpl）、物理模型（emm/dpm/ke/les/adj/…）；不满足则不会出现在当前算例的可用列表中。
3. 需要定义、计算式或单位量纲时，按变量名到 §42.4 字母序条目查（[[Fluent场变量定义-字母序条目与命名族速查]]）；需要速度分量/参考系口径看 [[Fluent速度报告-柱坐标分量与相对速度参考系速查]]。
4. 数值口径与 §42.1（值类型）、§42.5（CFF 单位与面值限制）联动使用。

## 五、边界与未定项

- 原表约百个标志中含 OCR 粘连/缺行（如 `netm`/`nox` 附近），本页只收录可确认的高频标志，**不逐条照抄全表、不补造标志含义**。
- §42.3 只回答“有哪些变量、属于何类、带何可用条件”；变量定义式、单位与公式以 §42.4 原文为准，本页不重复 627 条词条。
- Table 42.1（Expressions）不是预定义变量列表，而是对用户表达式的三条支持条件，故不列具体变量名。

## 相关

- [[Ansys Fluent User's Guide]]
- [[Fluent场变量定义-字母序条目与命名族速查]]
- [[Fluent后处理值类型-单元值节点值与面值计算口径速查]]
- [[Fluent速度报告-柱坐标分量与相对速度参考系速查]]
- [[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]
- [[Fluent运行时DFT-单频与频带口径]]
