---
type: concept
title: Fluent嵌入仪表盘-布局保存与动画限制
question: Fluent 的嵌入图形窗口仪表盘如何自动或手工嵌入，布局何时保存、动画时哪些对象会更新又有哪些限制？
description: 归纳嵌入仪表盘的定义、自动嵌入偏好、Dashboard 定义对话框与手工嵌入步骤，以及布局保存、动画对象与界面限制。
aliases:
  - Embedded Graphics Window Dashboards
  - 嵌入仪表盘
  - dashboard
  - Solution View 嵌入
  - Automatically embed residuals
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.2
    lines: "#L112917-#L114237"
related:
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Fluent图片保存-格式选择与限制]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Fluent界面显示与图形驱动已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent嵌入仪表盘-布局保存与动画限制

> 覆盖：《Ansys Fluent User's Guide》§40.2（#L112917-#L114237），主体为 §40.2.1 嵌入图形窗口仪表盘（#L112955-#L113222）。

## 定义

嵌入图形窗口（dashboard）把多个图形窗口以“画中画”形式嵌在同一个父窗口（如 Solution View）内，例如在 Solution View 中同时显示残差曲线与报告图；父窗口重绘/更新时子窗口按设定间隔更新（§40.2.1，#L112955-#L113222）。仪表盘可保存动画；嵌入窗口标题形如 `dashboard-n`，是 Results 下的临时对象，关闭会话后删除（#L112955-#L113222）。

## 嵌入方式

### 1. 自动嵌入（Preferences 控制）

- `Automatically embed residuals during calculation`：开始计算时把残差窗口嵌入 Solution View；可拖动改尺寸/位置，右键 **Move Out Embedded Window** 移出；再嵌入用 Residuals 标签右键 **Embed In > 目标窗口**。伴随残差（adjoint residuals）不自动嵌入（§40.2.1.1，#L112955-#L113222）。
- `Automatically embed domain outline (mesh display) upon initialization`：初始化时把全局网格显示嵌入；双击嵌入网格可与父窗口内容互换；父窗口可改为任意对象（右键对象 Display）（#L112955-#L113222）。
- 父窗口选择顺序：scene、contour、vector、pathline、particle tracks；若 3D 且无图形对象，则先建一个平面表面云图（#L112955-#L113222）。

### 2. Dashboard 定义对话框

`Results → Graphics → Dashboard...`：可设 Name、Base Window（可设 none 以平铺不重叠）、Pre-defined Layout、Child Windows，然后 Display/Save（§40.2.1.2，#L112955-#L113222）。显示后拖动调整的布局会随 case 保存；若想改布局需关闭并重新显示；在可见仪表盘内显示另一对象会替换当前活动子窗口并更新定义，要避免改定义可选 Display in New Window（#L112955-#L113222）。

### 3. 手工嵌入

- 先初始化或读入数据；建一个含目标对象的动画定义；在函数图窗的 `Embed in` 中选择动画图窗可让 2D 与监控量随计算更新；布局随 case/data 保存并在开始计算时重新显示。要把嵌入布局保存为动画，须以动画定义作为基础父窗口，并用 2D 图像格式（PPM/TIFF/PNG/JPEG）保存（§40.2.1.3，#L112955-#L113222）。
- 右键 Outline View 对象 → `Embed in > 目标窗口`（保留窗口在数据读入前也可用）；或右键标签 → `Embed In > 目标窗口`；嵌入后在 Outline View 生成 `dashboard-n`（#L112955-#L113222）。
- 已嵌入布局的保存与恢复：拖动窗口边缘改尺寸、拖顶部移动；保存 case & data；下次显示基础窗口或执行 `dashboard-n` 的 Display 即可恢复（#L112955-#L113222）。

## 动画与保存

- 在 Animation Definition 中把已定义仪表盘作为动画对象，先 Preview 再关窗计算；只选一个图形对象类型作为被嵌入窗口（报告图/残差可任意），并在 Record After Every 里设更新频率、Storage Type 选 2D 图像格式（§40.2.1.4，#L112955-#L113222）。
- **只有动画定义里的那个对象在计算中更新**；嵌入的其它对象（例如网格）不会同步更新（#L112955-#L113222）。
- 图像/动画保存不含嵌入窗口的边框与标题栏；边界不属于保存画面（#L112955-#L113222）。

## 限制

- 布局保存以手工创建的仪表盘效果最好；基础窗口须在计算前已显示，否则计算中可能不恢复布局（§40.2.1.5，#L112955-#L113222）。
- 修改 Workbench 的界面设置可能影响布局保留；子窗口内右键菜单受限，双击可切回主窗口获得完整菜单（#L112955-#L113222）。
- 上会话已保存过嵌入布局的对象，`Embed in` 菜单项可能置灰（#L112955-#L113222）。
- Save Picture 前要确保父窗口为焦点窗口，否则保存的可能是别的窗口；仅 2D 图像格式（JPEG/PPM/TIFF/PNG）可用；交换/换回子窗口时布局可能改变（#L112955-#L113222）。

## 同节其余定制（未单独建页）

§40.2 还涵盖叠加层、窗口管理、边界标记、图例/标题、文字注释、色标、光照、渲染选项；其中色标与光照另有独立页，其余属于界面定制说明，不单独建页。

## 相关

- [[Fluent图形显示对象-持久与非持久及刷新规则]]
- [[Fluent色标-Colormap分类与刻度设置速查]]
- [[Fluent光照-三种插值方法与平滑着色条件]]
- [[Fluent后处理报告与图形对象已知限制]]
