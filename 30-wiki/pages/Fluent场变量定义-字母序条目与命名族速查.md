---
type: concept
title: Fluent场变量定义-字母序条目与命名族速查
question: Fluent §42.4 的场变量定义字典如何组织（粗体词条、category 括注、单位量纲），Runtime DFT、坐标/速度分量、DPM 统计量、辐射与结构等命名族各有哪些代表条目？
description: §42.4：按字母序的场变量定义字典（627 粗体词条、590 条类别括注、103 处公式行）；条目=粗体名+(in the … category)+定义+单位量纲+公式；含 Runtime DFT 三模式名、X/Y/Z 分量、Abs 透平坐标、Mesh Displacement、Accum Parcels/Particles 等命名族。
aliases: [Alphabetical Listing of Field Variables, Field Variable Definitions, §42.4, 场变量定义字典, 场变量命名族, Field Variable List]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §42.4 Alphabetical Listing of Field Variables and Their Definitions
    lines: "#L119034-#L122219"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent场变量分类-22类变量表与缩写标志速查]]", "[[Fluent后处理值类型-单元值节点值与面值计算口径速查]]", "[[Fluent速度报告-柱坐标分量与相对速度参考系速查]]", "[[Fluent操作压力-按密度关系与马赫数选取]]", "[[Fluent运行时DFT-单频与频带口径]]", "[[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent场变量定义-字母序条目与命名族速查

## 查询对象与规模（§42.4 `#L119034-#L119051`）

§42.4 是**按字母顺序**排列的场变量定义字典：原文称“Below, the variables listed in Table 42.2: Pressure and Density Categories – Table 42.21: Acoustics Category are defined.”即承接 §42.3 分类表（Table 42.2–42.21）给出定义。**规模**：§42.4 原段 3186 行，627 行粗体词条，590 处 `(in the ... category)` 类别括注，103 处含公式行（本页不逐条照抄）。对某些变量（如残差 residuals），定义写在**类别名下**而不逐个变量列出。

## 一、条目五要素（读法）

| 要素 | 原文形态（示例） | 查表用途 |
|---|---|---|
| 粗体词条 | `**Absolute Pressure**`、`**X-Coordinate, Y-Coordinate, Z-Coordinate**`（多别名合列一条） | 按英文变量名首字母定位；同一概念多别名时合列（如 Absorbed Visible Solar Flux, Absorbed IR Solar Flux） |
| 类别括注 | `(in the Pressure... category)` | 对应 §42.3 分类表；可看到所属分类（如 Mesh...、Velocity...、Turbulence...、Wall Fluxes...、Steady \| Unsteady DPM Statistics...） |
| 定义句 | “is equal to the operating pressure plus the gauge pressure.” | 概念定义、计算口径、与其它量关系；常带 `See ...` 交叉引用（如 See Operating Pressure (p. 1677)） |
| 单位量纲（按需） | “Its unit quantity is pressure.”“length”“velocity”“angle”“length-inverse”“heat-flux”“power per volume”“kmol/m2 s-1” | 与 **Set Units 对话框的 Quantities 列表**同名（`#L119036-#L119040`）；在单位设置里按此量纲换算 |
| 公式（部分条目） | 如 $\sigma\partial\phi/\partial x$、$\overline{w'^2}$ 应力等 | 派生量的数学定义；本页不抄全表，按条目查阅原文 |

## 二、命名族与代表条目（按字母序归组）

| 命名族 / 前缀 | 代表条目（原文变量名） | 定义要点（原文口径） |
|---|---|---|
| Runtime DFT：`<dft-dataset-name>_<frequency>-{ba,ta}-{mag,phase}`（`#L119043-#L119051`） | `<dft-dataset-name>_<frequency>-ba-mag` | 频带 Fourier 幅值 = 该频带内量功率的平方根（see Runtime DFT p.3705） |
| 同上 | `-ta-mag` / `-ta-phase` | 单频 Fourier 幅值 / 单频相位（弧度，范围 $[-\pi,\pi]$） |
| Abs 透平机械坐标（turbo） | Abs. Angular Coordinate | Angular Coordinate 的绝对值；Abs (C-H) Spanwise Coordinate：casing→hub 展向坐标（length）；Abs (H-C) Spanwise：hub→casing；Abs Meridional Coordinate：沿流路 inlet→outlet（length）；Abs Pitchwise Coordinate：周向/节距向（angle） |
| 绝对/相对/总值（压力族） | Absolute Pressure | = operating pressure + gauge pressure（unit: pressure）；参见 [[Fluent操作压力-按密度关系与马赫数选取]] |
| | Total Pressure (bnv)、Relative Total Pressure、Static Pressure (bnv)、Dynamic Pressure、Pressure Coefficient | 驻止/有效压与静压之差等口径；边界带 bnv；多相/参考系按标志与 §42.2 口径 |
| 速度与涡量派生量 | Velocity Magnitude (bnv)、X/Y/Z Velocity | 速度矢量分量（unit: velocity）；多相模型取 Phase 下拉所选相的值（`#L122196-#L122198`） |
| | X/Y/Z-Vorticity、Vorticity Magnitude (v,3d)、Helicity (v,3d)、Q Criterion、Normalized Q Criterion Raw、Lambda 2 Criterion | 涡量分量及判据；见 §42.3 速度类别标志 |
| | Mach Number (id or rg)、Relative Mach Number、Relative X/Y/Z Velocity、Relative Axial/Radial/Swirl/Tangential Velocity | 马赫数与相对速度族；分量/参考系口径见 [[Fluent速度报告-柱坐标分量与相对速度参考系速查]] |
| 壁面通量/面积 | X-Wall Shear Stress 等（Wall Fluxes...）、Absorbed Radiation Flux (Band-n) | 半透明壁对某辐射带的吸收热流（heat-flux）；可见/红外太阳辐射吸收（半透明壁或多孔介质跃变边界） |
| 网格与位移族 | X-Coordinate, Y-Coordinate, Z-Coordinate（length） | 笛卡尔坐标 |
| | X Relative Mesh Displacement | 当前时间步与上一时间步网格节点位置之差 |
| | X Total Mesh Displacement | 当前时间步与参考（未变形）网格节点位置之差 |
| | X Periodic / X Imaginary Periodic Displacement；Accumulated Deformation | 插值真实/虚数模态振型分量；侵蚀动态网格下壁面因侵蚀累计位移（Mesh...，仅 erosion dynamic mesh） |
| | X Face Area, Y Face Area, Z Face Area | 非内部面（只有 c0 无 c1）面面积矢量分量；值存于面本身；仅用于 zone surfaces，不用于其它后处理面 |
| DPM/统计族 | Accum Parcels in Cell | Steady：自上次重置统计以来进入该单元的轨迹累计计数；Unsteady：进入的 parcel 数，每个按其在单元内实际停留的流体时间步比例加权 |
| | Accum Particles in Cell | Steady：每计一条轨迹就加入该轨迹在该单元代表的 time-constant 粒子数；Unsteady：所有 parcel 中的粒子数，同样按时间步停留比例加权 |
| | Mean/RMS/Steady\|Unsteady Statistics 族（dpmean/dprms 等） | 见 §42.3 分类与标志；与稳态/非稳态统计页互链 |
| 材料/输运属性（Properties...） | Acentric Factor | 混合物偏心因子；仅在 Aungier-Redlich-Kwong 真实气体模型且组分输运并选 composition dependent 选项时可用 |
| | Absorption Coefficient（Radiation...） | 介质吸收热辐射系数 = 光子被吸收前平均自由程的倒数（路径不变时）；多带算例按各带发射率权重输出加权吸收系数；unit: length-inverse |
| 声学（Acoustics...） | Acoustic Power | 各向同性湍流单位体积产生的声功率（Theory Guide Eq.11.16）；仅 Broadband Noise Sources 声学模型；unit: power per volume |
| 结构/FSI（Structure...） | X Displacement, Y Displacement, Z Displacement | 位移分量；仅用于固体区及/或其相邻壁面，内禀流固耦合（intrinsic FSI）模拟 |
| 势方程（Potential...） | X Current, Y Current, Z Current | 电流密度分量（$\sigma\partial\phi/\partial x$、$\sigma\partial\phi/\partial y$、$\sigma\partial\phi/\partial z$） |
| 锂电（Lithium...） | X/Y/Z Lithium Mass Flux | 锂离子组分质量通量矢量 $(N)$ 的分量（Theory Guide Eq.18.4）；unit: kmol/m2 s-1 |
| 凝固/熔化（Solidification/Melting...） | X Pull Velocity, Y Pull Velocity, Z Pull Velocity | 连续铸造中固相拉坯速度分量；unit: velocity |
| NOx/碳烟（NOx.../Soot...） | WW Reynolds Stress、NOx、Soot 相关量 | 湍流应力如 $\overline{w'^2}$；碳烟/NOx 按类别定义与标志（soot、nox） |

## 三、查表入口（P-04 工作流）

1. 先在 [[Fluent场变量分类-22类变量表与缩写标志速查]] 按物理类别找到变量名并核对缩写标志（维度/求解器/模型/值类型）。
2. 取英文变量名首字母到 §42.4 字母序条目（粗体）定位；若名称是派生模式（如 Runtime DFT 的 `<dft-dataset-name>_<frequency>-ba-mag`），按模式前缀 `<dft-dataset-name>` 与后缀 `-ba-mag/-ta-mag/-ta-phase` 理解。
3. 读取类别括注 → 判断模型前提；读取定义句 → 明确口径（如 Absolute = operating + gauge）；读到 “unit quantity” → 在 Set Units 的 Quantities 列表按同名量纲设单位。
4. 含公式的条目按需查原文公式；本页只给代表条目与转化口径，不抄 627 条全表与 103 条公式。
5. 与 §42.1（Cell/Node/Facet 值口径）、§42.5（自定义场函数 SI 单位与面值限制）、§42.2（速度分量/参考系）联动使用。

## 四、边界与未定项

- §42.4 导语将定义范围写为 Table 42.2–Table 42.21；§42.3 的 Table 42.1（Expressions，用户表达式支持条件）与 Table 42.22（Structure）不在该导语列举内——Structure 变量（如 X Displacement）仍出现在字母序条目中并带 `(in the Structure... category)`，本页按原条目收录，不推断导语与表号的矛盾原因。
- 原文个别条目/公式在抽取文本中有 OCR 缺符号（如坐标轴符号、括号），本页只引用可确认文字；需要精确式时查原文对应行。
- 残差等按**类别名整体定义**、不逐变量列出的类别，本页不展开每个变量名。
- DPM 统计量“Accum Parcels/Particles”对 steady 与 unsteady 的口径不同，已在条目中分别注明；均值/RMS 的启用条件见 §42.3 标志（dpmean/dprms）与 DPM 后处理页。

## 相关

- [[Ansys Fluent User's Guide]]
- [[Fluent场变量分类-22类变量表与缩写标志速查]]
- [[Fluent后处理值类型-单元值节点值与面值计算口径速查]]
- [[Fluent速度报告-柱坐标分量与相对速度参考系速查]]
- [[Fluent操作压力-按密度关系与马赫数选取]]
- [[Fluent运行时DFT-单频与频带口径]]
- [[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]
