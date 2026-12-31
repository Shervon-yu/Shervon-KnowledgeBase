---
type: concept
title: Fluent内禀FSI-非协调界面仅支持流固界面
question: Fluent 内禀 FSI 是否支持非协调界面，流体-固体与固体-固体非协调界面分别是否可用，启用时要先创建网格界面还是先开结构模型？
description: 用户指南 §28.2.1（P-01 单点断言，L93948-L93986）：内禀 FSI 的流固界面支持非协调网格（固体侧表面可为四边形或三角形），但 solid-solid 非协调界面不支持，仅 fluid-solid 支持；启用顺序为读网格→创建 Mesh Interface→启用结构模型→在自动生成的界面壁面上设 Intrinsic FSI 边界与动网格设置。
aliases: [non-conformal interface intrinsic FSI, solid-solid interface, fluid-solid interface, 非协调界面, 流固界面]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §28.2
    lines: "#L93682-#L93991"
related:
  - "[[Fluent内禀FSI-完整设置流程]]"
  - "[[Fluent内禀FSI-限制与不支持功能速查]]"
  - "[[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]"
  - "[[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]"
  - "[[Fluent网格质量评价指标]]"
  - "[[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent内禀FSI-非协调界面仅支持流固界面

> 覆盖：《Ansys Fluent User's Guide》§28.2（#L93682-#L93991，含 §28.2.1 #L93948-#L93986）

## 定义

内禀 FSI 的流固界面常出现固体侧网格与流体侧网格不协调：FEA 网格质量要求通常不像 CFD 网格质量那样苛刻，因此在流固界面使用 non-conformal mesh 很常见。Fluent 在**单向与双向**内禀 FSI 中支持非协调界面，但**只支持流体-固体界面，不支持固体-固体非协调界面**（《Ansys Fluent User's Guide》§28.2.1，#L93950-#L93962）。

## 判据与支持范围

| 项目 | 规则 | 出处 |
|---|---|---|
| 流固非协调界面 | 支持，适用于单向与双向内禀 FSI | §28.2.1，#L93954 |
| 固体侧表面网格 | 假设可以是三维的四边形或三角形；Fluent 在非协调界面处计算相交面（intersection facets，即从另一表面压印并相交的面） | §28.2.1，#L93958 |
| 固-固非协调界面 | **不支持**；只支持 fluid-solid 界面 | §28.2.1，#L93962 |

## 启用步骤

原文给出的非协调界面内禀 FSI 流程（#L93964-#L93986）：

1. 把网格读入 Fluent 会话（#L93966）。
2. 创建网格界面：`Setup → Mesh Interfaces New...`（#L93968-#L93970）。
3. 启用结构模型：`Setup → Models → Structure Edit...`，选择适当的 intrinsic FSI 结构模型（Linear 或 Nonlinear）（#L93972-#L93976）。
4. 设置 intrinsic FSI 边界条件与动网格：`Setup → Boundary Conditions`、`Setup → Dynamic Mesh`，在作为创建网格界面的一部分而**自动生成的壁面**边界上定义 Intrinsic FSI 边界条件与动网格设置（#L93978-#L93984）。
5. 其余内禀 FSI 问题按 §28.2 正常设置（#L93986）。

## 适用范围与边界

- 支持前提：固体侧表面网格在 3D 下可视为四边形或三角形，且 Fluent 在非协调界面计算 intersection facets（#L93958）。
- 明确不支持 solid-solid 非协调界面（#L93962）。
- 本页仅限定“非协调界面”的额外规则与创建顺序；完整内禀 FSI 设置、壁面位移条件与运行见 [[Fluent内禀FSI-完整设置流程]]，一般限制见 [[Fluent内禀FSI-限制与不支持功能速查]]。

## 相关

- [[Fluent内禀FSI-完整设置流程]]：非协调流程第 5 步所引用的通常设置。
- [[Fluent内禀FSI-限制与不支持功能速查]]：网格更换、动网格、UDF 等限制。
- [[Fluent内禀FSI-结构模型写出case与data仅支持CFF]]：启用结构模型后的文件格式约束。
- [[Fluent内禀FSI-单向与双向耦合及稳态瞬态选择]]：哪些 FSI 路线属于内禀。
- [[Fluent网格质量评价指标]]：CFD 与 FEA 网格质量关注点差异背景。
- [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]]：extrinsic FSI 动网格对照。
- [[Ansys Fluent User's Guide]]：出处原书。
