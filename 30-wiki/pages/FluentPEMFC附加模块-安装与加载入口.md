---
type: concept
title: FluentPEMFC附加模块-安装与加载入口
question: Fluent 的 PEMFC 附加模块安装在哪里，何时才能加载，界面与 TUI 如何进入？
description: 依据 §32.1.3–§32.1.4：模块随标准安装位于 addons/pemfc，含 UDF 库与预编译 Scheme 库；只有已设置或读入有效 case 后才可加载；Ribbon 经 Physics→More→PEM Fuel Cell Model，TUI 选模块编号 9。
aliases: [PEMFC module loading, PEMFC addon path, PEM Fuel Cell Model, PEMFC模块编号9]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.3
    lines: "#L98720-#L98722"
  - book: Ansys Fluent User's Guide
    section: §32.1.4
    lines: "#L98726-#L98746"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC附加模块-三维双精度与不兼容项]]", "[[Fluent宏观颗粒模型MPM-适用条件与限制]]", "[[FluentUDF与表达式已知限制]]", "[[FluentPEMFC模块-UDF自动挂接与源项恢复]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC附加模块-安装与加载入口

> 覆盖：《Ansys Fluent User's Guide》§32.1.3–§32.1.4（#L98720-#L98746）

## 单点断言

PEMFC 模块随标准 Ansys Fluent 安装放在 **`addons/pemfc`**，包含 **UDF 库与预编译 Scheme 库**；只有在**已设置或读入有效 Fluent case 文件之后**才能加载（`#L98722`、`#L98728`）。

## 加载入口与前置条件

| 项目 | 规则 | 出处 |
|:--|:--|:--|
| 前置状态 | 必须先设置或读入有效 Fluent case 文件；不能空会话直接加载 | `#L98728` |
| 安装位置与组成 | 标准安装的 `addons/pemfc`；UDF 库 + 预编译 Scheme 库，须加载并激活后才能计算 | `#L98722` |
| Ribbon 入口 | `Physics` 选项卡 → `More`（Models 组）→ `PEM Fuel Cell Model...` | `#L98734` |
| Ribbon 加载结果 | 打开 `PEM Fuel Cell Model` 对话框，可在其中启用和设置 PEMFC 模型 | `#L98736` |
| TUI 入口 | 在 add-on 模块列表中选 **模块编号 9**（PEM Fuel Cell Model） | `#L98744` |
| 加载内容 | Scheme 库（图形与文本界面）和 UDF 库（用户自定义函数集）载入 Fluent | `#L98746` |

## 适用范围与边界

- 编号 **9** 是 §32.1.4 的 TUI 列表编号；不要与 §32.2 的 Fuel Cell and Electrolysis（编号 3）或 §32.3 的 SOFC 未解析电解质（编号 4）混用。
- 加载只是启用前提，具体模型设置见 PEM Fuel Cell Model 对话框各页。
- 模块安装路径与入口属于版本相关 UI 信息；本页按 2024 R2 原文记录。

## 相关

- [[FluentPEMFC附加模块-三维双精度与不兼容项]]：启动维度、精度与不兼容项。
- [[Fluent宏观颗粒模型MPM-适用条件与限制]]：另一 add-on 模块的安装与加载规则可对照。
- [[FluentUDF与表达式已知限制]]：UDF 的编译与许可边界。
- [[Ansys Fluent User's Guide]]：原书 §32.1.3–§32.1.4。
