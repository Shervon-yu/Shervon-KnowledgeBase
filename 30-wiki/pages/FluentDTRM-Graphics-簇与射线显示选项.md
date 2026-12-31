---
type: concept
title: FluentDTRM-Graphics-簇与射线显示选项
question: DTRM Graphics 对话框里各显示控件与参数分别对应什么行为，怎样显示表面/体簇、从指定表面簇发出的射线并叠加网格？
description: 依据 §16.3.10.4，按控件查 DTRM Graphics：Display Type=Cluster 配 Cluster Type=Surface/Volume 显表面或体簇；Display All Clusters 默认勾选；取消后按 Nearest Point 或鼠标取点只显最近簇；Ray 用 Theta/Phi Divisions 显指定表面簇射线；Draw Mesh 叠加网格。
aliases: [DTRM Graphics, Displaying Rays and Clusters for the DTRM, DTRM 射线显示, Draw Mesh DTRM]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.10.4 Displaying Rays and Clusters for the DTRM
    lines: "#L65868-#L65900"
related:
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
  - "[[FluentDTRM辐射通量平衡的充分射线条件]]"
  - "[[Fluent辐射后处理-变量类别与符号约定]]"
supersedes: []
updated: 2026-12-31
---

# FluentDTRM-Graphics-簇与射线显示选项

## 查询对象与口径

查询 §16.3.10.4 的 DTRM 显示控件：入口 `Results → Model Specific → DTRM Graphics...`（`#L65872`），DTRM 模型下可显示**表面簇**、**体簇**以及从特定表面簇发出的**射线**（`#L65870`）。对话框示意见图 16.45（`#L65874`）。键为控件/参数名，值为可选值或写法及其显示行为，口径限 DTRM 的图形显示（不是求解设置）。

## 键值表

| 键（控件/参数） | 可选值 / 写法 | 对应行为 / 含义 | 出处 |
|:---|:---|:---|:---|
| Display Type | Cluster | 进入簇显示；配合 Cluster Type 选择显示表面簇或体簇 | `#L65880` |
| Cluster Type | Surface / Volume | Surface 显示表面簇；Volume 显示体簇 | `#L65880` |
| Display All Clusters | 勾选（默认）/ 取消 | 勾选时 Display 显示全部表面簇或体簇；取消后只显示离指定点最近的簇 | `#L65882-#L65888` |
| Nearest Point | 坐标值（取消 Display All Clusters 后可用） | 只显示离该点最近的簇 | `#L65884` |
| Select Point With Mouse + 图形窗口右键 | 鼠标取点 | 以右键点的位置替代输入 Nearest Point 坐标，只显示最近簇 | `#L65886-#L65888` |
| Display Type | Ray | 显示从离指定点最近的表面簇发出的射线 | `#L65892` |
| Ray Parameters：Theta Divisions、Phi Divisions | 整数细分值 | 设定射线显示的角度划分数；设好后点 Display | `#L65892` |
| Draw Mesh | 勾选 / 不勾选 | 勾选后自动弹出 Mesh Display 对话框；设好网格显示参数，再在 DTRM Graphics 点 Display，网格即与射线/簇一起显示 | `#L65900` |

## 未定项与边界

- **未定项**：原文未给出 Theta Divisions、Phi Divisions 的默认数值或取值范围；也未列出 Draw Mesh 的具体对话框参数（转由 Mesh Display 对话框给定，`#L65900`）。
- 射线的 Theta/Phi 细分只用于**图形显示**；DTRM 求解所用射线设置见 §16.3.4（`#L65892`），不要混用。
- 图 16.46 为 Ray Display 显示示例（`#L65894`）；对复杂三维几何可用入口、出口位置等作空间参照（`#L65900`）。

## 相关

- [[Fluent辐射模型-启用入口与六种可选模型]]
- [[FluentDTRM辐射通量平衡的充分射线条件]]
- [[Fluent辐射后处理-变量类别与符号约定]]
