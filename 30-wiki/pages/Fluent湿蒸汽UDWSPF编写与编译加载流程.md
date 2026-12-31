---
type: concept
title: Fluent湿蒸汽UDWSPF编写与编译加载流程
question: Fluent 湿蒸汽用户自定义物性函数 UDWSPF 如何编写、编译、加载并绑定到求解器？
description: UDWSPF 的源文件要求（#include udf.h、DEFINE_ON_DEMAND、SI 单位）、15 项物性函数、WS_Functions 结构体、编译与版本架构绑定、加载及低压理想气体示例。
aliases: ["UDWSPF", "湿蒸汽UDF", "Wet Steam Functions"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.7.1
    lines: "#L92155-#L92308"
related: ["[[Fluent湿蒸汽模型设置与求解策略]]", "[[Fluent湿蒸汽收敛调试流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent湿蒸汽UDWSPF编写与编译加载流程

> 覆盖：《Ansys Fluent User's Guide》（#L92155-#L92308）。页型：P-02 操作流程页。

## 目标与前提
需用自定义湿蒸汽物性代替内置函数；准备 C 源文件与编译环境。

## 有序步骤
按原文编写 UDWSPF、编译、加载并绑定到对应求解器版本。

### 用户自定义湿蒸汽物性函数 UDWSPF（§26.7.1 `#L92155-#L92308`）

**流程**：定义湿蒸汽 EOS 及全部相关热力学/输运物性方程 → 按格式写 C 源文件 → 照常建模 → 启用湿蒸汽 → TUI 编译并建共享库：`define → models → multiphase → wet-steam → compile-user-defined-wetsteamfunctions` → TUI 加载：`define → models → multiphase → wet-steam → load-unload-user-defined-wetsteam-library` → 运行。

**编写要求**：开头 `#include "udf.h"`；至少含一个 DEFINE 函数（如 DEFINE_ON_DEMAND）才能用编译型 UDF 工具；传入/返回求解器的值均为 SI 单位。函数输入来自 T = 温度(K)、P = 压力(Pa)、ρ_v = 汽相密度（kg/m³）。原文函数名列表 OCR 缺失，仅存功能说明（**OCR 待核**）：

| 功能 | 输入 → 输出（单位） |
|---|---|
| 加载时初始化湿蒸汽/自定义模型常数，无返回 | — |
| 饱和压力 | T(K) → Pa |
| 饱和温度 | P(Pa)、初始猜测 T(K) → K |
| EOS（由密度求压力） | ρ_v(kg/m³)、T(K) → Pa |
| EOS（由压力求密度） | P(Pa)、T(K) → ρ_v(kg/m³) |
| 汽相比定压热容 | T(K)、ρ_v → J/kg/K |
| 汽相比定容热容 | T(K)、ρ_v → J/kg/K |
| 汽相比焓 | T(K)、ρ_v → J/kg（原文写 J/Kg） |
| 汽相比熵 | T(K)、ρ_v → J/kg/K |
| 汽相动力黏度 | T(K)、ρ_v → kg/m/s |
| 汽相导热系数 | T(K)、ρ_v → W/m/K |
| 饱和液相密度 | T(K) → kg/m³ |
| 饱和液相定压比热 | T(K) → J/kg/K |
| 液相动力黏度 | T(K) → kg/m/s |
| 液相导热系数 | T(K) → W/m/K |
| 液相表面张力 | T(K) → N/m |

代码末尾须定义 `WS_Functions` 类型结构体，成员为上述主函数指针，结构体名 **WetSteamFunctionList**。

**编译（§26.7.3）**：UDWSPF 共享库须先编译再加载；由 Makefile 调系统 C 编译器生成，动态加载；库与计算机架构及 Fluent 版本绑定，**每次升级 Fluent、OS 变化或换机器都须重编译**。步骤：把 C 代码放工作目录（case 所在处）→ 启动 Fluent 并读 case → TUI `define → models → multiphase → wet-steam`（未启用时对 `enable?` 答 yes）→ 选 `compile-user-defined-wetsteam-functions` → 输入编译库名（回车用 `libudf` 目录，输新名如 `mywetsteam` 则建同名目录、内含库 `libudf`）→ 按提示继续 → 输入 C 源文件名（**理想做法是全部函数放一个文件**，也可拆分）→ 有额外头文件则输入头文件名，否则回车。Fluent 编译并放入对应架构目录。

**加载（§26.7.4）**：TUI `define/models/multiphase/wet-steam` → `load-unload-user-defined-wetsteam-library` → 按提示操作；成功后控制台给出提示信息。**示例（§26.7.5）**：低压近似算例用理想气体 EOS 与常数定压比热，饱和液/汽线物性近似 Fluent 所用值。

## 完成判据与注意
输入 T/P/ρv 为 SI；确认架构绑定与函数列表匹配。

## 相关
- [[Fluent湿蒸汽模型设置与求解策略]]
- [[Fluent湿蒸汽收敛调试流程]]
- [[Ansys Fluent User's Guide]]
