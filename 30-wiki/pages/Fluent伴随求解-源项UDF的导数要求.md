---
type: concept
title: Fluent伴随求解-源项UDF的导数要求
question: 在 Fluent 伴随求解中，用 UDF 给动量或标量方程加源项时为什么必须改用 DEFINE_SOURCE_AE 并填写 dS[] 的哪些分量？
description: 依据用户指南 §48.2.1.2，说明编译型 UDF 源项在伴随求解中的宏 DEFINE_SOURCE_AE、参数、dS[] 必需导数项及缺失后果。
aliases: [DEFINE_SOURCE_AE, adjoint source UDF, 伴随源项导数]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §48.2.1.2
    lines: "#L129139-#L129212"
related: ["[[Fluent伴随求解-适用模型与边界条件限制]]", "[[Fluent伴随求解器-离散伴随原理]]", "[[Fluent伴随求解-观测导数后处理与场变量]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent伴随求解-源项UDF的导数要求

> 覆盖：《Ansys Fluent User's Guide》§48.2.1.2 User-Defined Sources（`#L129139-#L129212`）。

## 定义

伴随求解需要源项对流动变量的偏导来构造伴随方程右端与灵敏度。若用户通过编译型 UDF 为动量方程或标量输运方程（能量、湍流、组分、UDS）添加源项，必须使用专门的宏 `DEFINE_SOURCE_AE`（_AE 即 Adjoint Enabled）提供源项及其导数（`#L129141-#L129147`）。

## 宏与参数

```c
DEFINE_SOURCE_AE(name, c, t, dS, eqn)
```

- `c`：单元索引（cell_t）；`t`：所在线程（Thread *）；`eqn`：方程编号（int）；返回源项值（real）。
- `dS[]`：源项对因变量、相关流动变量及单元质心坐标的导数数组（`#L129149-#L129157`）。

## dS[] 必需导数项

源项依赖哪个流动变量，就必须给出对应偏导（`#L129157-#L129209`）：

| dS 索引 | 必须提供的导数 | 适用情形 |
|:--|:--|:--|
| `D_U`、`D_V`、`D_W` | 对三个速度分量的偏导 | 源项依赖速度 |
| `D_P` | 对压力的偏导 | 源项依赖压力 |
| `D_X_CRNTROID`、`D_Y_CRNTROID`、`D_Z_CRNTROID` | 对单元质心坐标的偏导 | 源项随空间位置变化（影响形状灵敏度） |
| `EQ_ENERGY` | 对温度的偏导 | 能量方程 |
| `EQ_TKE`、`EQ_SDR` | 对 $k$、$\omega$ 的偏导 | 湍流方程 |
| `EQ_UDS-N`、`EQ_SPECIS-N` | 对第 N 个 UDS、第 N 个组分的偏导 | 标量/组分方程（索引拼写按 md 原文，疑为 OCR） |

## 适用范围与边界

- 只有**编译型** UDF 源项可被伴随求解器识别；解释型不支持（`#L129143`）。
- 手册强调：指定这些导数信息对得到正确灵敏度（包括形状灵敏度）**至关重要**；只返回源项值而不填 dS[] 会使伴随结果错误（`#L129205-#L129212`）。
- 源项是否可加、哪些方程可用，仍受 [[Fluent伴随求解-适用模型与边界条件限制]] 约束。

## 相关

- [[Fluent伴随求解-适用模型与边界条件限制]]：伴随求解支持的模型与边界条件。
- [[Fluent伴随求解器-离散伴随原理]]：残差对流动状态与控制变量的导数如何进入伴随方程。
- [[Fluent伴随求解-观测导数后处理与场变量]]：伴随解的后处理解释。
