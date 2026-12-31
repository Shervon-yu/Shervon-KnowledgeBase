---
type: concept
title: Fluent伴随求解-停止判据与残差诊断
question: Fluent 伴随求解各方程的默认收敛判据是多少，Adjoint Residual Monitors 对话框有哪些监控设置？
description: 依据用户指南 §48.2.3.3，列出 Adjoint Residual Monitors 的入口、监控设置与各方程默认收敛判据（含 Adjoint k 行 OCR 缺失说明）。
aliases: [adjoint residual monitors, adjoint convergence criteria, 伴随残差判据]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.3.3
    lines: "#L129977-#L130016"
related: ["[[Fluent伴随残差诊断-不收敛原因与命令]]", "[[Fluent伴随求解-稳定化方案]]", "[[Fluent伴随求解器-离散伴随原理]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-停止判据与残差诊断

> 覆盖：《Ansys Fluent User's Guide》§48.2.3.3 Working with Adjoint Residual Monitors（`#L129977-#L130016`）；不收敛原因与命令见 [[Fluent伴随残差诊断-不收敛原因与命令]]。

## 查询对象与口径

Adjoint Residual Monitors 对话框（Design → Gradient-Based → Monitors...）同时给出监控显示设置与各方程收敛判据（`#L129979-#L129981`）；判据满足是梯度优化器停止条件之一（`#L131534-#L131542`）。默认值取自 2024 R2 手册示例框，OCR 错位处已标注。

## 键值表

| 键 | 值/含义 |
|:--|:--|
| Print to Console | 控制台打印残差 |
| Plot | 在图形窗口绘制伴随残差 |
| Iterations to Plot | 默认 1000 |
| Check Convergence | 逐方程启用/停用收敛检查 |
| Criteria（Adjoint continuity） | 1e-05 |
| Criteria（Adjoint velocity） | 1e-05 |
| Criteria（Adjoint local flow rate） | 0.001 |
| Criteria（Adjoint energy） | 0.001 |
| Criteria（Adjoint k） | 原表该行判据 OCR 缺失，未采信（`#L129985-#L129998`） |
| Criteria（Adjoint omega） | 0.001 |
| Criteria（Adjoint species-n，如 h2o、o2） | 0.001 |
| Criteria（Adjoint uds-n，如 uds-0） | 0.001 |

## 未定项与例外

- 可在对话框中按方程启用/停用并修改；点 OK/Apply 确认，Plot 将已有伴随残差画到图形窗口（`#L130006-#L130014`）。
- Adjoint k 的默认数值在 md 表格中错位/缺失，页面不补猜；使用前请在当前版本对话框中核对。

## 相关

- [[Fluent伴随残差诊断-不收敛原因与命令]]：残差不下沉时的原因分支与三条诊断命令。
- [[Fluent伴随求解-稳定化方案]]：耗散/残差最小化切换时机。
- [[Fluent梯度优化器-设计迭代与步长策略]]：观测量收敛判据（另一套停止条件）。
