---
type: concept
title: FluentMSMD电池模型-BatteryModel对话框结构
question: Fluent 的 Battery Model 对话框从哪里打开、有哪些选项卡，各按钮如何生效？
description: 从 Models 右键 Battery Model→Edit 打开；启用 Enable Battery Model 后含 Model Options、Conductive Zones、Electric Contacts、Model Parameters、UDF、Advanced Options 六个选项卡，Model Parameters 内容随所选方法/子模型而变。
aliases: [Battery Model dialog, 电池模型对话框, Battery Model tabs]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L95765-#L95842"
related: ["[[FluentMSMD电池模型-设置流程总览]]", "[[FluentMSMD电池模型-求解方法与ROM子步设置]]", "[[FluentMSMD电池模型-三种子模型选型与建模流程]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMSMD电池模型-BatteryModel对话框结构

> 覆盖：§31.2.3 Setting up the Battery Model（#L95765-#L95842）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3336_1865.jpg)
整页界面截图：Battery Model 对话框/电池模型设置界面及模型树入口，用于选择选项卡并输入电池模型参数。

## 对话框打开方式

- 在 **Models** 树项右键选择 **Battery Model → Edit**，打开对话框并勾选 **Enable Battery Model** 启用模型 #L95765-#L95780。
- 启用后对话框提供以下选项卡：**Model Options、Conductive Zones、Electric Contacts、Model Parameters、UDF、Advanced Options** #L95780-#L95842。

## 按钮行为与各页职责

| 选项卡/按钮 | 职责 | 出处 |
|:---|:---|:---:|
| Model Options | 求解方法、电化学子模型、热源选项、欠松弛、电负荷、停止条件、寿命模型等通用设置 | #L95843-#L96240 |
| Conductive Zones | 指定 Active Components（电池单元）与 Passive Components（tab、busbar） | #L96295-#L96308 |
| Electric Contacts | 接触电阻、外部极耳、虚拟连接文件 | #L96309-#L96374 |
| Model Parameters | 内容随所选方法/子模型动态变化，如 NTGK、ECM、P2D、CHT/FMU-CHT 各自参数 | #L96375-#L97092 |
| UDF | 挂接自定义电池参数的 UDF | #L97093-#L97104 |
| Advanced Options | 独立模式、Pack Builder、ROM、正交导热、膨胀、排气、熵热、热滥用等 | #L97105-#L98200 |
| Apply | 保存当前设置 | #L95780-#L95842 |
| Reset | 恢复上次保存的设置 | #L95780-#L95842 |

## 边界

- 应先启用 **Enable Battery Model**，否则不会出现后续选项卡 #L95765-#L95800。
- Model Parameters 页只显示当前所选 method/submodel 需要的输入项，改选子模型后需重新检查该页 #L95780-#L95842、#L96375-#L96393。

## 相关

- [[FluentMSMD电池模型-设置流程总览]]
- [[FluentMSMD电池模型-求解方法与ROM子步设置]]
- [[FluentMSMD电池模型-三种子模型选型与建模流程]]
