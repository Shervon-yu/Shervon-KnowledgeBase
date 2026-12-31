---
type: concept
title: Fluent网格转为多面体网格-三种转换与限制
question: 在 Fluent 求解模式中把网格转为多面体有哪三条路线，各自的操作步骤、适用网格、转换后哪些操作受限？
description: 依据 §6.11：整域仅 3D 的 tet/wedge 可转，已含 poly 或带 hanging 不可；高偏斜用 skewness cluster 局部转；hanging 自动或手动；转换后禁 extrude/skewness smoothing/swapping，可用 RBF smoothing，interior surfaces 默认丢失。
aliases: [Make Polyhedra, Converting the Mesh to a Polyhedral Mesh, 多面体转换, polyhedral conversion]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.11
    lines: "#L39758-#L39933"
related: ["[[Fluent多面体网格-前置条件与单元数优势]]", "[[Fluent网格多面体转换-三种路线与限制速查]]", "[[Fluent网格拓扑与网格类型选择]]", "[[Fluent网格检查-负体积零面积与右手系判据]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格转为多面体网格-三种转换与限制

## 目标与前提

目标：用 Fluent 求解器的 face-based 多面体表示改善网格、降低单元数（相对 tet/混合网格总单元数约 1/3～1/5），同时了解转换后的能力边界（`#L39760`）。前提：3D 网格（三条路线均只适用 3D 系列）；先做网格检查并另存 case；转换前确认后续仍需的自适应/动网格/后处理能力（`#L39762-#L39766`、`#L39846-#L39932`）。

## 三条路线与操作步骤

1. **整域转多面体（§6.11.1）**：适用于只含 tetrahedral 和/或 wedge 的 3D 网格；Domain 功能区 Mesh 组 → **Make Polyhedra**。Fluent 把每个非六面体单元分解为 dual 子体积（每个 dual 对应原单元一个节点），再绕原节点团聚；相邻六面体若与多面体共享面也被分解成多面体（总体尺寸保留、面数>6）；薄楔形边界层只在面内分解保留厚度；边界层纵横比高时会询问是否保留边界层单元（`#L39778-#L39818`）。
   - 需要保留 interior surfaces（type=interior 的 manifold zones）时，转换前设 TUI `mesh → polyhedra → options → preserve-interior-zones`，只保留名称含指定字符串的 interior surfaces（`#L39832-#L39836`）。
   - 并行：转换后新分区默认不激活（额外内存大），随 case 保存、新会话打开自动使用；建议随后手动 `mesh/reorder/reorder-domain`；若要在当前会话用新分区，确认可用内存下使用量不超过一半再用 `parallel/partition/use-stored-partitions` 迁移并重排（`#L39838-#L39840`）。
2. **高偏斜四面体转多面体（§6.11.2）**：用 skewness-based cluster approach 仅局部转换偏斜度超过 cell equivolume skewness threshold 的 tetrahedral 单元；算法评估高偏斜单元及其周围单元、选最符合团聚准则的边、合并共享该边的所有单元为一个多面体，数据插值到结果；其他单元跳过（`#L39870-#L39884`）。
3. **hanging nodes/edges 相邻单元转多面体（§6.11.3）**：默认读入 3D 网格时自动转换与 hanging nodes/edges 相邻的单元（保留总体尺寸、面数可能增加，有利 CutCell/hexcore 并避免 internal walls 错误）；可在读入前用 TUI 禁用自动转换。读入后手动：`mesh → polyhedra → convert-hanging-nodes`（如 hanging node adaption 后且确定不再细化/粗化）（`#L39904-#L39908`）。

## 完成判据与转换后能力检查

- 转换完成后网格已为多面体；新分区在新会话自动生效（或按上述步骤迁移+重排）。
- 若计划 skewness smoothing、swapping、面区拉伸、hanging 自适应、remesh 或 interior surfaces 后处理，必须在转换前调整方案（详见速查页）。
- 已含多面体单元、带 hanging nodes/edges（含 hanging adaption、CutCell、hexcore）的网格**不能整域转**（`#L39846-#L39850`）。

## 相关

- [[Fluent网格多面体转换-三种路线与限制速查]]
- [[Fluent多面体网格-前置条件与单元数优势]]
- [[Fluent网格拓扑与网格类型选择]]
- [[Ansys Fluent User's Guide]]
