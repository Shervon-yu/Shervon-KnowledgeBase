---
type: concept
title: FluentSystemCoupling耦合-补丁数据再跑与ip插值文件流程
question: System Coupling 重跑前 Clear Generated Data 会清掉 Fluent patch 数据（如 VOF 体积分数），如何用 *.ip 插值文件在重跑时恢复，哪种更新不支持？
description: §49.9：Clear Generated Data 会清掉 VOF 体积分数等 patch 数据；先在 Workbench 勾 Enable Generation of Interpolation File 生成 *.ip，清数据后在 Fluent File/Interpolate 读入 *.ip（无需再初始化）重跑；不适用于 Design Point updates。
aliases: [interpolation file, patched data rerun, Clear Generated Data, ip file]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §49.9
    lines: "#L133766-#L133893"
related: ["[[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]", "[[FluentSystemCoupling耦合-排错日志文件速查]]", "[[FluentSystemCoupling耦合-运行方式与输入文件]]", "[[FluentSystemCoupling耦合-支持能力与限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentSystemCoupling耦合-补丁数据再跑与ip插值文件流程

> 覆盖：《Ansys Fluent User's Guide》§49.9（`#L133766-#L133893`）；不适用于 Design Point updates。

## 目标与前提

在 System Coupling 案例重跑前，若从 System Coupling 的 Solution 单元执行 Clear Generated Data，则用 Fluent Patch 指定的数据（如多相 VOF 的体积分数）也会被清掉，而 Fluent 需要这些补丁数据才能准确求解；本流程用初始化后生成的 `*.ip` 插值文件在重跑前恢复（`#L133766-#L133893`）。

## 有序步骤

1. 在 Fluent 里 setup 案例**之前**：Workbench → Tools > Options → 左侧 Fluent → 勾选 **Enable Generation of Interpolation File**（`#L133766-#L133893`）。
2. 做 Fluent setup；现在 Fluent 系统初始化后会写出 `*.ip` 文件（`#L133766-#L133893`）。
3. 完成一次 System Coupling 运行后，在 SC 系统的 Solution 单元上执行 Clear Generated Data（`#L133766-#L133893`）。
4. 从 Project Schematic 双击 Fluent 的 Setup 单元打开 Fluent；File → Interpolate... → 选 Read and Interpolate → 点 Read...，浏览选中 `*.ip` → OK 让 Fluent 读入；在 Interpolate Data 对话框点 Close（`#L133766-#L133893`）。
5. 读入 `*.ip` 后**不需要**再初始化 Fluent；关闭 Fluent，继续重跑 SC 案例（`#L133766-#L133893`）。

## 完成判据与注意

- 该 workaround **不适用于 Design Point updates**（`#L133766-#L133893`）。
- 若以重启点恢复而非清数据重跑，见 [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]；失败日志见 [[FluentSystemCoupling耦合-排错日志文件速查]]。

## 相关

- [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]]：重启点与崩溃恢复。
- [[FluentSystemCoupling耦合-运行方式与输入文件]]：Workbench 运行路线。
- [[FluentSystemCoupling耦合-支持能力与限制]]：整体边界。
