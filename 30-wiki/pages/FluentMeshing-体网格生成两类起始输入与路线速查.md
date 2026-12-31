---
type: concept
title: FluentMeshing-体网格生成两类起始输入与路线速查
question: Fluent Meshing 从已有边界网格或从 faceted geometry（CAD/.tgf）出发，分别走哪条体网格生成路线，生成后如何进入求解模式？
description: 依据 §1.1：已有边界网格可经 File→Import 或独立 grid filter 导入后生成四面体/hexcore/混合体网格；faceted geometry 需先对象 wrap/sew 成共形表面网格再生成，或用 CutCell 直接生成六面体主导网格；完成后切求解模式。
aliases: [Meshing Approach, 体网格生成路线, faceted geometry, 边界网格路线, CutCell 路线]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.1
    lines: "#L9644-#L9655"
related: ["[[FluentMeshing-网格模式能力与适用网格速查]]", "[[Fluent对象表面网格-两条建网工作流]]", "[[Fluent网格拓扑与网格类型选择]]", "[[Fluent网格与求解模式切换流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMeshing-体网格生成两类起始输入与路线速查

> 覆盖：《Ansys Fluent User's Guide》§1.1 Meshing Approach（#L9644-#L9655）。页型：P-04 查表页。

## 查询对象与口径

- **键**：进入 Fluent Meshing 时的起始输入形态（已有边界网格，或基于 meshing objects 的 faceted geometry）。
- **值**：§1.1 原文给出的体网格生成路线、该路线的前置处理及导入入口。
- **口径**：2024 R2；本节只给出两类 principal approaches 及其替代路线，不给出各路线在精度、规模或耗时上的比较。原文未点名的具体菜单项、独立 grid filter 名与 CutCell 参数不在本页补写。

## 键值表

| 起始输入（键） | 对应路线（值） | 前置处理与入口 | 出处 |
|:---|:---|:---|:---|
| **已有边界网格**（来自 Ansys Meshing 或第三方网格生成包） | 由现有边界网格生成四面体、hexcore 或混合体网格 | 通过 `File → Import` 子菜单的相应项（或相关文本命令）导入，或用相应的独立 grid filter 转换后使用 | #L9648 |
| **faceted geometry**（CAD 或 Ansys Meshing 的 `.tgf` 格式），基于 meshing objects——主路线 | 先生成共形连接的表面网格，再生成四面体、hexcore 或混合体网格 | 在生成体网格前，用 object wrapping 与 sewing 操作创建 conformally connected surface mesh | #L9650 |
| **faceted geometry**（CAD 或 Ansys Meshing 的 `.tgf` 格式），基于 meshing objects——替代路线 | 用 **CutCell mesher** 直接生成六面体主导（hex-dominant）体网格 | 原文以 “alternatively” 给出：直接在 faceted geometry 上由 CutCell 建 hex-dominant 体网格，不走前一行先 wrap/sew 出共形表面网格再生成体网格的路线 | #L9650 |

## 完成后的模式转移与边界

- **转入求解模式**：网格生成完成后，可用 Mode 工具栏或 `switch-to-solution-mode` 命令把网格转到 solution mode；边界条件设置、流体物性定义、执行求解以及查看与后处理均在 solution mode 中进行（#L9652）。
- **入口未定项**：§1.1 只说从 `File → Import` 子菜单“相应项”或“相应独立 grid filter”导入边界网格，没有列出具体滤器名或各 CAD/CAE 包对应菜单；本页不补猜。
- **路线归属**：CutCell 原文定位为 faceted geometry 路线的替代方案（#L9650），不是对已有边界网格路线的替代。

## 相关

- [[FluentMeshing-网格模式能力与适用网格速查]]：§1.2 列出的各网格模式能力、算法与适用网格类型。
- [[Fluent对象表面网格-两条建网工作流]]：object-based surface meshing 的 Wrapper 与 Join/Intersect 两条工作流。
- [[Fluent网格拓扑与网格类型选择]]：Fluent 接受的单元形状与网格类型选择权衡。
- [[Fluent网格与求解模式切换流程]]：从网格模式转入求解模式的操作步骤与进程前提。
- [[Ansys Fluent User's Guide]]：§1.1 原文。
