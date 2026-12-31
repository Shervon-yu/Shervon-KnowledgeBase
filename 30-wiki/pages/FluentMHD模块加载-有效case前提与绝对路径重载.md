---
type: concept
title: FluentMHD模块加载-有效case前提与绝对路径重载
question: 加载 Fluent MHD 模块前必须有什么，加载时自动完成哪些设置，安装位置或 case 移动后如何重载？
description: §33.3.1–§33.3.2：MHD 位于 addons/mhd，须先有有效 case 才能加载；加载自动分配 UDS/UDM 并挂钩 UDF，设置随 case 保存；路径记绝对路径，迁移后经 UDF Library Manager 卸载重载并保留原设置。
aliases: [MHD模块加载, addons/mhd, MHD Model启用, MHD UDF Library Manager]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.3.1 MHD Module Installation; §33.3.2 Loading the MHD Module
  lines: "#L101534-#L101596"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD方法-磁感应与电势法的UDS标量速查]]", "[[FluentMHD边界-壁面类型与材料可设置项速查]]", "[[FluentMHD使用指南总览-33.3模块安装到求解后处理导航]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD模块加载-有效case前提与绝对路径重载

## 单点断言

Fluent MHD 模块随标准许可软件提供，位于安装区的 **`addons/mhd`**，由 UDF 库与预编译 Scheme 库组成（§33.3.1 #L101536）。它**只能在已设置或已读入有效 Fluent case 文件后加载**（§33.3.2 #L101542）；加载后会完成模型自动设置，且设置随 case 保存，但 case 中记录的是模块的**绝对路径**：安装位置或保存的 case 位置一旦改变，后续读取 case 时不会自动加载，必须先用 **UDF Library Manager** 卸载旧库再重载，已保存的 MHD 设置与参数会保留（§33.3.2 #L101590-#L101596）。

## 依据与加载方式

| 项目 | 手册说明 | 出处 |
|:---|:---|:---|
| 安装位置 | 标准安装区的 `addons/mhd`；含 UDF 库与预编译 Scheme 库 | #L101536 |
| 加载前提 | 必须先 set 或 read 一个有效 Fluent case 文件 | #L101542 |
| Ribbon 入口 | Physics 选项卡 → More（Models 组）→ **MHD Model...**；加载后打开 MHD Model 对话框并自动选中 Enable MHD | #L101546-#L101552 |
| TUI 入口 | 文本命令打开 add-on 模块列表，输入模块号 **1** 选 MHD | #L101554-#L101562 |
| 加载成功标志 | 控制台显示 `Addon Module: mhd...loaded!` | #L101564 |
| 自动设置 | 选择默认 MHD 方法；分配所需 UDS 与 UDM 并命名；挂钩 MHD 初始化/调整 UDF；设置方程通量与非稳态项、方程源项、动量/能量附加源项、内外边界默认 MHD BC、默认模型参数；若 case 启用了 DPM，还设置 DPM 相关函数 | #L101566-#L101588 |
| 设置保存 | MHD 模块设置随 Fluent case 保存，下次读 case 自动加载 | #L101590 |
| 重载入口 | Parameters & Customization → User Defined Functions Manage...；卸载旧 MHD 模块库后按上述方式重载 | #L101592-#L101596 |

## 边界与注意

- case 中 MHD 模块以**绝对路径**保存；模块安装位置或 case 文件位置改变时无法自动加载（#L101590）。
- 重载前要卸载先前保存的 MHD 模块库；该操作保留已保存的 MHD 模型设置与参数（#L101592-#L101596）。
- 加载完成并不等于算例已就绪：还需在 MHD Model 对话框选方法、设外场与边界、设求解控制并初始化，见 [[FluentMHD建模流程-从加载模块到后处理]]。

## 相关

- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentMHD方法-磁感应与电势法的UDS标量速查]]
- [[FluentMHD边界-壁面类型与材料可设置项速查]]
- [[Ansys Fluent User's Guide]]
