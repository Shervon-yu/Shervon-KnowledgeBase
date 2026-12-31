# B30 批次报告（t41 粒度返工，15 节）

- 执行者：builder-07
- attempt_id：44bfcfbc-0578-4301-b14b-d09d580952fc
- 任务：t41 — B30 粒度返工：按用户口径 B 拆分/改型（原 t26 13 页）
- 原批次：`40-scratch/batches/B30.json`；第 46 章 §46.1–§46.11（11 节）+ 第 47 章 §47.1–§47.4（4 节），共 15 节、3221 行；原文 `20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`（行号 125096–128328）。
- 结果：**28 篇**（`type: concept`，`updated: 2026-12-31`）。按内容形态：**P-01 16 篇、P-02 4 篇、P-04 6 篇、P-05 2 篇**；P-03/P-05 中不匹配的未硬套（P-03 无）。相对旧 13 页：**新建 19 篇**；旧页保留并改型/重写 **8 篇**；旧页保留仅修正链接 **1 篇**；**删除旧聚合页 4 篇**。原 13 页事实、数字与条件均保留或迁移；coverage 15/15 节并集完整；未修改 `90-tool/rules-page.md`、未改其他批次页面。

## 一、逐节台账（15 节）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| §46.1 | #L125096-#L125107 | 建页 | P-01 已声明的已知限制清单：前提与限制断言；起始 case、先读 case/初始化后加参数等入门上下文另见 P-02 入门流程与功能区 | [[Fluent参数化研究-已声明的已知限制清单]] |
| §46.2 | #L125108-#L125131 | 建页 | P-01 已声明的已知限制清单：全部明文限制（串行报告状态文件、170 字符、meshing mode、distributed base、Linux 批处理、PPT 长表、约 256 字符、optiSLang 停止标 Failed 等）；许可与并行限制另见 P-05 更新方式页 | [[Fluent参数化研究-已声明的已知限制清单]] |
| §46.3 | #L125132-#L125149 | 建页 | P-02 入门流程与功能区：五步起步流程与初始化前置 | [[Fluent参数化研究-入门流程与功能区]] |
| §46.4 | #L125150-#L125179 | 建页 | P-02 入门流程与功能区：Ribbon 分区/按钮与 Outline 视图；Sequential/Concurrent 许可边界另见 P-05 更新方式与并行更新页 | [[Fluent参数化研究-入门流程与功能区]] |
| §46.5 | #L125180-#L125235 | 建页 | P-02 入门流程与功能区：Outline 的 Case View 与 Parametric Study View；设计点表/右键/CSV 速查另见 P-04 设计点表与 CSV 导入导出页 | [[Fluent参数化研究-入门流程与功能区]] |
| §46.6 | #L125236-#L126087 | 建页 | 主去向 P-04 [[Fluent参数化研究-设计点表与CSV导入导出]] 的 `sources.lines` 设为整节 `#L125236-#L126087`（单条）；本页正文详述表列、可见列、手动加点、右键操作、CSV 规则，并以文末「§46.6 全节范围索引」按子节链接各详述页；更新方式、自动 DOE 与优化、初始化来源、Read Case=No 三前提、改动分支分别见对应 P-05、P-02、P-01 子页 | [[Fluent参数化研究-设计点表与CSV导入导出]] |
| §46.7 | #L126088-#L126318 | 建页 | P-04 界面控件与状态：状态集合、禁用规则、Refresh/Show Summary、Show 监控/残差、Comparison Plot 与图形自定义；optiSLang 导出入口另见 P-02 optiSLang 自动生成与优化页 | [[Fluent参数化研究-界面控件与状态]] |
| §46.8 | #L126319-#L126620 | 建页 | P-04 单点与参数化报告（旧页重写）：两类报告结构/章节/入口；Save Settings 须早于更新、条件格式与 Named Expressions 差异、图像滑块与导出交互差异另见 P-01 各页 | [[Fluent参数化研究报告-单点与参数化报告]] |
| §46.9 | #L126621-#L126652 | 建页 | P-01 偏好默认值与刷新间隔：偏好默认值、最小值、布局开关 | [[Fluent参数化研究-偏好默认值与刷新间隔]] |
| §46.10 | #L126653-#L126671 | 建页 | P-04 项目管理与当前参数表：Current Case Parameters 表列与只读当前值 | [[Fluent参数化研究-项目管理与当前参数表]] |
| §46.11 | #L126672-#L126765 | 建页 | P-04 项目管理与当前参数表：项目文件 `*.flprj`、Project View 可见性、轻量项目；DP 工作目录切换与初始化后动画存储规则另见 P-01 页 | [[Fluent参数化研究-项目管理与当前参数表]] |
| §47.1 | #L126778-#L126869 | 建页 | P-05 启动连接与远程访问：启动/连接/远程访问与能力总览；Pro 许可边界、桌面/Web 不同步与求解中禁令、浏览器/环境/显示限制另见 P-01 各页 | [[Fluent Web界面-启动连接与远程访问]] |
| §47.2 | #L126870-#L126967 | 建页 | P-05 启动连接与远程访问：三种启动方式、`-ws*`、Home 页 token 连接；Port Span、批处理/空闲超时与远程文件规则另见 P-01 页；Job Service URL 注册入口见 P-02 部署与 HTTPS 证书页 | [[Fluent Web界面-启动连接与远程访问]] |
| §47.3 | #L126968-#L128248 | 建页 | P-04 结果后处理与报告（整节主去向，`sources` §47.3 #L126968-#L128248）：正文详述 §47.3.4–§47.3.5 的 surface、图形对象、绘图、Scenes、Reports、Parameters；§47.3.1–§47.3.3 的界面控件/Setup/Solution/属性面板/Multi-Edit 见 P-04 [[Fluent Web界面-界面控件与操作速查]]；Pause 与 Interrupt、Surface 构造与 Vector 仅 cell-center、Reports 的 OK 即计算与写文件另见各 P-01 页 | [[Fluent Web界面-结果后处理与报告]] |
| §47.4 | #L128249-#L128328 | 建页 | P-02 Job Service 部署与 HTTPS 证书：Job Service 作用/RESTful 注册流程/免费与容量/单 CPU 4 GB 硬件/部署目录与 `-u`/Linux 自启/HTTPS 两套证书目录与缺文件不启动 | [[Fluent Job Service-部署与HTTPS证书]] |

## 二、当前 28 篇页面清单与内容形态

1. `Fluent参数化研究-入门流程与功能区.md` — P-02（旧页重写）：五步流程、Parametric Ribbon 分区、Outline 双视图。
2. `Fluent参数化研究-optiSLang自动生成与优化.md` — P-02（旧页重写）：Create DOE / DOE and Optimize、采样与上下界、AMOP/One-Click、结果表、OMDB/CSV/后处理导出。
3. `Fluent参数化研究-更新流程与数据初始化.md` — P-02（旧页重写）：Update Mesh Morphs、Base DP/其他 DP 更新、三种初始化来源、Previous Updated 口径、复用 case 三前提、改动三选一。
4. `Fluent参数化研究-更新方式与并行更新.md` — P-05（旧页改型）：Sequential/Concurrent 候选对照、端点/队列、许可证书、GPU 分配、Save Journals、停止监控。
5. `Fluent参数化研究-设计点表与CSV导入导出.md` — P-04（旧页改型）：表列、可见列、手动加点、右键操作、CSV 规则。
6. `Fluent参数化研究-界面控件与状态.md` — P-04（新建）：设计点状态、禁用规则、Refresh/Summary、Show/残差、Comparison Plot/图形自定义。
7. `Fluent参数化研究-已声明的已知限制清单.md` — P-01（新建）：§46.1–§46.2 前提与限制清单、170 vs 256 字符防混。
8. `Fluent参数化研究-复用已加载Case免读Case的三前提.md` — P-01（新建）：Read Case=No 仅顺序、仅操作条件、无网格变化。
9. `Fluent参数化研究-更新后改动的三分支处理.md` — P-01（新建）：Create new study / Discard / Reset；仅更新中弹窗有自动继续复选框。
10. `Fluent参数化研究-设计点报告设置须早于更新.md` — P-01（新建）：Save Settings 模板作用域、更新前保存、更新后改不回溯。
11. `Fluent参数化研究-参数化报告条件格式与命名表达式.md` — P-01（新建）：Solid/Gradient 分支、红绿蓝、参数化报告排除输入参数表达式而单点包含。
12. `Fluent参数化研究-报告图像滑块与导出交互差异.md` — P-01（新建）：standard/comparison/both、Pan/Probe/Grid/Pin 互斥、HTML 动态与 PPT/PDF 静态。
13. `Fluent参数化研究-偏好默认值与刷新间隔.md` — P-01（新建）：Write Data/Capture 默认、自动刷新默认 10 s 最小 5 s、自动保存、布局开关。
14. `Fluent参数化研究-设计点工作目录切换与动画存储规则.md` — P-01（新建）：切目录条件、初始化后新动画 Storage Directory="."、串行额外文件写 simulation 目录。
15. `Fluent参数化研究-项目管理与当前参数表.md` — P-04（新建）：Current Case Parameters 表、`*.flprj`、Project View 可见性、轻量项目。
16. `Fluent参数化研究报告-单点与参数化报告.md` — P-04（旧页重写）：两类报告的章节/设置项/入口/导出。
17. `Fluent Web界面-启动连接与远程访问.md` — P-05（旧页改型）：功能边界、不同步/求解中禁令、浏览器、三种启动方式、`-ws*`、Port Span、token 连接。
18. `Fluent Web界面-界面控件与操作速查.md` — P-04（新建）：各区域控件、快捷键、Setup/Solution 分支、属性面板/Multi-Edit。
19. `Fluent Web界面-结果后处理与报告.md` — P-04（旧页保留，仅修正链接）：surface、图形对象、绘图、Scenes、Reports、Parameters。
20. `Fluent Web界面-Pause与Interrupt的停止语义.md` — P-01（新建）。
21. `Fluent Web界面-支持许可边界与功能范围.md` — P-01（新建）。
22. `Fluent Web界面-桌面与Web不同步及求解中禁令.md` — P-01（新建）。
23. `Fluent Web界面-浏览器环境与显示限制.md` — P-01（新建）。
24. `Fluent Web界面-Port Span端口探测规则.md` — P-01（新建）。
25. `Fluent Web界面-批处理空闲超时与远程文件规则.md` — P-01（新建）。
26. `Fluent Web界面-Surface构造与Vector仅cell-center限制.md` — P-01（新建）。
27. `Fluent Web界面-结果报告OK即计算与写文件规则.md` — P-01（新建）。
28. `Fluent Job Service-部署与HTTPS证书.md` — P-02（旧页重写）。

**已删除旧聚合页（4 篇）**：`Fluent参数化研究-前提与已知限制.md`、`Fluent参数化研究-状态监控与参数化绘图.md`、`Fluent参数化研究-偏好设置与项目管理.md`、`Fluent Web界面-界面组成与求解设置.md`。其事实已拆入上列 P-01/P-04 页。

**链接修正**：`项目文件flprj与路径长度限制`→`Fluent参数化研究-项目管理与当前参数表`；`输入输出参数命名与输入参数表达式限制`→`Fluent输入输出参数-默认命名与删除后不复用规则`；`设计点报告保存必须早于设计点更新`→`Fluent参数化研究-设计点报告设置须早于更新`；`启动前提与已知限制`→`Fluent参数化研究-已声明的已知限制清单`；`Fluent二次曲面-单位与方程`→`Fluent二次曲面-Type对应方程与系数写法速查`；`Fluent报告定义-汇总与滑动平均口径`→`Fluent报告定义-Average Over滑动平均口径`。

## 三、自检

- 页面：28/28 存在；均为 `type: concept`；frontmatter 12 字段顺序统一；行数 50–130（均 ≤300）；`updated: 2026-12-31`；description 均 ≤200 字符；question 全库无重复。
- 源覆盖：B30.json 15 节与 28 页 `sources.lines` 并集比对 **15/15 完整**（§46.6 各子段连续覆盖，无缺口；范围 125311-125442、125443-125446、125447-125498、125499-125532、125533-125812、125813-125832、125833-125864、125865-125894、125895-125920、125921-126087 连续）。2026-12-31 t57 复核：§46.6 主去向页（设计点表与 CSV，`#L125236-#L126087`）、§46.7（界面控件与状态，`#L126088-#L126318`）、§47.2（启动连接与远程访问，`#L126870-#L126967`）、§47.3（结果后处理与报告，`#L126968-#L128248`）均以**单条** `sources.lines` 整节覆盖主去向；B30 28 页 frontmatter `type` 全为 `concept`（非 concept/entity 0）。
- 链接：28 页内 `[[...]]` 目标与 `30-wiki/pages` 实际文件名比对，仅缺 brief 必写根页 `[[Ansys Fluent User's Guide]]`（目录无根页，既有页同链，未擅自新建）；其余内部链接全部命中。
- 事实保全：旧 13 页要点逐项迁移/保留；未改 `90-tool/rules-page.md`；未改其他批次页面；未运行 git/index/lint（不在本批范围）。
- 待核/OCR 项沿用旧报告：§47.2 Console 启动命令缺失；§47.3.3.2 菜单路径疑同印；§47.4 包装路径/usage 缺失、路径大小写/版本名不一致、Linux “using system”疑为 systemd；§47.3.4.2 默认色图 OCR 连写；§47.3.4.1 Plane Slice/Quadric 系数项缺字；§47.1.2 环境变量断字。页面均已标注，不补猜。
- 交付：本报告 `D:\Shervon_KnowledgeBase\40-scratch\batches\B30-report.md`；28 篇页面在 `D:\Shervon_KnowledgeBase\30-wiki\pages\`。
