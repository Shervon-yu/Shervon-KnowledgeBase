---
type: concept
title: Fluent网格拓扑与单元连接速查
question: Fluent 用户指南 §6.1 对可接受单元、多面体转换与面-节点连接编号分别列出了哪些拓扑约定？
description: 依据 §6.1.1–§6.1.2：可接受 tri/quad/tet/hex/wedge/pyramid/polyhedron 及悬挂节点单元，3D 默认转多面体；各单元以面-节点连接表编号，面按节点顺序区分朝向；本页给出拓扑清单与查表口径。
aliases: [Fluent mesh topologies, face-node connectivity, 单元连接编号, 网格拓扑速查]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.1.1–§6.1.2
    lines: "#L36794-#L36989"
related: ["[[Fluent网格拓扑与网格类型选择]]", "[[Fluent网格转为多面体网格-三种转换与限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格拓扑与单元连接速查

## 查询对象与口径

- 对象：§6.1.1 可接受单元示例与 §6.1.2 面-节点连接编号表；编号表中节点的排列顺序定义面法向（右手规则），用于读网格文件/编写转换工具。
- 单元类型：2D 为 tri、quad；3D 为 tet、hex、wedge、pyramid、polyhedron；结构网格可含 hanging nodes（`#L36778-#L36802`）。

## 键值表

| 拓扑对象 | 要点 | 出处 |
|:---|:---|:---|
| tri / quad | 2D 面单元；quad 可退化为 tri 用于边界层过渡 | `#L36794-#L36860` |
| tet | 4 三角面；由 4 节点定义，面-节点表按右手法向 | `#L36862-#L36875` |
| hex | 6 四边面；可含退化节点成 wedge/pyramid | `#L36876-#L36895` |
| wedge（棱柱） | 2 三角面+3 四边面；常用作边界层单元 | `#L36896-#L36910` |
| pyramid | 1 四边底面+4 三角侧面，作 tet/hex 过渡 | `#L36911-#L36925` |
| polyhedron | 任意多边形面围成；3D 默认在合适区域转换生成，面数可变 | `#L36926-#L36945` |
| hanging node | 边/面中间新增节点，无对应邻居时形成悬挂节点；转为多面体可消除部分兼容问题 | `#L36946-#L36989` |
| 面侧方向 | 面节点按外法向右手排列；内部面的两个单元各占一侧，该约定决定面方向 | `#L36862-#L36989` |

## 未定项

- 原文各表逐节点编号（如 hex 的 8 个角点、wedge 的 6 个节点、pyramid 的 5 个节点、polyhedron 面-节点变长表）为完整查表内容；本页不逐表复制，按原文表号查读。若需机器可读定义，以 `#L36862-#L36989` 原表为准，勿凭本页表推断编号。

## 相关

- [[Fluent网格拓扑与网格类型选择]]
- [[Fluent网格转为多面体网格-三种转换与限制]]
- [[Ansys Fluent User's Guide]]
