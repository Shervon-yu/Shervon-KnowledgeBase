---
type: concept
title: FluentMHD实现-UDF钩子与方程变量分工速查
question: Fluent MHD 模块用哪些 UDF 钩子求解磁感应/电势方程、更新 MHD 变量，并把 Lorentz 力、Joule 热与 DPM 作用耦合进流场？
description: §33.2：感应/电势方程经 UDS 求解，其余 MHD 变量存 UDM；按 UDF 钩子查 UDS 通量、扩散、源项、非稳态项、每迭代更新及动量/能量/DPM 源项分工。
aliases: [MHD UDF钩子, mhd_adjust, mhd_mom_source, MHD UDS与UDM分工]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §33.2 Implementation
  lines: "#L101468-#L101519"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentMHD建模流程-从加载模块到后处理]]", "[[FluentMHD边界-壁面类型与材料可设置项速查]]", "[[FluentMHD模型-导电流体定义兼容范围与求解域]]", "[[FluentUDS设置流程-单相与多相差异]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMHD实现-UDF钩子与方程变量分工速查

## 查询对象与口径

本页按 **MHD 模块内部的 UDF 函数/宏名**查其在求解流程中的分工。MHD 模型是以 **UDF add-on 模块**实现的：磁感应方程与电势方程通过 **UDS 输运方程**求解；外加磁场数据、电流密度、Lorentz 力、Joule 热等其他模型变量存在 **UDM（用户自定义内存）**中（§33.2 #L101470）。函数名与参数顺序按手册 §33.2 原样列出；`ns` 标识标量索引，`eqn` 标识标量/方程索引（§33.2.1–§33.2.3 #L101488-#L101506）。

## 键值表

| UDF/宏（手册写法） | 作用对象 | 作用/说明 | 出处 |
|:---|:---|:---|:---|
| `DEFINE_UDS_FLUX(mhd_flux, ..., ns)` | UDS 对流项 | 定义标量方程的对流通量 | #L101488 |
| `DEFINE_DIFFUSIVITY(mhd_magnetic_diffusivity, ..., ns)` | UDS 扩散项 | 定义标量方程的扩散项 | #L101488 |
| `DEFINE_SOURCE(mhd_mag_source, ..., eqn)` | 磁感应方程 | 感应方程源项，`eqn` 标识标量方程 | #L101490 |
| `DEFINE_SOURCE(mhd_phi_source, ..., eqn)` | 电势方程 | 电势方程源项 | #L101490 |
| `DEFINE_UDS_UNSTEADY(mhd_unsteady_source, ..., ns)` | 瞬态项 | 瞬态算例的附加非稳态源项，`ns` 标识所解标量 | #L101492 |
| `DEFINE_PROFILE(mhd_bc_..., ...)` | 壁面边界 | 用用户 profile 函数施加到感应磁场 Cartesian 分量或电势（原文 OCR 作 DEFINE_PRO-FILE） | #L101496 |
| `DEFINE_ADJUST(mhd_adjust, ...)` | 每迭代开始 | 调整磁边界条件，更新 MHD 相关变量与物性；变量在每次迭代开始时用上一迭代解出的感应磁场更新 | #L101500、#L101518 |
| `DEFINE_SOURCE(mhd_mom_source, ..., eqn)` | 流体动量方程 | 引入 Lorentz 力；`eqn` 标识流体动量 Cartesian 分量 | #L101506 |
| `DEFINE_SOURCE(mhd_energy_source, ..., eqn)` | 流体能量方程 | 引入 Joule 热；`eqn` 为能量方程索引 | #L101506 |
| `DEFINE_DPM_BODY_FORCE(mhd_dpm_force, ...)` | DPM 颗粒 | 对带电颗粒引入 Lorentz 力 | #L101510 |
| `DEFINE_DPM_SOURCE(mhd_dpm_source, ...)` | DPM 离散相 | 更新流体单元内离散相体积分数以及离散相的体积加权电导率 | #L101510 |
| `DEFINE_INIT(mhd_init, ...)` | 初始化 | 在一般 case 初始化期间设置外磁场并初始化 MHD 模型参数与变量 | #L101516 |

## 变量存放与调用口径

| 项目 | 存放/处理方式 | 出处 |
|:---|:---|:---|
| 磁感应方程 | 2 个或 3 个 UDS，对应感应磁场矢量的 Cartesian 分量；由感应方程求解 | #L101486 |
| 电势方程 | 1 个 UDS | #L101486 |
| 电流密度、感应电场、Lorentz 力、Joule 热 | 存入用户自定义内存（UDM） | #L101500 |
| 源项加入的方程 | Lorentz 力以用户源项加入动量方程；Joule 热以用户源项加入能量方程 | #L101506 |
| 固体区与多相 | 感应/电势方程可在固体区解（不计速度项）；多相流只在 mixture 域求解 | #L101494 |

## 未定项

- 手册正文排印的壁面 profile 宏为 `DEFINE_PROFILE` 的 OCR 断字形式 `DEFINE_PRO-FILE`；原书未给出各 `mhd_bc_...` 完整后缀名，本页不补猜（#L101496）。

## 相关

- [[FluentMHD模型-导电流体定义兼容范围与求解域]]
- [[FluentMHD边界-壁面类型与材料可设置项速查]]
- [[FluentMHD建模流程-从加载模块到后处理]]
- [[FluentUDS设置流程-单相与多相差异]]
- [[Ansys Fluent User's Guide]]
