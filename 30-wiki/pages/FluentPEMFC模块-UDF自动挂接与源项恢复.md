---
type: concept
title: FluentPEMFC模块-UDF自动挂接与源项恢复
question: 点击 PEM Fuel Cell Model 对话框的 OK 或 Apply 后 Fluent 会自动挂接哪些 UDF，若 DEFINE_SOURCE 与模型设置不一致出现警告应如何恢复默认源项？
description: 依据 §32.1.6.10：点击 OK/Apply 会自动把多个 UDF 挂到 PEMFC 求解器（物性/扩散率、UDS 通量、电势/质子电势/组分/水含量/能量/毛细压力等源项及初始化与读写钩子）；若 DEFINE_SOURCE 挂接与模型设置不一致，控制台警告，关闭再打开该对话框并点 OK/Apply 可恢复默认源项。
aliases: [PEMFC UDF hooks, PEMFC自动挂接UDF, PEMFC DEFINE_SOURCE恢复]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.1
    lines: "#L98656-#L100102"
  - book: Ansys Fluent User's Guide
    section: §32.1.6.10
    lines: "#L99766-#L99811"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC附加模块-安装与加载入口]]", "[[FluentPEMFC模型选项-默认状态与适用条件速查]]", "[[FluentUDF与表达式已知限制]]"]
supersedes: []
updated: 2026-12-31
---

# FluentPEMFC模块-UDF自动挂接与源项恢复

> 覆盖：《Ansys Fluent User's Guide》§32.1.6.10（#L99766-#L99811）

## 单点断言

在 `PEM Fuel Cell Model` 对话框点击 **OK** 或 **Apply** 后，Fluent 会自动把一组 UDF 挂接到 PEMFC 求解器；若 **DEFINE_SOURCE** 类 UDF 与 PEMFC 模型设置的挂接不一致，控制台会发出警告，**关闭并重新打开 PEM Fuel Cell Model 对话框，再点击 OK 或 Apply，可恢复默认源项设置**（`#L99768`、`#L99770-#L99772`）。

## 自动挂接的 UDF 范围（Table 32.1）

| UDF 类型/名称 | 挂接或用途 | 出处 |
|:--|:--|:--|
| `density`（DEFINE_PROPERTY） | `pem+cool-mixture` 材料密度；仅 Advanced 中 Enable Coolant Modeling 时使用 | `#L99778` |
| `diff`（DEFINE_DIFFUSIVITY） | 混合物组分质量扩散率 | `#L99779` |
| `cond`（DEFINE_DIFFUSIVITY） | 混合物 UDS 扩散率 | `#L99780` |
| `uds_flux`（DEFINE_UDS_FLUX） | UDS 通量函数 | `#L99781` |
| `source_s` / `source_m`（DEFINE_SOURCE） | 催化剂区电势 UDS-0 / 质子电势 UDS-1 源项 | `#L99782-#L99783` |
| `source_h2` / `source_o2` / `source_h2o` / `source_mass`（DEFINE_SOURCE） | 阳极催化 H₂、阴极催化 O₂、所有流体区 H₂O 与质量源项 | `#L99789-#L99792` |
| `source_lambda` / `source_energy` / `source_liquid` / `source_chan_liq` / `source_momentum`（DEFINE_SOURCE） | 催化剂层与膜水含量、流体区能量、多孔层与催化层毛细压力 UDS-2、流道液饱和度、流道动量源项 | `#L99793-#L99797` |
| `initialize`（DEFINE_INIT）、`adjust`（DEFINE_ADJUST）、`unsteady`（DEFINE_UDS_UNSTEADY） | 初始化、每次迭代执行调整函数、瞬态 UDS 非稳态项 | `#L99798-#L99800` |
| `write_sec_hdf` / `read_sec_hdf`（DEFINE_RW_HDF_FILE）、`pem_lib_load`（DEFINE_EXECUTE_ON_LOADING）、`exec_at_end`（DEFINE_EXECUTE_AT_END） | HDF 读写、载入时执行、结束时执行等钩子 | `#L99801-#L99804` |
| `set_new_stack_voltage`、`set_new_stack_current`、`get_old_stack_voltage`、`get_old_stack_current`、`list_pemfc_udf`、`report_current`（DEFINE_ON_DEMAND） | 电堆电压/电流读写、列出已用 UDS/UDM、报告总电流 | `#L99805-#L99810` |
| `aniso_econd`（DEFINE_ANISOTROPIC_DIFFUSIVITY） | 电势 UDS 的各向异性扩散率；仅 Model 中 Anisotropic E-cond. in GDL/MPL 启用时使用 | `#L99811` |

## 适用范围与边界

- 本页是模块自动挂接机制与默认源项恢复规则；自定义 UDF 的源码复制与编译见 §32.1.6.8（`#L99632-#L99676`），两者不要混为一步。
- 警告只明确针对 `DEFINE_SOURCE` 挂接与 PEMFC 模型设置不一致的情形；恢复动作是重开并 OK/Apply。原文未给其他类型挂接不一致时的恢复动作，不延伸。
- Table 32.1 中部分 `-` 描述项原文未给用途说明，本表照录函数名与类型，不补造功能。

## 相关

- [[FluentPEMFC附加模块-安装与加载入口]]：模块加载条件与入口。
- [[FluentPEMFC模型选项-默认状态与适用条件速查]]：这些源项开关所对应的 Model 选项。
- [[FluentUDF与表达式已知限制]]：UDF 类型与通用限制。
- [[Ansys Fluent User's Guide]]：原书 §32.1.6.10。
