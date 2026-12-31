---
type: concept
title: FluentFW-H声学计算流程-启用源面接收点与信号后处理
question: 在 Fluent 中做 FW-H 气动噪声计算，从启用模型到得到接收点声压频谱的完整步骤是什么？
description: Acoustics 选 Ffowcs Williams & Hawkings；Acoustic Sources 选源面与 ASD/CGNS 格式和写频；Acoustic Receivers 设接收点与 .ard 信号；on-the-fly 出 Acoustic Signals 或读 .asd/.index 后 Compute/Write；Results→Plots→FFT 读 .ard 得声压谱。
aliases: [FW-H workflow, FW-H 设置流程, FW-H acoustics procedure]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.2
    lines: "#L76690-#L77099"
related: ["[[FluentFW-H声学模型-积分法适用条件与流动求解前提]]", "[[FluentFW-H声源数据与接收点设置速查]]", "[[FluentFW-H声压信号自动修剪-两端不完整时段裁掉]]", "[[Ansys Fluent User's Guide]]", "[[FluentKirchhoff积分模型-仅三维波方程同时在线算远程接收点]]"]
supersedes: []
updated: 2026-12-31
---

# FluentFW-H声学计算流程-启用源面接收点与信号后处理

> 覆盖：《Ansys Fluent User's Guide》§23.2（#L76690-#L77047），含 §23.2.5

## 定义

用 FW-H 模型计算声音在 Fluent 中基本分两步：先由时间精确流场得到源面上相关变量（压力、速度、密度）的时间历程；再用第一步收集的源数据算用户指定接收点处的声压信号（《Ansys Fluent User's Guide》§23.2 #L76692）。

## 流程（P-02）

1. **算到合适流场解**。瞬态计算须先达到统计稳态再开始声学分析；建议用监控点等方式确认流动主要统计量不再随时间变化（§23.2 原文）。

2. **启用声学模型**：打开 Acoustics 对话框（`Setup → Models → Acoustics → Edit...`，`Acoustics Model` 任务页），在 Acoustics Options 中打开 Acoustics 并选择 **Ffowcs Williams & Hawkings**；设置模型常数：Far-Field Density $\rho_0$、Far-Field Sound Speed $a_0=\sqrt{\gamma R T_0}$、Free Stream Velocity/Direction（仅开 Convective Effects 时可用，外流绕体强烈建议用）、Reference Acoustic Pressure $p_{ref}$（默认 $2\times10^{-5}$ Pa，用于分贝换算）、Number of Time Steps Per Revolution / Number of Revolutions（稳态+单 MRF 时用）、Source Correlation Length（2D 流场结果时用）；默认值适用于大气压空气（§23.2.1 原文，见 #L76690-#L76700 后）。

3. **指定源面与源数据保存选项**：在 Acoustic Sources 对话框选 Source Zones（可多选发射面，类型不限 wall，也可用 interior 面与 sliding interface），在 Options 选 Export Acoustic Source Data in ASD Format 和/或 CGNS Format 并设 File Name、Write Frequency、Number of Time Steps per File；Apply 后生成 index 文件（§23.2.2 原文）。

4. **定义接收点**：在 Acoustic Receivers 对话框（可从 Acoustic Sources 或 Acoustic Signals 点 Receivers... 打开）设接收点数量、X/Y/Z 坐标；可开 Moving Receivers 并给统一的速度大小与方向；Signal File Name 根名，扩展名固定 `.ard`；接收点应离源面较远、可在计算域外（§23.2.3 原文）。

5. **设时间步并运行**：瞬态双时间步（dual-time）可每时间步或按频率因子时间粗化写源数据；密度基显式 + Explicit Transient Formulation 时可用自适应时间步，并在 Run Calculation 页的 Time Step Size for Acoustic Data Export 指定声数据采样间隔（§23.2.4 原文，见 #L76980-#L77008）。

6. **运行瞬态计算到足够步数**：结束时得到源数据文件（如 `acoustic_example240.asd`）和/或 on-the-fly 算出的声压信号（二者均可）；控制台在每步末打印源数据已写入/追加（#L77004-#L77010）。

7. **取得声压信号**（`Solution → Run Calculation → Acoustic Signals...`）：
   - 若为 on-the-fly：在 Acoustic Signals 的 Options 勾 **Write Acoustic Signals** 并点 Write，将内部缓存中每个接收点的声压数据写入各自 `.ard` 文件（如 `receiver-1.ard`）（§23.2.5.1 #L77016-#L77020）。
   - 若用了源数据文件：Options 勾 **Read Unsteady Acoustic Source Data Files** → **Load Index File...** 选 `*.index`（如 `acoustic_example.index`）→ 在 Source Data Files 选要用的 `.asd` 文件（**必须选连续的文件**）→ 在 Active Source Zones 选要计入的源区 → 在 Receivers 选接收点（可点 Receivers... 新增）→ 点 **Compute/Write** 计算并保存每个接收点的声压数据（§23.2.5.2 #L77034-#L77054）。
   - **重要**：若同时启用了 Export Acoustic Source Data in ASD Format 与 Compute Acoustic Signals Simultaneously，瞬态算完后必须**先**在 Acoustic Signals 勾 Write Acoustic Signals 写出 on-the-fly 数据；若先勾 Read Unsteady Acoustic Source Data Files，on-the-fly 数据会从内存缓存中冲掉。开始声学计算前应先存 case 与 data（on-the-fly 数据随 `.dat` 保存），写完 on-the-fly 信号后再改接收点文件名以免覆盖（#L77056-#L77058）。
   - 只有 FW-H 模型启用时才能计算并写出声压信号（#L77060-#L77062）。

8. **后处理**：信号在 `.ard` 文件中后，用 `Results → Plots → FFT Edit...` 的 Fourier Transform 对话框点 Load Input File... 选 `.ard`；若接收点数据还在内存中可直接用 **Process Receiver**（§23.2.5.4 #L77094-#L77098）。也可用 Ansys Sound 分析声压信号（#L77014）。

## 判据与前提

- 模拟须先得到统计稳定的流场；URANS、LES 或混合 RANS-LES 均可作近场求解（§23.2 原文）。
- 源数据文件必须连续选取；源面选择规则（被封闭的源面会高估内部源贡献）见 [[FluentFW-H声源面选择-多源面限制与通透面四极子项]]。
- 写出的源数据文件默认会自动修剪信号两端不完整段，见 [[FluentFW-H声压信号自动修剪-两端不完整时段裁掉]]。

## 适用范围与边界

- 只适用于声向自由空间传播；不用于管道内或壁面封闭空间（§23.1.2 #L76656）。
- 模型常数、导出格式、文件命名速查见 [[FluentFW-H声源数据与接收点设置速查]]。

## 相关

- [[FluentFW-H声学模型-积分法适用条件与流动求解前提]]
- [[FluentFW-H声源数据与接收点设置速查]]
- [[FluentFW-H声压信号自动修剪-两端不完整时段裁掉]]
- [[Ansys Fluent User's Guide]]
