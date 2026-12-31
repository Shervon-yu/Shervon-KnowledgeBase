---
type: concept
title: Fluent纤维模块加载-有效case前提交互应答与重载速查
question: Fluent 连续纤维模块加载前需要什么，加载途中对预置源项与 mixture 的提问各应如何回答，case 路径变化后怎样重载？
description: §34.1–§34.2：模块位于 addons/fiber，须已设置或读入有效 case；经 Fiber Model 或 TUI 模块号 2 加载。预置源项问询：新 case 可答 yes；已有 case 答 no 以免覆盖。遇 mixture 且干法纺丝答 yes。路径变化后用 UDF Library Manager 卸载再重载。
aliases: [连续纤维模块加载, addons/fiber, Fiber Model模块, 纤维预置源项应答]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §34.1–§34.2 Installing and Loading the Continuous Fiber Module
  lines: "#L102068-#L102123"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent纤维注射属性-定义流程与单孔口径]]", "[[Fluent纤维模型设置-UDM挂钩与源项UDF流程]]", "[[Fluent纤维并行-纤维迭代全在host进程执行]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent纤维模块加载-有效case前提交互应答与重载速查

## 查询对象与口径

查的是 **Continuous Fiber（连续纤维）add-on 模块**的安装位置、加载入口、交互提问的应答后果，以及 case 迁移后的重载办法（§34.1–§34.2 #L102068-#L102122）。该模块位于标准安装的 `addons/fiber`，由 UDF 库和预编译 Scheme 库组成，必须先加载激活才能求解纤维（#L102070）。

## 键值表：加载入口与交互应答

| 键/情境 | 对应值/行为 | 条件/后果 | 出处 |
|:---|:---|:---|:---|
| 加载前提 | 仅当 Fluent case 已设置（set）或读入（read）为有效 case 时，才可加载模块 | 无有效 case 不能加载 | #L102074 |
| GUI 入口 | Physics 选项卡 → **More**（Models 组）→ **Fiber Model...** | 加载后打开 Fiber Model 对话框 | #L102080 |
| TUI 入口与模块号 | 列出 add-on 模块后输入模块号 **2** 加载 | 同时加载 Scheme 库（GUI/TUI）与 UDF 库 | #L102090 |
| 标准 fiber 源项 UDF 预置提问 | 问是否把所有标准 fiber 源项 UDF 预设给全部 fluid zones：答 **yes** 自动指派；答 **no** 源项留待选 none/constant/UDF | **读入已有 case 应回答 no**，否则已存源项设置被 UDF 覆盖 | #L102090-#L102100 |
| 已定义 mixture material 时的提问 | 若已定义 mixture material，会再询问；**干法纺丝（dry spinning）回答 yes** | 仅出现于已定义 mixture material 的 case | #L102102-#L102104 |
| 未预置源项时 | 须自行检查 UDM 分配、挂 `fm_adjust`、逐区设源项 | 见 [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]] | #L102106 |
| 加载成功标志 | UDF 库出现在 UDF Library Manager 中，且基础设置自动完成 | 之后仍须确保 UDM 已分配 | #L102108 |
| UDM 分配前提 | **不初始化流场，UDM 不会正确分配**；基于已收敛 case 时先初始化，再重读 data 文件 | 否则 UDM 未分配即用会出错 | #L102112 |
| 设置保存与加载 | 模块设置随 case 保存并下次自动加载，但记录的是**绝对路径** | 安装目录或 case 位置改变后不能自动加载 | #L102114 |
| 路径变化后的重载 | 读 case 后在 UDF Library Manager（User Defined → User Defined → Functions → Manage...）选 fiber 库 → **Unload** → 重新加载 | 先前设置和参数保留 | #L102116-#L102122 |

## 未定项与注意

- 本页不引用 §34.1–§34.2 的对话框截图；数值与菜单名按原文正文转录。
- 加载后默认预置源项仅在使用新 case 或愿意覆盖既有源项设置时选 yes；旧 case 选 no 的后果见上表（#L102098）。

## 相关

- [[Fluent纤维注射属性-定义流程与单孔口径]]
- [[Fluent纤维模型设置-UDM挂钩与源项UDF流程]]
- [[Fluent纤维并行-纤维迭代全在host进程执行]]
- [[Ansys Fluent User's Guide]]
