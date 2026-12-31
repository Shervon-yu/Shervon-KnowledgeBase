---
type: concept
title: Fluent表达式的变量来源与引用语法
question: Fluent 表达式可引用哪些场变量、4 个解变量、Table 5.3 常数、Table 5.4 别名及 profile，带上下文与时间量如何取值？
description: 依据用户指南 §5.2：场变量子集需按附录补 species/phase 等上下文；解变量 Time/Timestep/DeltaTime 稳态取 0（瞬态转稳态例外）而 Iteration 计数；Table 5.3 科学常数、Table 5.4 别名口径与 profile() 参数规则速查。
aliases: [Expression Variables, 表达式别名, expression constants, profile() syntax, 表达式常数表]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.2
    lines: "#L34561-#L34672"
related: ["[[Fluent表达式语法与单位校验]]", "[[Fluent表达式运算与函数速查]]", "[[Fluent命名表达式的命名与使用约束]]", "[[Fluent支持的场变量-附录分类与命名速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表达式的变量来源与引用语法

## 查询对象与口径

- 对象：§5.2  Expression Sources：场变量子集、解变量、科学常数、别名、profile；完整场变量清单在附录 Supported Field Variables（p.1078），本页只给表达式来源规则与 Table 5.2–5.4。
- 带上下文的变量写 `Variable(<context>="<value>")`；所有名字区分原文大小写。

## 变量与引用规则

| 类别 | 键值/规则 |
|:---|:---|
| 场变量 | Fluent 后处理场变量的子集；需上下文者写 `MassFraction(species="co2")`；多相再加 `phase="air"`；所需上下文见附录 Variables 表 `(type/context)` 列（`#L34577-#L34585`） |
| profile | `profile('<profile-name>', '<field-name>', frame='<ref-frame-name>')`；需先加载 profile；径向 profile 不支持；`frame` 仅空间型可用，缺省按 global，`frame='global'` 不变换；径向/表格坐标按 local frame 解释后转 global 插值（`#L34655-#L34665`） |

### 解变量（Table 5.2）

| 变量 | 含义 | 取值口径 |
|:---|:---|:---|
| `Time` | 当前时间 | 稳态为 0；若算例曾瞬态运行后切稳态，则保留瞬态结束时最新值（`#L34599-#L34604`） |
| `Timestep` | 当前时间步编号 | 同上例外 |
| `DeltaTime` | 当前时间步大小 | 同上例外 |
| `Iteration` | 全局迭代计数 | 计数而非时间 |

### 科学常数（Table 5.3）

| 名称 | 数值 | 原文所载单位 |
|:---|:---|:---|
| `PI` | 3.14159265358979323846 | — |
| `e` | 2.71828182845904523536 | — |
| `R` | 8.314472 | J K⁻¹ mol⁻¹ |
| `avogadro` | 6.02214199e23 | mol⁻¹ |
| `boltzmann` | 1.3806503 | J K⁻¹ |
| `clight` | 2.99792458e8 | m s⁻¹ |
| `echarge` | 1.60217653e-19 | A s |
| `g` | 9.8066502 | m s⁻² |
| `planck` | 6.62606876e-34 | J s |
| `stephan` | 5.670400e-08 | 原文印 W m⁻² K⁻²（量纲疑原文/OCR 笔误，待核） |
| `mupermo` | `4.0*PI*1.0e-7` | N A⁻² |
| `epspermo` | `1./(clight*clight*mupermo)` | — |

### 别名（Table 5.4）

| 别名 | 等价于 | 别名 | 等价于 |
|:---|:---|:---|:---|
| `x` `y` `z` | `Position.x/y/z` | `u` `v` `w` | `Velocity.x/y/z` |
| `t` | `Time`（稳态例外同上） | `dt` | `DeltaTime`（同上） |
| `iter` | 全局迭代计数 | `T` | `StaticTemperature` |
| `P` | `StaticPressure` | `mf` | `MassFraction` |
| `Amag` | `FaceAreaMagnitude` | `vol` | `CellVolume` |
| `mass` | `CellVolume*Density` | | |

## 未定项

- `stephan` 的原文单位写作 W m⁻² K⁻²，与常见 Stefan–Boltzmann 常数单位不一致，已标待核，不擅改原文。

## 相关

- [[Fluent表达式语法与单位校验]]
- [[Fluent表达式运算与函数速查]]
- [[Ansys Fluent User's Guide]]
