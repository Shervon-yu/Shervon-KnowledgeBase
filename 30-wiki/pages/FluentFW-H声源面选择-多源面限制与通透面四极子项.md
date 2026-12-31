---
type: concept
title: FluentFW-H声源面选择-多源面限制与通透面四极子项
question: Fluent FW-H 模型如何选源面，多源面、interior 通透面、sliding interface 与被封闭壁面各有哪些禁止组合？
description: Source Zones 可多选发射面：除 wall 外可用 interior、sliding interface；多源面须声相互作用可忽略且互不封闭（被封闭内源贡献被高估、FW-H 计不了封闭面阴影）；interior 源面须两侧 cell zone ID 不同并在弹框指明四极子源所在侧；若选通透面，其包围体积内其他发声壁面不得再选，否则 on-the-fly 重复计声压。
aliases: [FW-H source surfaces, 声学源面选择, permeable source surface]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.2.2
    lines: "#L76690-#L77247"
related: ["[[FluentFW-H声学模型-积分法适用条件与流动求解前提]]", "[[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]", "[[FluentFW-H声源数据与接收点设置速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentFW-H声源面选择-多源面限制与通透面四极子项

> 覆盖：《Ansys Fluent User's Guide》§23.2.2（#L76690-#L77247，Define Sources 小节）

## 定义

在 Acoustic Sources 对话框的 **Source Zones** 中选择发射声源面（《Ansys Fluent User's Guide》§23.2.2）；选择多源面或通透面时须满足下列判据，否则声压会被重复计入或高估。

## 判据与规则

| 场景 | 允许/禁止规则 | 出处 |
|:---|:---|:---|
| 源面类型 | 可为 wall，也不限于 wall；可用 **interior** 面与 **sliding interface**（静止或旋转）；可多选 | §23.2.2 |
| 多源面共存 | 各源面之间的声相互作用须可忽略，且**不得有某一源面被另一源面封闭（包围）**；若一个源面被另一个包围，被包在内侧的源贡献会被高估——FW-H 无法计入封闭面的声学阴影 | §23.2.2 |
| interior（通透）源面 | interior 面须预先生成且面两侧 cell zone ID 不同；选定后弹出 **Interior Cell Zone Selection** 对话框，须指明哪一侧是四极子源（即 interior cell zone） | §23.2.2 |
| sliding interface 源面 | 类似弹出对话框，选择作为声源一侧的 zone | §23.2.2 |
| 通透面 + 内部发声壁面 | 若选了通透面（interior 或 sliding interface），其包围体积内的其他发声壁面**不应再选**；否则 on-the-fly 声学计算会重复计算声压（同一贡献既来自通透面积分又来自壁面源面） | §23.2.2 |
| 选源面前的信息 | 选 ASD 源面时 Fluent 会在控制台打印每时间步所需磁盘空间大小；磁盘需求会很大，须预留 | §23.2.2.1 |
| on-the-fly 前提 | 须先定义接收点（Acoustic Receivers），才能在流计算同时计算声压信号 | §23.2.2.1 |

## 通透面与四极子（原理对应）

- 源面可放在不通透壁面或内部通透面；通透面使 FW-H 积分能计入源面包围区域内的四极子贡献（§23.1.2 #L76650）。
- 只算壁面（不通透面）时，导出 CGNS 才被允许；通透面不允许导 CGNS（§23.2.1）。

## 适用范围与边界

- 源区列表（Active Source Zones）在读取源数据时仍须按本页规则选择（§23.2.5.2）。
- 相关计算流程见 [[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]，数据格式见 [[FluentFW-H声源数据与接收点设置速查]]。

## 相关

- [[FluentFW-H声学模型-积分法适用条件与流动求解前提]]
- [[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]
- [[FluentFW-H声源数据与接收点设置速查]]
- [[Ansys Fluent User's Guide]]
