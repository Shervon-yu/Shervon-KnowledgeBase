---
type: concept
title: Fluent声学源FFT变量与谱场导出参数速查
question: 声学源 FFT 页签里有哪些频带类型、变量命名规则、数量上限与 CGNS 导出选项？
description: 可选 Set of Modes、Octave Bands、1/3 Octave Bands、Constant Width Bands；模态给振幅实/虚部，频带给 SPL(dB) 与 dp/dt 的 PSD；可保留全部倍频程与 1/3 倍频程，外加密 20 定宽频带与 20 单频模态（变量号 0–19）；名称带中心频率如 250Hz；Create 打印面积平均 dB；CGNS 按每文件频率数分卷。
aliases: [Acoustic Sources FFT variables, octave band SPL PSD, FFT surface variables]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.2.6
    lines: "#L77162-#L77247"
related: ["[[Fluent声学源FFT与CGNS谱场导出流程]]", "[[Fluent声学源FFT的SPL为表面压力级不是声压级]]", "[[FluentFW-H声源数据与接收点设置速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent声学源FFT变量与谱场导出参数速查

> 覆盖：《Ansys Fluent User's Guide》§23.2.6（#L77162-#L77247）

## 频带/模态类型（P-04）

| Modes/Frequency Bands 选择 | 含义 | Spectrum Property 变量 | 出处 |
|:---|:---|:---|:---|
| Set of Modes | 单个 Fourier 模态 | 每指定模态一对变量：复数 Fourier 振幅的实部与虚部 | #L77168、#L77184 |
| Octave Bands | 与标准工程倍频程对应的比例带宽 | 频带两类变量：SPL（dB）；压力时间导数的有量纲 PSD（压力平方/时间平方） | #L77172-#L77174、#L77186-#L77188 |
| 1/3 Octave Bands | 与标准工程 1/3 倍频程对应的比例带宽 | 同上 | #L77176-#L77178 |
| Constant Width Bands | 用户定义等间距频带 | 同上 | #L77180-#L77182 |

- 变量只在已做 Fourier 变换的 wall face zones 上定义，其他 face zones 显示 0；可等值线绘图（Acoustics 类中带 asfft 限制的变量，Table 42.21）或导出 CFD-Post（#L77162）。
- SPL 转 dB 默认用 $2\times10^{-5}$ Pa；可在 Acoustics Models 对话框选 FW-H 改 Reference Acoustic Pressure（#L77186）。
- 面积平均与输出：对任意频带类型，点 Create 时把频带滤波 RMS 压力涨落求面积平均后转 dB 打印到控制台；若选 PSD 变量类型也打印面积平均频带 PSD；只打印结果压力谱所覆盖的频带。勾 **Write Area-Avg Data** 并填文件名 → 按 XY Plot 文件格式写 ASCII（推荐扩展名 `.xy`）；勾 **Plot Area-Avg Data** → 点 Create 时在图形窗口画柱状图（Figure 23.13）（#L77190-#L77192）。

## 变量数量上限与命名（P-04）

| 项 | 规则 | 出处 |
|:---|:---|:---|
| 可同时保留 | 所有倍频程与 1/3 倍频程频带的 SPL 与 dp/dt PSD；外加最多 **20** 个定宽频带的 SPL 与 PSD；外加最多 **20** 个单独频率的实部/虚部振幅 | #L77204 |
| 倍频程/1-3倍频程命名 | 名称含频带中心频率，如 `SPL for Octave Band at 250Hz (dB)`、`PSD of dp/dt for 1/3-Octave Band at 1.25kHz` | #L77204 |
| 定宽频带/用户频率命名 | 变量简单编号 0–19；对应关系由 Create 时控制台打印的表给出 | #L77204-#L77208 |
| 超过 20 个 | 按每批 20 个分部分处理；在 Existing Variables 中选已处理变量点 **Remove Selected Variables** 删除后再处理下一批 | #L77210 |
| 清理按钮 | Clean Up Entire Storage Area 或 Clean Up Only FFT Results 还会移除所有已创建变量 | #L77212 |

## CGNS 导出选项（P-04）

| 项 | 规则 | 出处 |
|:---|:---|:---|
| 处理对象 | 在 Processed Source Zones 列表选要导出的区域 | #L77214 |
| Reduce Frequency Series | 可选：设 Min/Max frequencies 与 Number of Frequencies to Skip（跳频步长）；会人为粗化频率分辨率，导出振幅不自动重缩放、保留原值 | #L77214 |
| 数据量 | 完整谱场磁盘占用约等于墙压历程 ASD 文件总大小 | #L77216 |
| Number of Frequencies per File | 每个 CGNS 文件含多少频率；总频率数见 Compute FFT Fields 页的 Number of Modes | #L77216 |
| File Name 与输出 | `wall_pressure_spectrum` → `wall_pressure_spectrum.cgns`（网格+链接）、`_1.cgns`、`_2.cgns`、`.flst`（ASCII 频率列表）；留空则为 `cgns`、`1.cgns`、`2.cgns`、…、`flst` | #L77224-#L77234 |
| 链接导入 | 首个 CGNS 含网格与链接；导入 Mechanical 只需首个文件，同目录其余自动导入 | #L77234 |
| File Name 禁相对路径 | 指定相对路径会使 CGNS 链接也含该路径，需把首文件移到对应位置才可读 | #L77240-#L77244 |
| Windows 存放 | 多链接 CGNS 在网络磁盘很慢；建议放在本机内置磁盘或直连 USB 盘（Fluent 导出与 Mechanical 导入皆同） | #L77246 |

## 适用范围与边界

- SPL 是表面流动压力级而非声压级，见 [[Fluent声学源FFT的SPL为表面压力级不是声压级]]。
- 操作步骤见 [[Fluent声学源FFT与CGNS谱场导出流程]]。

## 相关

- [[Fluent声学源FFT与CGNS谱场导出流程]]
- [[Fluent声学源FFT的SPL为表面压力级不是声压级]]
- [[FluentFW-H声源数据与接收点设置速查]]
- [[Ansys Fluent User's Guide]]
