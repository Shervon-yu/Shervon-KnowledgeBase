---
type: concept
title: Fluent材料物性-默认值与本地数据库生效规则速查
question: Fluent 2024 R2 的 Materials 任务页与 Create/Edit Materials 对话框有哪些物性默认值、输入条件及本地与全局数据库的复制、删除规则？
description: 依据 §51.5，速查 Materials 入口、Name 生效时点、纯流体与 species 独立、混合/颗粒物性默认值及 Change/Create、Delete 的本地与全局边界。
aliases: [Materials Task Page, Create/Edit Materials Dialog Box, Fluent材料默认值, Fluent Database Materials, Change/Create Delete Material]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.5 Materials Task Page
    lines: "#L141596-#L143923"
  - book: Ansys Fluent User's Guide
    section: §51.5.1 Create/Edit Materials Dialog Box
    lines: "#L141666-#L142081"
  - book: Ansys Fluent User's Guide
    section: §51.5.2 Fluent Database Materials Dialog Box
    lines: "#L142082-#L142123"
  - book: Ansys Fluent User's Guide
    section: §51.5.6 Copy Case Material Dialog Box
    lines: "#L142228-#L142245"
  - book: Ansys Fluent User's Guide
    section: §51.5.9 New Material Name Dialog Box
    lines: "#L142306-#L142321"
  - book: Ansys Fluent User's Guide
    section: §51.5.51 Edit Material Dialog Box
    lines: "#L143906-#L143923"
related:
  - "[[Fluent模型列表-模型启用与互斥条件速查]]"
  - "[[Fluent单元区条件-多孔介质与工作条件默认值速查]]"
  - "[[Fluent多相模型对话框-默认值与适用条件速查]]"
  - "[[Fluent通用设置-求解器网格显示与单位默认值速查]]"
  - "[[Fluent离散相模型对话框-默认值与条件速查]]"
  - "[[FluentOverset界面-创建与网格优先级设置流程]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent材料物性-默认值与本地数据库生效规则速查

> 覆盖《Ansys Fluent User's Guide》§51.5（`#L141596-#L143923`）中 Materials 任务页与 Create/Edit Materials 的键值、默认值和本地/全局数据库操作规则。§51.5 其余 40 余个子对话框（多项式/分段函数、反应参数、热辐射灰带等）为物性函数与模型子选项，本页不逐图收录。

## 查询对象与口径

- Materials 任务页列出模型可用的材料；Create/Edit Materials 对话框编辑本地材料，Fluent Database 对话框把系统数据库材料复制到本地（`#L141596-#L142122`）。
- “默认值”只取原文显式 default；未明确默认的下拉仅列选项。

## 键值表：材料页面与创建/编辑入口

| 键（控件/选项） | 默认值或行为 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Materials 任务页 Create/Edit… | 打开所选材料的编辑框 | 从 Materials 列表选择材料 | `#L141616-#L141620` |
| Delete | 从 Materials 列表移除所选本地材料 | **只删本地列表，不影响 global database** | `#L141622`、`#L142074-#L142080` |
| Name | 用户输入；修改**点 Change/Create 后才生效** | 新名称与已有本地材料同名则更新，否则新建 | `#L141678`、`#L142074-#L142080` |
| Material Type | **默认仅 fluid、solid**；开启 species transport/combustion 后增加 mixture 等；DPM 后增加 inert-particle、droplet-particle 等 | 下拉可选项随已启用模型变化 | `#L141686` |
| Fluent Fluid/Solid/Mixture Materials 列表 | 随 Material Type 显示 | 纯流体与各 mixture 中同种 species 为**彼此独立对象**；编辑纯流体物种不改 species 物性 | `#L141690-#L141704` |
| Chemical Formula | 通常保留自动填写，不建议手改 | 化学式字段 | `#L141682` |

## 键值表：物性与模型条件默认值

| 键（物性/选项） | 默认值或取值 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Scattering Phase Function | **默认 isotropic** | 仅 DO/MC 等辐射模型；可 linear-anisotropic、delta-eddington 或 UDF | `#L141784` |
| Refractive Index | 条件项 | 仅 semi-transparent 边界条件且 DO/MC 辐射模型时可用 | `#L141788` |
| Mixture Species | mixture 材料 | 仅 mixture 材料显示 | `#L141792` |
| Reaction Model（particle mixture） | none；multicomponent-reactions | 仅 reacting multicomponent particles 材料 | `#L141894` |
| Composition Averaging Coefficient | **默认并推荐 1/3** | 颗粒材料；设常数≠1 时还须为连续相 mixture 对应蒸发 species 指定 Specific Heat、Viscosity、Thermal Conductivity | `#L141922-#L141928` |
| Temperature Averaging Coefficient | **默认并推荐 1/3** | 同上；设常数≠1 同样触发上述三物性指定要求 | `#L141936-#L141938` |
| Vaporization/Boiling Model | **默认 diffusion-controlled** | 默认时蒸发率按 Eq.12.80；可选其他蒸发/沸腾模型 | `#L141944` |
| Swelling Coefficient | **默认 1** | 对 coal devolatilization Law 4 表示保持直径不变 | `#L141966` |
| Heat of Reaction Fraction Absorbed by Solid | **默认 0**（反应热全部进入连续相） | 颗粒反应热分配 | `#L141978` |
| Devolatilization Model | **默认 constant rate** | 颗粒脱挥发模型 | `#L141986` |
| Burnout / char 表面燃烧 | **默认 diffusion-limited** | 仅 char combustion | `#L141998` |
| Pure Solvent Melting Heat | **必须为正且非零**的数值 | 否则凝固不会发生 | `#L142010` |
| Diffusion in Solid | 条件项 | 仅 Lever rule 且开启 species transport | `#L142048` |
| Young's Modulus / Poisson's Ratio | 条件项 | 仅 solid 材料且启用 Structure 模型 | `#L142058-#L142062` |
| Charge Number | **默认 0（中性）** | 仅 Electric Potential 启用时可用 | `#L142070` |

## 键值表：数据库、复制与编辑

| 键（操作/对话框） | 默认值或行为 | 口径、条件与约束 | 出处 |
|:---|:---|:---|:---|
| Fluent Database → Properties | 只读 | 系统数据库材料属性只读；Copy 把它复制到本地 Materials | `#L142092-#L142122` |
| Order Materials by | Name；Chemical Formula | 数据库材料排序方式 | `#L142092-#L142104` |
| Copy Case Material | Case Materials（本地 list）→ user-defined database | 把本地材料复制到自定义数据库 | `#L142236-#L142244` |
| New Material Name | 弹出对话框 | User-defined database Copy 遇本地重名时请用户给新 Name/Formula | `#L142308-#L142320` |
| Edit Material | 只含指定的 material properties；Change 应用改动 | 与 Create/Edit 的分工 | `#L143908-#L143922` |

## 未定项与边界

- 原文对材料属性函数（Polynomial、Piecewise-Linear 等）与反应动力学参数表、灰带模型表未给本页可统一汇总的默认值，本页只纳入明确的物性默认值与本地/全局数据库规则。
- 原文提到“数据库浏览时显示额外属性，复制到本地后仅显示当前模型相关属性”（`#L142072`、`#L142118`）；截图/列表未在正文逐项列出时不补猜。

## 相关

- [[Fluent模型列表-模型启用与互斥条件速查]]
- [[Fluent单元区条件-多孔介质与工作条件默认值速查]]
- [[Fluent多相模型对话框-默认值与适用条件速查]]
- [[Fluent离散相模型对话框-默认值与条件速查]]
- [[Fluent通用设置-求解器网格显示与单位默认值速查]]
- [[FluentOverset界面-创建与网格优先级设置流程]]
- [[Ansys Fluent User's Guide]]
