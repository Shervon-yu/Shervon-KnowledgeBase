---
type: concept
title: Fluent材料创建编辑与用户数据库流程
question: 在 Fluent 2024 R2 中如何创建、重命名、复制、删除材料并保存，如何用自定义 .scm 材料库创建或导出材料？
description: 依据 §8.1，给出 Fluent 材料的修改、重命名、从 Fluent/GRANTA 库复制、新建、删除、排序，以及用户自定义 .scm 材料库的打开、复制、导出与建库步骤。
aliases: [材料创建, Create/Edit Materials, 用户自定义材料库, 材料复制, GRANTA MDS]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §8.1
    lines: "#L49372-#L49827"
related: ["[[Fluent材料库与材料类型速查]]", "[[Fluent温度相关物性-函数类型与温度单位口径]]", "[[Fluent混合物材料-组分物性副本不自动传播]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent材料创建编辑与用户数据库流程

## 目标与入口

完成材料定义：从 Fluent 数据库/GRANTA MDS/自定义库复制，或新建材料并填写与模型有关的物性。入口为 **Setup → Materials** 任务页或 Outline 树 Materials 分支（Fluid → New…），弹出 Create/Edit Materials 对话框（§8.1、§8.1.3，`#L49372-#L49477`）。本地材料保存在 case 文件中，读入新会话仍可用（`#L49596-#L49601`）。

## 操作步骤

1. **修改已有材料物性**：Materials 任务页选中材料 → Create/Edit…；选 Material Type（fluid/solid 等）→ 选中材料 → 在 Properties 区改值 → 点 **Change/Create**。改另一个材料须重复并再次 Change/Create（§8.1.3.1，`#L49478-#L49495`）。
2. **重命名**：选材料 → Name 栏输入新名 → Change/Create；询问是否覆盖原材料的 Question 框：重命名原材点 Yes，新建材料点 No。名称最长 **29 字符**，超长控制台报错；化学式不可改（除非新建）（§8.1.3.2，`#L49496-#L49517`）。
3. **从 Fluent 数据库复制**：Fluent Database… → 选 Material Type 与材料（Properties 区可查看，温变函数只可看不可改）→ **Copy** → Close。复制后可改本地副本，不影响数据库（§8.1.3.3，`#L49518-#L49547`）。数据库约 **675** 种预定义材料，文件 `…/fluent24.2.0/cortex/lib/propdb.scm`（`#L49449-#L49460`）。
4. **从 GRANTA MDS 复制**：GRANTA MDS Database… → 选材料（一次一个）→ 与 Fluent 库相同的复制步骤；需 **GRANTA MDS 独立许可**，许可保持 30 分钟或至程序关闭（以先到者为准），无许可时只显示描述、不显示物性且复制中止；内置 **700+** 固体材料（§8.1.3.4，`#L49548-#L49569`、`#L49461-#L49464`）。
5. **新建材料**：Create/Edit… → 选 Material Type → Name 栏输入新名称（务必改掉默认名，否则会改到已有材料）→ 设 Properties → Change/Create → 询问覆盖时点 **No** 保留原材料并新增 → 输入化学式（未知可留空）→ OK（§8.1.3.5，`#L49570-#L49595`）。
6. **删除**：Materials 任务页选材料点 Delete；或在树中右键材料 → Delete；或在 Create/Edit 对话框选材料点 Delete；不影响全局数据库（§8.1.3.7，`#L49602-#L49623`）。
7. **排序**：Order Materials By 选 Name（默认）或 Chemical Formula；Create/Edit 与 Fluent Database 两对话框各自独立设置（§8.1.3.8，`#L49624-#L49629`）。

## 用户自定义材料数据库（§8.1.4）

- 打开：Create/Edit → User-Defined Database… → Browse 选 **.scm** 文件 → OK；材料按类型列在 User-Defined Database Materials 对话框（`#L49630-#L49679`）。
- 复制：选类型与材料 → **Copy**；点 User-Defined Materials 标题旁图标再 Copy 可一次复制全部；若 case 中已有同名材料，在 New Material Name 对话框输入新名称与化学式（`#L49680-#L49711`）。
- 从 case 导出到库：User-Defined Database… → 选库（输新名并确认可新建）→ Copy Materials From Case… → 在 Copy Case Material 对话框选材料（点标题旁阴影图标全选）→ **Copy**。**不要逐个复制**，否则先前复制材料会被覆盖（`#L49712-#L49739`）。
- 修改库中材料：打开库 → 选材料 → Edit… → Material Properties 中选属性 → Edit… → Edit Property Methods 中选方法 → Edit… 改参数 → OK → Apply → Copy 用于 case 或 Save 写回库（`#L49740-#L49765`）。
- 新建库与材料：Materials 页 → User-Defined Database… → 输库名 → 确认新建 → 空白库对话框 → New… → Material Properties 选类型、填 Name/Formula、从 Available Properties 移入属性 → 逐属性 Edit… 选方法并设参数 → Apply → **Save**；也可向已有库追加材料（`#L49766-#L49819`）。
- 从库删除材料：打开库 → 选材料 → Delete → Save（`#L49820-#L49827`）。

## 边界与提示

- Materials 页只显示当前激活物理模型所需物性；若所设物性需要能量方程（如 ideal gas 密度、温变黏度），Fluent **会自动开启能量方程**，热边界等需用户另行定义（`#L49396-#L49397`）。
- 纯流体与其作为混合物组分的物种是独立对象，改纯流体不会同步到混合物（详见 [[Fluent混合物材料-组分物性副本不自动传播]]）。各材料类型与数据库许可速查见 [[Fluent材料库与材料类型速查]]；温变函数输入见 [[Fluent温度相关物性-函数类型与温度单位口径]]。出处：[[Ansys Fluent User's Guide]] §8.1。
