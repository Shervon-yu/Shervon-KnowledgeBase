---
type: concept
title: Fluent界面-应用窗口显隐与距离角度测量
question: Fluent 中如何切换工具栏/任务页/控制台/图形窗口的显隐，又如何用 Measure 对话框测两点距离或三点角度？
description: 查表页：应用窗口各组件显隐开关与永不隐藏的部分；Measure 对话框测距离/角度的入口、选项、两点/三点选择和清除方法。
aliases:
  - Viewing the Application Window
  - Measure dialog
  - Snap to Node
  - Print to Console
  - 测量距离
  - 测量角度
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.6
    lines: "#L114766-#L114777"
  - book: Ansys Fluent User's Guide
    section: §40.7
    lines: "#L114778-#L114819"
related:
  - "[[Fluent图形窗-鼠标按键功能速查]]"
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent界面-应用窗口显隐与距离角度测量

> 覆盖：《Ansys Fluent User's Guide》§40.6（#L114766-#L114777）与 §40.7（#L114778-#L114819）。

## 应用窗口显隐（§40.6）

- 应用窗口容纳 ribbon、console、多个图形窗口、task page 与树（tree）；默认全部组件显示且一个图形窗口可见（#L114766-#L114774）。
- 用标准工具栏上的显隐按钮可切换 **toolbars、task page、console、graphics window** 的可见性（#L114766-#L114774）。
- **ribbon 与 tree 从不会完全隐藏**：可用标准工具栏按钮隐藏 ribbon 的**内容**，但选项卡名称始终可见（#L114768-#L114774）。
- 想一个窗口里看多个独立图形窗口，用 Managing Multiple Graphics Windows（另见嵌入仪表盘/多窗口页）（#L114774）。

## 距离与角度测量（§40.7）

入口：`View → Display → Measure...`（View 功能区 Display 组的 Measure...）打开 Measure 对话框（§40.7，#L114778-#L114819）。

| 项 | 规则 |
|---|---|
| 测量对象 | Distance（距离）或 Angle（角度），在对话框先选择 |
| Select 2 Points | 启动测距工具，在图形窗口选 2 点 |
| Select 3 Points | 启动测角工具，选 3 点；**第一个选的点是角的顶点**（vertex） |
| 鼠标键 | 选点可用左键或右键 |
| Snap to Node | 启用后点击位置自动吸附到最近节点 |
| Print to Console | 启用后除在图形窗口显示外，还把测量细节打印到 Console |
| 结束 | 测完点对话框的 Close |
| 清除 | 点 Clear、按 Esc，或点工具栏的 Clear selection 按钮，可清除屏幕上的测量标注 |

（§40.7，#L114778-#L114819）

## 适用范围与边界

- Measure 测量的是**当前显示对象上**点选位置之间的几何量；结果取决于点选位置及是否启用 Snap to Node，不改变任何求解/网格数据。
- 该工具不是 probe（取值）工具：取值见鼠标功能页的 Probe 条目；本页只负责几何距离/角度。

## 相关

- [[Fluent图形窗-鼠标按键功能速查]]
- [[Fluent偏好设置-作用范围与存储位置]]
- [[Fluent图形显示对象-持久与非持久及刷新规则]]
