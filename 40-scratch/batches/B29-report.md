# B29 批次报告（t28，22 节）

- 执行者：builder-07
- attempt_id：ec1f1047-9c58-4d43-a515-3ab9815ac8a4
- 批次文件：`40-scratch/batches/B29.json`（22 节）
- 范围：Chapter 43 Parallel §43.1–§43.9、Chapter 44 Fluent for Arm §44.1–§44.5、Chapter 45 Simulation Reports §45.1–§45.8；原文行段 #L122408–#L125039；源 `20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`
- 执行口径：按 ug-brief.md 与 Captain 2026-12-31 新规；逐节读完原文、查重后建页；未修改其他批次页面；未修改 rules-page。
- 结果：**建页 14 篇**（页型口径 P-01 4 篇、P-02 7 篇、P-04 3 篇；所有页面 frontmatter `type` 为 concept/procedure）；**覆盖 22/22 节**；逐节台账 22 行；未改旧页。
- 页型提案：无。§45.8 仅 6 行 TUI 菜单入口，并入报告结构页的 TUI 小节，不另建 P-03/P-05。

## 一、逐节台账（22 节）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| §43.1 | #L122408-#L122457 | 建页 | Cortex/host 管界面不存网格；host 只经 compute-node-0 与计算节点通信；partition 数≤可用处理器/核数；节点增多通信计算比上升、扩展效率下降；异构 OS/CPU 性能风险及推荐流程 | [[Fluent并行架构-主机与计算节点职责及扩展性边界]] |
| §43.2 | #L122458-#L122757 | 建页 | Launcher 并行设置；每机 solver processes 相同且可被机器数与每机 GPGPU 数整除的双条件及表 43.1；主机名单/块分配 X:Y；LSF/SGE/PBSPro/Slurm/MS HPC 调度器、远程 Linux 节点与混合 OS UDF 规则 | [[Fluent并行启动-GPGPU数与进程数整除条件]] |
| §43.3 | #L122758-#L122942 | 并入 | Windows 命令行 -t/-gpgpu/-p/-mpi/-cnf；hosts 文件格式；默认 ethernet/Intel MPI（>64 logical cores 用 MS MPI）；Microsoft Job Scheduler -ccp/-jobid 流程 | [[Fluent并行启动-主机文件格式与调度器远程规则]] |
| §43.4 | #L122943-#L123073 | 并入 | Linux 命令行与环境变量；默认互联与 Intel/OpenMPI 表；Omni-Path 仅 Intel；-scheduler_tight_coupling；无密码 SSH 配置 | [[Fluent并行启动-主机文件格式与调度器远程规则]] |
| §43.5 | #L123074-#L123783 | 建页 | 自动分区默认 Metis+Laplace smoothing；architecture-aware 重映射通信降幅>5% 才采用；方法矩阵与 Pre-Test 2D 3x/3D 4x；权重（Faces per Cell 附加 2、Solid 30%–70% 门槛、VOF/DPM/ISAT）与动态负载均衡；Active/Stored 分区、统计列、load-distribution、故障排查与 Reordering | [[Fluent网格分区-自动分区与Laplace平滑判据]] |
| §43.6 | #L123784-#L123853 | 建页 | AMG GPGPU offload 每系统最多 5 coupled equations；需 HPC licenses；PBM/Eulerian multiphase 激活即禁用；parallel/gpgpu/show 与 select；默认只加速 coupled，不可 coupled/scalar 混用 | [[FluentGPGPU加速-AMG禁用模型与方程数上限]] |
| §43.7 | #L123854-#L123879 | 并入 | Thread Control：默认 Node Processes on Machine；可改 Cores on Machine；Fixed Number 仅细控且通常不推荐 | [[Fluent并行启动-主机文件格式与调度器远程规则]] |
| §43.8 | #L123880-#L123907 | 并入 | Network Connectivity：host 恒为 host，计算节点从 node-0 编号，全互连且 node0 连 host；打印各节点 hostname/架构/PID 与连接 ID | [[Fluent并行启动-主机文件格式与调度器远程规则]] |
| §43.9 | #L123908-#L124183 | 建页 | Parallel Check 项；计时器指标口径（Total wall-clock 最关键、Simulation=Total+后处理）；Latency 星号标每行最大且越小越好、Bandwidth 标每行最小且越大越好；Reporting Interval 增大减通信但无法中途 interrupt；Linux -cflush 与 (drop-cache) 需 sudo；S2S 视角因子/ray tracing GPU 限制与 CFF 不支持；加速 DO 强制一阶迎风/explicit relaxation 1.0 及回退清单 | [[Fluent并行性能-计时器指标与缓存报告规则]] |
| §44.1 | #L124212-#L124237 | 建页 | Fluent for Arm 仅 aarch64/Armv8.2-A、仅 batch 无 UI/图形、不支持 Windows；安装包与推荐 Rocky Linux 8.9/RHEL 8.8/9.3、先决库 libICE/libnsl2/libSM/pcre2-utf16 | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §44.2 | #L124238-#L124241 | 并入 | 内置 Open MPI 4.0.5，为唯一且默认 MPI | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §44.3 | #L124242-#L124249 | 并入 | 仅命令行启动；默认 -g、无图形/GUI（示例命令 OCR 缺失） | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §44.4 | #L124250-#L124255 | 并入 | 可用 Slurm 调度：fluent 3ddp -i fluid_flow.jou -scheduler=slurm | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §44.5 | #L124256-#L124339 | 并入 | Known limitations：GUI/图形/Launcher/Meshing mode、MC radiation、RBF 动网格、interpreted UDF、CFF S2S、native GPU solver、GPGPU offload、MKL、参数化研究等不支持 | [[Fluent Arm计算节点-支持模式与限制清单]] |
| §45.1 | #L124360-#L124421 | 建页 | Simulation Reports 入口/Generate Options；同目录多 session 共享 report server 时首个启动者关闭会停服并可能损坏第二会话报告；Linux H264/图形加速/QtWebEngine 残留；字体大小不适用、BC 不显示 species mass fractions、PowerPoint 长表不自动分页 | [[Fluent仿真报告-多会话服务器风险与已知限制]] |
| §45.2 | #L124422-#L124509 | 建页 | 报告 Header 与各段；拖放 Report Sections 重排；Header 必居最前、container 节点内容不可改；默认 tabs 布局、columns=1；Dark Theme；首次生成启动 report server、可 Stop；保留 FluentReportServer 可免重生成 | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.3 | #L124510-#L124525 | 并入 | Generate 按钮位置、首次启动报告服务器较慢、进度条与 Stop；生成后示例内容与交互查看 | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.4 | #L124526-#L124935 | 并入 | 生成报告独立 tab；report settings 随 case 保存；FluentReportServer 保留可 View 免重生成；TOC 超链接；System/Geometry/Setup/Run/Solution/Named Expressions 各节显示与 Plots 工具 | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.5 | #L124936-#L124943 | 并入 | 导出 PDF、standalone HTML、PowerPoint；默认保存工作目录或指定位置；Linux PDF 需 X11 环境 | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.6 | #L124944-#L124957 | 并入 | Delete Report 删关联图像/文件；Duplicate 副本名末尾加 "1"；Current Report 切换；Reset to Default Settings | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.7 | #L124958-#L125033 | 并入 | Image Settings 默认 Object State View、分辨率默认同 Save Picture；Layout tabs/columns；*.fsrt 模板与 journal 本地模板跟踪；User Data 加外部图像或右键 Add to Report；默认包含所有 sections | [[Fluent仿真报告-结构布局与生成定制规则]] |
| §45.8 | #L125034-#L125039 | 并入 | TUI /report/simulation-reports/ 菜单提供仿真报告命令，详见 report/ | [[Fluent仿真报告-结构布局与生成定制规则]] |

## 二、本批页面清单（14 篇）

| 页名 | 页型（规则口径） | frontmatter type | 说明 |
|---|---|---|---|
| [[Fluent并行架构-主机与计算节点职责及扩展性边界]] | P-02 | concept | §43.1；主机/节点职责与扩展性边界 |
| [[Fluent并行启动-GPGPU数与进程数整除条件]] | P-01 | concept | §43.2–§43.4；给出式(43-1)符号式+文字式；§43.2 主目标页 |
| [[Fluent并行启动-主机文件格式与调度器远程规则]] | P-04 | procedure | §43.2–§43.4、§43.7、§43.8；程序性速查 |
| [[Fluent网格分区-自动分区与Laplace平滑判据]] | P-02 | concept | §43.5；自动分区、Laplace、Reordering、报告 |
| [[Fluent网格分区-方法选择与优化代价]] | P-02 | concept | §43.5；方法矩阵、Smooth/Merge/Pre-Test |
| [[Fluent网格分区-权重与动态负载均衡条件]] | P-02 | concept | §43.5；Solid 30%–70% 门槛、权重、动态负载均衡 |
| [[Fluent网格分区-统计口径与负载排查]] | P-04 | procedure | §43.5；Active/Stored、统计判读、load-distribution/故障排查 |
| [[Fluent并行性能-计时器指标与缓存报告规则]] | P-04 | procedure | §43.9；计时器、Latency/Bandwidth、Reporting Interval、缓存 |
| [[FluentGPGPU加速-AMG禁用模型与方程数上限]] | P-01 | concept | §43.6；5 方程上限与禁用模型 |
| [[FluentS2S视角因子-GPU加速限制与CFF不支持]] | P-01 | concept | §43.9.3.2；ray tracing 仅单张 NVIDIA GPU、Ampere/CFF 不支持 |
| [[Fluent加速DO辐射-适用限制与一阶迎风约束]] | P-01 | concept | §43.9.3.3；强制 upwind+relaxation 1.0、回退清单 |
| [[Fluent Arm计算节点-支持模式与限制清单]] | P-02 | concept | §44.1–§44.5；Arm 限制清单 |
| [[Fluent仿真报告-多会话服务器风险与已知限制]] | P-02 | concept | §45.1；多会话服务器风险与已知限制 |
| [[Fluent仿真报告-结构布局与生成定制规则]] | P-04 | procedure | §45.2–§45.8；结构、生成、导出、模板、User Data |

## 三、自查

- 页面存在性：14/14 存在；frontmatter 字段顺序与格式符合既有页样式；`updated: 2026-12-31`。
- `question` 全库唯一（PowerShell 扫描无重复）；description 全部 ≤200 字符（最长 200）。
- 行数 48–75 行（均在 300 行内）。
- 死链：仅允许的根页 `[[Ansys Fluent User's Guide]]` 在库中尚缺；其余 wikilink 目标均存在。发现并修正两处自查坏链（页 1 计时器页旧名、页 14 的 Web 报告页名缺空格）。
- 孤儿：无 0 外部入链页；14 页均被本批其它页引用；除报告双页（§45 两页）互为唯一外部来源且有 related+正文 2 条入链外，其余每页都有 ≥2 个不同外部来源入链。
- 行号：sources.lines 采用 B29.json/精读时确认的节级行段；拆分小节页（如 §43.9.3.2、§43.9.3.3）在来源 section 上标注子节，lines 写其所在节范围，正文关键断言用 `（#L...）` 标注到段级；OCR 缺失处（Arm 安装命令/示例启动行）已标“OCR 缺失”，未编造。
- 待核事项：§44.1/44.3 原文安装与示例命令有 OCR 缺失；Arm 限制清单为原文直译未外部核验；§45 报告结构页 §45.4 内容较多，已压缩为规则摘要。
- coverage 口径：逐行核对 22 节的主去向页 `sources.lines` 均覆盖该节整段 [start,end]：§43.1→页1 [#L122408-#L122457]；§43.2→页2 [#L122458-#L123073]；§43.3–§43.4→页3 [#L122458-#L123073]；§43.5→页4 [#L123074-#L123783]；§43.6→页9 [#L123784-#L123853]；§43.7–§43.8→页3 第二条 [#L123854-#L123907]；§43.9→页8 [#L123908-#L124183]；§44.1–§44.5→页12 [#L124184-#L124339]；§45.1→页13 [#L124360-#L124421]；§45.2–§45.8→页14 [#L124422-#L125039]。同节拆出的子页保留各自精确子行段并在页内互链。
- 未修改其他批次页面；未修改规则文件或台账索引（由 Captain 集成）。
