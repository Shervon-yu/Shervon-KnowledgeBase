---
type: concept
title: Fluent宽带噪声源模型计算流程与模型常数
question: 用 Fluent 宽带噪声源模型做一次计算要经过哪几步，Acoustics Model 对话框中各模型常数的默认值是多少？
description: 三步：先算稳态/非稳态 RANS；Acoustics 勾 Broadband Noise Sources 并设常数；用 Contours 后处理。常数：Far-Field Density、Sound Speed；Reference Acoustic Power 默认 10^-12；Number of Realizations 默认 200、Fourier Modes 默认 50。
aliases: [broadband noise setup, broadband noise model constants, SNGR constants]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.4
    lines: "#L77446-#L77500"
related: ["[[Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断]]", "[[Fluent宽带噪声源后处理变量速查]]", "[[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent宽带噪声源模型计算流程与模型常数

> 覆盖：《Ansys Fluent User's Guide》§23.4（#L77446-#L77500）

## 流程（P-02）

1. **算 RANS 流场**：计算一个稳态或非稳态 RANS 解（《Ansys Fluent User's Guide》§23.4 #L77452）。
2. **启用宽带噪声模型并设置参数**：`Setup → Models → Acoustics Edit...`，在 Acoustics Model 对话框选 **Broadband Noise Sources**（#L77454、#L77472-#L77474）；在 Model Constants 下设置相关声学参数与常数（#L77482）。
3. **后处理噪声源**：`Results → Graphics → Contours Edit...`（#L77458-#L77460）；也可用 Ansys Sound Analysis 对话框后处理（#L77538）。可用变量见 [[Fluent宽带噪声源后处理变量速查]]。

## 模型常数（P-04）

| 常数 | 含义 | 默认值/说明 | 出处 |
|:---|:---|:---|:---|
| Far-Field Density | 远场密度 | 定义同 FW-H 模型（见 Enabling the FW-H Acoustics Model, p.2663） | #L77482 |
| Far-Field Sound Speed | 远场声速 | 定义同 FW-H 模型 | #L77482 |
| Reference Acoustic Power | 用于把声功率输出换算为分贝 dB（如 Theory Guide 式11.19 中 $P_{ref}$） | 默认 $10^{-12}$；注意参考声功率的单位在 2D（$W/m^2$）与 3D（$W/m^3$）算例中不同（原文如此，OCR 待核） | #L77484-#L77486 |
| Number of Realizations | SNGR 中用来计算 LEE 与 Lilley 方程平均源项的样本数 | 默认 **200** | #L77488-#L77490 |
| Number of Fourier Modes | 用于计算湍流速度场及其导数的 Fourier 模态数（Theory Guide 式11.39）；该湍流速度场再用于算 LEE 与 Lilley 源项 | 默认 **50** | #L77494-#L77496 |

## 适用范围与边界

- 该流程只需要 RANS 解，不做瞬态声学计算；不预测接收点声压（§23.1.4 #L76682-#L76688）。
- 所启用的源模型清单见 [[Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断]]。

## 相关

- [[Fluent宽带噪声源模型-不预测接收点声压的RANS源诊断]]
- [[Fluent宽带噪声源后处理变量速查]]
- [[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]
- [[Ansys Fluent User's Guide]]
