---
type: concept
title: Fluent动态分层-分裂坍塌判据与适用条件
question: Fluent 动态分层（Dynamic Layering）何时分裂或合并棱柱层单元，高度型与比例型有何不同，哪些网格与区域条件必须满足？
description: 依据 Fluent 2024 R2 §13.6.2.2，动态分层对棱柱(polyhedra/六面体/楔形/2D 四边形)层按 h_min>(1+α_s)h_ideal 分裂、h_min<α_c h_ideal 坍塌合并；分裂可选高度型或比例型，h_ideal 可随时/crank angle 变化；近运动面单元须全为棱柱，层须单侧面界受围。
aliases: [动态分层, Dynamic Layering, 分层法, Split Factor, Collapse Factor, 棱柱层]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §13.6.2.2
    lines: "#L55715-#L55778"
related: ["[[Fluent滑移网格-动态网格更新方法与适用选择]]", "[[Fluent缸内动网格-曲轴转角与活塞运动设置]]", "[[Fluent动态网格重网格-统一重网格与方法型]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent动态分层-分裂坍塌判据与适用条件

## 单点断言

动态分层只适用于棱柱网格层（3D 多面体、六面体、楔形，2D 四边形）：按邻近运动边界的单元层高度 $h_{min}$ 与理想层高 $h_{ideal}$ 比较，**膨胀时** $h_{min}>(1+\alpha_s)h_{ideal}$（式 13.15）触发分裂（$\alpha_s$ 为 Split Factor）；**压缩时** $h_{min}<\alpha_c h_{ideal}$（式 13.16）触发压缩层与上层合并（$\alpha_c$ 为 Collapse Factor）（§13.6.2.2，`#L55717-#L55745`）。

## 要点

- $h_{ideal}$ 可为常数，也可随流动时间或曲轴角变化（在 Dynamic Mesh Zones 的 Cell Height 中设定，或 DEFINE_DYNAMIC_ZONE_PROPERTY UDF；见 [[Fluent动态区运动-类型与设置口径]]）。
- 分裂选项：**Height Based**——分裂出一个高度为 $h_{ideal}$ 的层，余下 $h-h_{ideal}$；**Ratio Based**——局部新旧层高之比处处恰为 $\alpha_s$（`#L55729`）。动态分层设置与参数在 Dynamic Mesh 任务页 Mesh Methods 的 Layering 选项中启用与设置（`#L55747-#L55757`）。

## 适用条件（§13.6.2.2.1，`#L55759-#L55773`）

1. 紧邻运动 face zone 的所有单元必须是棱柱（3D 多面体/六面体/楔形，2D 四边形）——cell zone 整体可含混合类型。
2. 单元层必须由单侧面边界完全围成，滑移界面情形除外。
3. 几乎在所有情况下动态分层不能与网格自适应同用。
4. 若运动边界是内部 zone，其两侧单元（可有不同理想层高）都参与分层。
5. 若与运动壁相邻的单元不是从边界到边界整段分布，须把参与分层的单元单独分出，并用**滑移界面**从变形单元过渡到相邻非变形单元；对运动内部面，分区须使各 zone 同侧膨胀或同侧坍塌，同一 zone 不能同时包含膨胀与坍塌层。

相关：[[Fluent滑移网格-动态网格更新方法与适用选择]]、[[Fluent动态网格重网格-统一重网格与方法型]]、[[Fluent缸内动网格-曲轴转角与活塞运动设置]]。
