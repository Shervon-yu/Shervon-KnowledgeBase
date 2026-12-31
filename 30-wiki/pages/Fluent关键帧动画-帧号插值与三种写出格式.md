---
type: concept
title: Fluent关键帧动画-帧号插值与三种写出格式
question: Fluent 关键帧动画最多多少帧、帧号如何决定插值、关键帧能改哪些内容，又能写成哪三种格式？
description: 查表页：关键帧动画（Scene Animation）的帧号/插值规则、添加覆盖陷阱、关键帧不可新增几何体、兼容性限制、播放模式与 Key Frames/Picture Files/MPEG 三种写出格式。
aliases:
  - key frame animation
  - Animate dialog
  - Scene Animation
  - Write/Record Format
  - Key Frames
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §40.10
    lines: "#L115459-#L115630"
related:
  - "[[Fluent高级场景编排-对象显隐变换与边界框速查]]"
  - "[[Fluent图形显示对象-持久与非持久及刷新规则]]"
  - "[[Fluent图片保存-格式选择与限制]]"
  - "[[Fluent嵌入仪表盘-布局保存与动画限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent关键帧动画-帧号插值与三种写出格式

> 覆盖：《Ansys Fluent User's Guide》§40.10 Animating Graphics（#L115459-#L115630）。入口：`Results → Animations → Scene Animation`（#L115465），打开 Animate 对话框。注意：§40.10 是**关键帧动画**；流场随时间变化的动画用另一套 Animation Definition（§36.3，见相关页）。

## 帧号与插值规则

- 关键帧是一张张静态视图；Fluent 在两个关键帧之间平滑插值，生成中间帧（#L115475）。
- 一个动画序列最多 **3000 个关键帧**（§40.10.1 与 §40.10.5，#L115503、#L115627）。
- 帧号通过 **Frame number** 指定，决定关键帧在整个序列中的位置。原文示例：总长 31 帧，前视=第 1 帧、侧视=第 16 帧、后视=第 31 帧，各关键帧间插值补足中间帧（#L115505-#L115511）。
- 每建好一个关键帧画面，**先改 Frame number，再点 Add**；不改帧号就点 Add 会覆盖上一个已建关键帧（#L115513-#L115515）。
- Keys 列表选中任一关键帧可在图形窗口回看；删除单个关键帧：选后 Delete；全部重来：Delete All（#L115517、#L115521-#L115523）。

## 关键帧里能改什么、不能改什么

- 两关键帧之间可修改：移动或缩放对象、对象显示/隐藏、颜色、视图等；Fluent 插值生成过渡（#L115475）。
- **必须在建任何关键帧前就创建动画要用到的全部几何对象**；不能关键帧 1 用一批对象、关键帧 2 再新建一个 vector plot 等并入动画；后一帧只能通过 Display Properties 的显隐控制对象是否出现（§40.10.5，#L115621-#L115625）。
- 关键帧动画**不兼容等值面（iso-surfaces）**（#L115481）。
- 路径线的关键帧动画只支持**非持久/全局版** Pathlines 对话框（无 Name 字段）；须在 `File → Preferences...` 的 Graphics 分支启用 `Expose legacy non-persistent graphics`，再在 Outline View 树右键 Pathlines → Edit... 进入（#L115483-#L115485）。

## 播放规则

- 正向播放：Playback 下播放按钮（右起第二个，单右向三角）；反向：play reverse（左起第二个，单左向三角）；Frame 滑尺显示当前帧号及相对位置，可拖滑块跳到指定帧（§40.10.2，#L115527-#L115531）。
- 片段播放：设 **Start Frame / End Frame**（例如总 50 帧只看 20–35）（§40.10.2.1，#L115535-#L115537）。
- 快进/快退：设 **Increment**。例 Start=1、End=15、Increment=2 → 快进按钮显示 1,3,5,…,15；快退按钮显示 15,13,…,1（§40.10.2.2，#L115539-#L115541）。
- **Playback Mode**（§40.10.2.3，#L115543-#L115551）：`Play Once`（默认，不循环）、`Auto Repeat`（从头到尾/反向循环）、`Auto Reverse`（来回往复循环）。
- 停止：点播放控制中间方块按钮；场景很复杂时停止可能有轻微延迟（§40.10.2.4，#L115555-#L115557）。
- 逐帧：右起第三个（竖线+右三角）前进一帧；左起第三个（左三角+竖线）后退一帧（§40.10.2.5，#L115559-#L115561）。
- 回放时使用的 colormap 是**当前激活的 colormap**，而不是“录制”时的那个（§40.10.5，#L115629）。
- 动画更平滑可启用 Display Options 的 **Double Buffering**（减少屏幕闪烁）（§40.10.5，#L115619）。

## 写出格式（Write/Record Format）

| 格式 | 内容 | 要点 |
|---|---|---|
| **Key Frames** | 只含关键帧定义 | 可之后 Read... 回读重播；回读前当前 case/data 必须包含关键帧描述所引用的面体及信息；文件名在 Select File 对话框指定（§40.10.3.1，#L115575-#L115579；§40.10.4，#L115609-#L115613） |
| **Picture Files** | 每帧一张图片 | 选 Picture Files → 先 `Picture Options...` 在 Save Picture 里设参数并 **Apply**（**不要点 Save...**）→ 回 Animate 对话框点 Write... 并填文件名；Fluent 重播动画，把每帧分别存成一个文件（§40.10.3.2，#L115581-#L115597） |
| **MPEG** | 所有帧合成一个 MPEG 文件 | 占盘比逐帧窗口转储少，但图像质量较低；Fluent 先把每帧写为临时 scratch 文件再合并；**Ubuntu 上不支持该格式**（§40.10.3，#L115563-#L115573；§40.10.3.3，#L115599-#L115607） |

## 相关

- [[Fluent高级场景编排-对象显隐变换与边界框速查]]
- [[Fluent嵌入仪表盘-布局保存与动画限制]]
- [[Fluent图形显示对象-持久与非持久及刷新规则]]
- [[Fluent图片保存-格式选择与限制]]
