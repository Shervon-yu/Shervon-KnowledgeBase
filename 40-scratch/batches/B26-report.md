# B26 细读建页报告

批次：B26（20 节，源文行 108297–111262，Ch37 Using the Fluent Native GPU Solver §37.1–37.14；Ch38 Adapting the Mesh §38.1–38.4；Ch39 Creating Surfaces and Cell Registers for Displaying and Reporting Data §39.1–39.2）。源文：`20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`。执行：builder-04（attempt f42a7a5f-e17c-4b51-8aed-40725aae0941）。

## 逐节台账

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| §37.1 | #L108297-#L108300 | 建页 | Fluent Native GPU Solver 简介与定位：原生 GPU 求解器与传统 CPU 求解器并列，需匹配 GPU 与驱动 | [[FluentGPU求解器定义与驱动要求]] |
| §37.2 | #L108301-#L108310 | 建页 | 支持的 GPU 型号/显存与驱动版本要求速查 | [[FluentGPU求解器定义与驱动要求]] |
| §37.3 | #L108311-#L108336 | 建页 | GPU 求解器基本 CFD 分析流程：读入/设置/计算/后处理各步与 CPU 协作分工 | [[FluentGPU求解器基本分析流程]] |
| §37.4 | #L108337-#L108412 | 建页 | 启动 Fluent GPU 求解器的命令行/界面选项与启动参数 | [[FluentGPU求解器启动与退出流程]] |
| §37.5 | #L108413-#L108416 | 建页 | 退出 GPU 求解器的方式与会话结束行为 | [[FluentGPU求解器启动与退出流程]] |
| §37.6 | #L108417-#L108422 | 建页 | GPU 求解器的 GUI 可做设置与后处理、求解在 GPU 上执行 | [[FluentGPU求解器CPU进程与界面规则]] |
| §37.7 | #L108423-#L108428 | 建页 | 用 CPU 进程承担设置向导与后处理，GPU 负责数值计算 | [[FluentGPU求解器CPU进程与界面规则]] |
| §37.8 | #L108429-#L108438 | 建页 | 读入 Fluent case 文件进入 GPU 求解器时的自动转换与禁用规则 | [[FluentGPU求解器读入Case的自动转换与禁用规则]] |
| §37.9 | #L108439-#L108786 | 建页 | GPU 求解器支持的功能、模型、边界条件与设置范围全清单 | [[FluentGPU求解器支持的功能与设置范围速查]] |
| §37.10 | #L108787-#L108840 | 建页 | GPU 求解器限制清单与与 CPU 求解器口径偏差速查 | [[FluentGPU求解器限制与口径偏差速查]] |
| §37.11 | #L108841-#L108854 | 建页 | 由稳态解转为瞬态计算的步骤与注意（稳态流场作为瞬态初场） | [[FluentGPU求解器稳态解转瞬态流程]] |
| §37.12 | #L108855-#L108888 | 建页 | GPU 求解器故障排查树：发散/不稳定/报错症状与处理分支 | [[FluentGPU求解器发散与性能问题排查]] |
| §37.13 | #L108889-#L108928 | 建页 | 解决 GPU 求解器性能问题：GPU 利用率、数据传输、精度与内存因素 | [[FluentGPU求解器发散与性能问题排查]] |
| §37.14 | #L108929-#L108948 | 建页 | GPU 显存用量估算与降低显存占用的手段 | [[FluentGPU求解器GPU显存用量估算与降存]] |
| §38.1 | #L108961-#L109046 | 建页 | 网格自适应（求解自适应）的优势/用途、透平叶栅五步实例与使用准则（先合理收敛、选对变量、勿过度细化、保存 case/data、并行负载均衡等）；子页记叶栅实例 | [[Fluent求解自适应网格使用准则与适用边界]] |
| §38.2 | #L109047-#L109580 | 建页 | 细化/粗化设置总流程：Manual/Automatic、General Adaption Controls（PUMA/2.5D PUMA/hanging node、Reconstruct Geometry、Adaption Interval、Min/Max Cell Count、质量限值）、Manage Registers、Skip Until/Adapt，以及边界层、气动、燃烧、VOF、Overset 预定义准则 | [[Fluent网格细化与粗化设置流程]] |
| §38.3 | #L109581-#L109706 | 建页 | 四类自适应实例：Boundary Cell Register（体积距离/增长因子）、Region Cell Register、Field Variable Cell Register（缩放梯度阈值 0.3–0.5 或 0.7–0.9 等）、Expression Adaption | [[Fluent网格自适应实例]] |
| §38.4 | #L109707-#L109762 | 建页 | 基于几何的悬挂节点法自适应：基础网格、Hanging Node 对话框中投影传播层级、投影方向、Background Mesh、Disable 等参数与步骤 | [[Fluent悬挂节点法几何自适应流程]] |
| §39.1 | #L109797-#L110726 | 建页 | Surfaces 全类型与创建入口总览（Zone/Partition/Imprint/Point/Structural Point/Line-Rake/Plane/Quadric/Iso-Surface/Iso-Clip/Transform/Expression Volumes），以及分组、重命名/编辑、渲染优先级（z-fighting）、删除与统计；另有各类型专项页 | [[Fluent数据表面类型总览与创建入口速查]] |
| §39.2 | #L110727-#L111262 | 建页 | Cell Registers 定义、用途（自适应/patch/删单元/后处理）、随 case 保存、上限 16、命名规则、并行核数差异、Overlays；Region/Boundary/Variable Limiter/Field Variable/Residuals(仅压力基)/Volume/Yplus-Ystar 各页及管理、周期报告、复制、重命名；另有专项页 | [[Fluent单元寄存器类型与用途总览]] |

## 新建页清单（33 页，共 2358 行）

| 页名 | 页型 | 一句话说明 |
|:---|:---|:---|
| FluentGPU求解器定义与驱动要求 | P-04 | GPU 求解器简介与支持的 GPU/驱动速查（§37.1–37.2） |
| FluentGPU求解器基本分析流程 | P-02 | GPU 求解器基本分析流程（§37.3） |
| FluentGPU求解器启动与退出流程 | P-02 | 启动/退出 GPU 求解器流程（§37.4–37.5） |
| FluentGPU求解器CPU进程与界面规则 | P-01 | GPU 求解时 GUI 设置/后处理与 CPU 进程分工（§37.6–37.7） |
| FluentGPU求解器读入Case的自动转换与禁用规则 | P-01 | 读入 case 自动转换与禁用规则（§37.8） |
| FluentGPU求解器支持的功能与设置范围速查 | P-04 | GPU 支持功能/模型/边界全清单（§37.9） |
| FluentGPU求解器限制与口径偏差速查 | P-04 | GPU 限制与口径偏差速查（§37.10） |
| FluentGPU求解器稳态解转瞬态流程 | P-02 | 稳态解转瞬态计算流程（§37.11，另引 §37.10 子段） |
| FluentGPU求解器发散与性能问题排查 | P-03 | GPU 发散/性能问题排查树（§37.12–37.13） |
| FluentGPU求解器GPU显存用量估算与降存 | P-01 | GPU 显存估算与降存方法（§37.14） |
| Fluent求解自适应网格使用准则与适用边界 | P-01 | 求解自适应网格使用前提与注意事项（§38.1） |
| Fluent透平叶栅求解自适应细化流程 | P-02 | 透平叶栅求解自适应五步实例（§38.1.1） |
| Fluent网格细化与粗化设置流程 | P-02 | 细化/粗化与自动自适应设置总流程（§38.2） |
| Fluent自适应通用控制与几何重构参数 | P-04 | General Adaption Controls 与几何重构参数（§38.2 子段） |
| Fluent自适应预定义准则-边界层与气动速查 | P-04 | 边界层/气动预定义自适应准则速查（§38.2.1.1–.2） |
| Fluent自适应预定义准则-燃烧VOF与重叠网格速查 | P-04 | 燃烧/VOF/Overset 预定义准则速查（§38.2.1.3–.5） |
| Fluent网格自适应实例 | P-04 | 四类自适应实例与阈值（§38.3） |
| Fluent悬挂节点法几何自适应流程 | P-02 | 悬挂节点法几何自适应步骤与参数（§38.4） |
| Fluent数据表面类型总览与创建入口速查 | P-04 | Surfaces 全部类型、创建入口与管理规则总览（§39.1） |
| Fluent区域分区与压印表面创建流程 | P-02 | Zone、Partition、Imprint 表面创建流程（§39.1.1–.3） |
| Fluent点结构点与线耙表面创建流程 | P-02 | Point、Structural Point、Line/Rake 创建流程（§39.1.4–.6） |
| Fluent平面表面创建流程 | P-02 | Plane 三种定义方式与创建（§39.1.7） |
| Fluent二次曲面表面创建流程 | P-02 | Quadric 2D/3D 类型与参数（§39.1.8） |
| Fluent等值面创建流程 | P-02 | Iso-Surface 创建步骤与等值设置（§39.1.9） |
| Fluent等值裁剪表面创建流程 | P-02 | Iso-Clip 裁剪面创建步骤（§39.1.10） |
| Fluent表面变换与表达式体创建流程 | P-02 | Transform 与 Expression Volumes 创建（§39.1.11–.12） |
| Fluent表面分组编辑优先级与统计速查 | P-04 | 表面分组、编辑、显示优先级与统计（§39.1.13） |
| Fluent单元寄存器类型与用途总览 | P-04 | Cell Registers 定义、用途、7 类与通用规则（§39.2） |
| Fluent区域寄存器与边界寄存器创建流程 | P-02 | Region/Boundary 寄存器创建与 Eq39.1（§39.2.1–.2） |
| Fluent场变量寄存器派生方法与缩放及标记类型速查 | P-04 | 四种派生法、五种缩放、11 种类型与公式（§39.2.4） |
| Fluent极限寄存器与残差寄存器创建流程 | P-02 | Variable Limiter 与 Residuals 寄存器创建（§39.2.3、§39.2.5） |
| Fluent体积寄存器与Yplus-Ystar寄存器创建流程 | P-02 | Volume 与 Yplus/Ystar 寄存器创建（§39.2.6–.7） |
| Fluent单元寄存器管理与操作流程 | P-02 | 寄存器管理、周期报告、复制与重命名（§39.2.8–.10） |

## 页型提案与待决问题

- 本批全部内容归入既有 P-01（单点断言）/P-02（操作流程）/P-03（诊断排查树）/P-04（查表），无新页型提案。
- 待决问题：无阻塞项。页内已对 OCR 可疑处标「OCR 待核」，包括：§39.1.8 Quadric 系数/Update 行为原文表述；§39.1.10 单元中心值与节点值差异的原文措辞；§39.2.1 2D Cylinder 宽度“radius/width”两处口径不一致；§39.2.3 Limit Register 菜单命令原文缺失；§39.2.4 标准差型 Range Minimum 的减号是否省略；§39.2.8 管理菜单 OCR 不清。
- 覆盖口径：§37、§38、§39 全部 20 节均「建页」，各节主目标页 `sources.lines` 覆盖整节 `#L起-#L止`；专项子页挂窄范围（如 §38.2 General Adaption Controls #L109121-#L109181、§38.2.1.1–.2 #L109245-#L109390、§38.2.1.3–.5 #L109391-#L109580、§39.1 各类型、§39.2 各类型），主目标页统一为表内「去向」。
- 未修改其他批次页面；未运行 coverage.py / wiki-lint（任务规则禁止）。

## 统计与校验

- 新建 33 页（P-01 4 页、P-02 17 页含 1 页兼标 P-04、P-03 1 页、P-04 11 页），合计 2358 行，均在 300 行上限内。
- 自写只读校验脚本：33 页 frontmatter 12 键齐全、description ≤200 字（初稿多页超限，已逐页压缩并复验至最长 200 字）、related ≥2 且含来源页、正文 wikilink 无指向不存在页面（[[Ansys Fluent User's Guide]] 为 sources/ 来源页，按约定计入）、sources 的 book/section/lines 计数一致、lines 正序；无问题项。
- 已核验 20 节主目标页 sections/lines 与 B26.json 起止一一对应（§37.10 另有一窄段 #L108825-#L108829 引于稳态转瞬态页，主目标页仍覆盖 §37.10 全节）。
