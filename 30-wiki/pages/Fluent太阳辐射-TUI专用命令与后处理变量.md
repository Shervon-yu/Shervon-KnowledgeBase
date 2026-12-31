---
type: concept
title: Fluent太阳辐射-TUI专用命令与后处理变量
question: 太阳负荷模型有哪些 TUI 专用命令及其默认值/限制，Walls Fluxes 类有哪些太阳负荷后处理变量、各适用于哪类壁面？
description: 依据 §16.3.11.5.6、§16.3.11.6：autosave-solar-data（Linux 串行 -t0）、autoread-solar-data（默认 0）、scattering-fraction（默认 1.0）、ground-reflectivity（0.2）、quad-tree-refinement（0–10）；并查 Solar Heat Flux 与各太阳通量变量。
aliases: [autosave-solar-data, autoread-solar-data, sol-on-demand, solar camera alignment, Solar Heat Flux, solar load TUI commands]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.11.5.6 Text Interface-Only Commands
    lines: "#L66428-#L66512"
  - book: Ansys Fluent User's Guide
    section: §16.3.11.6 Postprocessing Solar Load Quantities
    lines: "#L66514-#L66578"
related:
  - "[[Fluent太阳辐射-模型启用与太阳计算器设置流程]]"
  - "[[Fluent太阳辐射-光线追踪输入项与默认值]]"
  - "[[Fluent辐射后处理-变量类别与符号约定]]"
supersedes: []
updated: 2026-12-31
---

# Fluent太阳辐射-TUI专用命令与后处理变量

## 查询对象与口径

查询 §16.3.11.5.6 的太阳负荷相关 TUI 命令（命令名 → 作用 / 默认值与限制）与 §16.3.11.6 的太阳负荷后处理变量（变量名 → 适用壁面类型与含义）（`#L66428-#L66578`）。命令位于 `define → models → radiation` / `solar-parameters` 菜单下（`#L66498-#L66502`）；后处理变量属 `Wall Fluxes` 类。

## 键值表

### TUI 命令（§16.3.11.5.6，`#L66428-#L66512`）

| 键（命令 / 菜单项） | 对应值 / 写法 | 作用、默认值与限制 | 出处 |
|:---|:---|:---|:---|
| `autosave-solar-data` | 提示输入步数频率、带引号文件名；选择二进制写文件 | 自动把太阳负荷数据存到通用文件；**仅 Linux 串行 `-t0` 可用**；频率默认 **0**=不自动保存 | `#L66432-#L66442` |
| `autoread-solar-data` | 提示读取频率与带引号文件名 | 瞬态（串/并行，v18.2+）自动读取早期版本串行运行生成的太阳数据文件；频率默认 **0**=不自动读 | `#L66444-#L66454` |
| 太阳相机对齐命令 | 将相机方向对齐太阳位置 | 瞬态中随太阳移动显示太阳负荷参数（如 solar heat flux）并截图做动画；需模型已启用太阳负荷 | `#L66456-#L66460` |
| `scattering-fraction` | 取值 0–1；默认 1.0（`#L66036`） | 设在 opaque 面反射的直接辐射中仍留在空间内并均匀分布到全部表面的份额 | `#L66462-#L66468` |
| apply solar load on adjacent fluid cells 命令 | — | 把光线追踪算出的太阳负荷只加到相邻流体单元，即使存在固体或壳体导热区；覆盖默认归属顺序 shell → solid → fluid | `#L66470-#L66478` |
| `quad-tree-refinement` | 默认 **7**，范围 **0–10** | 修改太阳光线追踪最大 quadtree 细化因子 | `#L66480-#L66484` |
| `ground-reflectivity` | 默认 **0.2** | 修改地面反射率 $\rho_g$（式 16.14）；配合 solar calculator 时作为总漫射太阳辐照的一部分 | `#L66486-#L66490` |
| `define → models → radiation → apply-full-solar-irradiation?` | 兼容开关 | 兼容 Fluent 2019 r1 之前设置：把全部太阳负荷只施加到第一波段 | `#L66492-#L66496` |
| 其他太阳负荷命令（solar-parameters 菜单、`sol-on-demand`） | solar-parameters 输入 solar calculator 参数与 illumination 参数；`sol-on-demand` 触发按需计算 | 用 TUI 启用太阳负荷模型、输入参数、按需计算太阳负荷并输出到控制台 | `#L66498-#L66512` |

### 后处理变量（§16.3.11.6，`#L66514-#L66578`）

| 键（变量） | 适用壁面范围 | 含义 | 出处 |
|:---|:---|:---|:---|
| Solar Heat Flux | 不透明壁 | 可见光与红外吸收的太阳通量之和（`solar heat flux`） | `#L66518`、`#L66564` |
| Transmitted Visible / IR Solar Flux | 仅半透明壁与多孔跃层 | 透射的可见/红外太阳通量 | `#L66524`、`#L66566-#L66568` |
| Reflected Visible / IR Solar Flux | 仅半透明壁与多孔跃层 | 反射的可见/红外太阳通量 | `#L66522`、`#L66570-#L66572` |
| Absorbed Visible / IR Solar Flux | 仅半透明壁与多孔跃层 | 吸收的可见/红外太阳通量 | `#L66520`、`#L66574-#L66576` |

## 未定项与边界

- **未定项（原文缺失）**：原文若干 TUI 命令示例与默认数值在该 markdown 中缺失（如 scattering-fraction 示例值、部分默认常数）；表中只记录可核实的名称、路径、默认值与口径，不补猜。
- 稳态：太阳通量在**解初始化时**计算，可直接后处理；任何时刻也可用 `sol-on-demand` 重算（`#L66526`）。
- 变量用于 `Contours` 对话框显示受照区与阴影（`#L66516`、`#L66526`、`#L66530`）；这是太阳光线追踪（Solar Ray Tracing）的后处理；Solar Irradiation 的域内辐射变量见 [[Fluent辐射后处理-变量类别与符号约定]]。
- 动画自动执行命令（§16.3.11.6.1，`#L66536-#L66552`）属操作流程，本查表页不复述逐步操作，见原文节。

## 相关

- [[Fluent太阳辐射-模型启用与太阳计算器设置流程]]
- [[Fluent太阳辐射-光线追踪输入项与默认值]]
- [[Fluent辐射后处理-变量类别与符号约定]]
