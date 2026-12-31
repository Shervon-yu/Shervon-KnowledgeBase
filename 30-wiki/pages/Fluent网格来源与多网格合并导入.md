---
type: concept
title: Fluent网格来源与多网格合并导入
question: Fluent 可从哪些来源导入网格，多块网格有哪三种读入/合并方式，悬挂节点与表面网格如何读入？
description: 依据用户指南 §6.3：来源含 Ansys Meshing、Fluent Meshing（Meshing/Solution 模式）、GAMBIT、CGNS/NASTRAN/CFX/FIDAP 等；多块网格可用 TUI 合并、All-in-One 或合并独立网格；带悬挂节点/边时 3D 自动转多面体，另有 fe2ram 过滤与表面网格读入。
aliases: [Mesh Sources, 多块网格合并, merge meshes, Fluent网格导入, fe2ram]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.3
    lines: "#L37189-#L37532"
related: ["[[Fluent网格拓扑与网格类型选择]]", "[[Fluent网格检查-负体积零面积与右手系判据]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格来源与多网格合并导入

## 查询对象与口径

- 对象：§6.3 网格来源及读入/合并路径。网格文件格式决定用哪条读入命令；多块网格可先在外部合并也可在 Fluent 内合并。

## 来源 × 通道速查

| 来源/主题 | 通道与要求 | 出处 |
|:---|:---|:---|
| Ansys Meshing / Workbench | 由 Workbench 搭建系统生成后直接传输到 Fluent；也可导出网格文件读入 | `#L37191-#L37210` |
| Fluent Meshing | 在 Meshing 模式生成/修改；可在同一会话切回 Solution 模式求解；也可读入网格文件 | `#L37211-#L37245` |
| GAMBIT | 导出 GAMBIT/FLUENT 网格格式后读入 | `#L37246-#L37265` |
| 其他格式 | CGNS、NASTRAN、CFX、FIDAP、IDEAS/Universal、STL 等按特定过滤器读入；NASTRAN 经 fe2ram 转换；格式细节查各节 | `#L37266-#L37375` |
| 悬挂节点/边 | 3D 读入时相邻单元默认自动转多面体以处理 hanging nodes/edges；也可手动 convert-hanging-nodes | `#L37345-#L37375` |
| 多块网格方式一 | TUI 命令合并：`mesh/merge` 选择要合并的网格文件，在当前 session 合并；文件需已读入或按提示选择 | `#L37400-#L37430` |
| 多块网格方式二 | All-in-One：在 Meshing 中把多个部件组装输出为单个含多 cell zone 的网格 | `#L37431-#L37465` |
| 多块网格方式三 | 合并独立网格：读入一个后在 Domain→Mesh→Combine/或 TUI 读入并追加其他网格；各块分别建好后合并，合并时注意单位与界面共形 | `#L37466-#L37503` |
| 表面网格 | Surface Mesh 读入用于表面网格操作/准备；读入后在 Solution 仍缺体网格时不能求解 | `#L37505-#L37531` |

## 查用要点

- 合并多块网格前确保各块长度单位一致（Fluent 读入按米）；合并后相接界面须共形（节点重合）或建成非共形 interface，否则出现重叠/泄漏。
- 含悬挂节点的自适应读入设置见 §6.3.9；转换后可减少内部面数但会改单元拓扑。

## 边界

- 各格式的命令参数与限制表属原文 §6.3 细分内容；本页只给路径口径，不逐条抄录文件扩展名/过滤器选项。
- 网格检查与负体积/右手系修复见 [[Fluent网格检查-负体积零面积与右手系判据]]。

## 相关

- [[Fluent网格拓扑与网格类型选择]]
- [[Fluent网格检查-负体积零面积与右手系判据]]
- [[Ansys Fluent User's Guide]]
