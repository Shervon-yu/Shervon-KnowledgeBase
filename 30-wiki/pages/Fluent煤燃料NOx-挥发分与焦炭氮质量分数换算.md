---
type: concept
title: Fluent煤燃料NOx-挥发分与焦炭氮质量分数换算
question: 煤燃烧 Fuel NOx 模型中，挥发分氮与焦炭氮的质量分数如何由煤的总氮和分配比例换算？
description: 由 daf 煤总氮质量分数 TN_fuel 与焦炭氮占总氮份额 N_split，按 F_vol+F_char=1 及氮守恒导出：挥发分氮 mf_Nv=(1−N_split)·TN_fuel/F_vol，焦炭氮 mf_Nc=N_split·TN_fuel/F_char；氮释放率 ṁ_N=ṁ×mf_N。
aliases: [coal nitrogen partitioning, 煤氮分配, Volatile N Mass Fraction, Char N Mass Fraction]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §22.1.1.7.2
    lines: "#L75724-#L75784"
related: ["[[FluentNOx模型参数与后处理变量速查]]", "[[FluentNOx模型后处理流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent煤燃料NOx-挥发分与焦炭氮质量分数换算

> 覆盖：《Ansys Fluent User's Guide》§22.1.1.7.2（#L75724-#L75784）

## 定义

煤（固体燃料）Fuel NOx 模型需输入挥发分氮与焦炭氮的质量分数（Volatile N Mass Fraction、Char N Mass Fraction）。对 daf 煤（干燥无灰基）作最终分析，令 TN_fuel 为 daf 煤中总氮质量分数，N_split 为焦炭氮占总氮的份额，F_vol 与 F_char 分别为 daf 煤中挥发分与焦炭的质量分数（《Ansys Fluent User's Guide》§22.1.1.7.2 #L75752-#L75772）。

## 判据/计算

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\dot m_{N_{v/c}}=\dot m_{v/c}\,mf_{N_{v/c}}$ | （22-1） |
| **文字式** | $\text{燃料氮释放速率}_{\text{【kg/s】}}=\text{挥发分或焦炭释放速率}_{\text{【kg/s】}}\times\text{挥发分或焦炭中氮质量分数}$ |  |
| **符号式** | $F_{vol}+F_{char}=1$ | （22-2） |
| **文字式** | $\text{挥发分质量分数}+\text{焦炭质量分数}=1$ |  |
| **符号式** | $\dfrac{F_{char}\,mf_{N_c}}{TN_{fuel}}=N_{split}$ | （22-3） |
| **文字式** | $\dfrac{\text{焦炭质量分数}\times\text{焦炭氮质量分数}}{\text{煤总氮质量分数}}=\text{焦炭氮占总氮份额}$ |  |
| **符号式** | $F_{vol}\,mf_{N_v}+F_{char}\,mf_{N_c}=TN_{fuel}$ | （22-4） |
| **文字式** | $\text{挥发分质量分数}\times\text{挥发分氮质量分数}+\text{焦炭质量分数}\times\text{焦炭氮质量分数}=\text{煤总氮质量分数}$ |  |
| **符号式** | $mf_{N_v}=(1-N_{split})\,\dfrac{TN_{fuel}}{F_{vol}}$ | （22-5） |
| **文字式** | $\text{挥发分氮质量分数}=(1-\text{焦炭氮占总氮份额})\times\dfrac{\text{煤总氮质量分数}}{\text{挥发分质量分数}}$ |  |
| **符号式** | $mf_{N_c}=N_{split}\,\dfrac{TN_{fuel}}{F_{char}}$ | （22-6） |
| **文字式** | $\text{焦炭氮质量分数}=\text{焦炭氮占总氮份额}\times\dfrac{\text{煤总氮质量分数}}{\text{焦炭质量分数}}$ |  |

其中 $\dot m_{N_{v/c}}$ 为燃料氮释放速率（kg/s）；$\dot m_{v/c}$ 为挥发分或焦炭释放速率（kg/s）；$mf_{N_{v/c}}$ 为挥发分或焦炭中氮质量分数；TN_fuel 为 daf 煤总氮质量分数（来自 daf 最终分析）；N_split 为焦炭氮占总氮份额；公式（22-1）对应原文式22.2，其余依次对应原文式22.3–22.7（#L75752-#L75784）。原文式22.3–22.7 中 F_vol、F_char 的符号名 OCR 缺失，按上下文补记，标「OCR 待核」。

## 适用范围与边界

- 仅适用于固体（煤）燃料 NOx 路径的输入换算；气体/液体燃料只需 Fuel N Mass Fraction 与 Conversion/Partition Fractions（#L75704-#L75716）。
- 输入后由 Fluent 用 Theory Guide 式9.55/9.56（HCN）或式9.62/9.63（NH3）计算 NO 生成（#L75726）。
- 具体对话框字段见 [[FluentNOx模型参数与后处理变量速查]]。

## 相关

- [[FluentNOx模型参数与后处理变量速查]]
- [[FluentNOx模型后处理流程]]
- [[Ansys Fluent User's Guide]]
