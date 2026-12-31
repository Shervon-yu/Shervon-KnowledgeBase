# B19 批次报告（t43 复核拆分版，10 节）

- 原执行：builder-03（t9，attempt_id `31ce3c2a-4331-48b6-b8cf-38be3871940c`）
- 本次复核拆分：builder-01（t43，attempt_id `e0ada419-e2b5-4837-8366-94206d06683c`）
- 批次文件：`40-scratch/batches/B19.json`
- 范围：第 24 章 §24.1–§24.10（10 节，原文 `#L77644-#L84271`）；原文 `20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024.md`。
- 结果：本批负责页 **102 篇**（t9 建 84 篇 − 本次删除 4 个残留聚合页 + 本次新增 22 篇）；§24.6 沿用既有 `Fluent拉格朗日壁膜-*`/`Fluent壁膜-*` 8 页（非本批新建，未改）；同名族既有页 `FluentDPM-Madabhushi破碎推荐常数`（§52.2，非本批）不计入。**10 节均有整节单条覆盖的主去向页**；只修改 B19 页面与本报告，未修改 B06 页面及 `rules-page.md`、`schema.md`、原文 md、`30-wiki/sources/`、全局索引。
- frontmatter 的 `type` 一律只写 `concept`；P-xx 页型仅在本报告登记。

## 一、逐节台账（10 节）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|:---|:---|:---|:---|:---|
| §24.1 | #L77644-#L77839 | 建页 | DPM 总览：耦合/非耦合、稳态/非稳态追踪概念、体积分数与 Knudsen 数适用边界、模型兼容性限制（3 页） | [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]] |
| §24.2 | #L77840-#L78957 | 建页 | DPM 设置：源项更新、Parcel 释放与粒子数、追踪参数/格式/高分辨率、各物理模型启用前提与湍流耦合、DEM 碰撞与平均（19 页） | [[FluentDPM-连续相相互作用与源项更新]] |
| §24.3 | #L78958-#L80879 | 建页 | 离散相初始条件：注射类型、颗粒类型与定律、Group/Cone/表面/体积/雾化器/File 注射、粒径分布、物性曳力/传热/破碎/旋转/随机轨道（18 页） | [[FluentDPM-注射类型与初始条件概述]] |
| §24.4 | #L80880-#L81287 | 建页 | 离散相边界条件：反射/捕获/逃逸/补射等类型与默认赋值、恢复与摩擦系数、壁面传热、壁面侵蚀模型（4 页） | [[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]] |
| §24.5 | #L81288-#L81495 | 建页（拆分） | 侵蚀/动态网格耦合：准稳态原理与式 24.13、专用入口与稳态限制、设置项/默认值、设置步骤与运行流程、运行循环中断与结果读取（5 页） | [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]] |
| §24.6 | #L81496-#L81839 | 建页（沿用既有） | 壁膜模型设置：既有 8 页已覆盖；本批只读原文核对主去向页 lines 覆盖整节，未改其内容 | [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]] |
| §24.7 | #L81840-#L82344 | 建页 | 离散相材料属性：材料类型与先行规则、物性平均系数、蒸发扩散、热物性、燃烧/脱挥发选项、各颗粒类型输入对照表（6 页） | [[FluentDPM-各颗粒类型物性输入对照表]] |
| §24.8 | #L82345-#L82528 | 建页（拆分） | 求解策略：非耦合/耦合选择（主去向）、耦合两相流设置流程、相间交换项欠松弛与线性增长、随机追踪次数、Reset 源项、随机数播种/模型清单/逐迭代开关/两开关表（9 页） | [[FluentDPM-非耦合与耦合追踪计算的选择]] |
| §24.9 | #L82529-#L84179 | 建页（拆分） | 离散相后处理：功能总览、轨迹显示与采样、直方图/样本归并、汇总报告与逐步行、蒸发质量扩展、场变量清单、事件时间统计公式与变量、Djk、SCR 风险因子/参数/流程（35 页） | [[FluentDPM-离散相后处理功能总览]] |
| §24.10 | #L84180-#L84271 | 建页 | 并行 DPM：三种追踪模式选择与限制、Use DPM Domain 与负载均衡、Hybrid 复现性与源项累加顺序（3 页） | [[FluentDPM-并行追踪模式选择与使用限制]] |

## 二、新建页清单与页型（102 篇，均在 `30-wiki/pages/`）

页型按 `rules-page.md` B 口径（P-01 断言页 / P-02 操作流程页 / P-04 查表页 / P-05 选型对照页；总览页单列）。

**§24.1（3 篇）**
- P-01（2）：`FluentDPM-耦合与非耦合及稳态非稳态追踪概念.md`（主去向）、`FluentDPM-适用边界-体积分数与Knudsen数限制.md`
- P-04（1）：`FluentDPM-与其他模型及并行方法的兼容性限制.md`

**§24.2（19 篇）**
- P-01（17）：`FluentDPM-连续相相互作用与源项更新.md`（主去向）、`FluentDPM-Parcel释放方法与粒子数公式.md`、`FluentDPM-二维parcel直径与堆积因子.md`、`FluentDPM-高分辨率追踪-子四面体与重心插值.md`、`FluentDPM-物理模型启用前提-辐射热泳Saffman虚拟质量与侵蚀.md`、`FluentDPM-汽化压力选项与压力相关沸腾.md`、`FluentDPM-两向湍流耦合-适用模型与颗粒阻尼判据.md`、`FluentDPM-碰撞聚并与破碎选项的联动.md`、`FluentDPM-DEM碰撞模型-设置与限制.md`、`FluentDPM-体积置换阻挡效应与最大体积分数.md`、`FluentDPM-追踪数值格式与AccuracyControl.md`、`FluentDPM-耦合热质解的极限变化与限制因子.md`、`FluentDPM-节点基平均-核函数与默认项.md`、`FluentDPM-节点基平均与源项线性化.md`、`FluentDPM-动态相互作用范围-大颗粒粗网格与限制.md`、`FluentDPM-空间与时间交错-默认值与StaggeringFactor语义.md`、`FluentDPM-液膜高度欠松弛与DDPM堆积极限.md`
- P-04（2）：`FluentDPM-追踪参数-最大步数与步长因子默认值.md`、`FluentDPM-高分辨率追踪子命令默认值速查.md`

**§24.3（18 篇）**
- P-01（10）：`FluentDPM-Group注射的线性插值公式与单变量原则.md`、`FluentDPM-表面注射-流率按面积缩放与随机起点.md`、`FluentDPM-体积注射-释放区域与包裹规格.md`、`FluentDPM-RosinRammler分布公式与参数拟合.md`、`FluentDPM-Tabulated粒径分布-文件格式与分配规则.md`、`FluentDPM-颗粒旋转-粗糙壁与布朗运动设置.md`、`FluentDPM-随机轨道追踪-DRW与NumberofTries规则.md`、`FluentDPM-自定义颗粒定律与UDF入口.md`、`FluentDPM-多注射共同属性-Modify勾选与Apply规则.md`、`FluentDPM-瞬态注射与瞬态Profile文件规则.md`
- P-04（7）：`FluentDPM-注射类型与初始条件概述.md`（主去向）、`FluentDPM-颗粒类型与激活的定律.md`、`FluentDPM-Cone注射几何参数与旋流分数.md`、`FluentDPM-雾化器注射-各模型的专有输入参数.md`、`FluentDPM-File注射的稳态与非稳态格式规则.md`、`FluentDPM-注射物性-曳力律的可用条件与必填参数.md`、`FluentDPM-破碎模型-各模型必填参数与默认值.md`
- P-05（1）：`FluentDPM-传热系数模型-默认RanzMarshall与各模型适用条件.md`

**§24.4（4 篇）**
- P-04（2）：`FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值.md`（主去向）、`FluentDPM-壁面侵蚀模型-七种模型的参数与默认值.md`
- P-01（2）：`FluentDPM-恢复系数与摩擦系数-默认值与分段函数.md`、`FluentDPM-壁面撞击传热与颗粒壁面热交换选项.md`

**§24.5（5 篇）**
- P-01（2）：`FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式.md`、`FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制.md`
- P-02（2）：`FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程.md`（主去向）、`FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取.md`
- P-04（1）：`FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值.md`

**§24.7（6 篇）**
- P-01（2）：`FluentDPM-离散相材料类型与注射先行规则.md`、`FluentDPM-物性平均系数默认值与启用条件.md`
- P-04（4）：`FluentDPM-各颗粒类型物性输入对照表.md`（主去向）、`FluentDPM-蒸发扩散与相变物性参数速查.md`、`FluentDPM-颗粒热物性与平均系数速查.md`、`FluentDPM-燃烧与脱挥发物性选项速查.md`

**§24.8（9 篇）**
- P-05（1）：`FluentDPM-非耦合与耦合追踪计算的选择.md`（主去向）
- P-02（1）：`FluentDPM-耦合两相流计算设置流程.md`
- P-04（3）：`FluentDPM-相间交换项欠松弛默认值与线性增长.md`、`FluentDPM-随机轨迹-使用随机数的模型清单.md`、`FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果.md`
- P-01（4）：`FluentDPM-耦合计算的随机追踪次数规则.md`、`FluentDPM-重置相间交换项-ResetDPMSources操作与语义.md`、`FluentDPM-随机轨迹-随机数发生器播种与分区无关规则.md`、`FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价.md`

**§24.9（35 篇）**
- 总览（1）：`FluentDPM-离散相后处理功能总览.md`（主去向）
- P-02（10）：`FluentDPM-轨迹采样操作与样本文件用途.md`、`FluentDPM-样本数据归并-多变量分箱与质量守恒规则.md`、`FluentDPM-轨迹汇总报告设置与存储规则.md`、`FluentDPM-逐步行轨迹报告设置流程.md`、`FluentDPM-蒸发质量扩展汇总报告启用流程.md`、`FluentDPM-非稳态当前颗粒位置报告与样本格式.md`、`FluentDPM-颗粒汇总与侵蚀率累积操作.md`、`FluentDPM-采样面等值线-网格间隔选择与命名表达式.md`、`FluentDPM-非稳态DPM统计量-启用步骤.md`、`FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程.md`
- P-04（12）：`FluentDPM-轨迹绘图选项与样式速查.md`、`FluentDPM-样本直方图-加权变量与显示选项.md`、`FluentDPM-轨迹归宿类型速查.md`、`FluentDPM-汇总报告附加段-燃烧多组分与再注入.md`、`FluentDPM-相间交换项-DiscretePhaseSources变量清单与口径.md`、`FluentDPM-颗粒变量-通用与传热传质查表.md`、`FluentDPM-颗粒变量-DEM旋转破碎与自定义查表.md`、`FluentDPM-离散相场变量-自动可用与需启用均值RMS.md`、`FluentDPM-颗粒平均直径定义与常用Djk查表.md`、`FluentDPM-非稳态DPM统计量-可输出变量清单.md`、`FluentDPM-SCR尿素沉积风险-可调TUI参数查表.md`、`FluentDPM-SCR尿素沉积风险-后处理变量与类别清单.md`
- P-01（12）：`FluentDPM-粒子追踪统计数字含义.md`、`FluentDPM-非稳态与单流束轨迹显示规则.md`、`FluentDPM-热量能量与质量传递汇总字段.md`、`FluentDPM-颗粒热含量公式-惰性液滴燃烧多组分.md`、`FluentDPM-单元平均与RMS公式-事件时间加权.md`、`FluentDPM-非稳态DPM统计量-逐相事件时间平均定义.md`、`FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式.md`、`FluentDPM-SCR尿素沉积风险-副反应风险公式.md`、`FluentDPM-SCR尿素沉积风险-总风险权重合成公式.md`、`FluentDPM-SCR尿素沉积风险-水动力风险因子公式.md`、`FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径.md`、`FluentDPM-SCR尿素沉积风险-结晶风险公式.md`

**§24.10（3 篇）**
- P-05（1）：`FluentDPM-并行追踪模式选择与使用限制.md`（主去向）
- P-01（2）：`FluentDPM-UseDPMDomain与并行负载均衡.md`、`FluentDPM-Hybrid并行结果复现性与源项累加顺序.md`

**页型统计（102 篇）**：P-01 53 篇、P-02 13 篇、P-04 32 篇、P-05 3 篇、总览 1 篇。

### t43 新增页汇总（22 篇）

| 节 | P-01 | P-02 | P-04 | 小计 |
|:---|:---:|:---:|:---:|:---:|
| §24.5 侵蚀/动态网格耦合 | 2 | 2 | 1 | 5 |
| §24.8 Reset 源项与随机轨迹 | 3 | 0 | 2 | 5 |
| §24.9.9 非稳态 DPM 统计量 | 2 | 1 | 1 | 4 |
| §24.9.15 SCR 尿素沉积风险 | 5 | 1 | 2 | 8 |
| 合计 | 12 | 4 | 6 | 22 |

## 三、页型提案

- 本批未新增页型提案；沿用总管已登记的 P-02/P-04/P-05（P-04 真实页例 `FluentDPM-高分辨率追踪子命令默认值速查`）。

## 四、待决问题与人工复核记录

1. **Tabulated 分布适用范围文本冲突**：§24.3 开篇/通用说明与 §24.3.10 具体描述范围不一致；已在 `FluentDPM-Tabulated粒径分布-文件格式与分配规则.md` 标冲突，不裁定。
2. **§24.6 壁膜页为既有页**：只核对主去向页 `Fluent拉格朗日壁膜-启用与壁膜模型设置流程.md` 的 sources 覆盖 `#L81496-#L81839`，未改其内容。
3. **t43 四个残留聚合页已闭环拆分（逐项处置与新旧页名）**：
   - ① **§24.5 侵蚀动态网格耦合**：旧聚合页 `FluentDPM-侵蚀动态网格耦合-准稳态格式与运行规则.md` → **已删除**；拆为 5 个新页：`FluentDPM-侵蚀动态网格耦合-准稳态侵蚀率耦合原理与公式.md`、`FluentDPM-侵蚀动态网格耦合-专用入口与稳态限制.md`、`FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程.md`（新主去向）、`FluentDPM-侵蚀动态网格耦合-运行循环中断与结果读取.md`、`FluentDPM-侵蚀动态网格耦合-设置项启用条件与默认值.md`。
   - ② **§24.8 Reset 源项与随机轨迹随机化**：旧聚合页 `FluentDPM-重置相间交换项与随机轨迹随机化.md` → **已删除**；拆为 5 个新页：`FluentDPM-重置相间交换项-ResetDPMSources操作与语义.md`、`FluentDPM-随机轨迹-使用随机数的模型清单.md`、`FluentDPM-随机轨迹-随机数发生器播种与分区无关规则.md`、`FluentDPM-随机轨迹-re-randomize-every-iteration启用效果与代价.md`、`FluentDPM-随机轨迹-两开关在稳态与非稳态下的组合效果.md`；本段主去向改为 `FluentDPM-非耦合与耦合追踪计算的选择.md`。
   - ③ **§24.9.9 非稳态 DPM 统计量**：旧聚合页 `FluentDPM-非稳态DPM统计量-启用与事件时间平均公式.md` → **已删除**；拆为 4 个新页：`FluentDPM-非稳态DPM统计量-逐相事件时间平均定义.md`、`FluentDPM-非稳态DPM统计量-启用步骤.md`、`FluentDPM-非稳态DPM统计量-事件时间均值与RMS公式.md`、`FluentDPM-非稳态DPM统计量-可输出变量清单.md`。
   - ④ **§24.9.15 SCR 尿素沉积风险**：旧聚合页 `FluentDPM-SCR尿素沉积风险-启用与风险因子定义.md` → **已删除**；拆为 8 个新页：`FluentDPM-SCR尿素沉积风险-副反应风险公式.md`、`FluentDPM-SCR尿素沉积风险-可调TUI参数查表.md`、`FluentDPM-SCR尿素沉积风险-后处理变量与类别清单.md`、`FluentDPM-SCR尿素沉积风险-启用命令与自动配置流程.md`、`FluentDPM-SCR尿素沉积风险-总风险权重合成公式.md`、`FluentDPM-SCR尿素沉积风险-水动力风险因子公式.md`、`FluentDPM-SCR尿素沉积风险-用途前提与无量纲口径.md`、`FluentDPM-SCR尿素沉积风险-结晶风险公式.md`。
   - 四个旧聚合页文件均已删除；全库 11 处入链已改指新页，B19 页面内无旧名残留。原文 OCR 异常（如 `dialoq` 类拼写、缺失 TUI 命令名、表 24.6 脚注与列位）在对应新页按原文核对并注明，未按常识补造。
4. **description**：t9 阶段 71 页超长已截短；t43 新增 22 页 description 长度 114–198 字，均 ≤200 字。
5. **旁注行号**：正文中少量 `#L…附近` 为定位提示；机检出处以 frontmatter `sources.lines` 为准。
6. **旧名清理**：总管已删除 `Fluent检查点与进程清理`，拆为 `Fluent检查点与保存退出流程`、`Fluent异常残留进程清理流程`；B19 页面未引用旧名，无需改链。
7. **主去向 lines 为整节单条**：t9 已扩 §24.2、§24.4、§24.10 主去向范围为整节；t43 新建 §24.5 主去向直接取 `#L81288-#L81495`；§24.8 主去向 `FluentDPM-非耦合与耦合追踪计算的选择` 的 sources 为单条 `#L82345-#L82528`，覆盖整节。

## 五、整节覆盖复核与自检

### 5.1 主去向页整节覆盖复核（10/10）

| 节号 | 原文行范围 | 主去向页 | sources 条数 | 判定 |
|:---|:---|:---|:---:|:---|
| §24.1 | #L77644-#L77839 | [[FluentDPM-耦合与非耦合及稳态非稳态追踪概念]] | 1 | 整节单条 |
| §24.2 | #L77840-#L78957 | [[FluentDPM-连续相相互作用与源项更新]] | 1 | 整节单条 |
| §24.3 | #L78958-#L80879 | [[FluentDPM-注射类型与初始条件概述]] | 1 | 整节单条 |
| §24.4 | #L80880-#L81287 | [[FluentDPM-边界条件类型-反射捕获逃逸补射与默认赋值]] | 1 | 整节单条 |
| §24.5 | #L81288-#L81495 | [[FluentDPM-侵蚀动态网格耦合-设置步骤与运行流程]] | 1 | 整节单条 |
| §24.6 | #L81496-#L81839 | [[Fluent拉格朗日壁膜-启用与壁膜模型设置流程]] | 1 | 整节单条 |
| §24.7 | #L81840-#L82344 | [[FluentDPM-各颗粒类型物性输入对照表]] | 1 | 整节单条 |
| §24.8 | #L82345-#L82528 | [[FluentDPM-非耦合与耦合追踪计算的选择]] | 1 | 整节单条 |
| §24.9 | #L82529-#L84179 | [[FluentDPM-离散相后处理功能总览]] | 1 | 整节单条 |
| §24.10 | #L84180-#L84271 | [[FluentDPM-并行追踪模式选择与使用限制]] | 1 | 整节单条 |

### 5.2 页面自检与统计

- 页面清单：本批负责 102 篇；四个旧聚合页均确认已不存在；§24.6 沿用既有 8 篇不计入本批 102 篇。
- 22 新增页：`type: concept`，title=文件名，frontmatter 字段序符合 schema；行数 42–88（≤300）；description 114–198 字（≤200）；related 3–6；全库入链（按链接出现次数）最少 5、按来源页去重最少 2；无自链、无死链；question 全库唯一且以问号结尾。
- B19 家族全量页面（含 22 新页、改链的 11 页与 §24.6 既有页）：`type` 均为 `concept`；行数均 ≤300；description 均 ≤200；入链均 ≥2；B19 页面对 `[[...]]` 的知识页/来源页目标均存在（`Ansys Fluent User's Guide` 指向 `30-wiki/sources/` 同名来源页），无死链；全库 question 无重复。
- 入链改写 11 页核对：`FluentDPM-单元平均与RMS公式-事件时间加权`（入链 9）、`FluentDPM-壁面侵蚀模型-七种模型的参数与默认值`（10）、`FluentDPM-相间交换项欠松弛默认值与线性增长`（13）、`FluentDPM-离散相后处理功能总览`（14）、`FluentDPM-离散相场变量-自动可用与需启用均值RMS`（12）、`FluentDPM-耦合两相流计算设置流程`（10）、`FluentDPM-耦合计算的随机追踪次数规则`（6）、`FluentDPM-采样面等值线-网格间隔选择与命名表达式`（9）、`FluentDPM-非稳态与单流束轨迹显示规则`（7）、`FluentDPM-非耦合与耦合追踪计算的选择`（7）、`FluentDPM-颗粒平均直径定义与常用Djk查表`（7）；11 页行数 37–71、description 96–200，均通过。
- 范围控制：未改 B06 页面；未改 `rules-page.md`、`schema.md`、原文 md、`30-wiki/sources/`；未重建全局索引/未覆盖全局 `_lint.md`（留总管集成时统一执行 `wiki-index.ps1` 与 `wiki-lint.ps1`）。
- 交付路径：本报告 `D:\Shervon_KnowledgeBase\40-scratch\batches\B19-report.md`；页面均在 `D:\Shervon_KnowledgeBase\30-wiki\pages\`；未 git commit/push（由总管统一提交）。
