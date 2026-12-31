---
type: concept
title: FluentFW-H声学模型-积分法适用条件与流动求解前提
question: Fluent 的 FW-H 声学模型基于什么原理，对流动求解、源面与传播空间有哪些前提与限制？
description: FW-H 用时域积分声学类比：由 uRANS/DES/SAS/SDES/SBES/LES 等时间精确流场提供源面（不可通透壁面或内部通透面）上压力、速度、密度时间历程，再以 forward-time projection 算接收点声压，可 on-the-fly 或先算后处理。仅适用声向自由空间传播，不适用管道或封闭空间；稳态单 MRF 可用于厚/载荷噪声但表面压力时间导数项置零。
aliases: [FW-H acoustics model, Ffowcs Williams and Hawkings, FW-H适用条件]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.2
    lines: "#L76690-#L77247"
related: ["[[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]", "[[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]", "[[FluentFW-H声源面选择-多源面限制与通透面四极子项]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentFW-H声学模型-积分法适用条件与流动求解前提

> 覆盖：《Ansys Fluent User's Guide》§23.2（#L76690-#L77247）

## 定义（断言）

Fluent 的 FW-H 模型是一个**混合声学积分法**：第一步求时间精确流场，得到所选源面上压力、速度、密度等变量的时间历程；第二步用源数据计算用户指定接收点处的声压信号（《Ansys Fluent User's Guide》§23.2 #L76692）。它采用时域积分形式，直接评价若干曲面积分，得到接收点声压时间历程（§23.1.2 #L76648）；用所谓 **forward-time projection**（前向时间投影）计入声发射时刻与接收时刻之间的时延，使声压可在瞬态流求解推进的同时“on-the-fly”计算而不必保存源数据（§23.2 #L76698）。

## 判据与前提

- **流动求解必须时间精确**：源面（发射面）上的压力、速度、密度等时间历程用于评价曲面积分；时间精确解可来自 URANS、LES 或合适的 RANS-LES 混合模型（取决于流动与要捕捉的特征，如涡脱落）（§23.1.2 #L76650）。
- **可预测的噪声类型**：宽频与单频噪声均可 predicting，取决于所考虑的流动（噪声源）本质、采用的湍流模型以及流动计算所分辨的时间尺度（§23.1.2 #L76650）。
- **源面类型**：源面不仅可放在不通透壁面，也可放在内部通透（permeable）面上，从而计入源面包围区域内的四极子贡献（§23.1.2 #L76650）。
- **稳态+单移动参考系**：若模型只有一个 moving reference frame，可用 FW-H 做稳态仿真；此时声源运动造成的厚度噪声与载荷噪声仍由 FW-H 积分（Theory Guide 式11.5、式11.6）计算，只是式11.6中涉及表面压力时间导数（对 $\dot L_r$ 的贡献）的项被置零（§23.2 #L76694-#L76696）。
- **传播空间**：Fluent FW-H 仅适用于声向**自由空间**传播。可用于地面车辆、飞机等外部气动流远场噪声，**不能用于管道内或壁面封闭空间**的噪声传播（§23.1.2 #L76656）。
- **多个源面与接收点**：模型允许选多个源面与多个接收点；可把源数据保存供以后用，也可在瞬态流计算同时 on-the-fly 算声学，或两者都做（§23.1.2 #L76652）。
- **on-the-fly 与存盘并用**：可同时启用 Export Acoustic Source Data（ASD/CGNS）与 Compute Acoustic Signals Simultaneously；on-the-fly 计算每时间步末进行，控制台打印 `Computing sound signals at x receiver locations...`（§23.2.1 节原文，见同节）。

## 适用范围与边界

- 理论依据见 Theory Guide 的 Aerodynamically Generated Noise（§23.1 #L76614）。
- 与直接法、波方程法、宽带噪声源模型的选择比较见 [[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]。
- 源数据导出格式、文件命名与设置细节见 [[FluentFW-H声源数据与接收点设置速查]]；完整操作见 [[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]。

## 相关

- [[Fluent气动噪声计算方法选型-直接法FW-H波方程与宽带源模型]]
- [[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]
- [[FluentFW-H声源面选择-多源面限制与通透面四极子项]]
- [[Ansys Fluent User's Guide]]
