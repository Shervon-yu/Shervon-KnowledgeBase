# B31 细读建页报告（t39 粒度返工版）

- 批次：B31（第 48 章 Adjoint Solver §48.1–§48.5 + 第 49 章 System Coupling §49.1–§49.12，17 节；L128351–L133937）
- 执行：builder-06，t39 返工 attempt e0326bbb-1a88-4fbd-8583-69f9b4a33eec（原建页任务 t21 已完成，本次按总管 B 口径重做页粒度）
- 书：`Ansys Fluent User's Guide`（2024 R2），md：`20-md/流体仿真/Ansys Fluent User's Guide_Ansys 2024 R2_2024.md`
- 结果：17 节全部有主去向页（判定均为「建页」）；B31 范围页面共 **59 页**：P-01=25、P-02=10、P-03=2、P-04=13、P-05=9。原 17 个聚合页已拆分为单点断言页/流程页/诊断页/查表页/选型页；旧聚合页（含《FluentSystemCoupling耦合-重启补丁数据排错与许可》）已删除并改全库入链。
- 口径：每节主去向页 sources.lines 完整覆盖该节 [起,end]；子页精确子行号并互链；不再保留"未建"或"提案待页型"。

## 一、全节台账（五列，17 行）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:--|:--|:--|:--|:--|
| 48.1 The Adjoint Solver | #L128351-#L128926 | 建页 | 离散伴随原理与增益公式；适用假设与边界；稳定化 Dissipation/Residual Minimization；网格变形 Polynomials/Direct Interpolation/RBF 与 Standard/Enhanced 约束法 | [[Fluent伴随求解器-离散伴随原理]] |
| 48.2 Using the Adjoint Solver | #L128927-#L132253 | 建页 | 全节子页导航：模型边界限制、源项 UDF、观测量与表达式、求解稳定化与残差、后处理、梯度优化器设置/步长/监控/保存、湍流模型优化在线离线选型 | [[Fluent伴随求解-§48.2子页导航与主题速查]] |
| 48.3 Geometry Parameterization and Exploration | #L132254-#L132335 | 建页 | P-02 流程：不需伴随求解器；Design→Geometry→Parameterize and Explore；Region→Region Conditions→Design Conditions→Numerics→Design Change 五步与完成判据 | [[Fluent几何参数化与探索-设置流程]] |
| 48.4 The Mesh Morpher/Optimizer | #L132336-#L132445 | 建页 | P-04 总览：用途与三条限制、优化过程（控制点+用户运动+RBF/Bernstein）；六种零阶优化器（Compass、NEWUOA 推荐多参数、Simplex、Torczon、Powell、Rosenbrock）速查表与选型提示；算法选择子页 [[Fluent网格变形优化器-非梯度优化算法选型]] | [[Fluent网格变形优化器-任务范围与六算法速查]] |
| 48.5 Using the Mesh Morpher/Optimizer | #L132446-#L132951 | 建页 | P-02 流程：读 case、目标函数 UDF/Scheme、Optimizer 对话框、控制点分布、区域盒、边界约束、参数与运动、优化器设置与保存/重启 | [[Fluent网格变形优化器-变形区域控制点与优化设置]] |
| 49.1 Supported Capabilities and Limitations | #L132992-#L133097 | 建页 | 支持力/位移/热（T、热流、HTC、热率）、Maxwell 电弧、时间平均 HTC/T_ref；限制（无 RSM、须 3D、无悬挂节点、FSI 边界不可重划、无 NITA、无壳导热等） | [[FluentSystemCoupling耦合-支持能力与限制]] |
| 49.2 Performing System Coupling in the GUI or CLI | #L133098-#L133182 | 建页 | Write SCP/Auto-write SCP、2020 R1 起元素数据映射、Fluent Input 三选项、GenerateInputFile() | [[FluentSystemCoupling耦合-运行方式与输入文件]] |
| 49.3 Performing System Coupling in Ansys Workbench | #L133183-#L133223 | 建页 | Workbench 连接 SC 组件与 Mechanical/Fluent；更新 SC Solution 单元；Export System Coupling Setup；OutOfDate 报错条件 | [[FluentSystemCoupling耦合-运行方式与输入文件]] |
| 49.4 Variables Available for System Coupling | #L133225-#L133355 | 建页 | 壁面/单元/多孔跳跃耦合变量；壁面力公式与参考压力口径；多孔跳跃两种情形；位移为增量且首迭代为 0；滑移网格；110/100 bar 示例 | [[FluentSystemCoupling耦合-力与位移的传递定义]] |
| 49.5 System Coupling Related Settings in Fluent | #L133356-#L133425 | 建页 | 双精度建议；动网格/传热 System Coupling 选项；HTC 壁面函数法与常数参考温度口径；UDM；瞬态/稳态时间步与迭代口径 | [[FluentSystemCoupling耦合-Fluent侧设置要点]] |
| 49.6 FSI Setup Recommendations for Fluent-Mechanical Couplings | #L133426-#L133765 | 建页 | 诊断页：CDAT 前置；接触检测阈值对齐；扩散光顺 α=1.5；重划 0.4Lmin/1.4Lmax；四类病态（折叠、棱柱层、内部畸变、堵塞发散）分支与对策 | [[FluentSystemCoupling耦合-FSI动网格与接触检测建议]] |
| 49.7 How Fluent's Execution is Affected by System Couplings | #L133766-#L133769 | 建页 | Fluent 执行由 System Coupling 管理耦合分析演进（并入重启页定义段） | [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]] |
| 49.8 Restarting Fluent Analyses as Part of System Couplings | #L133770-#L133867 | 建页 | 重启点须服务与各参与方一致；Fluent 按请求自动生成 cas/dat；Solution Files 选点（双击 Solution 单元）；重启前改设置；Recover Missing Solution；.backup 不可用于重启 | [[FluentSystemCoupling耦合-重启点选择与崩溃恢复流程]] |
| 49.9 System Coupling case with Fluent using Patched Data | #L133868-#L133893 | 建页 | 清生成数据丢 patch（VOF 体积分数）；Workbench 开插值文件生成 *.ip；清数据后 File/Interpolate 读 *.ip 无需初始化；不适用于 Design Point updates | [[FluentSystemCoupling耦合-补丁数据再跑与ip插值文件流程]] |
| 49.10 Running Fluent as a Participant from System Coupling's GUI or CLI | #L133894-#L133919 | 建页 | SC GUI/CLI 中 Prepared/Created 流程按 SC 文档；Workbench 设置导出后在 SC 界面执行；重启见 SC 文档 | [[FluentSystemCoupling耦合-在SC界面作为参与方运行流程]] |
| 49.11 Troubleshooting Two-Way Coupled Analysis Problems | #L133920-#L133931 | 建页 | 排错日志速查：cortexerror.log（含 Negative cell volume 示例）、solution 1.log（仅当前运行）、solution.trn（完整摘要最有用）；提交服务请求附全部 | [[FluentSystemCoupling耦合-排错日志文件速查]] |
| 49.12 Product Licensing Considerations when using System Coupling | #L133932-#L133937 | 建页 | 每个参与方产品需独立许可；System Coupling 基础设施无需额外许可 | [[FluentSystemCoupling耦合-许可口径]] |

## 二、B31 页面清单与页型统计

- 统计（59 页，P 编号为报告内页型分类，不是 frontmatter 值）：**P-01 单点断言 25、P-02 流程 10、P-03 诊断 2、P-04 查表 13、P-05 选型 9**。frontmatter type 按 schema.md 只能取 concept/entity；B31 全部 59 页 frontmatter 均为 `type: concept`（2026-12-31 按总管更正回退，见第五节）。
- P-02 流程（10）：Fluent几何参数化与探索-设置流程、Fluent梯度优化器-设置与运行流程、Fluent湍流模型优化-目标观测量定义流程、Fluent网格变形优化器-变形区域控制点与优化设置、FluentSystemCoupling耦合-运行方式与输入文件、FluentSystemCoupling耦合-FSI接触检测设置流程、FluentSystemCoupling耦合-重启点选择与崩溃恢复流程、FluentSystemCoupling耦合-补丁数据再跑与ip插值文件流程、FluentSystemCoupling耦合-在SC界面作为参与方运行流程、Fluent伴随后处理-Adjoint Reporting标量报告流程。
- P-03 诊断（2）：Fluent伴随残差诊断-不收敛原因与命令、FluentSystemCoupling耦合-FSI动网格与接触检测建议。
- P-04 查表（13）：Fluent伴随求解-§48.2子页导航与主题速查、Fluent伴随求解-停止判据与残差诊断、Fluent伴随求解-适用模型与边界条件限制、Fluent伴随求解-观测量定义与表达式约束、Fluent伴随求解-观测导数后处理与场变量、Fluent伴随解-用途与公式速查、Fluent梯度优化器-自动保存与Execute Commands关键字速查、Fluent网格变形优化器-优化器设置与文件默认值速查、FluentSystemCoupling耦合-可传递变量速查、FluentSystemCoupling耦合-排错日志文件速查、FluentSystemCoupling耦合-支持能力与限制、FluentSystemCoupling耦合-Fluent侧设置要点、Fluent网格变形优化器-任务范围与六算法速查。
- P-05 选型（9）：Fluent伴随求解-稳定化方案、Fluent伴随求解-形状变形的网格变形方法选型、Fluent伴随后处理-形灵敏度重光滑方法选型、Fluent梯度优化器-设计迭代与步长策略、Fluent湍流模型优化-在线与离线策略选型、Fluent网格变形优化器-非梯度优化算法选型、Fluent网格变形优化器-控制点分布选型、FluentSystemCoupling耦合-Fluent Input输入选项选型、FluentSystemCoupling耦合-FSI动网格光顺选型与α起点。
- P-01 断言（25）：Fluent伴随求解器-离散伴随原理、Fluent伴随求解-控制变量范围与网格拓扑固定、Fluent伴随解-伪时间推进格式、Fluent伴随求解-模型适用范围、Fluent伴随求解-一致性检查-Warning与Error、Fluent伴随求解-耗散稳定化、Fluent伴随求解-残差最小化稳定化、Fluent伴随求解-源项UDF的导数要求、Fluent伴随求解-表达式约束、Fluent伴随求解-一次只选一个观测量与灵敏度符号、Fluent伴随后处理-形灵敏度正方向与最优位移、Fluent梯度优化器-停止判据与继续方式、Fluent梯度优化器-监控曲线判读与灵敏度失配、Fluent梯度优化器-网格质量闸门、Fluent网格变形优化器-目标函数定义口径、Fluent网格变形优化器-参数值与运动口径、Fluent网格变形优化器-边界约束默认口径、FluentSystemCoupling耦合-力与位移的传递定义、FluentSystemCoupling耦合-多孔跳跃边界力传递、FluentSystemCoupling耦合-增量位移传递口径、FluentSystemCoupling耦合-双向热耦合HTC常数参考温度口径、FluentSystemCoupling耦合-力参考压力设置示例、FluentSystemCoupling耦合-单向FSI生成CDAT前置步骤、FluentSystemCoupling耦合-FSI重划长度尺度与判据口径、FluentSystemCoupling耦合-许可口径。

## 三、自查（t39 收尾）

- title=文件名：59/59 通过。
- question 以「？」结尾：59/59 通过。
- description ≤200 字：59/59 通过（2026-12-31 复检 59 页，最长 187）。
- related 与正文入链：每页 ≥2 有效内部链接；批内反链检查孤儿 = 0。
- 死链：批内 0（曾指向已删/旧名《Fluent伴随后处理-场变量与向量场速查》的 6 处已改指 [[Fluent伴随求解-观测导数后处理与场变量]]；[[Ansys Fluent User's Guide]] 指向 30-wiki/sources 下源书笔记，非死链）。
- 旧聚合页名引用：全库检索无 `FluentSystemCoupling耦合-重启补丁数据排错与许可` 残留。
- 未改动其他批次页面与 rules-page.md。

## 四、边界与待总管裁决

- 原文 §49.5/§49.11 个别 TUI 命令在 md 中缺失（OCR 空白），页面按「原文未给出命令」标注，不补写。
- §48.2 因原页面拆分后需单页承载全节主去向，新增子页导航页 [[Fluent伴随求解-§48.2子页导航与主题速查]]（sources.lines #L128927-#L132253），子页仍各自保留精确子行号。
- B25-report 五列口径改写按总管新要求转入 t45 执行。

## 五、覆盖复核返修（2026-12-31，captain 指令）

- 问题：§48.4 主去向页尾行少 1 行（#L132444 → 应到 #L132445）；§48.5 主去向页 sources 止于 #L132950（应到 #L132951）。另 P 编号（P-01～P-05）只是报告内页型分类，不是 frontmatter 值（schema.md：`30-wiki/pages/` 的 frontmatter type 只能 concept/entity）；初版返修曾误将 32+ 页 frontmatter 改为 procedure/diagnostic/reference/comparison，已按总管 m01390 更正全部回退为 concept。
- 处置：
  - §48.5 主流程页《Fluent网格变形优化器-变形区域控制点与优化设置》改写为完整 17 步流程页（报告页型 P-02；frontmatter type: concept；sources #L132446-#L132951），覆盖读 case、目标函数、对话框、控制点分布、变形区域、约束、参数与运动、手动 Deform/Check/Reset、内置优化器设置与 Optimize、保存重启、Workbench 设计探索。
  - §48.4 新建速查页《Fluent网格变形优化器-任务范围与六算法速查》（报告页型 P-04；frontmatter type: concept；sources #L132336-#L132445），覆盖用途、限制、优化过程与六算法；《Fluent网格变形优化器-非梯度优化算法选型》报告页型改为 P-05 并把尾行补到 #L132445，与 P-04 互链；《Fluent网格变形优化器-优化器设置与文件默认值速查》报告页型 P-04，sources 不变。
  - frontmatter 口径更正（2026-12-31，按总管 m01390 与 schema.md）：B31 59 页 frontmatter type 全部为 `type: concept`（先前被改为 procedure/diagnostic/reference/comparison 的 34 页已全部回退）。报告内 P-01～P-05 仅作页型分类，不代表 frontmatter 取值。
- 返修后：B31 共 59 页（P-01=25、P-02=10、P-03=2、P-04=13、P-05=9）；§48.4 [L132336-L132445]、§48.5 [L132446-L132951] 由对应 P-04/P-02 页整段覆盖，逐行无缺口。