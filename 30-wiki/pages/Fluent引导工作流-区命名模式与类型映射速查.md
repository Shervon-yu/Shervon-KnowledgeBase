---
type: concept
title: Fluent引导工作流-区命名模式与类型映射速查
question: Fluent 引导工作流按哪些区命名模式把标签和区自动映射为何种 Fluent 区类型，冲突时及命名上有哪些禁忌？
description: 依据 §2.1：默认启用按名称模式改变 Fluent 区类型；本表列 16 条边界模式→区类型、内部区/流体区规则（*internal*、*interior*、wall、fluid/enclosure/air）、multiple-types 冲突与命名禁忌。
aliases: [引导工作流区命名, 边界命名模式, multiple-types, velocity-inlet, 命名禁忌, origin-前缀]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.1
    lines: "#L11588-#L11657"
related: ["[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent引导工作流-zone按包围盒而非名称识别]]", "[[Fluent引导工作流-旧版journal与wft模板的兼容界限]]", "[[Fluent引导工作流-任务状态图标与含义速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-区命名模式与类型映射速查

> 覆盖：《Ansys Fluent User's Guide》§2.1 Prerequisites for the Fluent Guided Workflows（#L11588-#L11657）。页型：P-04 查表页。

## 查询对象与口径

- **键**：边界、内部区、流体区的名称/标签中出现的命名模式（含 `*` 通配符的字符串或关键字）。
- **值**：引导工作流自动赋予的 Fluent 区类型（velocity-inlet、wall、fluid region 等）。
- **生效条件**：依据名称模式改变 Fluent 边界类型由一个**默认启用**的高级选项控制；启用时这些模式与类型作用于所有区（#L11596）。
- 本表照录 §2.1 列出的典型命名约定（#L11596）；版本为 2024 R2。

## 键值表

### 边界区名称模式 → 边界类型

| 名称模式（键） | Fluent 区类型（值） | 出处 |
|:---|:---|:---|
| `*inlet*` | velocity-inlet | #L11598 |
| `*outlet*` | pressure-outlet | #L11600 |
| `*symmetry*` | symmetry | #L11602 |
| `*far*field*` | pressure-far-field | #L11604 |
| `*mass*inlet*` | mass-flow-inlet | #L11606 |
| `*press*inlet*` | pressure-inlet | #L11608 |
| `*mass*outlet*` | mass-flow-outlet | #L11610 |
| `*outflow*` | outflow | #L11612 |
| `*inlet*vent*` | inlet-vent | #L11614 |
| `*outlet*vent*` | outlet-vent | #L11616 |
| `*intake*fan*` | intake-fan | #L11618 |
| `*exh*fan*` | exhaust-fan | #L11620 |
| `*fan*` | fan | #L11622 |
| `*porous*jump*` | porous-jump | #L11624 |
| `*radiator*` | radiator | #L11626 |
| `*overset*` | overset | #L11630 |

### 内部区与流体区命名规则

| 名称模式（键） | 映射结果（值） | 出处 |
|:---|:---|:---|
| `*internal*` 或 `*interior*` | internal zone | #L11642 |
| `wall` | wall zone | #L11644 |
| `fluid`，或以 `enclosure`、`air` 为前缀 | fluid region（流体区） | #L11646 |

### 冲突与命名禁忌

| 情形/规则 | 行为或要求 | 出处 |
|:---|:---|:---|
| 标签（label）内含有边界类型互相冲突的区 | Fluent 自动把边界类型 `multiple-types` 赋给该标签 | #L11634 |
| 名称中出现 `wrap` | 仅来自 SCDM/Discovery 的 shrink-wrapped bodies 应含该字符串；普通 selections 不应含 `wrap` | #L11638 |
| 在**文件名**或模型中的 **bodies/parts 名称**中使用上述名称约定 | 不推荐：边界名称约定默认会自动赋对应 Fluent 区类型 | #L11648 |
| 在**边界名称**中使用 `fluid` 或 `enclosure` | 不推荐：它们默认用于识别 body 上的流体区 | #L11648 |
| 使用名称 `unknown` | 应避免使用 | #L11648 |
| 几何区（geometry zone）前缀 | 不再使用 `geom-`，现改用 `origin-` 前缀 | #L11654 |
| 几何标签（geometry label）前缀 | 不再使用 `object` 前缀 | #L11656 |

## 例外与未定项

- **未定项（不推断）**：一个名称同时匹配多条模式时的优先级/消解顺序（如 `*mass*inlet*` 同时含 `inlet`/`outlet` 词样）原文未说明；模式匹配是否区分大小写、`*` 的确切 glob 语义，以及 `fluid` 的匹配位置（精确或子串）原文未展开。
- `multiple-types` 规则只针对“标签内含已有不同边界类型的区”（#L11634）；它不是对命名模式优先级的规定。
- 上文未列的命名模式，以及几何区（geometry zone）是否也参与同一自动类型映射，原文未作说明。
- 工作流对 CAD 的前提（Force Share 验证/连接共享面，#L11590）及 DM Named Selections、SCDM groups 仅作用于面并作为 labels 出现、建议用于开口周围面和局部加密区（#L11594）属于几何准备前提，不是本表名称→类型映射键，故未并入键值表。

## 相关

- [[Fluent引导工作流-可重复添加的任务]]：名称自动映射发生在引导工作流任务链中，添加任务的可用性见该页。
- [[Fluent引导工作流-zone按包围盒而非名称识别]]：名称可被自定义 journal/上游任务改变，工作流识别 zone 位置还依赖包围盒。
- [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]：2020 R1 之前引用了旧 zone 名称的 journal/.wft 可能因名称与列表变化而失效。
- [[Fluent引导工作流-任务状态图标与含义速查]]：名称映射等设置出问题时，任务树状态图标与错误查看入口。
- [[Ansys Fluent User's Guide]]：出处。
