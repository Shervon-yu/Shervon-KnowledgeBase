---
type: concept
title: Fluent电池-BatteryPackBuilder流程
question: 如何用 Battery Pack Builder 从已仿真的电池模组与冷板 case 拼装电池包？位置文件格式、命名前缀、NCI 创建与限制是什么？
description: Advanced Options→Battery Pack Builder…；在 Pack Builder 填 Battery Module Case File（须已完成设置）与 Cold Plate Case File（几何已正确取向），输每模组平移/旋转（先旋转后平移）及连接（非全串联时 NS、NP）。
aliases: [Battery Pack Builder, Pack Builder, Module Location File, Create NCI, Build Battery Pack]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97471-#L97566"
related: ["[[FluentMSMD电池模型-设置流程总览]]", "[[Fluent电池-BatteryROMToolKit原理与入口]]", "[[Fluent电池-正交各向异性导热设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-BatteryPackBuilder流程

> 覆盖：§31.2.3.6.3 Using the Battery Pack Builder Tool（#L97471-#97566）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/整页图-p3396_1896.jpg)
图31.27（整页截图）：电池包与冷板示例——(a) 冷板、(b) 单模组已分别仿真，(c) 由 Battery Pack Builder 在 Fluent 内拼装的含冷板电池包几何。
![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.28%20The%20Pack%20Builder%20Dialog%20Box.jpg)
图31.28：Pack Builder 对话框，含模块/冷板 case 文件、各模组平移与旋转信息、Import/Export Module Location File 与 Series Connection 等控件。

## 用途与前提

- 将已分别完成 Fluent 仿真的电池模组与冷板 case，在 Fluent 内直接拼装为电池包（不必先建整包几何再硬算）#L97473-#L97475。
- 模组 case 的问题设置必须完整（电负荷条件、模型选择、电池连接均正确定义）并可直接仿真 #L97495；冷板 case 设置也须完整且板几何取向正确；若有对应 data 文件会自动加载 #L97497-#L97499。

## 操作步骤

1. Advanced Options 点 **Battery Pack Builder…** 打开 Pack Builder #L97483。
2. 指定 Battery Module Case File、Cold Plate Case File 与各模组位置信息 #L97491-#L97525：
   - **手动**：填 Total Number of Modules，在 Translation and Rotation Info of Each Module 组逐模组给平移（Tran_x、Tran_y、Tran_z）与旋转（旋转原点 Origin_x/y/z、旋转轴 Axis_x/y/z、角度 Angle）；每个模组**先旋转再平移**；模组间非全串联（Series Connection 未启用）还须给连接模式（NS 与 NP）#L97505-#L97509。
   - **导入位置文件**：点 Import Module Location File…；每行 12 个数，依次为 X/Y/Z 平移距离、旋转原点坐标、旋转轴方向、旋转角、该模组在包内的连接信息 NS 与 NP；数用空格或 tab 分隔，外层需额外加一对圆括号便于读取；导入后自动填充各字段且可再编辑；可 Export Module Location File… 导出 #L97511-#L97523。
   - **全串联**：勾 **Series Connection**，无需定义各模组连接数据 #L97525。
3. 点 **Build Battery Pack**：依次加载各模组并放到正确位置，全部加载后再加载冷板；将覆盖原有几何并替换为合并后的电池包几何，完成后显示 #L97527-#L97529。
4. 命名：# 模组内所有面与区域被重命名；模组实体加前缀 `module#`（串联时 # 为模组编号，一般连接时为 `1s1p`、`1s2p` 等）；冷板实体加前缀 `coldplate`；控制台打印电池包连接信息（如总包 2S3P、每模组 8s1p）#L97531-#L97535。
5. 建非一致界面：在 **Non-Conformal Pairing Faces** 多选列表选配对的面，点 **Create NCI**；工具自动检测接触面并一对一配对生成 NCI，全部列入 Mesh Interfaces；不选面则搜索列表中全部面（面多时很慢，强烈建议选）；可 Display Selected Faces / Display NCI Pairs 图形显示 #L97545-#L97553。
6. 点 **Close**；运行前检查并调整：正确求解器（稳态/非稳态）、必要模型（如能量方程）、电池包电负荷条件 #L97555-#L97557。
7. 运行电池包仿真；若流场不变（如液冷系统）可冻结流场加速，此时只点 Battery Model 对话框的 **Init** 初始化电池模型后开始计算 #L97559-#L97561。

## 注意事项与限制

- 用户负责使模组与冷板正确对齐：必须把每个模组位置定义正确，使模组与冷板接触面处于同一平面共面 #L97539。
- 拼装按模组与冷板顺序追加；取决于模组 case 大小可能耗时很长，控制台会打印计时信息帮助估算 #L97541。
- **限制**：用于构建电池包的模组 case 本身不能由 Battery Pack Builder 生成 #L97563-#L97565。

## 相关

- [[FluentMSMD电池模型-设置流程总览]]
- [[Fluent电池-BatteryROMToolKit原理与入口]]
- [[Fluent电池-正交各向异性导热设置]]
