---
type: concept
title: FluentCAD-FMDB命名规则
question: 创建 CAD Assemblies 时生成的 FMDB 中性文件，单文件与多文件导入时分别如何命名？
description: 依据 §7.1.1.1，FMDB 是 CAD 导入创建 CAD Assemblies 时生成的中性文件：单文件导入与源文件同名并存于同目录；多文件导入默认命名为 multiple.fmdb。
aliases: [FMDB文件命名, multiple.fmdb, Referenced FMDB]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.1.1.1
    lines: "#L20342-#L20356"
related: ["[[FluentCAD装配树-组件体层级与命名选择标签]]", "[[Fluent网格对象-优先级与重叠归属规则]]"]
supersedes: []
updated: 2026-12-31
---

# FluentCAD-FMDB命名规则

> 覆盖：《Ansys Fluent User's Guide》§7.1.1.1（`#L20342-#L20356`）

## 查询对象与口径

FMDB（`*.fmdb`）是 CAD 导入并创建 CAD Assemblies 时生成的 CAD 中性文件，用于快速再导入与更新。下表给出命名规则（`#L20350-#L20354`）：

| 导入情形 | FMDB 位置与命名 |
|:--|:--|
| 导入单个 CAD 文件 | 创建在源 CAD 文件所在文件夹，文件名与所导入文件相同 |
| 一次导入多个 CAD 文件 | 创建在源 CAD 文件所在文件夹，默认名为 `multiple.fmdb`（可另行指定） |

## 查取入口

- 在全局 CAD Assemblies 级菜单选 **Referenced FMDB**，可列出被引用的 FMDB 文件（`#L20356`）。

## 边界

- FMDB 仅在启用 Create CAD Assemblies 导入时生成；标签与 CAD 实体的路径引用见 [[FluentCAD装配树-组件体层级与命名选择标签]]。

## 相关

- [[FluentCAD装配树-组件体层级与命名选择标签]]
- [[Fluent网格对象-优先级与重叠归属规则]]
