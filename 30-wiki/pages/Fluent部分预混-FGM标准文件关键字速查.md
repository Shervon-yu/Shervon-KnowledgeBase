---
type: concept
title: Fluent部分预混-FGM标准文件关键字速查
question: 读写 FGM 小火焰的标准火焰小火焰文件支持哪些段/变量关键字（HEADER、BODY、NUMOFSPECIES、GRIDPOINTS、Z、PREMIX_CHI 等），大小写敏感吗，与稳态扩散小火焰格式有何区别？
description: 查表：FGM 标准文件段/变量关键字有 HEADER、BODY、NUMOFSPECIES、GRIDPOINTS、PRESSURE、TEMPERATURE/TEMP、MASSFRACTION-、Z、MOLEFRACTION-、PREMIX_CHI、REACTION_PROGRESS、PREMIX_YCDOT；过滤器不区分大小写；预混与扩散 FGM 格式相同，但不同于稳态层流扩散小火焰格式。
aliases: [FGM file keywords, standard flamelet file format FGM, PREMIX_YCDOT, PREMIX_CHI keyword, FGM 文件格式]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §20.3.2.5
    lines: "#L74942-#L74978"
related: ["[[Fluent部分预混-扩散FGM小火焰参数速查]]", "[[Fluent部分预混-导入已建小火焰文件流程]]", "[[Fluent扩散小火焰标准文件-关键字与缺失物种规则]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent部分预混-FGM标准文件关键字速查

> 覆盖：§20.3.2.5–§20.3.2.5.1（#L74942-#L74978）

## 查询对象与口径

对象：FGM 小火焰标准文件（可读可写）；文件每个数据段前有引导关键字。若文件关键字与 Fluent 支持列表不匹配，必须手改关键字为支持类型之一；Fluent 小火焰过滤器**大小写不敏感**，关键字大小写无需担心 #L74944-#L74946。

| 数据含义 | 支持关键字（原文写法） | 备注 |
|:---|:---|:---|
| 文件头段 | **HEADER** | Header section #L74948 |
| 主体段 | **BODY** | Main body section #L74950 |
| 物种数 | **NUMOFSPECIES** | #L74952 |
| 网格点数 | **GRIDPOINTS** | #L74954 |
| 压力 | **PRESSURE** | #L74956 |
| 温度 | **TEMPERATURE**、**TEMP** | 两个都支持 #L74958 |
| 质量分数 | **MASSFRACTION-**（带连字符前缀，后接物种名） | 如示例中 `massfraction-h2` 小写亦可 #L74960、#L74996 |
| 混合物分数 | **Z** | #L74962 |
| 摩尔分数 | **MOLEFRACTION-**（后接物种名） | #L74964 |
| 预混小火焰标量耗散 | **PREMIX_CHI** | #L74966 |
| 反应进度 | **REACTION_PROGRESS** | #L74968 |
| 反应进度源项 | **PREMIX_YCDOT** | 示例中写作 `PREMIX YCDOT`（空格，文本提取）；关键字标准写法为 PREMIX_YCDOT #L74970、#L75006 |
| 混合物分数（另一写法） | **Z** | 同 #L74962 |

## 格式适用范围（重要）

| 关系 | 说明 | 依据 |
|:---|:---|:---|
| 预混 FGM vs 扩散 FGM | **标准 FGM 文件格式完全相同**，两者共用 | #L74974 |
| FGM vs 稳态层流扩散小火焰 | **格式不同**；稳态扩散 Laminar Flamelet 标准格式见 §20.1.7（Calculating the Look-Up Tables）；勿混用 | #L74974 |
| 缺失物种 | 示例明确“并非所有物种都在本文件中列出”；读取时物种集合可少于机制全部 | #L74978 |

## 示例文件结构速览（Sample Standard FGM File）

- 示例先给混合物分数/反应进度网格值（小数以 `5.625000000E-01` 等科学计数），随后 `TEMPERATURE` 段列温度数组，`massfraction-h2` 列质量分数，末尾 `PREMIX_YCDOT` 段列源项（示例多为 0.0 或不同格式的 0） #L74982-#L75013。
- 从示例可见数值按网格点顺序排成多行、行内空格分隔、科学计数可带/不带 E（如 `0.000000000+00` 与 `0.000000000E+00` 混排），读取过滤器容忍该写法 #L75006-#L75013。

## 使用与排错

- 若导入/读取 FGM 文件报关键字不支持：逐个比对头段关键字是否在表中；大小写不影响，拼写/下划线/连字符（如 `MASSFRACTION-`、`PREMIX_YCDOT`）要一致 #L74944-#L74970。
- 给扩散 FGM 写文件时同用 FGM 关键字；不要直接套用稳态扩散小火焰（非 FGM）标准文件关键字 #L74974。
- FGM 文件是**小火焰**数据而非 PDF 表；导入后仍须 Table 页计算 PDF 表（见导入流程页）#L74596、#L74974。

## 相关

- [[Fluent部分预混-扩散FGM小火焰参数速查]]
- [[Fluent部分预混-导入已建小火焰文件流程]]
- [[Fluent扩散小火焰标准文件-关键字与缺失物种规则]]
