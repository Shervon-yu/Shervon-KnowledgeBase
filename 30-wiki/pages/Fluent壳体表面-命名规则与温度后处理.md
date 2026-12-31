---
type: concept
title: Fluent壳体表面-命名规则与温度后处理
question: 壳导热启用后自动生成的 shell surfaces 如何命名，各壳表面上 Static Temperature 与 Wall Temperature 分别代表什么？
description: 依据 §16.2.5.7，壳表面默认名为 <wall_name>-<c0>:<c1>，c0 为靠壁面一侧层序号、c1 为另一侧层序号；边界壁最外层用 external、双面壁最外层用 shadow 邻接介质名；壳面上 Static Temperature 取 c0 侧单元温度，Wall Temperature 取界面自身温度。
aliases: [shell surface 命名, 壳表面后处理, Bwall-3:external, 2Swall-4:air, 壳体温度提取]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.5.7 Postprocessing Shells
    lines: "#L64625-#L64689"
related:
  - "[[Fluent壳体导热-启用与层物理处理]]"
  - "[[Fluent壳体导热-限制条件速查]]"
  - "[[Fluent导热与对流传热求解设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent壳体表面-命名规则与温度后处理

## 查询对象与口径

壳导热后处理时，Fluent 在**相邻层的界面**以及**最远离壁面的层表面**创建 shell surfaces；壳区侧面和层内部不创建。壳表面可在 Contours、Surface Report Definition、Solution XY Plot 等对话框的 Surfaces 列表中像 wall/shadow 一样选择，显示时与所属壁面重合（§16.2.5.7，`#L64627-#L64631`）。

## 命名表

默认命名 `<wall_name>-<c0>:<c1>`：`<c0>` 为界面 c0 侧层序号（靠壁面一侧），`<c1>` 为 c1 侧层序号（远离壁面一侧）；最远离壁面的层表面没有 c1 侧层，故边界壁 `<c1>` 取 `external`，双面壁 `<c1>` 取 shadow wall 邻接的流体/固体名称（`#L64633-#L64639`）。名称可重命名（`#L64641`）。

| 示例（图 16.12 边界壁 Bwall，3 层） | 含义 | 出处 |
|:---|:---|:---|
| `Bwall-1:2` | Layer 1 与 Layer 2 的界面 | `#L64645-#L64665` |
| `Bwall-2:3` | Layer 2 与 Layer 3 的界面（按命名规则读出的中间界面） | `#L64633-#L64639` |
| `Bwall-3:external` | 最远离壁面的层表面（Layer 3 外侧） | `#L64645-#L64666` |
| `2Swall-4:air`（图 16.13 双面壁 2Swall，4 层，另一侧 air） | Layer 4 与 shadow wall 的界面 | `#L64654-#L64670` |
| `2Swall-shadow` | shadow wall 本身 | `#L64672` |

## 两类温度值的含义

- `Static Temperature`：界面 **c0 侧单元**的温度；`Wall Temperature`：**表面自身**的温度（`#L64658`）。
- 示例：`Bwall` 的二者分别给出邻接 Bwall 的流体单元温度与 Bwall 表面温度；`Bwall-1:2` 给出 Layer 1 单元温度与 Layer 1–2 界面温度；`Bwall-3:external` 给出 Layer 3 单元温度与最外层表面温度（`#L64662-#L64666`）；`2Swall-4:air` 给出 Layer 4 单元温度与 Layer 4–shadow wall 界面温度，`2Swall-shadow` 给出邻接 shadow wall 的 air 单元温度与 shadow wall 温度（`#L64670-#L64672`）。

## 后处理注意

- 后处理壳相关表面时**不要启用 Node Values**：各层在边缘共享节点，节点平均会出错（`#L64678`）。
- 壳表面不支持在 Ansys CFD-Post 中后处理（`#L64680`）。
- 壳表面可使用 Boundary Values 选项显示云图；此时 Wall Temperature 与 Static Temperature 的取值相同（`#L64682`）；Surface report definitions 与 XY Plot 与其他表面一样按 boundary values 处理（`#L64684-#L64688`）。

## 相关

- [[Fluent壳体导热-启用与层物理处理]]
- [[Fluent壳体导热-限制条件速查]]
- [[Fluent导热与对流传热求解设置流程]]
