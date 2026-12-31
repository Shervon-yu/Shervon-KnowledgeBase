---
type: concept
title: Fluent多运动参考系MRF-冻结转子与适用限制
question: Fluent 多参考系（MRF）模型为何称为“冻结转子近似”，它适用于哪些问题、有哪些限制，界面与网格如何设置、何时应改用滑移网格？
description: 依据 Fluent 2024 R2 §10.3，MRF 为各 cell zone 指定不同转速/平移速度并在界面做参考系变换，但不计运动区与相邻区的相对运动（冻结转子）；适用于弱动静干扰或作滑移网格初值；界面无法向速度分量、轴对称旋流须用绝对速度格式、与 mixture 模型不相容，强相互作用须用滑移网格。
aliases: [MRF, 多参考系, 多运动参考系, 冻结转子, Frozen Rotor, 混合平面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §10.3
    lines: "#L54503-#L54688"
related: ["[[Fluent单参考系MRF设置]]", "[[Fluent滑移网格-设置步骤与时间周期口径]]", "[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多运动参考系MRF-冻结转子与适用限制

## 单点断言

多参考系（MRF）模型给每个 cell zone 单独指定旋转和/或平移速度，在运动区解动参考系方程、静止区解静止方程，在网格接口上对通量作局部参考系变换；但网格保持固定、**不计运动区与相邻区之间的相对运动**——即“冻结转子近似（frozen rotor approach）”。因此 MRF 适合**弱转子-静子相互作用**（涡轮机械、搅拌罐叶轮-挡板）或作为瞬态滑移网格的初值；强相互作用非稳态问题应改用滑移网格（§10.3.1，`#L54503-#L54688`）。

## 限制（§10.3.1.2）

- 运动区与静止区的界面必须使参考系速度的法向分量为零：平移时边界须与平移速度矢量平行；旋转时边界须是绕旋转轴的**旋转面**（例如圆形端面，不能用方形）。
- 严格说是稳态模型；也可解非稳态（方程加非稳态项），但此时滑移网格通常是更合理的近似。
- pathlines 与颗粒轨迹默认相对各自 cell zone 的运动参考系；可在 DPM Numerics 勾 **Track in Absolute Frame**（或 TUI `define/models/dpm/options/track-in-absolute-frame`）；跨不同运动参考系边界时轨迹相对速度可能突然变化。
- 颗粒喷射速度也须按所选的绝对或相对参考系解释。
- 轴对称旋流 + MRF 时，相对速度公式不准确（未对旋流速度导数作变换），须用**绝对速度公式**。
- 旋转与平移速度假定为常数；时变速度不允许（可用 `DEFINE_ZONE_MOTION` 定义更一般运动）。
- 相对速度公式不能与 **mixture** 多相模型一起使用，须用绝对速度公式。
- 同一界面不能一部分为 coupled two-sided wall、一部分为普通 interface，应拆成两个界面。
- 把 MRF 切换为滑移网格可用 TUI `mesh/modify-zones/mrf-to-sliding-mesh`。

## 网格与界面（§10.3.2）

- **共形网格**：模型用同一个网格文件，各 cell zone 设不同参考系，界面为内部 zone；按 §10.2 步骤为 cell zone 指定 translational/rotational 速度。
- **非共形网格**：先按非共形网格生成（§6.6.4），再按 §10.3.3 指定参考系与界面。

## 设置步骤（§10.3.3.1）

1. **General**：选 Absolute 或 Relative 速度格式（密度基始终绝对）。
2. **Cell Zone Conditions**：对每对共享边界的 cell zone 组合给旋转/平移速度与轴：选 Fluid/Solid → Edit → Frame Motion，设 Rotation-Axis Origin、Rotation-Axis Direction、Speed 及 Translational X/Y/Z；勾选。设好一组相邻 cell zone（如一静止一旋转）的参考系后检查。
3. **Boundary Conditions**：给壁面相对或绝对的平移/旋转速度。随参考系转动的壁面给相对角速度 0；静止壁面给绝对速度 0（用绝对速度定义后改转速不必改壁面）。两两不一致会出错。
4. **Model → Inlets/Outlets**：保留默认设置（按相邻 cell zone 的运动参考系解释 velocity-inlet 等）；入口指定相对还是绝对速度，pressure inlet 指定总压与方向。
5. **Setup → Mesh Interfaces New...**：定义网格接口（见 §6.6.4）。
6. **初始化**：必须用 **Absolute** 参考系初始化，否则初始值不连续、前几次迭代收敛困难。
7. 可选：监视 **Moving Mesh Courant Number**（Velocity 类）评估时间步。

## 求解策略与后处理（§10.3.4–§10.3.5）

- 策略同单参考系（PRESTO!、细网格、降欠松弛、逐步提速等）。多 zone 相互作用下 MRF 收敛差或振荡时，强烈建议改用滑移网格。
- 后处理：可输出绝对与相对速度、相对总压、相对总温、Rothalpy 等；相对量相对 **Reference Values** 任务页指定的参考区（reference zone，即 Fluid 对话框速度设置所在区）。
- **Vectors of** 选 Relative Velocity，**Color by** 选 Relative Velocity Magnitude（默认按绝对速度着色）。
- 滑移网格/混合平面等见 [[Fluent滑移网格-设置步骤与时间周期口径]]。

## 相关

- 单参考系见 [[Fluent单参考系MRF设置]]；旋流湍流模型见 [[Fluent旋流湍流模型-Swirl数与RSM选型]]。
