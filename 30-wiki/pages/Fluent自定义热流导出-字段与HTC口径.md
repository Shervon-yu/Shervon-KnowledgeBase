---
type: concept
title: Fluent自定义热流导出-字段与HTC口径
question: 用 custom-heat-flux 命令把壁面热流（含辐射）导出到文本文件时，每一行有哪些字段，Q 是总热流还是对流热流？
description: 依据 §16.2.3.6，file → export → custom-heat-flux 按所选每个面区输出自由格式：先 zone-name 与 nfaces，随后每面一行含 x_f,y_f(,z_f)、面积 A、传热率 Q、壁面温度 T_w、相邻单元温度 T_c、换热系数 HTC；若 HTC 按壁面函数算则 Q 为对流热流，否则 Q 为含辐射的总热流。
aliases: [custom-heat-flux, 导出壁面热流文件, heat flux export format, 热流数据导出]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.2.3.6 Exporting Heat Flux Data
    lines: "#L64449-#L64461"
related:
  - "[[Fluent传热后处理-热平衡与平均换热系数报告]]"
  - "[[Fluent导热与对流传热求解设置流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent自定义热流导出-字段与HTC口径

## 查询对象与命令

- 可把壁面区（**含辐射**）的热流数据导出到通用文本文件供检查或外部程序使用；命令：`file → export → custom-heat-flux`（§16.2.3.6，`#L64451-#L64453`）。

## 输出格式（每个所选面区一块）

| 位置 | 字段/内容 | 说明 | 出处 |
|:---|:---|:---|:---|
| 块首 | `zone-name`、`nfaces` | 面区名称与该区面数 | `#L64457` |
| 随后 `nfaces` 行 | `x_f, y_f`（3D 再加 `z_f`） | 面形心坐标分量 | `#L64457` |
| 同行 | `A` | 面面积 | `#L64457` |
| 同行 | `Q` | 传热率（其口径见下表） | `#L64459-#L64461` |
| 同行 | `T_w` | 壁面温度 | `#L64461` |
| 同行 | `T_c` | 相邻单元温度 | `#L64461` |
| 同行 | `HTC` | 换热系数 | `#L64461` |

## Q 的口径判据

| 条件 | Q 的含义 | 出处 |
|:---|:---|:---|
| HTC 基于**壁面函数**计算（原文引式 42.69） | Q 为**对流**传热率 | `#L64461` |
| 否则 | Q 为**总**传热率，**包含辐射**换热 | `#L64461` |

## 边界

- 文件为自由格式（free format），每面一行字段顺序固定如上；原文未给出数值格式宽度与单位，本页不补推。
- 该导出与 Flux Reports/Surface Integrals 的报告口径不同：Flux Reports 仅边界，本命令逐面输出包含辐射的总热流或仅对流传热，取决于 HTC 是否来自壁面函数。

## 相关

- [[Fluent传热后处理-热平衡与平均换热系数报告]]
- [[Fluent导热与对流传热求解设置流程]]
