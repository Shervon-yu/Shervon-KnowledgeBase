---
type: concept
title: Fluent FMU联合仿真-限制与设置步骤
question: Fluent 通过 FMI 导入 FMU 做联合仿真支持哪一类型、有哪些硬限制，参数/局部变量和输入输出映射又该怎样一步步设置？
description: 说明 Fluent 只支持 FMI 2.0 的 co-simulation FMU、仅压力基求解器、只能导入一个 FMU、仅 FMU 支持 restart 时才可重启且 case 须为 *.h5 默认格式；
aliases: [Fluent FMU, Fluent FMU联合仿真, Fluent Functional Mock-up Unit, Fluent FMI 2.0]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.26 Coupled Simulations in Ansys Fluent with Functional Mock-up Unit (FMU) Files
    lines: "#L34115-#L34232"
related:
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Fluent文件格式-CFF与legacy读写规则]]"
  - "[[Fluent自动保存-命名与保留规则]]"
  - "[[Fluent瞬态计算-自动导出设置与限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent FMU联合仿真-限制与设置步骤

> 覆盖：《Ansys Fluent User's Guide》§3.26（#L34115-#L34232）。页型：P-02 操作流程页。

## 目标与前提

Fluent 可用 FMI 导入并使用 **FMU（Functional Mock-up Unit）** 进行联合仿真（co-simulation）：co-simulation 型 FMU 同时包含模型与求解器；耦合时两个仿真参与者**各自独立运行、只交换数据**（《Ansys Fluent User's Guide》§3.26，#L34117-#L34119）。FMI 一般分 co-simulation 与 model exchange 两类。


## 有序步骤
### 硬限制（Important，先核对再配置）

| 限制 | 原文要点 | 出处 |
|:---|:---|:---|
| 只支持 co-simulation | 只支持 co-simulation 类型 FMU 的联合仿真，不支持 model exchange | #L34119-#L34121 |
| 仅 FMI 2.0 | 仅支持使用 **FMI 2.0** 的 co-simulation FMU | #L34121-#L34123 |
| 仅压力基求解器 | 只支持 pressure-based solver | #L34123-#L34123 |
| 只导一个 FMU | 即使 Fluent 支持导入多个 FMU，当前只允许导入**一个** | #L34125-#L34125 |
| 重启受 FMU 能力限制 | 仅当 FMU 本身支持 restart 时才能重启；不支持时中途重启要从头重新初始化运行 | #L34125-#L34129 |
| 重启的 case 格式 | 对支持 restart 的 FMU，只有用默认格式 `*.h5` 保存的 case 才能重启 | #L34127-#L34129 |
| FMU 文件位置 | 重启已导入 FMU 的 case 时，FMU 文件须位于 case 同文件夹，或设置 case 时保存的绝对路径仍有效 | #L34227-#L34231 |


### 导入与映射（§3.26 步骤 1–8）

1. 读入已有 case 或 mesh（#L34131-#L34131）。
2. `File → Import → FMU...`（原文路径写作 `File/Import/FMU`，#L34133-#L34135）。
3. 在 **Import FMU File** 对话框点 `Import...`（#L34135-#L34135）。
4. 在 Select File 对话框选 `*.fmu` 文件，点 OK（#L34137-#L34137）。导入时 Fluent：
   - 自动识别 FMU 的输出变量；
   - 为每个 FMU 输出变量自动创建**同名 Fluent 输入参数**，并链接到该 FMU 输出参数；
   - 若 FMU 不支持 restart，弹出警告（#L34139-#L34139）。
5. 查看对话框中的两组信息（#L34141-#L34145）：
   - **FMU Output Variables / Corresponding Fluent Input Parameters**：名称相同、自动生成，只是信息展示，无需操作；
   - **FMU Input Variables / Corresponding Fluent Output Parameters**：每个 FMU 输入变量需要一个 Fluent 输出参数，初看下拉框可能为空。
6. 为每个 FMU input variable 从下拉框选择对应的 Fluent output parameter；如尚无可用输出参数，需先退出或先按步骤 8 中的路径定义 Fluent 输出参数，再回来完成（#L34147-#L34149）。
7. Fluent 输出参数与 FMU 输入变量用**变量名**建立对应关系，因此 FMU 输入变量名必须与 Fluent 输出参数名匹配（原文 “FMU input variables ... matched by the variable name”，#L34149-#L34151）。
8. 重复至所有 FMU 输入变量都关联了对应 Fluent 输出参数（#L34153-#L34153）。
9. 可选：修改 FMU 参数变量（见下节），或设置 FMU 局部变量监测（见下节）。
10. 点 `OK` 关闭 Import FMU File；Fluent 建立 FMU 输入变量与所选 Fluent 输出参数的链接及数据交换连接；新自动创建的输入参数出现在 `Parameters & Customization → Parameters → Input Parameters` 和 Parameters 对话框中（#L34195-#L34201）。


### 可选设置：FMU 参数变量与局部变量

- 入口：对话框中点 `Select FMU Parameters and Local Variables` 按钮，打开带两个选项卡的对话框（#L34155-#L34159；图 3.22、3.23 界面截图不引）。
- **FMU Parameter Variables** 选项卡：用 `Add...`/`Delete` 增删要改的参数；点 OK 后，编辑所选 FMU 模型参数值的输入框出现在 Import FMU File 的 **Setting FMU Parameters Values** 区，直接调整；参数化研究时每次运行都要重新打开 Import FMU File 修改这些参数值（#L34161-#L34167）。
- 点 `Open Fluent Parameter Dialog Box` 按钮可查看/检查当前 case 的参数（输入/输出参数），必要时在其中定义 Fluent 输出参数（#L34165-#L34167）。
- **FMU Local Variables** 选项卡：用 `Add...`/`Delete` 增删要监测的 FMU 局部变量；点 OK 后，所选变量列在 Import FMU File 对话框的 **FMU Local Variables** 下；Fluent 自动为每个局部变量创建同名输入参数并显示在 **Corresponding Input Parameters**；之后可用 reporting 功能为这些输入参数创建报告定义（如 Expression Report Definition）来监测（#L34171-#L34193）。


### 使用已链接的 Fluent 输入参数（步骤 9）

- 新建的 Fluent 输入参数像普通输入参数一样使用：例如某 FMU 输出变量代表热源项，可将对应 Fluent 输入参数挂到能量方程相关 cell zones 上（#L34203-#L34205）。
- **单位一致性**：输入参数与目标物理量的单位必须一致；若不一致，可另外创建输入参数做单位缩放，或在表达式中使用该输入参数并做换算（见 Fluent Expressions Language）（#L34205-#L34207）。


### 初始化、运行与重启

- **初始化**：初始化 Fluent 解时，同时创建 FMU 实例并初始化 FMU（#L34209-#L34211）。
- **调用时机**：非稳态模拟中 FMU 在**每个时间步的第一次迭代**被调用；稳态模拟中**每次迭代**都调用（原文 “FMU is called at the first iteration of an unsteady simulation, or every iteration in a steady simulation”，#L34213-#L34215）。
- **重启已导入 FMU 的 case**（#L34217-#L34231）：
  1. 加载 case；
  2. 确保 FMU 文件位于 case 所在文件夹，或仍位于设置 case 时指定的绝对路径；
  3. 若该 FMU 不支持 restart：Fluent 重新初始化并从计算起点重新跑；
  4. 若 FMU 支持 restart：加载已有 data 并继续。


## 完成判据与注意

- 仅压力基求解器（#L34123），密度基求解器不可用；求解模式差异见 [[Fluent求解模式与分析能力范围]]。
- 仅一个 FMU、仅 FMI 2.0 co-simulation；model exchange 不支持（#L34119-#L34125）。
- 重启只对支持 restart 的 FMU 且 case 为默认 `*.h5` 格式有效；其余要重新初始化（#L34125-#L34129）。自动保存与文件格式见 [[Fluent自动保存-命名与保留规则]] 与 [[Fluent文件格式-CFF与legacy读写规则]]。
- FMU 的输出经新建输入参数接入 Fluent 场（如能量源项），输入/输出参数的双向数据交换在每个迭代/时间步发生（#L34203-#L34215）。


## 相关

- [[Fluent求解模式与分析能力范围]]：压力基/密度基求解器。
- [[Fluent文件格式-CFF与legacy读写规则]]：`*.h5` 默认 case 格式与 legacy 差异。
- [[Fluent自动保存-命名与保留规则]]：计算过程自动保存与重启所需文件。
- [[Fluent瞬态计算-自动导出设置与限制]]：非稳态数据输出。
- [[Ansys Fluent User's Guide]]：§3.26 原文。