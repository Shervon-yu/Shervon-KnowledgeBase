---
type: concept
title: Fluent稳态统计采样-向量幅值的两种口径
question: 为什么 Fluent 稳态统计采样（Data Sampling for Steady Statistics）里，同一向量量（如 mean-wall-shear-stress）在 Sampling Options 与 Zone-Specific Sampling Options 下会得到不同的幅值，各自口径是什么？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.12.3，开启 Data Sampling for Steady Statistics 后可得到迭代平均、RMS、RMSE 等统计；
aliases: [Data Sampling for Steady Statistics, 稳态统计采样, vector magnitude statistics, mean-wall-shear-stress, Sampling Options]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.12.3
    lines: "#L105210-#L105339"
related: ["[[Fluent残差定义与收敛判据]]", "[[Fluent非线性瞬态统计量不是真实统计]]", "[[Fluent收敛与稳定性-残差判读与逐方程开关]]", "[[Ansys Fluent User's Guide]]", "[[Fluent稳态运行-Profile更新间隔与数据重置口径]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent稳态统计采样-向量幅值的两种口径

## 单点断言

对向量量的稳态统计采样存在两种口径：在 **Sampling Options** 中直接选该量（如 mean-wall-shear-stress），得到的是**均值的幅值**（magnitude of the mean）；在 **Zone-Specific Sampling Options** 中选该量，得到的是**幅值的均值**（mean of the magnitude）。二者可能不同，引用数值时必须说明选自哪个选项（§36.12.3，`#L105282-#L105290`）。

## 依据

- **功能**：稳态模拟中有些流场呈振荡/准瞬态，按非稳态算往往不现实也无必要；开启 Data Sampling for Steady Statistics 后，Fluent 计算所选量与自定义场函数的迭代平均值（mean）、均方根（RMS）、均方根误差（RMSE）（§36.12.3，`#L105224-#L105240`）。
- **统计量可见性**：结果在 Steady Statistics... 类别下；Zone-Specific 统计量名称带 "-dataset" 后缀（如 RMSE-uns-custom-function-0 在无后缀类别中，带 -dataset 的则在 Zone-Specific 下）（`#L105282-#L105296`）。
- **Sampling Options 法**（`#L105294-#L105310`）：
  1. （可选）为每个选的量定义自定义场函数；对流动剪应力、流动热流、壁面统计、离散相变量不需自定义函数，可直接用；
  2. 在 Run Calculation 启用 Data Sampling for Steady Statistics（启用后可显示/报告均值与 RMSE 等统计）；
  3. 用 Sampling Interval 指定采样间隔（按迭代）；
  4. 在 Sampling Options... 对话框选变量；
  5. 用 Solution → Initialization → Reset Statistics 重置统计；不重置则继续累积（例：先 10 次再 10 次 → 合为 20 次）。
- **Zone-Specific 法**（`#L105296-#L105318`）：同样先启用并设 Sampling Interval；再在 Sampling Options (Zone Selection)... 选择变量与统计量；除 mean/RMS/RMSE 外还可得 min、max、moving average；**壳层表面不收集也不计算统计**；重置方法同上。
- **采样计数**：Sampled Iterations 显示已采样迭代数（`#L105296`）。

## 判据 / 选择口径

| 目 的 | 选哪个入口 | 注意 |
|---|---|---|
| 要均值/RMSE（不单独区分幅值与向量） | Sampling Options... | 向量量得到"均值的幅值" |
| 要分区域（zone）的 min/max/moving average 等更多统计 | Sampling Options (Zone Selection)... | 向量量得到"幅值的均值"；统计量带 -dataset 后缀；壳层表面无统计 |
| 需对自定义量统计 | 先在 Custom Field Function 定义 | 流动剪应力/热流/壁面统计/离散相变量可直接选 |

## 适用范围与边界

- 适用于求稳态解的振荡/准瞬态问题的统计平均；统计是**迭代平均**，非时间平均（`#L105224-#L105230`）。
- 不重置统计会持续累积；需要新一段统计时先 Reset Statistics（`#L105310`）。
- 原文明确向量量两入口口径不同且提醒可能产生差异（`#L105282-#L105290`）。
- Zone-Specific 统计不对壳层表面收集（`#L105314`）。

## 相关

- [[Fluent残差定义与收敛判据]]
- [[Fluent非线性瞬态统计量不是真实统计]]
- [[Fluent收敛与稳定性-残差判读与逐方程开关]]
- [[Fluent稳态运行-Profile更新间隔与数据重置口径]]
