---
type: concept
title: FluentVBM旋翼输入-默认参数与保存口径
question: Fluent VBM 的 GUI 输入按什么面板组织，VBM 模式、叶片数/半径、叶尖损失、初值桨距、截面与配平各有哪些默认值和上限，Change/Create 与 Apply 有何保存语义？
description: §18.6：所有 rotor zones 共用一种 VBM Mode，最多 25 个盘；EDM 原点填 cell zone 中心、FDM 填盘中心且仅 FDM 有 Root Cutout。叶尖损失默认 96%，配平 Damping Factor 默认 0.1、推荐 0.7；Change/Create 存单旋翼，Apply 写内存并预处理。
aliases: [VBM Rotor Inputs, VBM Configuration, 旋翼输入, Change/Create, Apply]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §18.6 VBM Configuration
  lines: "#L69092-#L69203"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示]]", "[[FluentVBM浮动盘FDM-生成步骤与字段命名]]", "[[FluentVBM叶片桨距与挥舞-周期系数及有效角公式]]", "[[FluentVBM载荷系数与配平-叶尖速度口径与牛顿迭代]]", "[[FluentVBM报告-Rotor_xx_Loads与逐项报告定义]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVBM旋翼输入-默认参数与保存口径

## 面板与模式

- VBM 通过 VBM GUI 的 **VBM Rotor Inputs** 对话框或 TUI 配置；GUI 最多显示三个配置面板，tab 为 **General、Geometry、Trimming**（§18.6 #L69094-#L69096）。
- 两种 VBM Mode：**Embedded Disk** 或 **Floating Disk**；同一 case 所有 Rotor Zones 必须使用同一种 mode，因此只能在第一个 Rotor Zone 选择，其后为只读不活动（#L69114）。
- Rotor Names 下按 **Add** 新建或选现有编辑；上方显示总 Rotor Zones 数；最多支持 **25 个 rotor disks**（#L69116）。

## 关键默认值与边界

| 参数 | 规则/默认（§18.6） |
|---|---|
| Active Rotor Name | 可保留默认名（#L69118） |
| Rotor Speed | 单位 **[rad/s]**；旋转方向按盘法向量右手定则（#L69122） |
| Rotor Radius | 单位 [m]，对应叶尖（#L69124） |
| Rotor Root Cutout | 单位 [m]；**仅 Floating Disk 模式可输入**（#L69126） |
| Number of Sections | Geometry tab 中输入；**默认最多支持 25**（#L69174） |
| 每截面输入 | 从最内 cutout 起依次为 Radius(r/R)、Chord[m]、twist[deg]、翼型文件名；文件名可带或不带 `.dat`，Fluent 自动补后缀，但 `.dat` 文件须存在（#L69176-#L69184） |

## 叶尖损失与几何输入

- Tip Loss Function 选 **Quadratic** 时填 Tip Loss Limit：按归一化旋翼半径百分比计，**默认 96%**；填 **100% 表示不引入叶尖损失**（#L69128-#L69130）。
- 选 **Prandtl** 函数时填 Tuning Coefficient：要求 **≥1**，**默认 1**（#L69132）。
- Rotor Disk Origin XYZ：**EDM** 填 rotor disk 所属 **cell zone 的中心（不是盘几何中心）**；**FDM** 填 rotor disk 的几何中心（#L69134-#L69140）。
- 盘姿态：选 Rotor Disk Angles 则输入 Pitch、Bank Angle [deg]；选 Rotor Disk Normal 则输入 Disk Normal X/Y/Z（#L69142-#L69146）。
- 旋翼表面对应：EDM 从 **Interior Surfaces** 列表选 Rotor Face Zone；FDM 从 **All Surfaces** 列表选 Rotor Surface（#L69148-#L69152）。
- FDM 创建盘前须先设好 Rotor Radius、Rotor Root Cutout、Origin、Orientation，并已读入或初始化初始解，再按 **Create Floating Disk**；自动创建并选择 `srf-fdisk-RotorName`（#L69154-#L69162）。

## 桨距、挥舞与配平默认值

- General 输入初始叶片 **Collective** [deg] θ0（#L69164）；**Cyclic Sin** [deg] 与 **Cyclic Cos** [deg] 为桨距周期幅值 θ1s、θ1c（#L69166）。
- 输入 **Cone** [deg] 挥舞锥度角 β0（#L69168）；**Cyclic Sin** 与 **Cyclic Cos** 为挥舞周期系数 β1s、β1c（#L69170）。
- Trimming tab 可启用 **Collective pitch** 和/或 **Cyclic pitch**；按所选配平操作激活相应额外输入框（#L69186-#L69188）。
- **Damping Factor（under-relaxation factor）默认 0.1**；增大此值可更快收敛；**最大 1，推荐 0.7**（#L69190）。
- 输入 **Desired thrust coefficient**（#L69192）；**Desired pitch-moment** 与 **Desired roll-moment** 系数通常保持 **0**，需要俯仰/滚转力矩时可输非零值（#L69194）。
- 对其它 rotor zones 重复配置步骤后按 **Apply**，应用 VBM 并执行输入预处理，同时终止并关闭 VBM Rotor Inputs 对话框（#L69196-#L69200）。

## 保存口径

- 初始配置完成后，每更改一次参数，必须先点 **Change/Create**，才能切换到别的 rotor 或点击 Apply（#L69202）。
- **Change/Create**：把当前 rotor 数据保存到对应指针（pointer）。
- **Apply**：把数据存入 Fluent 内存指针，计算部分预处理值，并关闭 VBM GUI。
- 保存 `.cas` 文件时，所有 rotor 信息以指针形式保存到 case 文件中（#69202）。

## 相关

- [[FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示]]
- [[FluentVBM浮动盘FDM-生成步骤与字段命名]]
- [[FluentVBM叶片桨距与挥舞-周期系数及有效角公式]]
- [[FluentVBM载荷系数与配平-叶尖速度口径与牛顿迭代]]
- [[Ansys Fluent User's Guide]]
