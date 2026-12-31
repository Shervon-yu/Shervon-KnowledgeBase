---
type: concept
title: Fluent图形性能-增强效果预设与FastInteractive禁用条件
question: Fluent 的 Automatic、Enhanced Graphics、Enhanced Performance 三种预设分别开启什么，何时应关闭 Fast Interactive Display？
description: 对比三种性能预设对 Graphics Effects 与 Fast Interactive Display 的开关，说明鼠标交互时对象消失、与最小帧率不兼容等必须禁用快速交互的情形。
aliases:
  - Enhanced Graphics
  - Enhanced Performance
  - Fast Interactive Display
  - Graphics Effects
  - Anti-aliasing
  - Dynamic shadows
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.3
    lines: "#L114238-#L114333"
  - book: Ansys Fluent User's Guide
    section: §40.1.1
    lines: "#L111339-#L111371"
related:
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Fluent光照-三种插值方法与平滑着色条件]]"
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Fluent界面显示与图形驱动已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent图形性能-增强效果预设与FastInteractive禁用条件

> 覆盖：《Ansys Fluent User's Guide》§40.3（#L114238-#L114333）与 §40.1.1（#L111339-#L111371）。

## 性能预设（Preferences → Performance）

在 `File → Preferences...` 的 Performance 分支选择预定义图形效果组合；任一 Graphics Effects 被手动改动后预设自动变为 **Custom**（§40.3.1，#L114258-#L114272）：

| 预设 | Graphics Effects | 其他 |
|---|---|---|
| **Automatic** | 根据当前显卡驱动自动决定开启哪些效果，在图形性能与计算机性能间平衡 | — |
| **Enhanced Graphics** | 开启 Graphics Effects 下全部选项 | 图形优先 |
| **Enhanced Performance** | 关闭 Graphics Effects 下全部选项 | **同时启用 Fast Interactive Display，并令其对重几何自动生效** |
| **Custom** | 用户逐项自选 | 改动鼠标/图形效果后的状态 |

（§40.3.1，#L114258-#L114272）

## Graphics Effects 选项

- **Anti-aliasing**：平滑模型边线、线条与文字（#L114288）。
- **Reflections**：在指定平面生成模型镜像（#L114290）。
- 开启 Reflections、Static shadows、Ground plane grid 三者之一时，Graphics Effects 分支新增 **Plane direction**（效果所在平面）与 **Plane offset**（模型与阴影/反射/地面网格平面的距离）两个字段（#L114282-#L114286）。
- **Static shadows**：在指定基平面上显示模型静态阴影，不随光照条件变化，显卡渲染快、性能影响小（#L114298）。
- **Dynamic shadows**：按当前光照在相应表面显示模型各部分的真实阴影，随模型移动重算，计算上比静态阴影昂贵（#L114306）。
- **Ground plane grid**：在 Plane direction 指定的基平面显示有限网格；并新增 **Grid Lines Color** 字段设置网格线颜色（#L114314）。
- **Update after mouse interactions**：每次图形窗口视图改变后重新显示图形效果；不勾选时鼠标交互过程中不重绘反射/阴影等效果（#L114322）。
- Reflections、Static shadows、Dynamic shadows **不适用于 particle tracking（颗粒轨迹）**（#L114332）。

## Fast Interactive Display 的启用条件与禁用判据

- 性能因素不止预设：模型大小与网格类型、显卡质量、显示对象类型与表面数量、以及 Fluent Preferences 都会影响图形性能（§40.1.1，#L111339-#L111371）。
- 在 Preferences 中 **Fast Interactive Display** 可设 automatic / always on / off（自动/始终/关闭）；该模式下，鼠标交互期间对象可能消失，以换取交互流畅（§40.1.1，#L111339-#L111371）。
- **需要避免交互期间对象消失**：关闭 Fast Interactive Display（设为 off 或不自动启用）即可在交互时保持对象可见（§40.1.1，#L111339-#L111371）。
- **Fast Interactive Display 与 Minimum Frame Rate 不兼容**：需要以最小帧率保证重绘时不应启用 Fast Interactive Display（§40.1.1，#L111339-#L111371）。
- Enhanced Performance 预设会启用 Fast Interactive Display 并令其对重几何自动生效；若启动该预设后发现交互中对象消失，应改用其他预设或手动关闭 Fast Interactive Display（§40.3.1）。

## 适用范围与边界

- 图形效果的可见性要求足够的显卡与驱动：Linux 须用 OpenGL2，Windows 须用 DX11 或 OpenGL2（§40.3，#L114240-#L114256）。
- 这些效果是显示效果，不改变求解结果；对流场/能量等结果无影响。
- 与渲染性能相关的 Fast Interactive Display 仅在交互期间生效；静态出图/动画仍用完整效果（§40.1.1）。

## 相关

- [[Fluent图形显示对象-持久与非持久及刷新规则]]
- [[Fluent光照-三种插值方法与平滑着色条件]]
- [[Fluent界面显示与图形驱动已知限制]]
