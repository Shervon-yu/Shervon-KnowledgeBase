---
type: concept
title: Fluent参数化研究-optiSLang自动生成与优化
question: 在 Fluent 2024 R2 中如何用 optiSLang 自动生成 DOE 设计点或运行优化？操作顺序是什么，AMOP/One-Click 与结果导出各有哪些设置？
description: 依据用户指南 §46.6.3.2 与 §46.7.1：先检查 optiSLang 安装路径，再在 Auto (with optiSLang) 中选 Create DOE 或 Create DOE and Optimize；DOE 设采样类型、样本/水平数与输入上下界（默认当前值 ±10%）；优化配置目标/约束与 AMOP 或 One-Click，完成后查看结果表并导出 CSV/OMDB。
aliases: [Fluent optiSLang DOE, Create Design Points Using optiSLang, Fluent AMOP, Fluent One-Click Optimization, Fluent optiSLang Data Export]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §46.2
    lines: "#L125128-#L125130"
  - book: Ansys Fluent User's Guide
    section: §46.6.3.2（含 §46.6.3.2.1–§46.6.3.2.2.2）
    lines: "#L125533-#L125812"
  - book: Ansys Fluent User's Guide
    section: §46.7.1
    lines: "#L126191-#L126224"
related:
  - "[[Fluent参数化研究-设计点表与CSV导入导出]]"
  - "[[Fluent参数化研究-界面控件与状态]]"
  - "[[Fluent参数化研究-入门流程与功能区]]"
  - "[[Fluent许可等级与功能边界]]"
  - "[[FluentWorkbench集成与外部耦合限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent参数化研究-optiSLang自动生成与优化

> 覆盖：《Ansys Fluent User's Guide》§46.6.3.2 Creating Design Points Automatically（`#L125533-#L125812`）与 §46.7.1 Exporting Designs for optiSLang（`#L126191-#L126224`）；限制引 §46.2（`#L125128-#L125130`）。

## 目标与前提

**目标**：由 optiSLang 生成一批 DOE 设计点，或直接执行优化研究，再把设计点/优化结果交给 optiSLang 后处理。

- 入口：Parametric Ribbon → Design Point → **Auto (with optiSLang)** → `Add Design Points…`，打开 `Create Design Points Using optiSLang` 对话框（`#L125533-#L125544`）。
- 两种目标：只生成样本用 **Create DOE**；同时寻找最优设计用 **Create DOE and Optimize**（需 **optiSLang Pro**，`#L125623`）。
- 定位 optiSLang 的顺序：先查 `AWP_ROOT`，再查 `OPTISLANG_EXE`，最后查 `OPTISLANG_HOME`（`#L125545-#L125622`）。不在 `AWP_ROOT` 常规位置、在其他机器或网络位置时，用后两个变量指定可执行文件。
- 仅安装 optiSLang 即可启动自动 DOE；optiSLang Pro 专属采样类型与优化算法需 Pro 许可。Linux 无图形界面的批处理不能更新 optiSLang 创建的设计点（§46.2，`#L125128`）。

## 有序步骤

### A. Create DOE（只生成设计点）

1. 在 `Create Design Points Using optiSLang` 中选择 **Create DOE**（`#L125545-#L125622`）。
2. 选择 **Sampling Type**（见下表）；按类型填 `Number of Samples` 或 `Number of Levels`，只读字段由界面自动确定。
3. 对样本数不直接可知的类型，读只读的 `Number of Designs` 与 `Calculate` 按钮结果：optiSLang 按水平数、输入/输出参数个数计算。
4. 在输入变量表勾选要纳入的 `Active` 参数，设置可编辑的 `Lower Bound` 与 `Upper Bound`（默认当前值 ±10%）；取消 Active 的参数上下界设为当前值并作为默认值。
5. 是否勾选 `Delete Existing Design Points`：勾选则点 `Create Design Points` 会**删除全部现有设计点**后再生成。
6. 点 `Create Design Points` 生成设计点。TUI 等价入口：`parametric-study/designpoints/auto-create/`。

| 许可/类别 | Sampling Type（`#L125545-#L125622`） |
|:---|:---|
| 默认可用 | Koshal Linear、Koshal quadratic、Full Factorial、Full combinatorial、Central composite、Star Points |
| optiSLang Pro 额外 | D-optimal linear、D-optimal quadratic、D-optimal customizable、Plain Monte Carlo、Latin Hypercube Sampling、Advanced Latin Hypercube Sampling、Space filling Latin Hypercube Sampling、Sobol Sequence |

### B. Create DOE and Optimize（生成并优化）

1. 选择 **Create DOE and Optimize**（需 optiSLang Pro）。在 Parameters Table 确认参与优化的输入参数、Current Value、Active 与上下界（默认 ±10%，`#L125623-#L125812`）。
2. 在 **Criteria** 添加 **Objective**（`Objective → Add Objective`，类型 `MIN` 或 `MAX`，设置 Name、Type、可用表达式、Criteria、Limit）与 **Constraint**（`Constraint → Add Constraint`，关系 `<=` 或 `>=`，同样设置各列）；右键 Type 单元格可 `Delete` 该行。
3. 在 **Optimization Options** 选优化算法 **AMOP** 或 **One-Click (OCO)**；可点 `Configure Settings` 打开对应配置对话框，设置口径见下表。
4. 点 **Run Optimization Study**；Fluent 与 optiSLang 通信，由 optiSLang 生成并更新设计点。TUI 等价入口：`parametric-study/designpoints/auto-create/optimize/`。
5. 需要中途停止：顺序优化用右下角 `Stop`，并行优化用 Ribbon 的 `Stop Optimization`。
6. 完成后查看结果表：AMOP 中不满足任一约束的设计点标红；One-Click 最优设计高亮为绿色。重新打开已有优化研究项目后，再次进入 Create DOE and Optimize 会从 optiSLang 取回优化设置并可再查看结果表。
7. 按需导出：`Open OMDB in Postprocessor` 或 `Export Optimization Results into CSV`。

**停止后果**：中途停止后 optiSLang server 不再保留该批已完成输出，已完成的设计点在 Fluent 中可能显示为 `Failed`（§46.2，`#L125130`；§46.6.3.2.2）。

### C. 导出设计到 optiSLang（§46.7.1）

入口：Parametric Ribbon → **optiSLang Capabilities** → **Data Export**（`#L126191-#L126224`）。

| 选项 | 行为/前提 |
|:---|:---|
| 导出兼容输出文件 | 把已更新设计点详情写成 optiSLang 兼容输出文件，可存到任意位置 |
| Go to optiSLang | 仅当用 optiSLang 创建过 DOE 且 simulation directory 有 `*.opf` 时可用；点击复制 `*.opf` 到工作目录并用 optiSLang 打开。此时与 Fluent **不连接**，在 optiSLang 中的修改不会回写 Fluent |
| Open Designs in Postprocessor | 用生成的兼容输出文件（默认当前 simulation directory）在 optiSLang postprocessor 打开 |
| Open OMDB in Postprocessor | 优化研究更新后，载入 optiSLang Monitoring Database（含所有设计的输入值与响应）查看多种图 |
| Export Optimization Results into CSV | 把优化结果导出为 CSV |

TUI 等价：`export-designs`、`go-to-optislang`、`open-designs-in-optislang-postprocessor`（位于 `parametricstudy/design-points/auto-create/` 菜单）。

## 参数口径与注意

### AMOP 设置项

| 分组 | 设置 | 含义 |
|:---|:---|:---|
| Settings | Refinement Type：Global / Local | Global 全局采样加点；Local 在预期使判据改善最大的区域加点 |
| | Maximum Number of Samples | 优化总样本数（含初始样本与后续迭代） |
| Start Iteration | Sampling Type、Number of Samples | 初始迭代的采样/确定性 DOE 类型及初始样本数 |
| Refinement | Sampling Type、Number of Samples | 细化阶段采样；仅部分类型可用于细化，样本数为每轮细化数 |
| Refinement（Local 专属） | Importance of Sample Density | 局部细化时对样本密度的权重 |
| | Importance of Local CoP | 对局部近似误差大区域的权重 |
| | Importance of Optimization Criteria | 对目标/约束的权重；多目标时关注预期改善最大区域，仅约束时关注预期满足约束区域 |
| | Number of Samples per Iteration | 局部细化每轮生成的设计点数 |
| | Consider Failed Designs | 是否在全局/局部细化中考虑失败设计的位置；不勾选则忽略其密度估计 |
| Convergence | Target CoP | 选定响应的最小 CoP 目标；达到即收敛（Global 用各响应全局 CoP，Local 用所有样本最小局部 CoP） |
| | Maximum Iterations | 初始迭代+细化迭代的最大总数 |
| | Stagnation Iterations | 仅用于局部、基于判据的单目标细化：连续该次数迭代最优设计无改善则停止 |

### One-Click (OCO) 设置项

| 设置 | 含义 |
|:---|:---|
| Maximum Number of Design Evaluations | 最大设计评估次数 |
| Use MOP | 是否用元模型加速收敛、减少评估；计算本身很便宜时可关闭 |
| Seed Value | 随机算法种子，用固定值替代随机值以复现 |
| Stop after the given number of design evaluations without improvement | 在已生成最少评估数后，连续这么多次评估最优个体无改善即停止 |
| Fixed number of design evaluations per iteration | 每轮固定的设计评估数；不填则每轮可变；允许最大值 999 |

## 完成判据与注意

- **DOE 完成**：设计点表出现生成的设计点；若勾 `Delete Existing Design Points`，原有点已被替换。DOE 生成后仍可在表中手动改值、导入导出 CSV 或更新（见 [[Fluent参数化研究-设计点表与CSV导入导出]]）。
- **优化完成**：设置 Criteria 与优化算法后运行；结果表按 AMOP/One-Click 规则标色；导出/OMDB 仅在研究更新后可用。
- **易错点**：中途停止可能导致已完成点标 `Failed`；导出到 optiSLang 后两份数据不再联动；Linux 无图形批处理无法更新 optiSLang 创建的点。
- 参数化研究中使用 Design Point Service/RSM 的设计点更新另有 Workbench 限制，见 [[FluentWorkbench集成与外部耦合限制]]；许可边界见 [[Fluent许可等级与功能边界]]。

## 相关

- [[Fluent参数化研究-入门流程与功能区]]：Auto 入口所在 Ribbon 与初始化流程。
- [[Fluent参数化研究-设计点表与CSV导入导出]]：生成后的设计点表操作与 CSV。
- [[Fluent参数化研究-界面控件与状态]]：优化状态、监控与参数化对比图。
- [[Fluent许可等级与功能边界]]：optiSLang Pro 与 Fluent 许可等级。
- [[FluentWorkbench集成与外部耦合限制]]：Workbench/RSM 关联限制。
- [[Ansys Fluent User's Guide]]：本页出处章。
