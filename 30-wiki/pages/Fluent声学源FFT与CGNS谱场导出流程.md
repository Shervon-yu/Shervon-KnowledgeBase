---
type: concept
title: Fluent声学源FFT与CGNS谱场导出流程
question: 如何对 FW-H 声源面的 ASD 压力时间历程做 FFT 得到频带表面压力谱，并把谱场导出为 CGNS 给 Ansys Mechanical？
description: 需三维瞬态且 Acoustics 启用 Export Acoustic Source Data in ASD Format。四步：Read ASD Files 读索引/源区/ASD；Compute FFT Fields 设加窗截取并计算；FFT Surface Variables 生成频带或单模态变量；Write CGNS Files 设每文件频率数后写出主 cgns、分卷与 .flst。
aliases: [Acoustic Sources FFT, 声学源FFT, acoustic source spectra, CGNS spectrum export]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §23.2.6
    lines: "#L77100-#L77247"
related: ["[[Fluent声学源FFT的SPL为表面压力级不是声压级]]", "[[Fluent声学源FFT变量与谱场导出参数速查]]", "[[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent声学源FFT与CGNS谱场导出流程

> 覆盖：《Ansys Fluent User's Guide》§23.2.6（#L77100-#L77247）

## 定义

瞬态流动计算时，被选为声学源的面区上所有 cell face 的瞬间表面压力时间历程被写入二进制声学源 ASD 文件。ASD 的首要用途是作 FW-H 声学求解器输入；此外还能计算并可视化所存流动压力信号的频谱特性（《Ansys Fluent User's Guide》§23.2.6 #L77102）。对个别 Fourier 模态支持复数振幅；对频带给表面压力级（SPL，dB）与压力时间导数的有量纲功率谱密度（PSD），频带可为定宽或比例带宽（倍频程与 1/3 倍频程）（#L77106）。

**术语警示**：此处的 "SPL" 指 **Surface Pressure Level（表面压力级）**，表征表面上瞬态**流动压力**，不是声学压力、不是 Sound Pressure Level（#L77108-#L77110）。

**导出用途**：可把流动压力复数振幅表面场导出为 CGNS，供 Ansys Mechanical 做谐响应分析时作分布激励力（FLUREAD），并可用 Ansys Mechanical 的声学波方程求解器做频域仿真（如外部湍流引起的车厢噪声）（#L77112）。

## 启用条件

`Run Calculation` 页出现 **Acoustic Sources FFT…** 按钮需同时满足（#L77116-#L77120）：
- 仿真是三维瞬态（three-dimensional transient）算例；
- 已启用 Acoustics Model 对话框中的 **Export Acoustic Source Data in ASD Format**。

## 流程（P-02）

Acoustic Sources FFT 对话框有四个页签：Read ASD Files、Compute FFT Fields、FFT Surface Variables、Write CGNS Files；**前两页签必做**，它们为后续创建表面变量（第三页签）和/或 CGNS 导出（第四页签）准备 Fourier 谱（#L77124-#L77132）。

1. **Read ASD Files**：Active Source Zones 列出所有已做瞬态 ASD 导出的 face zones；Source Data Files 列出可用 ASD 文件（可点 Load Index File… 指定索引文件更新列表，索引文件是 ASCII，含源区列表与 ASD 文件名列表）。在列表中选所需 face zones 与 ASD 文件，点 **Read**；控制台显示数据信息（#L77134）。
2. **Compute FFT Fields**：Spectral Resolution 显示统计性质（取决于采样率=时间步长与信号长度=仿真时长）；可勾 **Clip Time to Range** 并在 Sampling Data 修改 Min/Max 后点 **Re-Estimate Spectral Resolution**；**Window Function** 选项与单信号 FFT（Plot/Modify Input Signal 对话框）相同；**默认使用完整信号与 Hanning 窗**；点 **Compute** 开始 FFT（#L77144）。
3. **FFT Surface Variables**（需要表面变量/面积平均时）：选 Modes/Frequency Bands 与 Spectrum Property 后点 **Create** 创建新的 Fluent 变量；变量只在已做 Fourier 变换的 wall face zones 上定义，其他 face zone 上显示零值；可用于等值线图等后处理或导出到 CFD-Post（#L77162）。变量命名与数量限制见 [[Fluent声学源FFT变量与谱场导出参数速查]]。
4. **Write CGNS Files**（需要给 Mechanical 时）：在 Processed Source Zones 选要导出的区域；可选 Reduce Frequency Series 并设 Min/Max frequencies 与 Number of Frequencies to Skip（谨慎，见下）；设 **Number of Frequencies per File** 与 File Name 后点 **Write**；输出主 CGNS 文件（无编号，含网格数据与指向其他文件的链接）、若干分卷 CGNS 与 `.flst`（ASCII，列出导出频率）（#L77214-#L77234）。

## 判据与注意事项

- **存储区（storage area）**：读 ASD 压力信号时 Fluent 动态分配大内存数组存压力历程与 Fourier 谱。**Overwrite Signals by Spectra** 开：谱覆盖原时间信号（之后不保留），要改 Clip Time to Range 或换窗函数重算，须先点 **Clean Up Entire Storage Area** 再重新读 ASD；关：可反复重算，只需点 **Clean Up Only FFT Results**。用完对话框或继续瞬态计算前建议释放该存储区（可很大）（#L77152-#L77154）。
- 点 Clean Up Entire Storage Area 或 Clean Up Only FFT Results 不仅释放谱存储数组，也会**删除所有已创建变量**（#L77212）。
- **点探针**：压力历程读入并保留在存储区时，可在已读表面区内建点探针（Create → Point… 建 point surface，探针取已读表面区上离点最近的 face center），位于 Point Probes for Time Signals 组的 Existing Points 列表；Print Coordinates 打印坐标；**Extract Signals** 把所选探针压力历程输出为 ASCII 文件（默认探针名加 `.dat`，可用 File Name 指定前缀），可用 Fourier Transform 对话框（Process File Data → Load Input File...）分析（#L77160）。
- **Reduce Frequency Series**：跳过频率（如每隔一个 Fourier 模态导出）会人为粗化频率分辨率；宽带噪声谱的 Fourier 振幅依赖频率分辨率，导出的振幅**不会**按增大的频率步自动重缩放，保留原计算值（#L77214）。
- 导出数据量：完整谱场磁盘空间约等于墙压历程 ASD 文件总大小；按 Number of Frequencies per File 分卷写出，应在避免超大单文件与过多小文件间取合适值；总频率数见 Compute FFT Fields 页的 Number of Modes（#L77216）。
- **CGNS 文件命名与路径**：File Name 填 `wall_pressure_spectrum` 时生成 `wall_pressure_spectrum.cgns`、`wall_pressure_spectrum_1.cgns`、`wall_pressure_spectrum_2.cgns`、`wall_pressure_spectrum.flst`；File Name 留空则命名为 `cgns`、`1.cgns`、`2.cgns`、…、`flst`。首个 CGNS（无编号）含网格数据及指向其他 CGNS 的链接；导入 Mechanical 只需指定首个文件，同目录其余文件自动导入；`.flst` 列出导出频率。**File Name 不得包含相对路径**：否则 CGNS 链接也写入该路径，只有把首个 CGNS 文件移到对应位置后才可读。Windows 上 CGNS（多链接）若放在网络磁盘读写很慢，强烈建议把 CGNS 文件放在本机内置磁盘或直连 USB 盘（Fluent 导出与 Mechanical 导入皆同）（#L77234-#L77246）。

## 适用范围与边界

- 仅三维瞬态且已选 ASD 格式导出时可进入该流程；SPL 的含义边界见 [[Fluent声学源FFT的SPL为表面压力级不是声压级]]。
- 声源数据与接收点设置见 [[FluentFW-H声源数据与接收点设置速查]]。

## 相关

- [[Fluent声学源FFT的SPL为表面压力级不是声压级]]
- [[Fluent声学源FFT变量与谱场导出参数速查]]
- [[FluentFW-H声学计算流程-启用源面接收点与信号后处理]]
- [[Ansys Fluent User's Guide]]
