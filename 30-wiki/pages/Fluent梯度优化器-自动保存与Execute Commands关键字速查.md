---
type: concept
title: Fluent梯度优化器-自动保存与Execute Commands关键字速查
question: Fluent 梯度优化器自动保存哪些文件、命名规则是什么，Execute Commands 的 When 下拉与 ;@ 关键字各有哪些取值？
description: 依据用户指南 §48.2.6，用键值表列出 Autosave 四类文件的命名与保留规则，以及 Execute Commands 的两个 When 时点与十个 ;@ 关键字（附 ;@after-flow 示例）。
aliases: [optimizer autosave file names, execute commands keywords, adjoint optimizer files]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.6
    lines: "#L131654-#L131684"
related: ["[[Fluent梯度优化器-设置与运行流程]]", "[[Fluent梯度优化器-停止判据与继续方式]]", "[[Fluent梯度优化器-设计迭代与步长策略]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent梯度优化器-自动保存与Execute Commands关键字速查

> 覆盖：《Ansys Fluent User's Guide》§48.2.6（`#L131654-#L131684`）。

## 查询对象与口径

Autosave... 对话框（Optimizer 对话框内）在伴随设计计算之后、变形之前保存文件；文件名以 File Name 根名 `<auto_name>` 为前缀，迭代号 `des_iter` 为三位、优化 ID `optimization_id` 为两位；扩展名自动添加（`#L131654-#L131684`）。

## 键值表：自动保存文件

| 键 | 值/规则 |
|:--|:--|
| Every (Design Iterations) | 保存频率；Max. Files Retained 超限时覆盖最早文件 |
| `<auto_name>-design-<des_iter>.cas.h5` / `.dat.h5` | 每设计迭代（可选）保存的 case/data |
| `<auto_name>-id-<optimization_id>.sens` | 仅当多个工况/目标时生成对应优化 ID 的灵敏度文件 |
| `<auto_name>-design-optimal.cas.h5` / `.dat.h5` | 开启 Save During the Optimization 时维护的最优 case/data（恢复用） |
| `<auto_name>-id-<optimization_id>-optimal.sens` | 最优灵敏度文件（同上，仅多工况/多目标） |
| `<auto_name>-design-<des_iter>.stl` | 仅三维、开启 Export STL Files 时每设计迭代导出的 STL |

## 键值表：Execute Commands 时点与关键字

| 键 | 值/含义 |
|:--|:--|
| When = Adjoint Iteration | 每次伴随推进步之前立即执行 |
| When = Design Iteration | 设计计算后、动画录前（两者都在变形之前）执行 |
| `;@before-optimization` / `;@after-optimization` | 优化开始前 / 结束后 |
| `;@before-flow` / `;@after-flow` | 流动求解前 / 后（示例：`adjoint/observable/write yes out/adjointobs.monset ;@after-flow`） |
| `;@before-adjoint` / `;@after-adjoint` | 伴随求解前 / 后 |
| `;@before-design-calculation` / `;@after-design-calculation` | 设计计算前 / 后 |
| `;@before-modify` / `;@after-modify` | 设计修改前 / 后 |

## 未定项与例外

- 关键字须精确书写，建议命令与 `;@` 之间留空格；若命令改动了伴随/优化器设置，可能出现意外行为（`#L131654-#L131684`）。
- Save During the Optimization 只有在关闭 adaptive-step-size 时才可禁用；移动最优文件须一并移动并重设 File Name（`#L131654-#L131684`）。
- 自动保存与恢复流程的关系见 [[Fluent梯度优化器-停止判据与继续方式]]。

## 相关

- [[Fluent梯度优化器-设置与运行流程]]：Autosave 与 Execute Commands 入口。
- [[Fluent梯度优化器-停止判据与继续方式]]：最优文件在继续/恢复中的作用。
- [[Fluent梯度优化器-设计迭代与步长策略]]：adaptive/line-search 对最优文件的依赖。
