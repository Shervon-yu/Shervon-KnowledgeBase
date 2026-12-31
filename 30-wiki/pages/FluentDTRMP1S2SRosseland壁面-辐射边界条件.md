---
type: concept
title: FluentDTRMP1S2SRosseland壁面-辐射边界条件
question: DTRM、P-1（灰/非灰）、S2S、Rosseland 各模型在壁面对辐射条件的要求和默认值是什么，S2S 排除不参与边界有何报告后果？
description: 依据 §16.3.8.2，DTRM、S2S、Rosseland 与灰 P-1 假定壁面全灰漫射，壁面只需 Internal Emissivity（默认 1，可 UDF）；Rosseland 自动设为 1；非灰 P-1 在 Radiation 标签为每波段给常数 Internal Emissivity（各波段默认 1）；
aliases: [S2S 壁面边界, Rosseland internal emissivity, DTRM P-1 壁面辐射, 灰漫射壁面, S2S participating]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.8.2 Wall Boundary Conditions for the DTRM, P-1, S2S, and Rosseland Models
    lines: "#L65372-#L65387"
related:
  - "[[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]"
  - "[[Fluent入口出口辐射边界-发射率与黑体温度]]"
  - "[[FluentS2S信息报告-视因子与辐射量报告流程]]"
supersedes: []
updated: 2026-12-31
---

# FluentDTRMP1S2SRosseland壁面-辐射边界条件

## 查询对象与口径

DTRM、S2S、Rosseland 与灰 P-1 模型**假定所有壁面为灰、漫反射**；壁面对话框 Radiation 标签里所需的唯一辐射条件就是 `Internal Emissivity`（§16.3.8.2，`#L65374`）。

| 模型 | Internal Emissivity 设置口径 | 出处 |
|:---|:---|:---|
| DTRM、S2S、灰 P-1 | Radiation 标签填常数，**默认 1**，也可用 UDF | `#L65374` |
| Rosseland | **自动设为 1** | `#L65374` |
| 非灰 P-1 | Radiation 标签为**每个波段**指定常数 Internal Emissivity，**各波段默认 1**；也可用边界条件参数指定 | `#L65376` |

## S2S 特有不参与边界

- S2S 可指定部分壁面与进出口**不参与视因子计算**，以节省视因子计算时间并减少存储视因子文件的内存（`#L65380`）。
- 任何时候修改参与计算的 boundary zones 集合，都必须**重算视因子**（`#L65384`）。
- 此时 `Flux Reports` 对话框**不会**显示精确的辐射传热率平衡：不参与视因子计算的边界所发生的辐射传热未计入（`#L65386`）。

## 相关

- [[Fluent辐射壁面-不透明壁面漫反射分数与发射率]]
- [[Fluent入口出口辐射边界-发射率与黑体温度]]
- [[FluentS2S信息报告-视因子与辐射量报告流程]]
