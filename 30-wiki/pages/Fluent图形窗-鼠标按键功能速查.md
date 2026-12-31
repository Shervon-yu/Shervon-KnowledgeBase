---
type: concept
title: Fluent图形窗-鼠标按键功能速查
question: Fluent 图形窗口的鼠标按键可分配哪些功能，框选放大、旋转缩放、探针和鼠标滚轮各是什么行为？
description: 查表页：列出 Box Select 三态、Pan、Probe、Roll-Zoom、Rotate、Set View Center、Zoom 等可分配功能及滚轮、探针、3Dconnexion 等注意事项。
aliases:
  - Navigation preferences
  - 鼠标功能
  - Box Select
  - Roll-Zoom
  - Probe
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.5
    lines: "#L114676-#L114765"
related:
  - "[[Fluent界面-应用窗口显隐与距离角度测量]]"
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent图形窗-鼠标按键功能速查

> 覆盖：《Ansys Fluent User's Guide》§40.5（#L114676-#L114765）。

## 设置入口

`File → Preferences...` → **Navigation** 分支控制鼠标按键映射；Theme 下拉可选预定义鼠标配置，只要改动了任一鼠标功能，Theme 自动变为 **Custom**（§40.5，#L114676-#L114765）。鼠标功能只对**图形窗口**生效；XY 图/直方图窗口的鼠标行为不同（见 XY 图页）。在图形窗口按任一鼠标键都会把该窗口设为活动窗口（#L114678）。

## 可分配功能查表

| 功能 | 行为 |
|---|---|
| **Box Select** | 拖框选：从左向右拖→选中**完全位于框内**的表面与体；从右向左拖→选中**与框接触**的任何表面或体 |
| **Box Select Add** | 框选规则同上，但每次选择**追加**到已有选择而不是替换 |
| **Box Select Toggle** | 框选规则同上，但框选到已选中的表面/体时将其**取消选中**（反选） |
| **Pan** | 按住键拖动平移视图；松开按键或光标离开图形窗口即结束 |
| **Probe** | 在图形窗口选对象查询信息：Probe 下拉选 short description → 仅把所点对象身份打印到 console；long description → 显示更详细的对象信息 |
| **Roll-Zoom** | 按住键拖动按方向旋转/缩放：水平拖→绕屏幕法向轴旋转；竖直拖→向下拖放大、向上拖缩小；松开按键或光标离开即结束 |
| **Rotate (Pan in 2D)** | 拖动旋转视图：水平拖绕屏幕 X 轴（横向轴）旋转，竖直拖绕屏幕 Y 轴旋转；2D 中表现为平移；松开按键或光标离开即结束 |
| **Set View Center** | 把所选点移到图形窗口中心 |
| **Zoom** | 按住拖出以按下点为锚点的缩放框：从左向右拖→放大框内区域填满窗口；从右向左拖→缩小窗口区域以落入框内（缩小视图） |

（§40.5，#L114676-#L114765）

## 注意事项

- **鼠标滚轮**：当 Mouse wheel 被设为 Zoom 时，它的行为是 **Roll-Zoom** 而不是框选 Zoom；求解器迭代期间用鼠标滚轮缩放无效。要在计算期间缩放，把 Roll-Zoom（类滚轮行为）或 Zoom 分配到其他按键组合（#L114752-#L114756）。
- **Esc**：取消图形窗口中的所有表面选择（#L114758-#L114760）。
- **Probe 两种取值来源不同**：悬停显示的 probe values 是从结果插值而来；点击 probe 打印到 console 的值基于 colormap。手设范围（而非自动计算范围）时两者易不一致；打印值与悬停值可能不匹配（#L114724-#L114730）。要在悬停时显示 probe 值，须点击指针工具栏中的 probe 按钮，并在 Preferences 的 Appearance → Selections 启用 Hover-Over Probe Values（#L114716-#L114722）。
- **3Dconnexion Space 系列**（Mouse、Pilot、Navigator）不被 Ansys Fluent 支持（#L114762-#L114764）。

## 相关

- [[Fluent界面-应用窗口显隐与距离角度测量]]
- [[Fluent偏好设置-作用范围与存储位置]]
- [[Fluent图形显示对象-持久与非持久及刷新规则]]
