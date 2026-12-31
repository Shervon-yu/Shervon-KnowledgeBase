---
type: concept
title: FluentVOF耦合水平集启用与网格自适应流程
question: Fluent 如何启用 Coupled Level Set + VOF，需注意哪些格式与 spurious current 修正选项，VOF 网格自适应用什么准则？
description: CLS+VOF 启用步骤、质量守恒与 spurious-current 修正（density/heaviside correction）、推荐 Geo-Reconstruct 与零通量水平集，及 Multiphase 自适应预定义准则。
aliases: ["Coupled Level Set", "CLS VOF", "VOF网格自适应"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.3.3
    lines: "#L86652-#L86678"
related: ["[[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]", "[[FluentVOF相设置与表面张力黏附]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVOF耦合水平集启用与网格自适应流程

> 覆盖：《Ansys Fluent User's Guide》（#L86652-#L86678）。页型：P-02 操作流程页。

## 目标与前提
已启用 VOF 模型；网格自适应需先初始化并已有可用流场。

## 有序步骤
按原文启用 CLS、选择修正选项，再配置 Multiphase 预定义准则。

### 耦合水平集 + VOF（§26.3.3，`#L86652-#L86674`）

启用步骤：Multiphase Model 对话框 → Models 标签启用 Volume of Fluid → 在 **Hybrid Models** 组启用 **Coupled Level Set + VOF**（`#L86654-#L86662`）。

- 该耦合用于同时缓解 VOF 界面追踪法与水平集法各自的局限（`#L86652`）。
- 可选的表面张力修正：若表面张力在动量方程中引发寄生电流（spurious currents），用 TUI `/define/models/multiphase/coupled-level-set` 选用把力向界面单元中较重相偏置的修正公式，选项为 `none`（默认）、`density-correction`、`heaviside-correction`（`#L86664`）。
- **推荐格式**：使用 Coupled Level Set + VOF 时推荐 **geo-reconstruct**（`#L86670`）。
- 边界条件默认水平集函数零通量；由于每个时间步都做几何重初始化，边界条件对结果无显著影响（`#L86674`）。

### VOF 的网格自适应（§26.3.4，`#L86678`）

可按相体积分数加密/粗化网格；在 Manual/Automatic Mesh Adaption 对话框中用 **Predefined Criteria** 下拉列表定义设置：`Multiphase...` 子菜单提供标准 VOF 算例以及使用 VOF-to-DPM 转换机制的简单或复杂算例选项。

## 完成判据与注意
注意 spurious current 修正、界面压缩性与网格细化后的稳定性。

## 相关
- [[FluentVOF模型-稳态伪瞬态与耦合水平集设置]]
- [[FluentVOF相设置与表面张力黏附]]
- [[Ansys Fluent User's Guide]]
