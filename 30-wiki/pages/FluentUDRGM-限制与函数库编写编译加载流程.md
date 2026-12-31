---
type: concept
title: FluentUDRGM-限制与函数库编写编译加载流程
question: 用户定义真实气体模型 UDRGM 有哪些使用限制，C 函数库必须实现哪些函数，如何编译并加载共享库，示例给出什么公式？
description: 依据 §8.16.5，汇总 UDRGM 限制、编写要求（udf.h、RealGasFunctionList、函数原型与 SI 单位）、GUI/TUI 编译与加载命令、理想气体示例公式与参考温度 298.15 K。
aliases: [UDRGM, 用户定义真实气体模型, user-defined-real-gas-model, RealGasFunctionList, 自定义真实气体]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.16.5
    lines: "#L52971-#L53312"
related: ["[[Fluent真实气体模型选型-立方EOS与NIST及UDRGM]]", "[[Fluent立方EOS偏离函数与混合物伪临界混合规则]]", "[[FluentRGP表-导入启用与饱和性质引用]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentUDRGM-限制与函数库编写编译加载流程

## 用途与限制（§8.16.5–§8.16.5.1，`#L52971-#L53058`）

UDRGM 允许自写真实气体模型，支持单组分、多组分混合、多相、体积反应。限制：同一问题**只能有一个** UDRGM 材料（fluid 或 mixture），可与其他材料共用；UDRGM 材料名为 `real-gas-fluid` 或 `real-gas-mixture`，物理/热力学物性输入禁用；可改的仅：多组分 Mass diffusivity、反应流化学反应、辐射物性、其他材料物性；与 Fluent 物性库其他材料做离散相/多相时须采用相同参考温度（Fluent 为 **298.15 K**）；进出流边界仅 pressure-inlet、mass-flow-inlet、pressure-outlet；密度基不兼容 NRBC；可用于 Eulerian 多相；与 DPM 兼容（同 §8.16.3.5.3）；不可用于 non-premixed、partially premixed、composition PDF transport 燃烧模型（可用 finite rate、eddy dissipation；无 Dimension Reduction）；不可指定 site/solid species → 不能用于壁面表面反应。

## 使用流程（§8.16.5）

1. 定义真实气体 EOS 与热力学/输运物性关系；2. 写符合格式的 C 源码；3. 启动 Fluent 常规建 case；4. 用 compiled UDF 工具编译为共享库；5. TUI 加载（单组分 `user-defined-real-gas-model`，多组分 `user-defined-multispecies-real-gas-model`）；6. 可启用体积反应（Species Transport → Volumetric → 选 TCI → Edit real-gas-mixture 设反应；须先加载 UDRGM 再启用反应，建议先冷流验证 UDF，并确保 UDF 适用范围覆盖反应流 P/T 范围）；7. 计算。稳健性与收敛速度主要取决于 UDF 物性复杂度。

## 编写要求（§8.16.5.2，`#L53059-#L53174`）

- 开头 `#include "udf.h"`；至少含一个 UDF DEFINE 函数（如 DEFINE_ON_DEMAND）以用 compiled UDF 工具；传给/返回求解器的值均为 **SI 单位**。
- 函数集（示例名 ANYNAME，用户自定义）：`ANYNAME_Setup(Domain*, cxboolean vapor_phase, char *species_list, int (*messagefunc)(...), void (*errorfunc)(...))`（初始化、读参数、设多组分组分；vapor_phase 传入 `define/user-defined/real-gas-models/set-state` 设置）；`ANYNAME_density(cell_t, Thread*, cxboolean vapor_phase, double T, double P, double yi[])`；`ANYNAME_specific_heat`、`ANYNAME_enthalpy`、`ANYNAME_entropy`、`ANYNAME_mw(double yi[])`、`ANYNAME_speed_of_sound`、`ANYNAME_viscosity`、`ANYNAME_thermal_conductivity`；导数：`ANYNAME_rho_t`（(∂ρ/∂T)_p）、`ANYNAME_rho_p`（(∂ρ/∂p)_T）、`ANYNAME_enthalpy_t`（(∂h/∂T)_p=c_p，直接返回比热）、`ANYNAME_enthalpy_p`（(∂h/∂p)_T）；有化学反应时还需 `ANYNAME_enthalpy_prime(cell, thread, T, Rho, P, yi[], double hi[])` 返回混合物焓并填各物种焓 hi[]（显焓+生成焓，须与 ANYNAME_enthalpy 一致；非反应可省略）。
- 末尾定义 `RealGasFunctionList` 结构体（RGAS_Function 类型）列出各函数指针，**顺序严格按手册**，否则加载失败。函数实参 T(K)、p(Pa)、ρ(kg/m³)、Y_i[]（单组分返回 1.0）应优先于求解器解数组；density 每迭代多次调用须高效；其他辅助函数可从主函数调用（如多组分混合律调各纯组分）。

## 编译与加载（§8.16.5.3，`#L53175-#L53250`）

- 需 C 编译器与系统 make；共享库按架构与版本特定，升级 Fluent/换 OS/换机器须重编。源码放 case 同目录 → 启动 Fluent → 读 case → 编译。
- **GUI**：编译成功库位于架构目录（如 `win64/2d`），默认名 libudf（Windows 为 libudf.dll，Linux 为 libudf.so）。
- **TUI**：`define → user-defined → compiled-functions → compile`；输入 compiled UDF library name（库文件夹名；默认 libudf，文件夹内库名仍为 libudf）；按提示输 C 源文件名（建议全部函数放一个文件，也可多个）、头文件名（可无）；Fluent 编译并放到对应架构目录。
- **加载**：TUI 选 `user-defined-real-gas-model`（单组分）或 `user-defined-multispecies-real-gas-model`（多组分）→ 打开 real gas model → 输共享库文件夹名或完整路径；成功显示消息即激活。

## 示例：理想气体 UDRGM（§8.16.5.4，`#L53251-#L53302`）

ρ=p/(RT)（8.106）；C_p=1006.42 常数；H=C_p T（8.107）；S=C_p ln(T/T_ref)+R ln(p_ref/p)（8.108，T_ref=288.15 K，p_ref=101325 Pa）；c=√(T C_p R/(C_p−R))（8.109）；(∂ρ/∂p)_T=1/(RT)（8.110）；(∂ρ/∂T)_p=−p/(RT)²=−ρ/T（8.111）；(∂H/∂T)_p=C_p（8.112）；(∂H/∂p)_T=(C_p/(ρR))[1−(p/ρ)(∂ρ/∂p)]=0（8.113）。加载后库中 EOS 与物性取代 Fluent 内置。原文代码清单（§8.16.5.4.1）在源文档中以图/OCR 形式残缺，无法逐行转录。

## 边界提示

- 其他示例（ARK 单组分、多组分、反应 UDRGM）见 Fluent Customization Manual。出处：[[Ansys Fluent User's Guide]] §8.16.5。
