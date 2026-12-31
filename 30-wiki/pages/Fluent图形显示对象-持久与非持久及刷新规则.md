---
type: concept
title: Fluent图形显示对象-持久与非持久及刷新规则
question: Fluent 的图形对象分为哪两类，各自的创建入口、保存方式与过期刷新规则是什么？
description: 区分随 case 保存的持久图形对象与默认隐藏的非持久对象；说明两类对象的创建入口、数据缺失处理，以及 [Out of Date] 的刷新与右键菜单失效处理。
aliases:
  - 持久图形对象
  - 非持久图形对象
  - Expose legacy non-persistent graphics
  - Out of Date 刷新
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.1
    lines: "#L111293-#L112916"
  - book: Ansys Fluent User's Guide
    section: §40.2
    lines: "#L112917-#L112953"
related:
  - "[[Fluent嵌入仪表盘-布局保存与动画限制]]"
  - "[[Fluent真实材质渲染-启用限制与颜色指派层级]]"
  - "[[Fluent光照-三种插值方法与平滑着色条件]]"
  - "[[Fluent关键帧动画-帧号插值与三种写出格式]]"
  - "[[Fluent显示状态与视图-镜像周期不随view保存]]"
  - "[[Fluent图片保存-格式选择与限制]]"
  - "[[Fluent界面显示与图形驱动已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[FluentLIC-方向不敏感与使用限制]]"
supersedes: []
updated: 2026-12-31
---

# Fluent图形显示对象-持久与非持久及刷新规则

> 覆盖：《Ansys Fluent User's Guide》§40.1（#L111293-#L112916）与 §40.2 导语（#L112917-#L112953）。

## 定义

Fluent 的图形显示（网格、云图、profile、矢量、迹线、场景）按设置是否随 case 文件保存分为两类（§40.1，#L111307-#L111311）：

| 类别 | 创建入口 | 保存与复用 | 默认可见性 |
|---|---|---|---|
| 持久图形对象（persistent） | `Results → Graphics → … → New...`（如 Contours → New...） | 设置随 case 文件保存，可在计算中复用、加入场景/动画 | 界面正常显示 |
| 非持久对象（non-persistent） | 通常为 `Edit...` 入口（如全局 Mesh Display 的 Edit、Draw Profiles、Draw Mesh） | 不随 case 保存，只对当前显示生效 | 已弃用，默认隐藏；需在 `File → Preferences → Graphics` 启用 **Expose legacy non-persistent graphics** |

判据：需要保存定义、重复显示、加入 scene/动画/嵌入布局 → 选 **New...** 创建的持久对象；只做一次性的显示状态调整 → Edit... 类非持久对象（多数已隐藏，且在关闭后部分选项回退，例如 Draw Profile 在关闭对话框后恢复原状）。

## 数据来源与缺失处理

- 部分图形直接使用从 data 文件读入的变量；data 文件中包含哪些变量取决于写文件时激活的模型（§40.1，#L111295）。
- 当前模型设置下求解器需要、但 data 文件缺失的变量：被置为默认值；要得到正确图形，应先迭代一次以生成这些变量的值（#L111295）。
- 离散相模型的颗粒轨迹属于另一套显示入口（Displaying of Trajectories），不走本页的通用图形对象（#L111303）。

## 过期刷新（[Out of Date]）

- 修改已显示的项目后，图形窗口顶部可能标记 **[Out of Date]**；在该图形窗口内右键 → **Refresh Display**（§40.2，#L112939-#L112945）。
- 右键不弹菜单：说明右键被设为 Zoom 或 mouse-probe and long description；到 View 功能区 Mouse 组把右键动作改成其他功能（#L112947）。
- 刷新网格显示时，Fluent 取的是**全局 Mesh Display 对话框当前勾选的表面**，不一定是当初出图时的选择；因此刷新结果可能与原显示不一致，必要时重新设置表面（#L112949-#L112951）。

## 适用范围与边界

- 本页只判定对象持久性与刷新口径；各类图形的具体参数见同批各子页：真实材质渲染、等值线取值、迹线导出、LIC、嵌入仪表盘、色标、光照等。
- 非持久对象的可用性取决于 Preferences 是否暴露 legacy 入口；在默认配置下用户在界面中看不到这些對象（#L111311）。
- 使用场景（scene）保存的是图形对象引用的显示状态，不改变对象本身的持久性分类；详见嵌入仪表盘与场景组合页。

## 相关

- [[Fluent嵌入仪表盘-布局保存与动画限制]]
- [[Fluent真实材质渲染-启用限制与颜色指派层级]]
- [[Fluent光照-三种插值方法与平滑着色条件]]
- [[Fluent图片保存-格式选择与限制]]
