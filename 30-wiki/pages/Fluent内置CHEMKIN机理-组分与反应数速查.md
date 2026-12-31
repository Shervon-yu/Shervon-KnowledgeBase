---
type: concept
title: Fluent内置CHEMKIN机理-组分与反应数速查
question: Fluent 自带的 grimech30_50spec、Propane-NOx_highT、H2_mech 与 H2_NOx_mech 机理各有多少物种和基元反应？
description: 依据 §19.1.1.3：grimech30_50spec 为 50 物种（GRI-Mech 3.0 的 53 种中去除 Ar、C3H8、C3H7）；Propane-NOx_highT 为 37 物种、211 反应；H2_mech 为 9 物种、21 反应；H2_NOx_mech 为 21 物种、105 反应。
aliases: [grimech30_50spec, Propane-NOx_highT, H2_mech, H2_NOx_mech]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69322-#L71788"
  - book: Ansys Fluent User's Guide
    section: §19.1
    lines: "#L69815-#L69849"
related: ["[[FluentCHEMKIN导入-物性方法自动设置速查]]", "[[Fluent湍流-化学相互作用模型选型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent内置CHEMKIN机理-组分与反应数速查

> 覆盖：《Ansys Fluent User's Guide》§19.1（#L69322-#L71788）

## 查询对象与口径

Fluent 安装自带的四个 CHEMKIN 机理示例；物种数/反应数以手册 §19.1.1.3 列表为准（`#L69815-#L69849`）。

## 键值表

| 机理名称 | 物种数 | 基元反应数 | 备注 |
|:--|--:|--:|:--|
| **grimech30_50spec** | 50 | — | 由 GRI-Mech 3.0 的 53 种物种删除 Ar、C3H8、C3H7 得到（`#L69825-#L69829`） |
| **Propane-NOx_highT** | 37 | 211 | 手册称 elementary reactions（`#L69839-#L69845`） |
| **H2_mech** | 9 | 21 | 手册称 reactions（`#L69845-#L69847`） |
| **H2_NOx_mech** | 21 | 105 | 手册称 elementary reactions（`#L69847-#L69849`） |

## 例外与未定项

- grimech30_50spec 的反应数手册本段未列出，不填入推测值；以安装目录机理文件为准。

## 相关

- [[FluentCHEMKIN导入-物性方法自动设置速查]]：导入后的自动物性方法。
- [[Fluent湍流-化学相互作用模型选型]]：机理复杂度与 TCI 选择。
- [[Ansys Fluent User's Guide]]：原书来源。
