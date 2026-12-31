---
type: concept
title: Fluent用户自定义风扇模型设置流程
question: Fluent 何时需要 user-defined fan model，如何通过外部可执行程序周期更新风扇 profile，对话框各参数（Fan Zones、Iteration Update Interval、Output Profile Points、External Command Name）与初始化 (update-userfans)、选 profile、计算和检查的步骤是什么？
description: user-defined fan model 周期更新风扇 profile：设 fan zones、可执行文件、Fan Zones、更新间隔与输出点数；初始化后 console 输 (update-userfans) 创建 profile 名，在 Fan Dialog Box 选压跳、切向、径向速度 profile；计算中写 out.prof 并调程序生成 in.prof。
aliases: [User-Defined Fan Model, Fluent UDF风扇, Fluent自定义风扇]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.8
    lines: "#L48382-#L48527"
related: ["[[FluentProfile类型与插值口径速查]]", "[[FluentProfile配置与使用流程]]", "[[Fluent三维风扇区动量源项公式]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent用户自定义风扇模型设置流程

> 覆盖：《Ansys Fluent User's Guide》§7.8（#L48382-#L48527）。页型：P-02 操作流程页。

## 目标与前提

标准界面对风扇压跳可输常数、压跳关于通过风扇轴向速度的多项式，或用 profile 文件描述压跳为风扇面轴向速度/位置的函数；若用 profile 文件，整个求解过程始终用同一 profile（《Ansys Fluent User's Guide》#L48386-#L48390）。若要随流场发展修改 profile，就须周期更新 profile 本身——这就是 user-defined fan model：生成可执行程序读 Fluent 写出的 fan profile 文件并写回修改版供 Fluent 读；源代码任意语言（如 Fortran/C）；程序由你在标准界面的输入自动调用执行（#L48384-#L48392）。

## 有序步骤

| 步 | 操作 | 说明 | 出处 |
|:---:|:---|:---|:---|
| 1 | 在模型中识别一个或多个 interior faces 作为 fan zones | Setup → Boundary Conditions | #L48404-#L48406 |
| 2 | User Defined → Model Specific → Fan Model... 在 User-Defined Fan Model 对话框输可执行文件名与读写 profile 指令 | 另设 Fan Zones、Iteration Update Interval、Output Profile Points、External Command Name，见下表 | #L48408-#L48410、#L48452-#L48462 |
| 3 | 初始化流场与 profile 文件 | 先用 Solution Initialization 任务页初始化流场（如用速度入口条件），再在 console 输 `(update-userfans)`（括号必输）→创建 wfanprof 中给定的 profile 名 | #L48412、#L48486-#L48488 |
| 4 | 在标准 Fan Dialog Box（p.5036，由 Boundary Conditions 任务页 p.5025 打开）输 fan 参数 | 输 Fan Axis、Fan Origin、Fan Hub Radius；启用 profile 选项并从下拉选 pressure jump、tangential velocity、radial velocity 用的 profile（例 fan_8_pressure_jump、fan_8_tangential_velocity、fan_8_radial_velocity） | #L48414、#L48492-#L48500 |
| 5 | 计算 | console 显示按 Iteration Update Interval 读写 profile；Fluent 写 fan-8-out.prof（pressure、pressure jump、axial/radial/tangential velocity，20 个径向位置），调 fantest 生成 fan-8-in.prof（仅更新的 pressure jump、radial/tangential velocity，故更小）；文件前缀取自对应 fan zone 名 | #L48416、#L48504-#L48510 |
| 6 | 检查结果 | 横向速度：径向≈0、切向随半径增大；静压 XY 图在 r=0.05 m（约半径一半）处：输入 profile 给 fan 处压跳约 97.8 Pa/m，图相符（图7.94/7.95 整页图不引） | #L48514-#L48520 |

## 对话框参数

| 控件 | 取值/示例 | 说明 | 出处 |
|:---|:---|:---|:---|
| Fan Zones | 例 fan-8；可多选 | 外部程序作用的 fan zone(s)；多 fan 可全选（各 fan profile 规格不同也可），程序凭 solution profile 文件中各 fan zone ID 区分；每 zone 调一次、各写独立 profile 文件 | #L48452 |
| Iteration Update Interval | 例 10 | 每 10 次迭代调用可执行程序修改 profile 文件一次 | #L48454 |
| Output Profile Points | 例 20 | Fluent 写 profile 文件的点数；可与外部程序写出的点数相同或不同 | #L48456、#L48506 |
| External Command Name | 例 fan-model | 可执行文件名；Important：不在当前工作目录须输完整路径 | #L48458-#L48462 |
| 示例中 Fluent 写出的文件 | fan-8-out.prof | 含 fan 面静压、压跳、轴向/径向/切向速度， annular 区平均量（annular 区尺寸由 fan 大小与径向点数定） | #L48428、#L48506-#L48510 |
| 示例中程序写出的文件 | fan-8-in.prof | 含更新的 pressure jump、radial/tangential velocity；profile 名任意但须与 wfanprof 中名一致，初始化后显示在 Fan Dialog Box | #L48430-#L48438、#L48482、#L48510 |

## 程序逻辑（示例 fantest.f，原文代码缺 OCR）

1. 调 rfanprof 读 profile 传当前变量给 fantest；2. 对点数循环算：压跳 idp（例为轴向速度 iva 的函数）、旋流/切向速度 ivt（例∝径向位置 ir）、径向速度 ivr（例设 0）；3. 调 wfanprof 按整数 ptype 写 radial 或 point 格式新 profile（格式见 p.1565）（#L48470-#L48482）。

## 完成判据

- console 应按 Iteration Update Interval 打印 profile 文件读写（示例每 10 次迭代）（#L48504）。
- 初始化后 profile 名出现在 Fan Dialog Box；计算后 fan-8-out.prof（Fluent 写）与 fan-8-in.prof（程序生成）存在且后者更小（#L48500、#L48506-#L48510）。
- 结果自洽检查：径向分量≈0、切向随半径增、r=0.05 m 处压跳≈97.8 Pa/m（#L48514-#L48520）。

## 相关

- [[FluentProfile类型与插值口径速查]]
- [[FluentProfile配置与使用流程]]
- [[Fluent三维风扇区动量源项公式]]
- [[Ansys Fluent User's Guide]]
