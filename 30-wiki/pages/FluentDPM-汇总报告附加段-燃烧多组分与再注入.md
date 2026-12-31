---
type: concept
title: FluentDPM-汇总报告附加段-燃烧多组分与再注入
question: 当模拟含燃烧颗粒、多表面反应、多组分颗粒或再注入边界时，Fluent DPM 汇总报告额外报告哪些列/归宿（Volatile/Char Content、各固体组分质量、Reinject、Inserted、BC-UDF），%Conv 对固体反应产物为何报 0？
description: 依据 Fluent 2024 R2 用户指南 §24.9.3.6–24.9.3.9（P-04 查表页）：燃烧颗粒附报挥发分 Volatile Content 与焦炭 Char Content 的 Initial/Final 及脱挥发分/反应百分比 %Conv；多表面反应附报各固体组分质量与反应百分比，固体反应产物（质量增加）转化率报 0；多组分颗粒附报组分报表；
aliases: [combusting particles summary, multiple surface reactions report, Reinject fate, BC-UDF fate, volatile char content report]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.9
    lines: "#L83149-#L83201"
related: ["[[FluentDPM-轨迹汇总报告设置与存储规则]]", "[[FluentDPM-轨迹归宿类型速查]]", "[[FluentDPM-热量能量与质量传递汇总字段]]", "[[FluentDPM-颗粒热含量公式-惰性液滴燃烧多组分]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-汇总报告附加段-燃烧多组分与再注入

> 覆盖：《Ansys Fluent User's Guide》§24.9.3.6–§24.9.3.9（#L83149-#L83201）。页型：P-04 查表页。

## 查询对象

当算例含下列颗粒类型/边界行为时，DPM 汇总报告增加的附columns与归宿。

## 一、按颗粒类型的附加上报

| 情形 | 附加报表内容 | 字段/规则 | 锚点 |
|:--|:--|:--|:--|
| 燃烧颗粒（§24.9.3.6） | 挥发分与焦炭转化信息，用于识别燃烧颗粒离开计算域时的组成 | **Volatile Content**：轨迹起点与终点的总挥发分含量列于 Initial、Final；已脱挥发分的挥发分百分比列于 %Conv。**Char Content**：总反应性部分（焦炭/char）起点/终点量列于 Initial、Final；已反应的焦炭百分比列于 %Conv | `#L83149-#L83155` |
| 多表面反应模型 + 燃烧颗粒（§24.9.3.7） | 组成颗粒质量的各个固体组分（individual solid species）质量 | 各固体组分轨迹起点/终点总质量列于 Initial、Final；各组分已反应百分比列于 %Conv；**若是固体反应产物（如某固体组分在颗粒中质量增加），转化率报告为 0** | `#L83157-#L83171` |
| 多组分颗粒（§24.9.3.8） | 颗粒组分（particle components）的附加报告 | 原文仅一句："generates an additional report for the particle components"，未展开字段 | `#L83173-#L83175` |

- 直接后果：多表面反应模型的汇总报告 Heat Rate 节缺失（`#L83048`，另见 [[FluentDPM-热量能量与质量传递汇总字段]]）。

## 二、再注入颗粒（§24.9.3.9，`#L83177-#L83195`）

| 查询项 | 规则 | 锚点 |
|:--|:--|:--|
| 追踪统计是否报告再注入事件 | **不报告**（每次 DPM 迭代后打印的以 "number tracked = " 开头的行中无再注入事件） | `#L83179` |
| 汇总报告中的再注入归宿 | 单独归宿 **"Reinject"**：到达 DPM 边界条件类型设为 reinject 的域边界的颗粒 | `#L83181` |
| 与 Net 匹配 | 再注入颗粒**另外同时**以 **"Inserted"** 归宿报告，以便与 "Net" 值匹配 | `#L83183` |
| 逐注射汇总中的归属 | **"Reinject"** 计入最初把该颗粒引入域的注射；**"Inserted"** 计入提供其位置与速度数据的注射 | `#L83187-#L83191` |
| 结论 | 涉及再注入时，单条注射汇总报告中 **"Net" 与 "Injected+Inserted" 不会相等** | `#L83193` |

## 三、DEFINE_DPM_BC UDF（`#L83197-#L83201`）

- 使用类似 Fluent Customization Manual 示例 5 的 `DEFINE_DPM_BC` UDF 时，到达对应域边界的颗粒报告在归宿 **"BC-UDF"** 下；与 "Reinject" 类似，列在最初含该颗粒的注射下。
- 可用各注射的 **"Inserted"** 归宿查看 UDF 把哪一部分颗粒送到了哪个再注入位置。

## 相关

- [[FluentDPM-轨迹归宿类型速查]]：各归宿基本定义。
- [[FluentDPM-蒸发质量扩展汇总报告启用流程]]：蒸发质量扩展汇总。
- [[FluentDPM-自定义颗粒定律与UDF入口]]：UDF 相关注射设置。
