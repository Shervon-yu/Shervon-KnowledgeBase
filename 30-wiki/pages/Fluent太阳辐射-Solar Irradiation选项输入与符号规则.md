---
type: concept
title: Fluent太阳辐射-Solar Irradiation选项输入与符号规则
question: Solar Irradiation 选项各输入项的必填性、beam width 的适用模型与 beam direction 相对太阳方向向量的符号规则分别是什么？
description: 依据 §16.3.11.3，Solar Irradiation 输入：仅 DO 或 MC 可用，含 direct irradiation、diffuse irradiation、beam direction（外部光束行进方向，与太阳方向向量相反）、beam width（仅 DO 需要）、diffuse fraction；半透明壁可勾选从 Solar Load Model 取值并自动取太阳张角。
aliases: [Solar Irradiation inputs, beam width DO, diffuse fraction solar irradiation, 太阳辐照边界输入]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.11.3 Solar Irradiation
    lines: "#L66054-#L66074"
related:
  - "[[Fluent太阳辐射-SolarIrradiation半透明壁设置流程]]"
  - "[[Fluent太阳辐射-光线追踪与太阳辐照选择]]"
  - "[[Fluent太阳辐射-模型启用与太阳计算器设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent太阳辐射-Solar Irradiation选项输入与符号规则

## 查询对象与口径

查询 §16.3.11.3：Solar Irradiation 仅在 **DO 或 MC** 模型下可用（`#L66056`）。它不计算热流、也不把热流作为能量方程源项，而是把辐照通量直接加在指定的**半透明壁边界**上，由辐射模型求解给出域内辐射传热（`#L66056`）。键为输入项/控件，值为是否必需、写法与含义（`#L66054-#L66074`）。

## 键值表

| 键（输入项 / 控件） | 是否必需 / 可选值 | 含义与写法 | 出处 |
|:---|:---|:---|:---|
| direct irradiation | 必需 | 直接辐照通量 | `#L66060` |
| diffuse irradiation | 必需 | 漫射辐照通量（半透明壁漫射为半球平均口径） | `#L66062` |
| beam direction | 必需 | 外部光束**传播方向**；符号与太阳负荷模型的 sun direction vector（指向太阳）**相反** | `#L66064`、`#L66074` |
| beam width | **仅 DO 模型需要** | 光束张角；启用 Use Irradiation 时 DO 自动取太阳张角的默认值 | `#L66066`、`#L66070` |
| diffuse fraction | 必需 | 漫射份额 | `#L66068` |
| Use Beam Direction from Solar Load Model Settings | 可选勾选 | 在 Wall 边界对话框勾选后，beam direction 从 Radiation Model 对话框的太阳参数（可来自 solar calculator）取值 | `#L66070` |
| Use Irradiation from Solar Load Model Settings | 可选勾选 | 勾选后从 Radiation Model 对话框太阳参数取辐照；Fluent 同时把 DO 的 beam width 自动设为太阳张角默认值 | `#L66070` |

## 未定项与边界

- **未定项**：原文未给出 Solar Irradiation 下 direct/diffuse irradiation、diffuse fraction 的默认数值，也未给出 DO 太阳张角默认值的具体数值；只说明自动取默认值。
- **符号规则（易错）**：DO/MC 的 beam direction 是外部辐射（来自太阳）的**行进方向**；太阳负荷模型的太阳方向向量**指向太阳**，两者相反，手填或 UDF 时不可直接照抄（`#L66074`）。
- 若从 Solar Load Model 设置取 beam direction / irradiation，需先在 Radiation Model 中给出太阳参数（可来自 solar calculator）；半透明壁边界设置步骤见 [[Fluent太阳辐射-SolarIrradiation半透明壁设置流程]]。

## 相关

- [[Fluent太阳辐射-SolarIrradiation半透明壁设置流程]]
- [[Fluent太阳辐射-光线追踪与太阳辐照选择]]
- [[Fluent太阳辐射-模型启用与太阳计算器设置流程]]
