---
type: concept
title: Fluent求解动画-存储类型与回放导出速查
question: Fluent 的 Solution Animation 可动画哪些对象、帧频率按什么计数、存储类型（In Memory/PPM/HSF/PNG/JPEG/TIFF）与导出格式（.cxa、图片序列、视频）各有哪些限制和回放选项？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.19，Solution→Activities→Create→Solution Animations... 定义动画：帧频率按 Iteration/Time Step/Flow Time 的 Record after every 计数；存储类型 In Memory、PPM/HSF/PNG/JPEG/TIFF；
aliases: [Solution Animation, Animation Definition, Animation Playback, .cxa, HSF, PPM, 求解动画, 动画导出]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.19
    lines: "#L107100-#L107411"
  - book: Ansys Fluent User's Guide
    section: §36.19.1
    lines: "#L107116-#L107203"
  - book: Ansys Fluent User's Guide
    section: §36.19.2
    lines: "#L107204-#L107275"
  - book: Ansys Fluent User's Guide
    section: §36.19.3
    lines: "#L107276-#L107405"
  - book: Ansys Fluent User's Guide
    section: §36.19.4
    lines: "#L107406-#L107411"
related: ["[[Fluent瞬态统计与通量报告口径]]", "[[Fluent稳态统计采样-向量幅值的两种口径]]", "[[FluentExecuteCommands-When选项与执行时机速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent求解动画-存储类型与回放导出速查

## 查询对象与口径

计算中可由 Fluent 生成动画的对象：mesh（主要用于动网格）、contours、vectors、pathlines、particle tracks、scenes、XY plots、report plots、residuals、dashboards。计算前先指定要动画的变量/图形类型与保存频率；计算结束可回放、改视角（mesh/contour/vector/pathline/particle track）、保存为图片序列或视频（§36.19，`#L107104`）。入口：Solution → Activities → Create → Solution Animations...（`#L107116` 附近）；回放：Results → Animations → Solution Animation Playback Edit...（`#L107204` 附近）。

## 键值表

| 键（对话框字段/选项） | 取值/规则 | 说明/限制 | 出处 |
|---|---|---|---|
| Record after every + 计数 | Iteration / Time Step / Flow Time | 决定每隔多少创建一个新帧 | `#L107120-#L107122` |
| Storage Type | In Memory；PPM Image（2D）；HSF File（3D）；PNG Image；JPEG Image；TIFF Image | HSF 可高压缩并用 HOOPS Viewer 在 iOS/Android 交互查看；PPM 可用 ImageMagick `convert -adjoin sequence-2_00*.ppm sequence2.gif` 合并成 GIF | `#L107124-#L107134` |
| Storage Directory | 默认与 case 同目录（相对路径 "."）；手动指定则为绝对路径，共享/异目录运行时不会自动更新 | — | `#L107136-#L107140` |
| Animation View | 选定 Animation Object 后才可设；Preview 预览；Use Active 保存当前图形窗视图 | — | `#L107142-#L107144` |
| Append File Name With | time-step / iteration / flow-time；flow-time 可设 Precision 有效位数 | 让帧文件名带更有意义的编号 | `#L107146-#L107148` |
| Animation Object | Mesh...、Contours...、Vectors...、Pathlines...、Particle Tracks...、Scene...、XY Plot...、Report Plot... | 也可 New Object；若动画 residuals，确认 Residual Monitors 里 Plot 已开 | `#L107150-#L107192` |
| 动画定义创建前注意 | 灯须计算前定义；保持颜色范围恒定须在 Contours/Vectors 关 Auto Range；Scene Description 的高级操作不入帧（镜像等视图修改会入）；含标题须计算前让标题显示 | 历史 | `#L107194-#L107202` |
| Playback Mode | Play Once（默认）/ Auto Repeat / Auto Reverse | Auto Repeat 从头到尾或反向循环；Auto Reverse 往返 | `#L107220-#L107222` |
| Frame / Start Frame / End Frame / Increment | 例：Start 1、End 15、Increment 2 快进显示 1,3,5,…,15 | 可只播放片段（如第 20–35 帧） | `#L107216-#L107218` |
| 回放视图 | 鼠标平移/旋转/缩放；选或重选另一序列后修改丢失；HSF 与 In Memory 3D 动画可取消 Use Stored View 在回放中操控视图；双缓冲（Display Options）可减闪烁 | — | `#L107206-#L107214` |
| 删除序列 | Delete / Delete All；In Memory 未存盘序列删除即永久丢失；带动画定义的序列须在 Outline View 右键动画定义对象删除 | — | `#L107228-#L107230` |
| Write/Record Format = Animation Frames | Write 保存 `.cxa` + 每帧 `.hmf` 到当前工作目录；HSF/PPM 存储时自动保存 `.cxa`+`.hsf`/`.ppm`（同 Storage Directory） | In Memory 的 `.cxa`/`.hmf` 退出即失，除非先 Write 保存；`.cxa` 含关联文件列表与顺序 | `#L107238-#L107242` |
| Write/Record Format = Picture Files | 每帧一个图片文件，命名为序列名+动画序号+帧号（如 pressure-contour_1_0002.ps）到当前工作目录 | Picture Options... 设置后不要在 Save Picture 对话框点 Save...；AVZ、VRML 不支持写动画图片；Write 会回放并逐帧保存 | `#L107244-#L107251` |
| Write/Record Format = Video File | Video Name + Video Options...；格式 MP4（最常用）/AVI/FLV/MOV/MPEG（mpeg_play 解码，省盘但画质低）；MPEG 在 Ubuntu 不支持 | FPS、Resolution（Original/4K/2K/WUXGA/1080p FHD/720p HD/480p SD/custom）、Quality、Advanced Quality（Bitrate Quality、H.264 压缩）；**学术许可无 Video Options**；Preferences 可存首选视频设置（学术许可不适用） | `#L107252-#L107288` |
| Read...（§36.19.4） | 在 Playback 对话框点 Read... 选择 `.cxa` | 可在任意 Fluent 会话读回，**无需先读对应 case 与 data（甚至完全不读）** | `#L107406-#L107411` |

## 未定项与例外

- 原文未给出 `.cxa`/`.hmf` 具体二进制格式，只说 `.cxa` 列出关联文件与顺序；PPM、PNG、JPEG、TIFF 的压缩参数未展开。
- 视频导出的可用性依许可类型与操作系统（学术许可无 Video Options；Ubuntu 无 MPEG 保存）。
- 回放帧计数：Frame scale 显示当前帧号与相对位置；按钮位序原文以"右起第几个/左起第几个"描述，未给按钮图标名称。

## 相关

- [[Fluent瞬态统计与通量报告口径]]
- [[Fluent稳态统计采样-向量幅值的两种口径]]
- [[FluentExecuteCommands-When选项与执行时机速查]]
