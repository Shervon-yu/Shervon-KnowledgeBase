# B16 细读建页报告（§19.1、§19.2、§19.3）

- 任务：t4 [B16]
- Attempt：`16706e3f-0194-4c6b-a979-1059f5f7dc4e`
- 日期：2026-12-31
- 范围：`40-scratch/batches/B16.json`，3 节，约 3215 行

## 台账

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| §19.1 | #L69322-#L71788 | 建页 | 组分输运与有限速率化学：物种模型选择与适用边界、CHEMKIN 机理导入与加密机理限制、输入单位与速率指数、化学求解器/湍流-化学相互作用/化学加速选型、化学更新默认值、点火与刚性化学稳定化、壁面/颗粒反应限制、电化学/水腐蚀/反应通道/反应器网络边界，以及表面位点、初始覆盖度、净反应速率后处理等单点规则。新建 31 页（P-01 22、P-04 6、P-05 2、P-02 1）。 | [[Fluent组分输运-物种数上限与超限禁用模型]] |
| §19.2 | #L71789-#L72132 | 建页 | 组分 PDF 输运：Lagrangian/Eulerian 选型、Eulerian 模型参数与默认值、Lagrangian 稳态收敛判据/后处理与迭代平均默认值、非稳态不做迭代平均、Eulerian 初始化与派生场。新建 6 页（P-01 3、P-04 2、P-05 1）。 | [[Fluent拉格朗日PDF稳态-收敛判据与后处理]] |
| §19.3 | #L72133-#L72536 | 建页 | 化学加速：ISAT/DMR/化学聚集候选选型，ISAT 容差/存储/日志默认值与稳态收敛后收紧误差容限，DMR 默认参数/目标物种与零查找计数含义，化学聚集默认容差与温度分箱，维度约简代表物种数边界。新建 7 页（P-01 3、P-04 3、P-05 1）。 | [[FluentISAT-稳态收敛后必须收紧误差容限]] |

## 新建页清单（44 页）

页型统计：P-01 28 页、P-04 11 页、P-05 4 页、P-02 1 页。全部位于 `30-wiki/pages/`。

### §19.1（31 页）

#### P-01（22 页）

1. `Fluent组分输运-物种数上限与超限禁用模型.md`：Species Transport 最大物种数及超过阈值时不可用的模型。
2. `Fluent混合物材料-组分物性副本不自动传播.md`：修改混合物材料组分属性只影响副本，不改已定义物种物性。
3. `Fluent加厚火焰模型-适用流动与反应设置.md`：Thickened Flame 仅适用于非定常层流或 LES/DES/SAS/SBES/SDES 等，以及相应反应设置前提。
4. `Fluent加密CHEMKIN机理-求解器限制与禁用组合.md`：CHEMKIN 加密机理只支持特定求解器，不能与某些模型组合。
5. `FluentCHEMKIN导入-末位物种必须最丰.md`：导入 CHEMKIN 机理时最后一个物种须为最丰组分。
6. `Fluent组分顺序-最后组分不求解输运方程.md`：最后组分作为大量本体组分，不求解其输运方程。
7. `Fluent组分增删-边界与求解设置重置.md`：增删组分会使边界条件与求解设置恢复默认并重置解数据。
8. `Fluent反应速率指数-正反应产物指数为零.md`：全局正反应产物速率指数默认应为零，不得随意修改。
9. `FluentArrhenius参数-英国单位制仍须SI输入.md`：即使使用英国单位制，Arrhenius 指前因子仍按 SI 单位输入。
10. `Fluent可逆反应-反向速率与禁用模型.md`：反向反应速率只能由热力学计算，且不可用于 EDM/有限速率-EDM 等模型。
11. `FluentEDM混合速率-默认A与B常数.md`：EDM 混合速率常数默认 A=4.0、B=0.5。
12. `Fluent表面位点-初始覆盖度归一规则.md`：表面位点初始覆盖度须满足归一化约束。
13. `Fluent组分入口-首组分显式与末组分闭合.md`：入口只需显式设定首个组分质量分数，末位组分由 1 减去其余组分得到。
14. `Fluent稳态燃烧-点火源设置与初始Patch.md`：稳态反应流需设置点火源并对初始场做 Patch。
15. `Fluent反应流密度-欠松弛因子默认与降低范围.md`：反应流密度欠松弛默认 1，稳定性需要时可降低并给出范围。
16. `Fluent刚性化学-特征时间τ默认与密度基限温.md`：刚性化学求解器的特征时间 τ 默认取相关时间尺度的一小部分，并记录密度基限温开关。
17. `Fluent组分净反应速率-后处理前至少迭代一次.md`：净反应速率等组分后处理量在读取数据后需至少迭代一次才可得。
18. `Fluent壁面反应-表面反应热默认忽略.md`：壁面表面反应热默认不计入能量方程，需另行启用。
19. `Fluent颗粒多重表面反应-适用模型与互斥.md`：多重表面反应仅适用于特定颗粒相模型，且与破碎/碰撞等模型互斥。
20. `Fluent电化学模型-密度基求解器不可用.md`：电化学模型不能配合密度基求解器使用。
21. `Fluent反应通道模型-适用与网格限制.md`：Reacting Channel Model 仅适用于稳态三维、要求 swept structured surface mesh 等限制。
22. `Fluent反应器网络-适用稳态与不适用场景.md`：Reactor Network 适用于流动受反应影响小的稳态问题，不适用于非定常点火/熄火等场景。

#### P-04（6 页）

23. `FluentCHEMKIN导入-物性方法自动设置速查.md`：有无 transport data、不同求解器条件下自动采用的物性方法查表。
24. `Fluent内置CHEMKIN机理-组分与反应数速查.md`：内置机理的物种数、反应数查表（个别反应数手册未列）。
25. `Fluent化学更新参数-默认值速查.md`：Flow Iterations per Chemistry Update、Aggressiveness Factor、Temperature Threshold 与 EDC/PSR 子模型默认值。
26. `Fluent反应器网络-默认参数速查.md`：Reactor Network 默认反应器数、求解温度、ODE 容差与求解器默认等。
27. `Fluent密度基刚性化学-默认稳定化参数速查.md`：密度基刚性化学默认温度正性限幅步长、时间步缩减因子等稳定化参数。
28. `Fluent水腐蚀预工具-环境与机理文件速查.md`：Water Corrosion 预工具的环境条件、机理文件与界面输入查表（本页未逐项收录部分输入/默认值）。

#### P-05（2 页）

29. `Fluent湍流-化学相互作用模型选型.md`：EDC、Non-Premixed、Premixed、PSR 等湍流-化学相互作用模型按适用条件选型。
30. `Fluent化学求解器-可用条件与选型.md`：化学求解器（None-Direct Source、Relax to Chemical Equilibrium、Stiff Chemistry、CHEMKIN-CFD 等）可用模型与场景选型。

#### P-02（1 页）

31. `Fluent稳态反应流-冷流到点火两步求解.md`：先关闭反应与产物物种求冷流，再点火并恢复反应的两步稳态燃烧流程。

### §19.2（6 页）

#### P-01（3 页）

32. `Fluent拉格朗日PDF稳态-收敛判据与后处理.md`：Lagrangian PDF 稳态迭代收敛判据及后处理要求。
33. `Fluent拉格朗日PDF非稳态-不做迭代平均.md`：非稳态 Lagrangian PDF 不做时间/迭代平均，需瞬时统计。
34. `Fluent欧拉PDF-初始化变量与派生场.md`：Eulerian PDF 初始化所需设定及可用的派生场。

#### P-04（2 页）

35. `Fluent拉格朗日PDF稳态-迭代平均默认值速查.md`：Lagrangian PDF 稳态迭代平均相关默认参数。
36. `Fluent欧拉PDF输运-模型参数默认值速查.md`：Eulerian PDF Transport 模型与 PDF 共享参数默认值（含手册未给出的项标注）。

#### P-05（1 页）

37. `Fluent组分PDF输运-Lagrangian与Eulerian选型.md`：Composition PDF Transport 的 Lagrangian 与 Eulerian 方法适用条件及选型。

### §19.3（7 页）

#### P-01（3 页）

38. `FluentISAT-稳态收敛后必须收紧误差容限.md`：稳态求解收敛后应减小 ISAT Error Tolerance 并继续计算以降低查表误差。
39. `FluentDMR-后处理零查找计数不代表物种消去.md`：后处理中 DMR 某物种查找计数为零不等价于该物种被化学消去。
40. `Fluent维度约简-代表物种数边界与启用限制.md`：Represented Species 默认 12，须满足 10 < N < 完整机理物种数且 N < 700 − 未代表元素数，且只能配合 ISAT 使用。

#### P-04（3 页）

41. `FluentISAT-容差存储与日志速查.md`：ISAT Error Tolerance、Storage Limit、Verbosity 等参数默认/用法查表（Verbosity 默认档位未给出）。
42. `FluentDMR-默认参数与目标物种速查.md`：DMR 默认参数及目标物种设置查表。
43. `Fluent化学聚集-默认容差与温度分箱速查.md`：化学聚集容差默认值与 Temperature Bin（默认 10 K、一般无需低于 10 K）查表。

#### P-05（1 页）

44. `Fluent化学加速方法-候选选型.md`：ISAT、DMR、化学聚集等化学加速方法的适用场景、权衡、推荐分支与验证要求。

修改旧页：0。未修改任何其他批次页面。

## 页型提案

本批无新增页型提案。按 rules-page 更新后的口径使用了 P-01、P-02、P-04、P-05；其中 P-02 仅用于 `Fluent稳态反应流-冷流到点火两步求解`，P-04 仅用于查表页，P-05 仅用于选型页。

## 待决问题

1. §19.1 多处公式 OCR 不完整：式 19.4 部分下标缺失、式 19.13 变量 i/p 错位、表面位点密度 10^-6 指数 OCR 不清、U 形管验证的 TUI 命令原文缺失、DAC 目标物种 OCR 为 HO2、Methane mechanism 名及 DR reduced mixture 名乱码；相关页只保留可核内容，不重建公式全文。
2. §19.1 内置机理 `grimech30_50spec` 一行的反应数手册本段未列出，速查页不填推测值。
3. §19.1 水腐蚀预工具部分界面输入项与默认值本批未逐项收录；§19.3 ISAT 的 Verbosity 默认档位未明确；§19.2 Eulerian PDF 的 Flow Iterations per Chemistry Update 默认次数未给出。
4. §19.1 界面插图多为整页截图，正文未嵌入图片；图源不引。
5. §19.1 的 DCC/DAC 等过程性/叙述性小节未单独建页，仅在化学加速选型页或相关 P-01 页覆盖可断言边界；两节/三节整体均已建页，未建节数为 0。
6. 书页 `Ansys Fluent User's Guide` 尚待总管建立；本批 44 页均在 `related` 引用该书页（P-01/P-02/P-04/P-05 页另有正文引用），校验时书页不存在，其余非书页 related 目标全部存在。

## 验证

- 逐节读完：§19.1（`#L69322-#L71788`）、§19.2（`#L71789-#L72132`）、§19.3（`#L72133-#L72536`）均按 `B16.json` 行段读完。
- 只读结构校验（pwsh 内联脚本）：`checked=44 expected=44 errors=0 book_exists=False duplicate_questions=0`。
  - 44 个文件均存在；frontmatter 字段顺序均为 `type,title,question,description,aliases,domain,status,confidence,sources,related,supersedes,updated`；`type=concept`、`domain=计算流体力学`、`status=stable`、`confidence=high`、`updated=2026-12-31`。
  - `title` 与文件名一致；`question` 以全角问号结尾，全库重复 question 为 0；`description` 均不超过 200 字；每页行数均不超过 300 行。
  - 每页 `sources` 均包含所属整节行范围，并附对应小节精确行号；所有页面均未出现“摘要”残留措辞；未嵌入图片。
  - 全部页面的非书页 `related` 链接均指向现存页面；书页 `Ansys Fluent User's Guide` 尚未创建（待总管建），不计为本批页面错误。
- 页型统计复核：按页面标题结构识别，P-01 28、P-04 11、P-05 4、P-02 1；§19.1=31、§19.2=6、§19.3=7。
- 未运行全库 lint/git push；遵循团队约定，仅写本批新页与本报告。
