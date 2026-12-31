---
type: concept
title: FluentROM定义-启用插件到选择变量区域流程
question: 在 Fluent 2024 R2 中从启用 ROM 插件到确认 Selected for ROM，需按什么顺序完成哪些步骤，输入/输出参数与变量选择各有什么前提？
description: §35.1：2024 R2 的 ROM 仅适用稳态、牛顿流体、无激波 Ma<1、无辐射。控制台 define/models/addon-module/11 加载，初始化或读 data，建输入参数与至少一个输出参数，再在 Reduced Order Model 对话框选 Variables/Zones 点 Add>> 并确认。
aliases: [ROM定义, Reduced Model定义, ROM addon 11, ROM输入参数, ROM输出参数]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §35.1 Defining a ROM
  lines: "#L103138-#L103213"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentROM评估-从WorkBench导入到Fluent评估流程]]", "[[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]]", "[[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]]", "[[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]", "[[Fluent自定义场函数-创建步骤与管理操作]]", "[[Fluent参数化研究-更新流程与数据初始化]]"]
supersedes: []
updated: 2026-12-31
---

# FluentROM定义-启用插件到选择变量区域流程

## 目标与前提

目标：在 Fluent 中定义 Reduced Order Model（ROM），即选定用于降阶的变量、区域与输入/输出参数（§35.1 #L103138-#L103212）。前提：2024 R2 的 ROM 仅适用于**稳态、牛顿流体、无激波（Ma<1）、无辐射**的模型（#L103142）；启用前必须已至少定义一个输入参数和一个输出参数（§35.4 #L103326）。

## 有序步骤

| 步 | 操作 | 入口/取值 | 注意/产出 | 出处 |
|:---|:---|:---|:---|:---|
| 1 | 启用 ROM add-on | 控制台输入 `define/models/addon-module/11` | 加载 ROM 插件 | #L103146 |
| 2 | 初始化 case 或读入 data 文件 | Solution → Initialization → Initialize；或 File → Read → Data... | 后续建参数与变量基于已有解 | #L103150 |
| 3 | 创建**输入参数** | 对关注量创建输入参数（Case 参数/参数化研究入口） | 可任意选，之后 3D ROM system 可取消不想要的；选太多可能需更多快照以保持精度。数量经验：Low 1–2、Medium 3–6、High >7、Very high >15 | #L103154-#L103158 |
| 4 | 至少创建一个**输出参数** | 若要监测派生量：a) 用所选变量创建自定义场函数（User Defined → Field Functions → Custom...）；b) 建包含该 CFF 的 surface 或 volume report definition（Solution → Reports → Definition → New）；c) 勾 **Create Output Parameter** 后点 OK | 输出参数不影响 ROM，用于 DesignXplorer 更新设计点时监控；最好包含建 ROM 时所选变量；多选会合并为一个值，见 [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]] | #L103160-#L103178 |
| 5 | 打开 Reduced Order Model 对话框 | Setup → Models → **Reduced Order Model → Edit...** | 准备选变量与区域 | #L103180 |
| 6 | 选 Variables 与 Zones | 在列表选择变量（可用自定义场函数）与区域，点 **Add>>** 加入 **Selected for ROM**；在 Selected for ROM 中选项目点 **Delete** 可移除 | 选太多变量/区域使 ROM 文件更大；大模型可选较小区域；**必须选与已定义输入/输出参数对应/相关的变量**（例：输出为 Mass Flow Rate 则变量须选 Velocity，因为质量流率=密度×面积×速度） | #L103182-#L103198 |
| 7 | 检查并确认 | 检查 Selected for ROM 列表，点 **OK** | ROM 定义完成，供后续评估/求解 | #L103204-#L103212 |

## 完成判据与注意

- 完成判据：已启用 ROM 插件；至少一个输入参数与一个输出参数存在；Reduced Order Model 对话框的 Selected for ROM 含正确变量与区域并已点 OK（#L103146-#L103212）。
- 输入参数取值个数只是经验档位（Low/Medium/High/Very high），不是硬性门限（#L103158）。
- 输出参数虽不改变 ROM，但 DesignXplorer 更新设计点时需要它；生成自定义场函数的步骤见 [[Fluent自定义场函数-创建步骤与管理操作]]，参数化更新背景见 [[Fluent参数化研究-更新流程与数据初始化]]。
- 模型/网格层面的禁用项见 [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]]；下一步评估见 [[FluentROM评估-从WorkBench导入到Fluent评估流程]]。

## 相关

- [[FluentROM评估-从WorkBench导入到Fluent评估流程]]
- [[FluentROM结果导出-通过WriteProfile写ROM的cellfunctions]]
- [[FluentROM限制-模型前提几何更新与报告定义禁用清单速查]]
- [[Fluent输出参数-CreateOutputParameter多选仅生成一个合并值]]
- [[Fluent自定义场函数-创建步骤与管理操作]]
- [[Fluent参数化研究-更新流程与数据初始化]]
- [[Ansys Fluent User's Guide]]
