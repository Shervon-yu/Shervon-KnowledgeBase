---
type: concept
title: Fluent光线追踪渲染-启用入口与限制
question: Fluent 的真实感光线追踪（raytracing）从哪里启用，它不能用于哪些视图、图像与动画？
description: 说明 Raytracing Display 对话框的启用与显示设置、动画的两种制作路径，以及正交视图、单色保存、2D 窗口、关键帧动画等限制。
aliases:
  - raytracing
  - Raytracing Display
  - 真实感渲染
  - Live Raytracing Display
  - Ground Shadow
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.4
    lines: "#L114334-#L114675"
related:
  - "[[Fluent真实材质渲染-启用限制与颜色指派层级]]"
  - "[[Fluent嵌入仪表盘-布局保存与动画限制]]"
  - "[[Fluent图片保存-格式选择与限制]]"
  - "[[Fluent后处理报告与图形对象已知限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent光线追踪渲染-启用入口与限制

> 覆盖：《Ansys Fluent User's Guide》§40.4（#L114334-#L114675）。

## 启用步骤

1. 先显示要做光线追踪的图形对象（网格、云图、矢量、迹线、颗粒轨迹、LIC、场景均可）；网格对象配合真实材质颜色效果最好（§40.4，#L114344-#L114346）。
2. `View → Graphics → Raytracing Display...` 打开 Raytracing Display 对话框（#L114348-#L114350）。
3. 可选 **Live Raytracing Display**：使 Background 选项卡中控制的改动立即反映到光线追踪窗口（该窗口只在点 Display 后可见）（#L114358）。
4. 可选 **Ground Shadow** 让对象按所定义光照与环境光在环境上投阴影；启用时可用 **Fix At** 选轴把阴影位置锁在平面上（如 +Z 为上则锁 Z）（#L114360-#L114362）。
5. 可选 **Keep Effects (Hide Environment)**：保留所选环境的光照/反射效果但不显示环境本身（#L114368）。
6. 在 3D HDRI Images 列表选环境；想要光照效果必须选环境，可在模型后再选背板（backplate）（#L114370-#L114372）。
7. 用 Vertical、Horizontal、Spin 调环境相对模型的方向与外观（基于当前视角，而不是固定 XYZ 原点，故相同数值不保证一致外观）；View Zoom 滑块调视场，Model Scaling Factor 调模型整体缩放；Lock Model Location in Environment 可固定模型在环境中的位置，但可能引起畸变，可用 Ground Height (distortion mitigation) 滑块缓解；Intensity/Color 调环境光强与颜色（#L114374-#L114380）。
8. 可选 **Show Backplate** 用颜色或静态图片作背景（#L114384-#L114386）。
9. 点 **Display** 渲染；点 **Save** 只保存对话框设置而不必先显示（可控制光线追踪图片的保存设置而不渲染）（#L114390）。
10. （可选）切到 **Rendering** 选项卡设质量：CPU Threads（超过可用核数时取最大可用核）、Quality（质量越高渲染越久）、渲染时长（到时间 Fluent 截取并保存到文件）；再点 Display 或 Save（#L114392-#L114406）。

注意：Raytracing 窗口不可交互；模型及 3D 环境的方向、缩放与位置要在点 Display 前于当时活动的普通图形窗口中调整好（#L114408-#L114410）。

## 动画的两种路径

1. **计算中直接保存光线追踪图像**：先建含 **Raytracer Image** 选项的动画定义（光线追踪图像仅支持 PNG/JPEG 等 2D 图像格式）；在 Raytracing Display 调好环境/背板并更新显示；在 Rendering 选项卡点 Save Picture... 确认分辨率（决定动画图像尺寸）后 Apply（§40.4.1.1，#L114422-#L114448）。动画定义必须在开始计算前创建（#L114420）。
2. **先存 HSF 动画、事后用 Playback 转光线追踪**：计算时 Storage Type 选 HSF File；`Results → Animations → Playback Edit` 选动画序列 → `Picture Options...`（Save Picture）勾 **Raytracer Image**、设 Format/Resolution 并 Apply/Close；在 Raytracing Display 设好环境/背板/渲染选项后 Display 再 Close（或直接 Save 跳过渲染）；给 Video Name 点 Write 保存光线追踪动画，Video Options... 可改帧率与视频格式（§40.4.1.2，#L114450-#L114492）。该路径可把光线追踪渲染放到计算后、用其他资源完成。
- 转换 HSF 动画为光线追踪动画时可改：光照（增删光源）、相机方向、Raytracing Display 中所有设置；**不能改渲染所用材质**（§40.4.1.2，#L114494-#L114504）。

## 保存带嵌入图的真实感图片

- Save Picture 中勾 **Raytracer Image**：保存纯光线追踪场景图（含背板）；不勾：可保存光线追踪窗口内嵌入 2D 图的组合图（§40.4.2，#L114506-#L114532）。
- 嵌入流程：显示待 raytrace 的对象并 Display → 右键光线追踪窗口标题栏 **Move Out Embedded Window** → 另外在**新窗口**显示要嵌入的 2D 图/对象 → 右键各 2D 图标题栏 `Embed in > Raytracing` → 点光线追踪窗口使其活动 → Save Picture 且**不勾** Raytracer Image 保存（#L114534-#L114560）。
- 光线追踪窗口按当前窗口分辨率尺寸保存；取消 Use Window Resolution 另设分辨率只会改嵌入的其他（图）窗口缩放，不会改光线追踪窗口本身尺寸（#L114562-#L114564）。

## 限制

（§40.4.4，#L114662-#L114674）

1. 含光线追踪显示的嵌入窗口仪表盘**不随 case 文件保存**。
2. 光线追踪显示**不能用正交视图（orthographic）**，因光线追踪计算本质要求透视。
3. 与 Save Picture 的 **Monochrome**（单色）选项不兼容：若光线追踪窗口嵌入普通图形显示（如网格），普通窗口会单色而光线追踪窗口仍彩色。
4. 仅支持含 **3D 表面**的图形窗口；只含 2D 显示（如 XY 图或 2D 格式的动画）的窗口不能 raytrace。
5. **Scene animations（关键帧动画）与光线追踪显示不兼容**。

## 适用范围与边界

- 环境列表（Alps Field Midday、Evening Sky、Industrial Workshop、Snowy Path 等）和背板（Ground and Mostly Sky、Space、Water and Mostly Sky 等）是内置图片资源；它们的名称不影响物理结果（§40.4.3，#L114566-#L114660）。
- 本页只讲启用与限制；材质定义见真实材质页，图片格式通则见图片保存页。

## 相关

- [[Fluent真实材质渲染-启用限制与颜色指派层级]]
- [[Fluent嵌入仪表盘-布局保存与动画限制]]
- [[Fluent图片保存-格式选择与限制]]
- [[Fluent后处理报告与图形对象已知限制]]
