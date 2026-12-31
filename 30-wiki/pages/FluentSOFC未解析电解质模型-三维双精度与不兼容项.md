---
type: concept
title: FluentSOFC未解析电解质模型-三维双精度与不兼容项
question: Fluent 的 SOFC Model with Unresolved Electrolyte 对维度、精度与各向异性组分扩散有什么限制？
description: 依据 §32.3.1–§32.3.3：该附加模块必须用三维双精度启动，仅 3D 可用；与各向异性组分扩散率不兼容；位于 add-ons/sofc，须在有效 mesh/case 后加载并激活才能使用。
aliases: [SOFC with Unresolved Electrolyte, SOFC未解析电解质模型, addons/sofc]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.3
    lines: "#L100993-#L101445"
  - book: Ansys Fluent User's Guide
    section: §32.3.1-§32.3.3
    lines: "#L101009-#L101053"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]]", "[[FluentSOFC未解析电解质模型-模型参数选项速查]]", "[[Fluent燃料电池电解模型-模型选项与默认状态速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSOFC未解析电解质模型-三维双精度与不兼容项

> 覆盖：《Ansys Fluent User's Guide》§32.3.1–§32.3.3（#L101009-#L101053）

## 单点断言

SOFC Model with Unresolved Electrolyte 只能以 **3D、double-precision** 运行（仅三维可用），并**与各向异性组分扩散率（anisotropic species diffusivity）不兼容**；它是标准安装的 add-on 模块（目录 `addons/sofc`），必须在设置或读入有效 Fluent mesh/case 后加载并启用（`#L101009-#L101053`）。

## 使用前提与入口

| 项目 | 原文规定 | 出处 |
|:--|:--|:--|
| 维度与精度 | 必须用 3D double-precision 启动；模型仅 3D 可用 | `#L101057` |
| 不兼容项 | anisotropic species diffusivity 与本模型不兼容 | `#L101011` |
| 安装目录 | 标准安装的 `addons/sofc`，由 UDF 库与预编译 Scheme 库组成 | `#L101015` |
| 加载时机 | 只在设置或读入有效 Fluent mesh 或 case 后加载；须加载并激活后才能求解 | `#L101019`、`#L101053` |
| GUI 入口 | Physics → Models → More → SOFC Model with Unresolved Electrolyte... | `#L101021` |
| TUI 入口 | 在 add-on 列表输入该模块编号 **4** | `#L101023` |
| 启用 | 加载后树中 Models 下出现 `SOFC (Unresolved Electrolyte)`；Setup → Models → SOFC (Unresolved Electrolyte) Edit，在 SOFC Model 对话框选 **Enable SOFC Model** | `#L101053` |

## 边界

- 本页只覆盖 §32.3 的 Unresolved Electrolyte SOFC 模块，不适用于 §32.1 PEMFC 附加模块或 §32.2 Fuel Cell and Electrolysis 模型；三者的加载入口与适用限制不同。
- 加载后还需要在对话框内启用，并设置 Model Parameters、Electrochemistry、Electrolyte and Porous Zones、Electric Field、Customized UDFs 等页；启用时会自动切换求解设置，另见 [[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]]。
- 本条不表示可忽略网格必须是三维等一般要求；只是记录原文显式限制。

## 相关

- [[FluentSOFC未解析电解质模型-启用时自动采用的求解与组分设置]]：启用时自动采用求解器/模型/材料。
- [[FluentSOFC未解析电解质模型-模型参数选项速查]]：模型选项卡各项约束。
- [[Fluent燃料电池电解模型-模型选项与默认状态速查]]：§32.2 的三维/双精度与模型选项。
- [[Ansys Fluent User's Guide]]：原书 §32.3.1–§32.3.3。
