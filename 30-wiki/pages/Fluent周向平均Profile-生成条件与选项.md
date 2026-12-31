---
type: concept
title: Fluent周向平均Profile-生成条件与选项
question: Fluent 生成周向平均 Profile 需要什么前提、可选哪些表面与平均方式，速度为什么要转成柱坐标分量？
description: 说明周向平均 Profile 需启用 Turbo Models，仅支持 inlet/outlet/interfaces/planes/iso-surfaces/iso-clips 表面，径向/轴向由机器类型决定；平均方式可选 Mass 或 Area，分布采样可选网格密度或等距，速度自动转柱坐标分量并以 .csv 或 .prof 写出。
aliases: [Fluent周向平均Profile, Fluent Circumferential Averaged Profile, Fluent周向平均]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.6.2.1 Writing a Circumferential Averaged Profile
    lines: "#L32089-#L32126"
related:
  - "[[Fluent边界Profile-读写规则与限制]]"
  - "[[Fluent单参考系MRF设置]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent周向平均Profile-生成条件与选项

> 覆盖：《Ansys Fluent User's Guide》§3.6.2.1（#L32089-#L32126）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

周向平均 Profile 把叶轮机械一圈周向的数据平均成沿径向或轴向的分布，输出为 profile 文件，用于给下游/上游边界指定轴对称入口条件（《Ansys Fluent User's Guide》§3.6.2.1，#L32089-#L32099）。

### 前提条件

- 必须先在 `Domain → Turbomachinery → Turbo Models` 中启用 **Turbo Models**（#L32091-#L32095）。
- 在 Write Profile 对话框中选择 **Circumferential Averaged Profile**（#L32093-#L32095）。

### 可选表面

仅支持以下类型的表面（#L32095-#L32099）：

- 进口（inlet）、出口（outlet）
- 交界面（interfaces）
- 平面（planes）
- 等值面（iso-surfaces）
- 等值剪切面（iso-clips）

### 选项

| 选项 | 取值/行为 | 出处 |
|:---|:---|:---|
| Profile type（径向/轴向） | 由机器类型内部决定，不由用户直接选 | #L32099-#L32103 |
| Averaging Method | **Mass**（质量加权）或 **Area**（面积加权） | #L32103-#L32109 |
| Distribution | **Mesh Density Based** 或 **Equal Distance Based** | #L32109-#L32115 |
| Max Sample Points | 最大采样带/采样点数 | #L32111-#L32115 |

### 速度分量与输出格式

- 选择 `X Velocity`、`Y Velocity`、`Z Velocity` 时，Fluent 自动把速度转换为柱坐标分量；周向平均后的速度**总是以柱坐标分量写出**（#L32115-#L32119）。
- 输出可为 `.csv` 或 legacy `.prof`；CSV 格式文件头带有额外信息（#L32119-#L32125）。
- 对应 TUI 命令：`file/write-circumferential-averaged-profile`（#L32123-#L32125）。

### 适用范围与边界

- 未启用 Turbo Models 时该选项不可用（#L32091-#L32095）。
- 周向平均 profile 与普通边界 profile 的读入/写出规则（同名覆盖、50 个上限、参考系限制）见 [[Fluent边界Profile-读写规则与限制]]；周向平均写出的是柱坐标分量，不受普通点 profile“不能转局部坐标系”的矢量限制（对比 #L32077-#L32083 与 #L32115-#L32119）。
- 旋转机械的参考系选择见 [[Fluent单参考系MRF设置]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent边界Profile-读写规则与限制]]：profile 文件的读入、写出与参考系限制。
- [[Fluent单参考系MRF设置]]：旋转参考系下速度的处理。
- [[Ansys Fluent User's Guide]]：§3.6.2.1 原文。
