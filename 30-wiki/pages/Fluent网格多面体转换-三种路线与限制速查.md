---
type: concept
title: Fluent网格多面体转换-三种路线与限制速查
question: Fluent 三种多面体转换路线分别不可用于哪些网格，转换后 extrude、skewness smoothing、swapping、hanging 自适应、PUMA、remesh、RBF smoothing、线弹性平滑、节点梯度法各如何？
description: 依据 §6.11：整域转换仅 3D 的 tet/wedge 且已含 poly 或带 hanging 不可；高偏斜路线只转超阈值 tet；hanging 可自动或手动；共同限制为禁 extrude/skewness smoothing/swapping、不可 hanging 自适应但可用 PUMA、RBF smoothing 可用、节点基梯度内存增加。
aliases: [polyhedral conversion limitations, PUMA, RBF smoothing, preserve-interior-zones, convert-hanging-nodes]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.11
    lines: "#L39758-#L39933"
related: ["[[Fluent网格转为多面体网格-三种转换与限制]]", "[[Fluent多面体网格-前置条件与单元数优势]]", "[[Fluent网格光滑与面交换-适用条件与默认参数]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格多面体转换-三种路线与限制速查

## 查询对象与口径

- 对象：§6.11.1–§6.11.3 的三条转换路线及 §6.11.1.1/§6.11.2.1/§6.11.3.1 的受限操作；结论均针对转换后的网格，除非另注。

## 路线适用范围

| 路线 | 适用 | 不可用/例外 |
|:---|:---|:---|
| 整域 Make Polyhedra | 仅 3D；网格只含 tetrahedral 和/或 wedge | 已含多面体单元；带 hanging nodes/edges（含 hanging adaption、CutCell、hexcore）；多边形 face zone 不参与（见拉伸限制） |
| 高偏斜 skewness cluster | 3D；只转超 cell equivolume skewness threshold 的 tetrahedral，其他单元跳过 | hanging nodes/edges 网格不转；但 CutCell/hexcore 过渡单元已转成 poly、不再有 hanging 时可转 |
| hanging nodes/edges | 3D；默认读入时自动转与 hanging nodes/edges 相邻单元；或手动 convert-hanging-nodes | 手动转换后不能再依赖 hanging 细化/粗化 |

## 转换后能力速查

| 能力/操作 | 状态 | 备注/出处 |
|:---|:---|:---|
| `extrude-face-zone-delta` / `extrude-face-zone-para` | 不可用 | `#L39852-#L39854` |
| skewness smoothing | 不可用 | 同上 |
| face swapping | 不可用（多面体本身不受 swapping 影响） | 同上 |
| hanging node 自适应 | 不可用 | 三条路线均不可用 |
| 非结构网格自适应 | 可用 **PUMA**（多面体默认） | `#L39858` |
| 动网格 remeshing | 全多面体不能 remesh；三路线 remesh 不会修改多面体 | `#L39860` |
| 动网格 smoothing | 可用；推荐 **radial basis function（RBF）smoothing** | `#L39860-#L39862` |
| linear elasticity smoothing | 不兼容 | 三条路线 |
| 节点基梯度法 | 内存显著增加（多面体节点/单元比可远高于 tet/hex） | `#L39866` |

## 选项与命令速查

| 项 | 作用/取值 |
|:---|:---|
| `mesh → polyhedra → options → preserve-interior-zones` | 转换前设置；提示输入字符串，只保留名称含该字符串的 type=interior manifold zones（默认全丢） |
| `mesh → polyhedra → convert-hanging-nodes` | 读入后手动转换 hanging 相邻单元 |
| 自动转换禁用 TUI | 3D 读入前可禁默认 hanging 自动转（原文命令名 OCR 不全，按控制台提示） |
| `mesh/reorder/reorder-domain` | 整域转换后新会话建议先手动重排再计算 |
| `parallel/partition/use-stored-partitions` | 当前会话迁移到新分区（先确认可用内存下使用量≤一半） |

## 未定项

- 原文整域转换的边界层保留询问、并行自动迁移选项名及读入自动转换禁用命令名 OCR 截断，本页只给语义与已可辨识的命令；具体拼写以软件控制台/原文 `#L39790`、`#L39838-#L39840`、`#L39904` 为准。

## 相关

- [[Fluent网格转为多面体网格-三种转换与限制]]
- [[Fluent多面体网格-前置条件与单元数优势]]
- [[Ansys Fluent User's Guide]]
