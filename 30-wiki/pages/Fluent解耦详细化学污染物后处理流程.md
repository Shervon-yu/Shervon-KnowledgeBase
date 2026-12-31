---
type: concept
title: Fluent解耦详细化学污染物后处理流程
question: 如何在稳态流场上用解耦详细化学（Decoupled Detailed Chemistry）模型后处理慢生成痕量污染物？
description: 稳态燃烧存盘后，在 Decoupled Detailed Chemistry 启用并导入 CHEMKIN 机理，选仅出现在新机理的污染物 species；建 pollutant-mixture，启 Species Transport 与 Stiff Chemistry Solver，关闭其余输运方程；设 ISAT（误差容差建议 1e-5）与入口污染物边界（多为 0），收敛后查质量分数。
aliases: [Decoupled Detailed Chemistry, 解耦详细化学, 污染物详细化学后处理]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §22.3
    lines: "#L76554-#L76599"
related: ["[[FluentNOx模型后处理流程]]", "[[Fluent碳烟模型启用与主燃烧耦合条件]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent解耦详细化学污染物后处理流程

> 覆盖：《Ansys Fluent User's Guide》§22.3（#L76554-#L76599）

## 定义

解耦详细化学污染物模型用于在**稳态流场**上用详细化学动力学机理后处理**生成缓慢、痕量**的污染物 species；理论见 Theory Guide 的 Decoupled Detailed Chemistry Model（《Ansys Fluent User's Guide》§22.3 #L76556）。入口：`Setup → Models → Species → Decoupled Detailed Chemistry Edit...`（#L76562）。

## 流程（P-02）

1. 用 Species Transport、Non-Premixed、Partially-Premixed 或 PDF Transport 模型算出稳态燃烧问题。**建议先保存 case 与 data**：设置解耦详细化学污染物模型后可能难以恢复原设置（#L76558）。
2. 打开 Decoupled Detailed Chemistry 对话框并启用 Decoupled Detailed Chemistry 选项。前提：已选 non-premixed 或 partially premixed 模型，或（用 species transport / PDF transport 时）已启用 reactions（#L76560）。
3. 点击 **Import CHEMKIN Mechanism...** 导入 CHEMKIN 格式的详细化学机理（在 Import CHEMKIN Format Mechanism 对话框浏览文件）；导入后对话框展开显示 species（#L76570）。
4. 选择 **Pollutant Species** 并点 Apply。规则见下节；Fluent 会创建名为 `pollutant-mixture` 的 mixture 材料，并启用 Species Transport 模型与 Stiff Chemistry Solver。除所选污染物 species 外，全部输运方程求解被禁用（#L76574）。
5. 点 **Integration Parameters...** 设置 ISAT 参数（如 ISAT Error Tolerance 与 Max. Storage）：**ISAT Error Tolerance 推荐 1e-5**；Max. Storage 应设为可用空闲 RAM 的较大份额（#L76580）。
6. 在流入口为所有污染物定义边界条件（通常为 0）：`Setup → Boundary Conditions`（#L76582-#L76584）。
7. 迭代到收敛：`Solution → Run Calculation`（#L76586-#L76590）。
8. 按常规方式用图形或文字报告查看污染物质量分数（#L76592）。
9. 需要时另存新的 case 与 data（#L76594-#L76596）。

## 判据与取舍规则

- 初始详细化学动力学机理（用于得到稳态解）中的 species 列入 **Original Species**；新导入详细机理中的 species 列入 **Pollutant Species**；**两套机理都有的 species 只列在 Original Species 下，不能作为 pollutant species**（#L76572）。
- Pollutant species 通常是缓慢生成（远离化学平衡）、质量分数极小的 species（#L76574）。
- 导入机理中既非原燃烧模型所有、又非选定污染物 species 的 species，按 cell 温度的**化学平衡**计算（#L76574）。
- 既未标为污染物、也不参与污染物 species 之间反应的 species 被消去；导入的 CHEMKIN 机理中不含任何污染物 species 的反应也被消去（#L76578）。

## 适用范围与边界

- 仅适用于稳态流场上的后处理型痕量污染物；瞬态或其他污染物路径见 [[FluentNOx模型后处理流程]]、[[Fluent碳烟模型启用与主燃烧耦合条件]]。
- 收敛判据与 ISAT 细节原文转引 Theory/UG 的 Using ISAT；本页不展开。

## 相关

- [[FluentNOx模型后处理流程]]
- [[Fluent碳烟模型启用与主燃烧耦合条件]]
- [[Ansys Fluent User's Guide]]
