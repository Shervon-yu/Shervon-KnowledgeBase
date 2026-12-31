---
type: concept
title: Fluent局部参考系-创建字段与运动定义速查
question: 新建 Fluent 局部参考系时 Name、Definition、Parent、Motion、Origin/Axis 与第二轴各字段怎么填，什么情况下可省略？
description: 依据用户指南 §6.4：新建参考系填 Name；定义选 User Defined 或 Track by Zone；User Defined 可指定 Parent 与 Motion（线速度、角速度均相对父系），给出 Origin、Axis-1 选 X/Y/Z 定朝向及自动第二轴；Track by Zone 只选附着 cell zone。Current State 核对相对全局运动。
aliases: [Reference Frame dialog, Fluent局部参考系字段, Motion linear rotational velocity, Reference Frame 设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.4
    lines: "#L37533-#L37600"
related: ["[[Fluent局部参考系-定义类型与用途]]", "[[Fluent曲线坐标系-三种方向定义方法与Jump限制速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent局部参考系-创建字段与运动定义速查

## 查询对象与口径

- 对象：Reference Frames → New... 对话框字段与填法；坐标系角度默认采用算例单位（Set Units 中角度单位）。字段顺序按原文步骤（`#L37561-#L37591`）。

## 字段速查表

| 字段/步骤 | 取值与说明 | 何时必填/可省 |
|:---|:---|:---|
| Name | 参考系名称，唯一 | 必填 |
| Definition | `User Defined` 或 `Track by Zone` | 二选一 |
| Parent | 上级参考系（默认 global），运动相对父系解释 | 仅 User Defined 可选；无层级留 global |
| Track by Zone → Zone | 选择要附着的 cell zone | 仅 Track by Zone 必填 |
| Motion → Linear Velocity | 相对父系的平移速度向量（X/Y/Z） | 仅 User Defined 且启用 Motion；默认静止 |
| Motion → Rotational Velocity | 相对父系的角速度向量或轴+转速；右手定则 | 同上 |
| Origin | 参考系原点坐标（全局/父系坐标） | User Defined 必填 |
| Axis-1 | 选 X、Y 或 Z 轴方向作为第一轴，或输入方向向量 | User Defined 必填；决定朝向 |
| Axis-2 / 第二轴 | 默认 Automatic，由第一轴自动构造正交第二轴；关闭 Automatic 后可显式选另一轴 | 通常可留自动；需精确控制手性时关闭 |
| Current State | 只读显示当前相对全局的平移/旋转状态 | 保存前核对 |

## 操作顺序

1. 打开 Reference Frames 列表 → New...（或 Setup → Reference Frames → New...）。
2. 填 Name，选 Definition；Track by Zone 时选附着 zone 后结束。
3. User Defined：设置 Parent（如需层级）、Origin、Axis-1；按需启 Motion 填 Linear/Rotational Velocity 与第二轴设置。
4. OK 保存；在 Point Surface / Profile 的 Reference Frame 下拉中即可引用（`#L37593-#L37597`）。

## 边界与未定项

- 线/角速度的符号按父参考系方向解释；旋转轴不经过原点时需同时在 Origin 指定轴位置。
- 图中各对话框示例截图（Figure 6.25–6.28）不引用；未在正文列出的自动补全/校验细节以原文 `#L37561-#L37591` 为准。

## 相关

- [[Fluent局部参考系-定义类型与用途]]
- [[Fluent曲线坐标系-三种方向定义方法与Jump限制速查]]
- [[Ansys Fluent User's Guide]]
