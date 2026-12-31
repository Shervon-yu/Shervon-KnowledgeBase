---
type: concept
title: Ansys产品改进计划的数据范围与退出
question: Ansys 产品改进计划收集哪些数据、不收集哪些数据，如何参加与退出，作用范围和网络安装关闭方式是什么？
description: 依据用户指南 §1.1 的查表页：按参与、收集、不收集、退出入口、作用范围、网络安装和覆盖产品逐项查规定；默认不加入，Help 菜单选 No 可退出，同机全部 Ansys 产品生效，网络安装改 v242\commonfiles\globalsettings 下配置文件。
aliases: [Ansys Product Improvement Program, 产品改进计划, 匿名使用数据]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.1
    lines: "#L7292-#L7473"
related: ["[[Fluent许可等级与功能边界]]", "[[Fluent批处理运行与ExitOnError]]", "[[Fluent启动命令行关键选项与默认值]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Ansys产品改进计划的数据范围与退出

## 查询对象与口径

本页按“规定项 → 内容”查询 Ansys Product Improvement Program（产品改进计划）的参与、数据范围与退出规定。口径为 2024 R2 用户指南 §1.1；数据为匿名使用统计，手册称不影响产品性能。

## 键值表

| 规定项 | 内容与适用条件 |
|:--|:--|
| 参与方式与默认值 | 自愿参加，在产品对话框选择 Yes 才开始收集；**默认不加入** |
| 收集—硬件 | CPU 品牌型号、处理器数、内存量、显卡品牌型号 |
| 收集—系统 | 操作系统与版本、国家码、时区、语言、产品所用环境变量值 |
| 收集—会话 | 交互/批处理、时长、CPU 时间、许可与设置、版本、命令行选项、进程数、内存用量、错误与警告 |
| 收集—动作计数 | 保存、重启、网格/求解/后处理动作、帮助与向导使用次数等 |
| 收集—模型统计 | 实体数量与类型、材料/载荷/边界条件种类数、坐标系、单位制、维度 |
| 收集—分析特征 | 物理类型、稳态/瞬态、求解器与选项、收敛判据等控制设置、方程数等统计；插件与跨产品耦合等特殊功能 |
| 不收集 | 姓名、地址、用户名、文件名、零件名等用户标签；几何/设计具体输入（坐标值、位置、厚度等尺寸值）；材料属性、载荷及任何用户提供的实数值数据；不记录数据来源位置，无法关联到具体客户、公司或地点 |
| 发送时机 | 每次会话期间收集，退出产品时一次性发送到仅授权 Ansys 员工可访问的服务器 |
| 单产品退出 | Help 菜单 → Ansys Product Improvement Program → 选 **No** → OK，即停止收集与发送 |
| 作用范围 | 加入/退出选择适用于**同机全部 Ansys 产品**；集群配置下由主机（host machine）设置决定 |
| 网络安装统一关闭 | 在文件服务器安装目录 `v242\commonfiles\globalsettings` 下打开 `ANSYSProductImprovementProgram.txt`，把值从 `on` 改为 `off` 保存 |
| 计划覆盖产品 | 仅覆盖文档中含本计划说明的产品 |

## 例外与未定项

- “不影响性能”来自厂商 FAQ，未见独立验证数据。
- 数据虽匿名，仍含硬件配置、环境变量值与求解设置；有合规要求的单位应先评估。

## 相关

- [[Fluent许可等级与功能边界]]：同属产品层面的使用条件与合规信息。
- [[Fluent批处理运行与ExitOnError]]：批处理会话同样被该计划统计。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
