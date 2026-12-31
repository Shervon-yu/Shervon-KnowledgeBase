---
type: concept
title: Fluent电池-后处理变量-P2D膨胀与热滥用速查
question: Fluent MSMD 电池后处理中 Newman P2D 的电解液/颗粒锂浓度、电势与膨胀应力变量有哪些？热滥用单方程与四方程模型各提供哪些变量，内部短路热源何时出现？
description: MSMD 下 P2D 专属变量：Newman P2D 的 Average ce in Cathode/Separator/Anode、Average cs in Cathode/Anode、Average phis in Cathode/Anode/electrolyte、Average phi_s-phi_e at anode-separator interface。
aliases: [Newman P2D variables, Thermal-Abuse Heat Source, Abuse alpha, Csei, Cpe, Cne, Ce, swelling variables]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L98558-#L98637"
related: ["[[Fluent电池-后处理变量-MSMD核心场与热源速查]]", "[[Fluent电池-热滥用四方程模型与材料数据库]]", "[[FluentNewmanP2D模型-膨胀与电极层取向设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-后处理变量-P2D膨胀与热滥用速查

> 覆盖：§31.2.9 中 MSMD 下的 Newman P2D、膨胀与热滥用变量（#L98558-#L98618）

## Newman P2D 与膨胀变量（仅 Newman's P2D 模型）

| 分组 | 变量 | 出处 |
|:---|:---|:---:|
| 电解液平均锂浓度 | Newman P2D: Average ce in Cathode；Average ce in Separator；Average ce in Anode | #L98558-#L98562 |
| 颗粒平均锂浓度 | Newman P2D: Average cs in Cathode；Average cs in Anode | #L98564-#L98566 |
| 平均固相/液相电势 | Newman P2D: Average phis in Cathode；Average phis in Anode；Average phis in electrolyte | #L98568-#L98572 |
| 阳极-隔膜界面电势差 | Newman P2D: Average phi_s-phi_e at anode-separator interface | #L98574 |
| 膨胀 | Li-Insertion-Induced Electrode Layer Thickness Change Ratio（ε_swell，式19.77） | #L98576 |
| 层法向向量 | X Component of Battery Layer Normal Vector；Y Component；Z Component | #L98578-#L98584 |
| 总厚度变化 | Total Electrode Layer Thickness Change Ratio（式19.79 或 19.80 左端） | #L98586 |
| 法向投影应力 | Projected Stress in Electrode Layer Normal Direction | #L98588 |

## 热滥用变量（任一求解方法下用热滥用模型时）

| 模型 | 变量 | 出处 |
|:---|:---|:---:|
| One-Equation Kinetics | Thermal-Abuse Heat Source；Abuse: alpha | #L98592-#L98596 |
| Four-Equation Kinetics | Thermal-Abuse Heat Source；Abuse: Csei；Abuse: Cpe；Abuse: Cne；Abuse: Ce | #L98598-#L98608 |
| Four-Equation 分项热源 | Thermal-Abuse Heat Source: SEI Decomposition；Thermal-Abuse Heat Source: Negative-Solvent；Thermal-Abuse Heat Source: Positive-Solvent；Thermal-Abuse Heat Source: Electrolyte Decomposition | #L98610-#L98616 |
| 内部短路 | Thermal-Abuse Heat Source: Internal Short（仅当 Enable Internal Short 选项启用时） | #L98618 |

## 相关

- [[Fluent电池-后处理变量-MSMD核心场与热源速查]]
- [[Fluent电池-热滥用四方程模型与材料数据库]]
- [[FluentNewmanP2D模型-膨胀与电极层取向设置]]
