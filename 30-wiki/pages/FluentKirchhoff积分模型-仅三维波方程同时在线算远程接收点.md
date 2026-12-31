---
type: concept
title: FluentKirchhoff积分模型-仅三维波方程同时在线算远程接收点
question: Fluent 的 Kirchhoff 积分模型在什么条件下可用，与 FW-H 如何共存，信号文件与接收点有哪些限制？
description: 仅用于配波方程模型的三维声学仿真，在 Acoustics Model 勾 Remote Receivers 激活；积分面只能选一个（建议二次曲面/等值面）；接收点对话框与 FW-H 共用，但信号扩展名固定 .ark、始终自动修剪，过短不完整则不写并告警；Moving Receivers 被忽略；仅 on-the-fly；与 FW-H 的 ASD 导出并用时须切回 FW-H 做读源计算。
aliases: [Kirchhoff integral model, Kirchhoff acoustics, .ark signals]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.3.5
    lines: "#L77402-#L77444"
related: ["[[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]]", "[[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]", "[[FluentFW-H声源数据与接收点设置速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentKirchhoff积分模型-仅三维波方程同时在线算远程接收点

> 覆盖：《Ansys Fluent User's Guide》§23.3.5（#L77402-#L77444）

## 定义与启用（断言）

Kirchhoff 积分模型可用于配声学波方程模型的三维声学仿真；在 Acoustics Model 对话框勾 **Remote Receivers** 激活，随后 Wave Equation Options 框出现 **Kirchhoff Integral Options** 子框与相关按钮（《Ansys Fluent User's Guide》§23.3.5 #L77404）。

## 设置与限制

| 项 | 规则 | 出处 |
|:---|:---|:---|
| 积分面 | 点 Integration Surface... 从可用 surface 列表选；最有用的是二次曲面（`Domain → Surface → Create → Quadric`）与等值面；当前实现**只能选一个**面用于积分 | #L77412 |
| 接收点 | 点 Define Receivers... 打开与 FW-H 相同的 Acoustic Receivers 对话框；两模型**共享接收点**、不必设两遍 | #L77420 |
| 信号扩展名 | Kirchhoff 信号文件名扩展名固定为 `.ark`（FW-H 为 `.ard`） | #L77420、#L77428 |
| 写信号 | 点 Write Signals 把远程接收点处算出的声信号写成 ASCII 文件；写出的 Kirchhoff 信号**始终自动修剪**；若信号太短尚未含完整声压数据则不写，并在 Fluent 控制台打印警告 | #L77422 |
| 移动接收点 | Moving Receivers 仅 FW-H 支持；当前 Kirchhoff 实现忽略该选项 | #L77426 |
| 存储 | 结果信号存于内存、并在 data 文件中按 FW-H 与 Kirchhoff **分开存**，故可同时使用并比较；ASCII 接收点文件共享同一用户指定文件名根，仅扩展名不同（`.ard` FW-H / `.ark` Kirchhoff） | #L77428 |
| 运行模式 | Kirchhoff 当前**只支持 on-the-fly 模式**：瞬态仿真每时间步后计算下一组接收点信号样本；不带 FW-H 的 read-and-compute 模式 | #L77430 |

## 与 FW-H 共用同一次瞬态流仿真的步骤（P-02 摘要）

1. 选 Wave Equation 模型，并同时勾选 **Export Acoustic Source Data in ASD Format** 与 **Remote Receivers**（#L77432）。
2. 在 Export Options 框的 Define Sources... 为 FW-H 指定积分（源）面（#L77436）。
3. 在 Kirchhoff Integral Options 框的 Integration Surface... 为 Kirchhoff 指定一个积分面（#L77438）。
4. 瞬态流仿真中每时间步：求解声学波方程，并用 Kirchhoff 积分推进远程接收点声信号；同时以 ASD 格式导出 FW-H 源数据；仿真结束后点 Write Signals 写出 Kirchhoff 信号（#L77440）。
5. 切到 **FW-H 模型**，在 Run Calculations 任务页用 Acoustic Signals... 从 ASD 文件做读源计算（#L77442）。

## 适用范围与边界

- 只限三维波方程模型；二维轴对称不支持波方程（§23.3 #L77254）。
- 信号修剪定义见 [[FluentFW-H声压信号自动修剪-两端不完整时段裁掉]]（同页说明）。

## 相关

- [[Fluent声学波方程模型-低马赫数混合仿真与同时域同网格]]
- [[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]
- [[FluentFW-H声源数据与接收点设置速查]]
- [[Ansys Fluent User's Guide]]
