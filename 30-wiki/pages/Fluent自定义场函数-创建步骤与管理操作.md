---
type: concept
title: Fluent自定义场函数-创建步骤与管理操作
question: 在 Fluent 中创建自定义场函数的三个步骤是什么，创建后在哪里重命名、删除、保存或加载？
description: §42.5.1–§42.5.2：在 Custom Field Functions 计算器用按钮与 Field Functions 列表构造 Definition，命名（不得与标准场函数重名）后点 Define。Manage... 可查看、删除、重命名、Save/Load，含 report definition 的定义不能导出。
aliases: [Custom Field Function Calculator, 自定义场函数创建, Field Function Definitions Dialog Box, Custom Field Functions]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §42.5.1 Creating a Custom Field Function; §42.5.2 Manipulating, Saving, and Loading Custom Field Functions
  lines: "#L122246-#L122348"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]", "[[Fluent自定义场函数-常数SI单位与上下限]]", "[[Fluent自定义场函数-SI单位口径与面值限制]]", "[[Fluent速度报告-柱坐标分量与相对速度参考系速查]]", "[[Fluent后处理值类型-单元值节点值与面值计算口径速查]]", "[[Fluent自定义场函数-静压比临界速度比与角动量通量定义示例]]", "[[Fluent场变量分类-22类变量表与缩写标志速查]]", "[[Fluent场变量定义-字母序条目与命名族速查]]", "[[Fluent参数化与自定义任务页-右键分支入口速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent自定义场函数-创建步骤与管理操作

## 单点结论

自定义场函数（Custom Field Function，CFF）通过 **Custom Field Function Calculator（自定义场函数计算器）** 定义；定义完成后在**下次保存 case 文件时随 case 保存**，也可另存为独立文件以便跨 case 复用（§42.5 #L122226；§42.5.2 #L122324）。手册将创建过程规定为 **3 步：构造 Definition → 输入 New Function Name → 点击 Define**（§42.5.1 #L122266-#L122290）。

Parameters and Customization 任务页的右键分支集合（含 Custom Field Functions 入口）见 [[Fluent参数化与自定义任务页-右键分支入口速查]]（§51.21 #L158357-#L158366）。

## 创建步骤（§42.5.1 #L122246-#L122292）

| 步骤 | 操作 | 要点/限制 | 出处 |
|---|---|---|---|
| 入口 | **Parameters & Customization → Custom Field Functions → New...** | 打开自定义场函数计算器对话框 | #L122252 |
| **1** | 用**计算器按钮**与 **Field Functions 列表 + Select** 构造 Definition | Definition 文本框**不能直接键盘编辑**；要删内容只能用计算器 **DEL** 从末尾逐字符删除 | #L122268 |
| **2** | 在 **New Function Name** 输入函数名 | 不得与标准场函数名相同（如 velocity-magnitude）；可用文本命令 display/contours 查看预定义场函数完整列表 | #L122280-#L122284 |
| **3** | 点击 **Define** | 求解器创建函数并把它加入可用场函数下拉列表中的 **Custom Field Functions** 组；**新建后或 Definition 为空时 Define 变灰** | #L122286-#L122290 |

- 所有常数必须用 **SI 单位**输入（§42.5.1 #L122256-#L122258；详见 [[Fluent自定义场函数-常数SI单位与上下限]]）。
- 函数定义中可用求解器自带场变量、此前定义的场函数与计算器运算符（§42.5 #L122222）。
- 创建完成后，若要**改名或删除**，须到 **Field Function Definitions** 对话框（计算器中的 **Manage...** 按钮打开，§42.5.1 #L122292）。

## Field Function Definitions（Manage...）对话框操作（§42.5.2 #L122322-#L122348）

打开方式：① 右键 Parameters & Customization 分支下的 **Custom Field Functions → Manage...**；② 点击计算器对话框的 **Manage...** 按钮（#L122326）。

| 操作 | 做法 | 注意 | 出处 |
|---|---|---|---|
| **查看定义** | 在 Field Functions 列表选中函数，Definition 栏显示其定义 | **仅供查看，不可编辑**；要修改必须先 **Delete** 该函数，再回计算器重新定义 | #L122334 |
| **删除** | 选中函数 → **Delete** | 删除后按需重定义 | #L122336 |
| **重命名** | 选中函数 → 在 Name 输入新名 → **Rename** | 不可用标准场函数已占用的名字（如 velocity-magnitude） | #L122340-#L122344 |
| **保存全部函数** | **Save...** → 在 Select File 对话框指定文件名 | 把 Field Functions 列表中所有函数存入文件，用于转移到其它 case 文件 | #L122324、#L122346 |
| **加载函数** | **Load...** → 选择之前保存的文件 | 文件同时是合法 **Scheme 函数文件**，也可用 **File/Read/Scheme...** 加载 | #L122348 |

- **不可导出情形**：若某个自定义场函数定义中引用了 **report definition**，则该定义**不能导出到文件**（§42.5.1.2 #L122318-#L122320）。

## 相关

- [[Fluent自定义场函数-计算器按钮与FieldFunctions列表]]
- [[Fluent自定义场函数-常数SI单位与上下限]]
- [[Fluent自定义场函数-SI单位口径与面值限制]]
- [[Fluent速度报告-柱坐标分量与相对速度参考系速查]]
- [[Fluent后处理值类型-单元值节点值与面值计算口径速查]]
- [[Fluent自定义场函数-静压比临界速度比与角动量通量定义示例]]
- [[Fluent参数化与自定义任务页-右键分支入口速查]]
