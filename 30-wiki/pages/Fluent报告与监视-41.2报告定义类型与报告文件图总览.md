---
type: concept
title: Fluent报告与监视-41.2报告定义类型与报告文件图总览
question: Fluent 2024 R2 的 §41.2 将报告定义分成哪些类型，报告定义、报告文件和报告图如何分工，使用滑动平均时最容易误设哪一个取样选项？
description: §41.2 导航：报告定义在每次迭代/时间步末计算一个量或一组值，可分表面、体积、力/力矩、通量、网格、气动阻尼、DPM、UDF、表达式九类；报告文件写盘、报告图显示，时间平均在瞬态中须按时间步或流动时间取样。
aliases: [Report Definitions, 报告定义类型, Report Files, Report Plots, Monitoring Solution Data]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §41.2 Monitoring and Reporting Solution Data
  lines: "#L116750-#L117483"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent报告定义-Average Over滑动平均口径]]", "[[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]", "[[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]", "[[Fluent报告定义-多区域与表面默认合并口径]]", "[[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]", "[[Fluent报告图-新会话默认仅显示1000个历史点]]", "[[Fluent报告历史-ClearData删文件与清内存的区别]]", "[[Fluent移动平均监视器-事后调整AverageOver的前提]]", "[[Fluent速度报告-柱坐标分量与相对速度参考系速查]]", "[[Fluent二维与轴对称积分量-单位深度与弧度口径]]", "[[FluentDPM报告定义-报告类型与适用条件速查]]", "[[Fluent表达式报告定义-花括号引用对象须写显示名]]", "[[FluentUDF报告定义-DEFINE_REPORT_DEFINITION_FN的返回值与用途]]", "[[Fluent通量报告-总热与显热口径及化学反应热源]]", "[[Fluent边界通量报告-41.4通用选项与模型分支总览]]", "[[Fluent效率计算-41.9设备效率与命名表达式入口]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent报告与监视-41.2报告定义类型与报告文件图总览

> P-04 导航速查页：覆盖 §41.2 Monitoring and Reporting Solution Data 整节（`#L116750-#L117483`）。各报告类型的逐项配置与特例见子页；本页给出分类、共用创建规则、报告文件/图分工和跨类型易错点。

## 单点结论

**报告定义（report definition）** 指定“在求解器每个时间步或迭代末要计算的一个量或一组值”；这些值可以打印到控制台、写入同一个报告文件，或画进同一个报告图窗口。用途是监视收敛、核验网格无关性和记录时间历程；量可以是场变量或经过表面/体积/力/力矩/通量等操作的结果（`#L116752-#L116756`）。

## §41.2.1 九类报告定义：查表入口

| 子节 | 类型 | 主要输出/可选操作 | 关键边界与专用页 |
|:---|:---|:---|:---|
| §41.2.1.1 | **Surface Report** | 面积分/标准差/流量/质量流量/体积流量/面积或质量加权平均/求和/均匀性指数/Facet 与 Vertex 的 Avg、Min、Max/自定义向量通量或加权平均等 | 除质量/体积流量外通常要选 Field Variable；多相质量流量只用 Mass Flow Rate，不能用 Volume Fraction 的 Flow Rate（`#L116822-#L116836`） |
| §41.2.1.2 | **Volume Report** | Volume、Sum、Sum*2Pi（仅轴对称）、Max、Min、Volume Integral/Average、Mass Integral/Average、Mass | 可设 Per Zone；可选 Cell Zones（含 expression volumes），但 **cell registers 不能用于体积报告定义**（`#L116942-#L116958`） |
| §41.2.1.3 | **Force and Moment Report** | 边界上的力、力矩及阻力/升力类报告定义 | 与边界力/压力中心口径联动，见 [[Fluent力报告-压力中心定义与不能保存为输出参数]] |
| §41.2.1.4 | **Flux Report** | Mass Flow Rate、Total/Sensible Heat Transfer Rate、Radiation、Pressure/Viscous Work、Film Mass/Heat、DPM 质量/焓/显焓源 | 只能在 **boundaries** 上算，不能用于 plane/point/iso-surface；interior 的 Mass Flow Rate 须开 Per Zone 才显示非零默认汇总（`#L117026-#L117082`） |
| §41.2.1.5 | **Mesh Report** | Cell Count、Face Count | 适用于 adaption、dynamic mesh remeshing 等网格变动场景；对命令用的 Cell Zones 或 Face Zones 计数（`#117094-#117132`） |
| §41.2.1.6 | **Aerodamping（Travelling Wave Method）** | 按 main blade 所在 dynamic mesh zone 给气动阻尼 | 多主叶片可选 Per Zone；`Integrate Over` 是积分时间步数，建议取每周期时间步数；Run Calculation 中每周期步数改变时同步更新（`#117136-#117160`） |
| §41.2.1.7 | **DPM Report** | Injected Mass、Mass in Domain/Fluid/Film、Escaped Mass、Evaporated Mass、Penetration Length | 多个量仅非稳态跟踪；Mass in Fluid/Film 仅 wall-film；逐注射 Escaped Mass 需在首次注入前启用 TUI `report/dpm-zone-summaries-per-injection`（`#117162-#117222`） |
| §41.2.1.8 | **User Defined Report** | UDF 返回的实数，可绘图/打印/写文件，也可用于 Convergence Conditions | 先写 `DEFINE_REPORT_DEFINITION_FN` 并编译加载，再在对话框的 Function 下拉中挂接；可使用报告定义末次评估值与输入参数（`#117222-#117266`） |
| §41.2.1.9 | **Expression Report** | 用数学/归约函数组合已有报告定义（如进、出口面积加权压差），生成新的可写/可绘报告定义 | 用 `{}` 指定对象名时自动补全关闭，须填对象显示名（`#L117266-#L117290`） |

各类型专用细节可继续查：

- [[Fluent速度报告-柱坐标分量与相对速度参考系速查]]、[[Fluent二维与轴对称积分量-单位深度与弧度口径]]、[[Fluent体积分-报告类型与2D轴对称Sum2Pi速查]]
- [[Fluent通量报告-总热与显热口径及化学反应热源]]、[[Fluent通量报告-反应之外各模型源项与相归属速查]]、[[FluentDPM报告定义-报告类型与适用条件速查]]、[[FluentUDF报告定义-DEFINE_REPORT_DEFINITION_FN的返回值与用途]]、[[Fluent表达式报告定义-花括号引用对象须写显示名]]

## 共用创建规则（§41.2.1）

| 项目 | 规则 |
|:---|:---|
| 主入口 | `Solution → Reports → Definitions → New → <报告类别>...`；也可从树中 Report Definition 分支右键、已显示网格的图形窗口右键（选中面/体时）或 New 下拉创建（`#L116762-#L116778`） |
| 自动写图/写文件 | 新建报告定义时默认启用 Report File 与 Report Plot，由 Preferences → Simulation → Report Definitions → **Automatically Plot and File** 控制；可改选已有 Report File（`#L116810-#L116815`） |
| 可复用性 | 一个报告定义可进入多个报告图和文件；报告文件可混合多种报告定义；**同一个 Report Plot 内各报告定义必须有相同单位**（`#L116756`、`#L117298-#L117300`） |
| Average Over | 默认 1=瞬时值；大于 1 时，Fluent 对最近 N 次迭代/时间步求滑动平均，步数不足 N 时按已有值平均；启用 **Retain Instantaneous Values** 后会额外保留瞬时值，便于未来改平均窗口（`#L116796-#L116808`） |
| Per Surface / Per Zone 冲突 | 二者不可与 Average Over > 1 同用：点击 Compute、在表达式引用或用作输出参数时，净结果是未计入 Average Over 的净量；需 N≥2 时对每个面/区分别建报告定义（`#L116788-#L116794`） |
| 多面多区 + 输出参数 | 勾选 Per Surface/Per Zone 并多选面/区，再开启 Create Output Parameter，只生成 **一个** 综合所有所选面/区的单一输出参数（`#L116816-#L116820`） |
| 瞬态自动定义 | 求解器自动建的 flow-time、delta-time、iters-per-timestep 报告定义不可导出或复制（`#L116850-#L116852`） |
| 旧版本表达式 | 2019 R3 之前创建的 Expression Report Definitions 在新版显示为 Custom Report Definitions，可能无法评估，需在 Expression Report Definition 对话框重建（`#L116758-#L116760`） |

## §41.2.2 报告文件与报告图：分工与设置

| 对象 | 作用/创建入口 | 关键设置与瞬态口径 |
|:---|:---|:---|
| **Report File** | 将一组报告定义按指定频率写入单个文件；`Solution → Monitors → Report Files → New...`；可取消 Active 暂停写入，之后重激活；已有文件可右键 Edit（`#L117296-#L117342`） | 须先有报告定义；可混合报告类型。瞬态且报告定义有 Average Over 时，**Get Data Every 必须选 time-step 或 flow-time**；若选 iteration，Fluent 用瞬时值。Write Instantaneous Values（或报告定义里的 Retain Instantaneous Values）保留未来改平均窗口的数据（`#L117330-#L117336`） |
| **Report Plot** | 将一组报告定义按频率画到图形窗口；`Solution → Monitors → Report Plots → New...`；可取消 Active 暂停绘图；关闭窗口后可从树右键 Plot 重显（`#L117356-#L117392`） | 须先有报告定义；同一图内报告定义**单位必须相同**。瞬态平均的 Get Data Every 规则同 Report File；可选 Plot Instantaneous Values 叠加瞬时与平均线（`#L117374-#L117384`） |
| 历史点显示上限 | 上一会话生成的报告图在新会话重开时默认最多显示 **1000** 个点 | Preferences → Simulation → Report Definitions → **Report Plot Data History Size** 可提高上限（`#L117386-#L117388`） |
| Clear Data | 右键 Report File/Plot → Clear Data，或 `Solution → Monitors → Report Files/Plots → <名> Clear Data` | 对 Report File 是**从磁盘删除文件**，再次迭代会新建同名文件；对 Report Plot 是**清内存数据**，重新迭代前图为空（`#L117470-#L117482`；详见 [[Fluent报告历史-ClearData删文件与清内存的区别]]） |

滑动平均专门流程与事后调整条件见 [[Fluent报告定义-Average Over滑动平均口径]]、[[Fluent报告定义-RetainInstantaneousValues启用条件与作用]]、[[Fluent移动平均监视器-事后调整AverageOver的前提]]、[[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]。

## 易错点速判

1. **瞬态 + Average Over>1 + Get Data Every=iteration**：文件或图实际取瞬时值，不是滑动平均（`#L117330-#L117336`、`#L117378-#L117380`）。
2. **Per Surface/Per Zone + Average Over>1**：Compute、表达式、输出参数的净结果无效；拆成各自独立报告定义（`#L116788-#L116794`）。
3. **多选面/区还想要逐区独立输出参数**：Create Output Parameter 只给一个综合值，应拆定义（`#L116816-#L116820`）。
4. **报告图混用不同单位**：同图报告定义必须同单位（`#L117300`）。

## 相关

- [[Fluent报告定义-Average Over滑动平均口径]]
- [[Fluent报告定义-PerSurface与AverageOver大于1不兼容]]
- [[Fluent报告文件与报告图-瞬态滑动平均须按时间步或流动时间取样]]
- [[Fluent报告图-新会话默认仅显示1000个历史点]]
- [[Fluent报告历史-ClearData删文件与清内存的区别]]
- [[Fluent输出参数-41.3单值报告来源与保存管理]]
