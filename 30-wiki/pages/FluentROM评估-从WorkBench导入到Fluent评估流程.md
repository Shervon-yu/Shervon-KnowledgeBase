---
type: concept
title: FluentROM评估-从WorkBench导入到Fluent评估流程
question: 如何把 Workbench 中生成的 romz 文件导入另一个 Fluent 系统，并在 Fluent 内评估 ROM 与绘制云图？
description: §35.2：Workbench 对 ROM Builder 单元 Export ROM 存 romz（不可导入产生它的同一实例）；Fluent Setup 单元 Import ROM 并 Update Project；打开 Solution，ROM Edit... 的 Evaluate 标签输入允许范围值并评估；云图关 Node Values，选 ROM Cell Functions...。
aliases: [ROM评估, ROM Evaluation, romz导入, ROM Cell Functions, Evaluate ROM Fluent]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §35.2 Reduced Order Model (ROM) Evaluation in Fluent
  lines: "#L103214-#L103299"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentROM定义-启用插件到选择变量区域流程]]", "[[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]]", "[[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]]", "[[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]"]
supersedes: []
updated: 2026-12-31
---

# FluentROM评估-从WorkBench导入到Fluent评估流程

## 目标与前提

目标：把 Workbench 中建立并导出的 ROM（`.romz`）加载到 Fluent 系统，在允许的参数范围内快速评估并可视化结果（§35.2 #L103214-#L103298）。前提：在 Workbench 中运行 Fluent 并已有 ROM Builder/ROM 结果；**不能把 romz 导入产生该 3D ROM 的同一个 Workbench 实例中的 Fluent 系统**（#L103220）。评估后可用的后处理仅限 Contours、Vectors、Pathlines、XY Plots、Surface/Volume Integral Reports（#L103214）。

## 有序步骤

| 步 | 操作 | 入口/取值 | 注意/产出 | 出处 |
|:---|:---|:---|:---|:---|
| 1 | 从 Workbench 导出 ROM | 右键 **ROM Builder** 单元 → **Export ROM**，把生成的 romz 文件存到目标位置 | 不要导出到产生该 ROM 的同一 Workbench 实例内的 Fluent | #L103220 |
| 2 | 在目标 Fluent 系统导入 ROM | 右键 **Fluent Setup** 单元 → **Import ROM → Browse**，在 Select File 选 romz 文件 | 导入成功后可更新 | #L103226-#L103230 |
| 3 | 更新项目生成解 | 点工具栏 **Update Project** | 生成 Fluent 解 | #L103232 |
| 4 | 打开 Fluent 界面 | 双击 **Solution** 单元启动 Fluent | 载入含 ROM 的系统 | #L103234 |
| 5 | 打开 ROM 对话框 | Setup → Models → **ROM → Edit...**（Reduced Order Model） | — | #L103236-#L103242 |
| 6 | 在 Evaluate 标签查看参数范围 | 点 **Evaluate** 标签 | 列出建 ROM 用到的全部参数及每个参数的**可接受输入范围** | #L103246 |
| 7 | 输入变量值并评估 | 在允许范围内输入参数值，点 **Evaluate** | 得到该参数组合下的 ROM 评估结果；超出范围不可作为有效输入 | #L103250 |
| 8 | 用 Contours 绘云图 | Results → Graphics → Contours → New... → **确保 Node Values 关闭**（ROM 在 cell centers 评估）→ `Contours of` 选 **ROM Cell Functions...**（仅点 Evaluate 后可用）→ 第二个下拉选 ROM 变量 → 选表面（只显示 ROM setup 时定义的评估表面）→ Save/Display | 其他可视化同理使用 ROM 变量 | #L103252-#L103274 |
| 9 | 后续导出 | 需要把 ROM 标量导成 Profile 时见 [[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]] | — | #L103300-#L103322 |

## 评估后限制（同节）

- Evaluate 后**不能继续求解** ROM 解（不是把 ROM 当普通 CFD 继续迭代）（#L103278）。
- 导出的解数据/变量**不包含 ROM snapshot 数据**（#L103280）。
- **Flux and Force Reports 及 report definitions 不能用于 ROM 评估变量**（#L103282）。
- 在 Fluent 中评估 ROM 时，**输出参数不会为 Design of Experiments 更新**（#L103284）。
- 有关哪些报告定义不建议/禁用，见 [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]]；输出参数口径见 [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]。

## 相关

- [[FluentROM定义-启用插件到选择变量区域流程]]
- [[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]]
- [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]]
- [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]
- [[Ansys Fluent User's Guide]]
