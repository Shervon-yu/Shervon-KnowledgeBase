---
type: concept
title: Fluent固体与壳区温度锁定规则
question: Fluent 的温度锁定（lock-solid-temperature）作用于哪些区域、锁定后能量方程与残差如何计算，有什么求解器与稳定化方法限制？
description: Fluent 可锁定全部 solid zones（含 UDF 能量源 cell）与开 shell conduction 的壁温，TUI：solve→set→lock-solid-temperature?；锁定时能量方程仍解且计入残差和，温度在后续迭代不变；仅能量开启且压力基可用；Stabilization Method 不支持 BCGSTAB。
aliases: [Fluent温度锁定, lock-solid-temperature, Fluent冻结固体温度, shell conduction锁定]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.6
    lines: "#L43227-#L43241"
related: ["[[Fluent多孔介质用户输入设置流程]]", "[[Fluent多孔与固体区固定值变量输入速查]]", "[[Fluent多孔介质收敛困难排查树]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent固体与壳区温度锁定规则

> 覆盖：《Ansys Fluent User's Guide》§7.2.6（#L43227-#L43241）。页型：P-01 单点断言页。

## 单点断言

锁定固体/壳区温度（TUI：`solve → set → lock-solid-temperature?`）可冻结所有 solid zones（包括用 UDF 施加能量源的 cells）以及开启 shell conduction 的壁面温度，使温度值在后续迭代不变；但温度输运方程仍在该 cell 求解、该 cell 仍计入残差和；该选项仅当能量方程开启且选压力基求解器时可用，且使用时 Advanced Solution Controls 的 Stabilization Method 不能选 BCGSTAB（《Ansys Fluent User's Guide》#L43229-#L43241）。

## 依据

|  |  |  |
|:---|:---:|---:|
| **操作** | `solve → set → lock-solid-temperature?` | （无公式） |
| **作用范围** | 所有 solid zones 全部 cells（含用 UDF 加 energy source 的 cells）+ 开启 shell conduction 的 walls | 原文 #L43229 |
| **锁定时分方程行为** | 温度 transport equation 仍求解、cell 仍计入残差和；只是值不再变化 | #L43229 |
| **可用条件** | 仅 energy 已启用且 pressure-based solver | #L43237 |
| **冲突选项** | Stabilization Method 下拉的 BCGSTAB 不支持 | #L43239 |
| **替代监控** | 可用其他方式监控 energy 收敛 | #L43241 |

原文未给出可单独选部分 solid zone 的选项：命令作用对象为 all solid zones 与 shell-conduction 壁面（#L43229）。

## 适用范围与边界

- 与固定值（Fixed Values，§7.2.5）区分：固定值是变量方程不在该 cell 求解且不计入残差（#L43123）；温度锁定仍解方程、仍计残差（#L43229）。
- 锁定可随时用同一命令 unlock（原文：“lock / unlock the temperature for solid and shell zones by using the following text command” #L43231-#L43233）。
- 与多孔介质关系：多孔区中 fixed values 可固定温度、 enthalpy 等（§7.2.3.8.19 指向 §7.2.5）；锁定适用于 solid zones 与 shell 壁面（#L43229）。
- 原文 Important/Note 仅列上述两条限制（压力基+能量、禁用 BCGSTAB）（#L43235-#L43241）。

## 相关

- [[Fluent多孔介质用户输入设置流程]]
- [[Fluent多孔与固体区固定值变量输入速查]]
- [[Fluent多孔介质收敛困难排查树]]
- [[Ansys Fluent User's Guide]]
