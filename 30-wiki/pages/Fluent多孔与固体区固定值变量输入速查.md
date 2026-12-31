---
type: concept
title: Fluent多孔与固体区固定值变量输入速查
question: Fluent 固定值 Fixing Values 能固定哪些变量、在哪个对话框设置，固定某变量后方程是否仍求解，各变量单位与径向 profile 的坐标轴怎么定？
description: 启 Fixed Values 后逐变量设 constant、profile/UDF 或 none；固定变量不在该 cell 解输运方程且不计残差和，固定值用于与邻 cell 通量；温度、组分、速度仅压力基可固定；固定全部速度分量还把该 zone 表压设 0；用 SI，Reynolds stress 不可径向 profile。
aliases: [Fluent固定值, Fixing Values Fluent, Fluent固定变量, Fluent fixed values]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.5
    lines: "#L43121-#L43225"
related: ["[[Fluent多孔介质用户输入设置流程]]", "[[Fluent固体与壳区温度锁定规则]]", "[[Fluent单元区源项类型与单位速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔与固体区固定值变量输入速查

> 覆盖：《Ansys Fluent User's Guide》§7.2.5（#L43121-#L43225）。页型：P-04 查表页。

## 查询对象与口径

Fixing Values 选项允许在 fluid 或 solid zone 中固定一个或多个变量的值，相当于对该 zone 内 cells 设变量边界条件：变量被固定时其输运方程不在该 cell 求解，该 cell 也不计入该变量残差和；固定值用于计算该 cell 与邻 cell 的面通量，从而在固定值与邻 cell 值间形成平滑过渡（《Ansys Fluent User's Guide》#L43123-#L43127）。

## 键值表

| 键/变量/控件 | 取值、单位与规则 | 出处 |
|:---|:---|:---|
| Fixed Values 开关（Fluid/Solid 对话框） | 启用后进 Fixed Values 标签；默认所有变量 none | #L43157-#L43167 |
| 取值方式 | 逐变量下拉选 constant 并输常值；或选 profile/UDF（profile 定义见 Profiles p.1564）；不固定选 none | #L43161-#L43167 |
| 速度分量（X/Y/Z Velocity） | 笛卡尔分量 m/s；2D 轴对称用 Axial、Radial 及 Swirl（轴对称旋流）；仅压力基可用 | #L43171、#L43179 |
| 3D 柱坐标速度 | 勾 Local Coordinate System For Fixed Velocities 后输 Axial、Radial、Tangential Velocity；局部系由 fluid zone 的 Rotation-Axis Origin/Direction 定义 | #L43173 |
| 固定全部速度分量的后果 | 求解器还会把该 cell zone 所有 cells 的 gauge pressure 设为零 | #L43181 |
| Temperature | 解能量方程时可固定，单位 K；仅压力基可用 | #L43147、#L43187、#L43195 |
| Enthalpy | 非预混燃烧模型下可固定，单位 J/kg | #L43147、#L43189 |
| 组分质量分数 | 组分输运模型下对每个已定义组分（最后一个除外，例 h2、o2）固定；仅压力基可用 | #L43199-#L43205 |
| 湍流 k-ε | 指定 Turbulence Kinetic Energy 与 Turbulence Dissipation Rate（OCR 单位缺失，原文处以公式符号代表） | #L43209 |
| 湍流 Spalart-Allmaras | Modified Turbulent Viscosity，单位 m²/s（原文 OCR 简作 /s） | #L43211 |
| 湍流 k-ω | Turbulence Kinetic Energy 与 Specific Dissipation Rate（后者单位 1/s；前者 OCR 缺） | #L43213 |
| 湍流 RSM | 可固定 Turbulence Kinetic Energy、Turbulence Dissipation Rate、Specific Dissipation Rate、UU/VV/WW/UV/VW/UW Reynolds Stress（单位 OCR 部分缺）；Reynolds stress 不可用径向 profile | #L43215-#L43221 |
| 用户自定义标量 UDS | 每个 UDS 对应 User-defined scalar-n，单位用该标量量纲的合适 SI 单位 | #L43225 |
| 径向 profile 的局部系 | 对 temperature、enthalpy、组分质量/摩尔分数、k-ε、SA、k-ω 的湍流量可用 radial-type profile，其局部坐标由 fluid zone 的 Rotation-Axis Origin/Direction 定义；非旋转 zone 也可设轴与方向，不会使其旋转（除非显式定义为 moving zone） | #L43165、#L43217-#L43221 |
| Eulerian 多相 | 可逐相固定速度分量及（依所用多相湍流模型）湍流量 | #L43149 |

## 例外与未定项

- 可固定变量总表：速度分量、湍流量、温度、焓、组分质量分数、UDS；湍流量可选值随湍流模型不同（#L43145-#L43147）。
- 温度可固定在 fluid 或 solid zone（解能量方程时）（#L43147）。
- 用途注记：速度固定常用于搅拌槽（替代 MRF；2D/3D 可用 impeller 区 fluid cell zone 按实测数据固定速度；也把叶轮出流区实验速度固定作其余域边界条件）；有实际叶片几何可用滑移网格但需详细叶片流时不必用此法；图7.31 为整页图不引（#L43135-#L43143）。
- 原文对 κ-ε、SA、k-ω 的公式符号因 OCR 丢失，本表以变量关键字为准；若干单位 OCR 缺（#L43209-#L43215，OCR 待核）。

## 相关

- [[Fluent多孔介质用户输入设置流程]]
- [[Fluent固体与壳区温度锁定规则]]
- [[Fluent单元区源项类型与单位速查]]
- [[Ansys Fluent User's Guide]]
