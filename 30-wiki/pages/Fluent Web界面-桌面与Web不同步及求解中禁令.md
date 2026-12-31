---
type: concept
title: Fluent Web界面-桌面与Web不同步及求解中禁令
question: Fluent Web 界面与桌面 Fluent 会话之间为什么看不到对方刚改的设置？求解进行中哪些操作被禁止？批处理模式下空闲/超时如何处理？
description: 依据用户指南 §47.1、§47.1.2、§47.3.1.8：Web 端改动不保证立即反映到桌面已打开的对话框/面板，反之亦然，须关闭重开对应面板；计算推进中禁止读写 case/data、启动另一计算、改模型设置与求解/初始化设置。批处理会话的保留与 30 分钟超时规则见另页。
aliases: [Fluent Web desktop sync, Fluent web limitations, Fluent web idle timeout, Fluent web batch session]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.1
    lines: "#L126778-#L126869"
  - book: Ansys Fluent User's Guide
    section: §47.1.2
    lines: "#L126816-#L126840"
  - book: Ansys Fluent User's Guide
    section: §47.3.1.8
    lines: "#L127344-#L127372"
related:
  - "[[Fluent Web界面-启动连接与远程访问]]"
  - "[[Fluent Web界面-批处理空闲超时与远程文件规则]]"
  - "[[Fluent Web界面-Pause与Interrupt的停止语义]]"
  - "[[Fluent空闲超时-自动退出机制与限制]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent Web界面-浏览器环境与显示限制]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Web界面-桌面与Web不同步及求解中禁令

> 覆盖：《Ansys Fluent User's Guide》§47.1.2 Limitations（`#L126816-#L126840`）与 §47.3.1.8 Results Arc 的批处理 Note（`#L127344-#L127372`）。

## 断言一：桌面与 Web 的改动不自动同步

在 Web 界面做的改动**不保证立即反映**到对应桌面 Fluent 会话已打开的对话框、面板和任务页；反之，在桌面会话做的改动也不会自动出现在 Web 已打开面板（`#L126818-#L126822`）。

- **同步方法**：让桌面显示 Web 端改动→关闭再重新打开对应面板/对话框/任务页；让 Web 显示桌面改动→在 Web 会话关闭后重开相应面板。
- 这是设计行为；不要把未刷新误判为设置丢失。

## 断言二：计算推进中的操作禁令

计算推进期间**有意禁止**（`#L126830-#L126840`）：

1. 读/写 case 或 data 文件；
2. 启动另一计算；
3. 修改模型设置；
4. 修改求解/初始化设置（如迭代次数、时间步等）。

要后处理或改设置时，按 [[Fluent Web界面-Pause与Interrupt的停止语义]] 停止到允许状态；Pause 不退出迭代循环，中断才完全退出 journal。

## 批处理会话的保留与空闲超时（补充判据）

- 标准 Fluent 批处理模式默认迭代完成后**不退出**，除非脚本等显式设置文件结束机制（stdin 不再存在）（`#L127352-#L127354`）。
- 批处理计算中出错或被用户中断→journal 停止；若 Web Server 仍运行，Fluent 保持活动并可经 Web 交互，效果同交互式会话（`#L127356`）。
- 若 Fluent Preferences 设了 **Idle Timeout**：Web 界面在指定空闲时间内无活动则 Fluent 关闭；关闭前界面显示倒计时（`#L127358-#L127362`）。
- 若**未设** Idle Timeout：① 批处理会话有显式文件结束机制→自动应用 **30 分钟**超时并立即在 Console 显示消息；计时**只在 journal 停止、批处理会话转为交互式会话后**开始（`#L127364-#L127368`）；② 无显式文件结束机制→不显示消息且 Fluent 保持运行，需手动停止（`#L127370`）。

## 注意

- 30 分钟自动超时不是“批处理运行中就开始计时”，也不是无条件适用于所有批处理；只在该组合条件下触发。Idle Timeout 的完整机制另见 [[Fluent空闲超时-自动退出机制与限制]]。
- Web 界面忙于处理请求时鼠标交互可能受限；大网格性能取决于内存与浏览器。

## 相关

- [[Fluent Web界面-启动连接与远程访问]]：启动连接与环境限制。
- [[Fluent Web界面-批处理空闲超时与远程文件规则]]：远程文件系统、覆盖提示与空闲规则专页。
- [[Fluent Web界面-Pause与Interrupt的停止语义]]：停止层级。
- [[Fluent空闲超时-自动退出机制与限制]]：Fluent 全局空闲超时。
- [[Ansys Fluent User's Guide]]：本页出处章。
