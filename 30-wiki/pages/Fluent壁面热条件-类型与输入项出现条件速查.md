---
type: concept
title: Fluent壁面热条件-类型与输入项出现条件速查
question: Fluent 2024 R2 的 Wall 对话框 Thermal 页有哪些热边界条件类型，各输入项在什么条件下出现？
description: 依据 §51.7.23，查表列出 Thermal Conditions 的 Heat Flux、Temperature、Convection、Radiation、Mixed、Coupled、via System Coupling、via Mapped Interface 八类，以及各输入项的出现条件与层流换热关联式。
aliases: [Wall Thermal Conditions, Fluent壁面热边界条件, Thermal Conditions, Heat Transfer Coefficient, Contact Resistance, Shell Conduction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.7 Boundary Conditions Task Page
    lines: "#L145116-#L149685"
  - book: Ansys Fluent User's Guide
    section: §51.7.23 Wall Dialog Box (Thermal Tab)
    lines: "#L148740-#L149535"
related:
  - "[[Fluent壁面热流-零热流绝热与正热流进入域约定]]"
  - "[[Fluent模拟气液两相流的设置]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Fluent移动固体壁面传热通量报告含对流项]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent壁面热条件-类型与输入项出现条件速查

> 覆盖《Ansys Fluent User's Guide》§51.7.23 Wall 对话框 Thermal 页（`#L148740-#L149535`）。本页是 P-04 查表页：类型与输入项的出现条件；热流符号约定单列在 [[Fluent壁面热流-零热流绝热与正热流进入域约定]]。

## 查询对象与口径

Wall 对话框的 Thermal 页包含壁面热参数，**仅在能量方程打开时出现**（`#L148890-#L148892`）。**Thermal Conditions** 单选按钮决定热边界条件类型；选定后显示相应的输入项（`#L148894-#L148896`、`#L148932`）。

## 键值表：Thermal Conditions 类型

| 类型 | 含义 | 出现 / 适用条件 | 出处 |
|:---|:---|:---|:---|
| Heat Flux | 指定壁面热流 | 能量方程开启；热流值的符号口径见专页 | `#L148898-#L148900` |
| Temperature | 指定壁面温度 | 能量方程开启 | `#L148904-#L148906` |
| Convection | 对流换热边界条件模型 | 能量方程开启 | `#L148908-#L148910` |
| Radiation | 外部辐射边界条件 | 能量方程开启 | `#L148912-#L148914` |
| Mixed | 对流与外部辐射组合 | 能量方程开启 | `#L148916-#L148918` |
| Coupled | 耦合传热 | **仅构成两区域界面的壁面**（如共轭传热的流固界面） | `#L148920-#L148922` |
| via System Coupling | 从 System Coupling 服务接收热数据：壁温、热流或换热系数三者之一 | Workbench 中通过 System Coupling 与其他系统耦合时 | `#L148924-#L148926` |
| via Mapped Interface | 热数据经 mapped interface 插值传入 | 仅作为 mapped interface 一部分创建的界面壁面区域 | `#L148928-#L148930` |

## 键值表：输入项与出现条件

| 输入项 | 作用 / 口径 | 出现条件 | 出处 |
|:---|:---|:---|:---|
| Heat Flux | 壁面热流值 | 选 Heat Flux | `#L148934-#L148936` |
| Temperature | 壁面温度 | 选 Temperature | `#L148938-#L148940` |
| Heat Transfer Coefficient | 对流换热系数，层流式 7.127 中的 $h_{\text{eff}}$ | 选 Convection | `#L148942-#L148944` |
| Free Stream Temperature | 参考 / 自由来流温度，式 7.127 中的 $T_{\text{ext}}$ | 选 Convection | `#L148948-#L148950` |
| External Emissivity | 外壁发射率，式 7.128 中的 $\varepsilon_{\text{ext}}$ | 选 Radiation | `#L148952-#L148954` |
| External Radiation Temperature | 外部辐射源 / 汇温度，式 7.128 中的 $T_{\infty}$ | 选 Radiation | `#L148956-#L148958` |
| Wall Thickness | 薄壁厚度，用于计算薄壁热阻 | 薄壁热阻设置 | `#L148960-#L148962` |
| Heat Generation Rate | 无壳传导壁面的内部生热率 | 壁面生热设置 | `#L148964-#L148966` |
| Contact Resistance | 壁面接触热阻，Theory Guide 式 15.23 的 $R_c$ | **仅启用 solidification/melting 模型时出现** | `#L148968-#L148970` |
| Material Name | 薄壁材料类型及其导热率，用于薄壁热阻 | **仅当 Wall Thickness 非零时使用** | `#L148972-#L148974` |
| Boundary Advection | 允许边界法向运动造成的热量进出计算域 | **仅邻接运动固体单元区的壁面** | `#L148976-#L148978` |
| Shell Conduction | 为该壁面启用壳传导 | 壳传导设置 | `#L148980-#L148982` |
| Edit...（按钮） | 打开 Conduction Layers 定义分层设置 | **仅启用 Shell Conduction 后可用** | `#L148984-#L148986` |

## 未定项与边界

- 总开关：能量方程未开启时不显示 Thermal 页（`#L148890-#L148892`）。
- Coupled 只对两区域界面壁面成立，不是任意壁面都能选（`#L148920-#L148922`）；via System Coupling 与 via Mapped Interface 是专属入口，前者绑定 Workbench 的 System Coupling 耦合，后者绑定 mapped interface 界面壁面（`#L148924-#L148930`）。
- Contact Resistance、Boundary Advection、Material Name、Edit... 各有自己的出现条件（`#L148968-#L148986`），不要无条件写成“Thermal 页始终可见”。
- 相邻的 Radiation 页属于 S2S、DO、MC、non-gray P-1 等辐射模型的专属设置（例如 Diffuse Fraction 默认 1），**不是 Thermal 页的热边界条件类型**（`#L148990-#L149016`）。
- 热流正负号与零热流仅对 Heat Flux 类型成立，见 [[Fluent壁面热流-零热流绝热与正热流进入域约定]]；式 7.127/7.128 的完整形式不在本页重建。

## 相关

- [[Fluent壁面热流-零热流绝热与正热流进入域约定]]
- [[Fluent模拟气液两相流的设置]]
- [[Fluent求解模式与分析能力范围]]
- [[Fluent移动固体壁面传热通量报告含对流项]]
- [[Ansys Fluent User's Guide]]
