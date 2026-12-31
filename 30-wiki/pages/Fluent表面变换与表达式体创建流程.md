---
type: concept
title: Fluent表面变换与表达式体创建流程
question: Fluent 的 Transform Surface 如何旋转、平移和等距偏移已有表面，Expression Volume 又如何按表达式从域中选出子集并作为表面或体积使用？
description: Transform：对已有表面执行 Translate（x,y,z）、Rotate（中心点与轴角）与 Scale 等变换，不影响用户创建的点/线；Expression Volumes：用表达式定义体积（expression volume 或 cell register volume），可用于等值面、云图、体积分与通量报告；注意单元中心值与节点值差异。
aliases: [Transform Surface, Expression Volumes, Expression Volume Dialog Box, Fluent表面变换, Fluent表达式体积]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §39.1.11–§39.1.12
    lines: "#L110501-#L110624"
related: ["[[Fluent数据表面类型总览与创建入口速查]]", "[[Fluent等值面创建流程]]", "[[Fluent单元寄存器类型与用途总览]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent表面变换与表达式体创建流程

> 覆盖：《Ansys Fluent User's Guide》§39.1.11–§39.1.12（#L110501-#L110624）。页型：P-02 操作流程。

## A. Transforming Surfaces（#L110501-#L110549）

**目标**：由已有表面旋转和/或平移得新数据表面；例：把复杂透平机械叶片表面旋转，在叶片间区域绘图；或生成距离原表面恒定法向距离的新表面（#L110503）。入口：`Domain → Surface → Create → Transform...`（Transform Surface 对话框 p.5667）。

**步骤**
1. 在 **Transform Surface** 列表选要变换的表面。
   - **Important**：transform 操作**不能用于用户创建的表面**，如 lines、points、iso-surfaces 等。若要得到变换后的线/点/等值面或其他用户创建表面，必须手动平移输入点，再到相应对话框（Line/Rake、Point Surface、Iso-Surface 等）另建新表面（#L110521-#L110523）。
2. 设变换参数；可对表面做**平移、旋转、等距（isodistancing）任意组合**（#L110525）：
   - **Rotation**：在 Rotate 下 **About** 框指定旋转所绕点（作为坐标原点；x、y、z 方向同全局坐标；如指定 (1,5,3)，则绕锚定在 (1,5,3) 的 x、y、z 轴旋转）；可输坐标或点 **Mouse Select** 用探针选点。在 Rotate 下 **Angles** 框指定绕 About 所定坐标系各轴的转角；**2D 仅可绕单轴旋转（原文轴名 OCR 缺失，待核）**（#L110527-#L110535）。
   - **Translation**：在 Translate 下填 x、y、z 三个方向平移距离（#L110537）。
   - **Isodistancing**：在 Iso-Distance 下填 d，生成距原表面恒定法向距离的新表面（#L110539）。
3. 可选 **New Surface Name**：默认名 = 表面类型 + 新表面 ID（如 `transform-9`）；重名时用默认名；名称须字母开头（#L110541-#L110545）。
4. 点 **Create**；新名加入 Transform Surface 列表，**原表面保持不变**；Manage... 打开 Surfaces 对话框（#L110547-#L110549）。

## B. Expression Volumes（#L110551-#L110624）

**作用**：按给定判据选域的子集并可视化；也可定义一个表面或体积，供 surface/volume reports 与 report definitions 使用。Expression volume 依语境既可作表面也可作体积：用于云图时表现为表面；用于 volume report definition 时当作体积（#L110553）。

**两种创建途径**（#L110555-#L110571）：
- 用相应 **cell register** 对话框（流程见 [[Fluent单元寄存器类型与用途总览]]）；
- 用 **Expression Volume** 对话框（Fluent Expressions Language 见 p.1037）。
- **Note**：在 cell register 对话框用 **Create Volume Surface** 选项创建的 expression volume，与在 Expression Volume 对话框选一个 cell register 再点 Create 等价；可在 Outline View 的 Surfaces 下查看体积表面的定义来确认（#L110561-#L110569）。

**创建步骤（to create a volume surface）**（#L110573-#L110607）：
1. 读 data 文件或初始化求解：`File → Read → Data...` 或 `Solution → Initialization → Initialize`。
2. （基于 cell register 的体积）先建定义目标体积的 cell register：
   a. 右键 Outline View 中 **Cell Registers** 新建所需类型：`Solution → Cell Registers → New → <cell register type...>`（图不引）；
   b. 保存寄存器前启用 **Create Volume Surface** 选项。
3. 打开 Expression Volume 对话框：`Results → Surfaces → New → Expression-Volume...`（Figure 39.22 不引）。
4. 输入表达式，例如 `StaticPressure<200[Pa]`。
5. 点 **Create** 生成体积。
6. 可在 Outline View 右键该体积选 **Display** 显示；也可在 mesh/contour/vector 等后处理图形对象的 Surfaces 列表中选用。

**Important：同变量可视化的取值越界**（#L110613-#L110623）
- 用与标记单元相同的变量来可视化体积表面，可能显示**超出创建该表面所用范围**的数值。
- 例：温度 iso-values 305 K 到 345 K 的 expression volume，其温度云图可显示 300 K 到 350 K。
- 原因：涉及两个不同但相关的实体——expression volume 按**单元中心值**创建标记；expression volume surface 用于可视化，其表面值由单元中心值**插值**得到，故出现差异。

## 例外 / 未定项

- 原文 Figure 39.21/39.22/39.23 为对话框或对比云图截图，不引（#L110505-#L110515、#L110563-#L110567、#L110595-#L110601、#L110619-#L110623）。
- Rotation 的 2D 旋转轴名、About 坐标方向字母在 OCR 中缺；Angle/坐标步长符号按原文未给，不补。
- Expression Volume 示例 `StaticPressure<200[Pa]` 保留原文写法；表达式语法细节见 Fluent Expressions Language（p.1037），非本节范围。

## 相关

- [[Fluent数据表面类型总览与创建入口速查]]
- [[Fluent等值面创建流程]]
- [[Fluent单元寄存器类型与用途总览]]
- [[Ansys Fluent User's Guide]]
