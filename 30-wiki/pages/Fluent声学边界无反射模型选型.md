---
type: concept
title: Fluent声学边界无反射模型选型
question: Fluent 的边界声波模型（turbo-specific NRBC、general NRBC、阻抗边界 IBC、透明流动强迫 TFF）各适用什么求解器、流动与边界条件，几何网格和回流限制有哪些，应如何按工况选型？
description: turbo-specific NRBC 仅密度基稳态理想气体、压力进出口、3D 面须结构 quad、禁回流；general NRBC 密度基仅压力出口，压力基用于压力/速度/质量流量入口与压力出口，须瞬态可压缩、禁稳态与 Eulerian 多相；IBC、TFF 仅压力基瞬态可压缩（IBC 部分反射阻抗、TFF 入射波 profile），邻 cell CFL≤1；替代 sponge layers。
aliases: [Fluent无反射边界选型, Fluent NRBC, Fluent声波边界条件, Fluent Acoustic Wave Model]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.7
    lines: "#L47592-#L48381"
related: ["[[FluentTurbo特定NRBC设置流程]]", "[[Fluent通用NRBC设置流程]]", "[[Fluent阻抗边界条件设置与参数拟合流程]]", "[[Fluent透明流动强迫边界设置流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent声学边界无反射模型选型

> 覆盖：《Ansys Fluent User's Guide》§7.7（#L47592-#L48381）。页型：P-05 选型对照页。

## 选择任务与约束

标准边界条件施加在人为截断域边界上会反射出射压力波，使域内出现伪反射；许多应用需精确控制边界反射以获准确流场。可选边界声波模型与替代方案见下表（《Ansys Fluent User's Guide》#L47592-#L47622）。选型第一步按求解器与流动类型筛候选，再按边界类型、网格、回流与模型兼容性确认；最后按所选模型的流程设置（各页见“相关”）。

## 候选 × 准则对照

| 准则 | Turbo-specific NRBC | General NRBC | Impedance BC (IBC) | Transparent Flow Forcing (TFF) |
|:---|:---|:---|:---|:---|
| 求解器 | 仅密度基（显式/隐式） | 密度基与压力基 | 仅压力基 | 仅压力基 |
| 流动类型 | 稳态可压缩、理想气体密度（#L47650） | 密度基：可压缩、理想气体；压力基：瞬态可压缩（理想气体、真实气体、组分输运、可压缩混合物）（#L47608、#L47964-#L47972） | 仅压力基、瞬态可压缩；禁稳态、多相、可压缩液体（compressible-liquid 密度法）（#L47608、#L48114） | 仅压力基、瞬态可压缩；禁稳态、多相、可压缩液体（#L47608、#L48328） |
| 可用边界 | 仅压力入口、压力出口；压力入口须 cylindrical coordinate flow specification（#L47652-#L47656） | 密度基仅压力出口；压力基：压力入口、压力出口、速度入口、质量流量入口（mass-flux）（#L47952） | 压力出口；压力基可压缩流时也可压力入口、速度入口、质量流量入口（#L48152） | 速度入口、质量流量入口、压力入口、压力出口（#L48324、#L48340） |
| 几何/网格 | 2D 可用非结构；3D 进出面须 quad-mapped 结构化（禁三角形/quad-paved），3D 远离进出边界处可用非结构；3D 延拓解耦切向与径向变化，叶片栅距相对半径小效果最好（#L47658-#L47664） | 无几何约束或网格类型限制；边界附近 cell skewness 好利收敛（#L47954） | 未列几何/网格限制；边界邻 cell acoustic CFL<1（#L48190） | 未列几何/网格限制；时间步须使边界邻 cells CFL≤1（#L48378） |
| 回流 | 进出边界不允许回流；强回流改用 General NRBC（#L47668） | 压力出口 backflow 可设 Static/Total Pressure（密度基仅 Total）；压力/质量流量/速度入口不允许回流；切向流选 Direction Vector 或 From Neighboring Cell（#L48098-#L48102） | 切向流 backflow 选 From Neighboring Cell 或 Direction Vector，勿 Normal（#L48182） | 同左（#L48376） |
| 模型/选项冲突 | 不兼容 species transport（主要用于理想气体单组分）（#L47670） | 密度基：不可用 wet steam/real gas；不兼容 species transport 与 mixture fraction transport；压力出口启用 target mass flow rate 时不可用；压力基：不兼容稳态、Eulerian 多相；可压缩气体/液体 VOF/mixture 仅压力入口/出口可用，边界次相体积分数非零仍可能小反射（#L47960-#L47972） | 见流动类型限制（#L48114） | 见流动类型限制（#L48328） |
| 核心能力 | 允许波“穿出”边界无伪反射；基于边界解变量 Fourier 变换，频率分解独立算；由轴流延拓至径向透平机械（#L47642） | 基于 Euler 方程特征波关系；边界上解重构 Euler 方程得原始变量；无几何/网格限制（#L47952-#L47954） | 传统反射与全非反射之间，可指定部分反射；以较小域体现域外物体反射波影响（#L48110） | 模拟入射波同时让出射波无反射通过；入射波强度由用户 profile 指定（#L48322-#L48324、#L48336） |
| 关键输入 | 切换开启、initialize 初始化、set 参数；mixing-plane 需 pressure-outlet/pressure-inlet 对；并行每边界 zone 须位于单一 partition（#L47882-#L47936） | Pressure Outlet 对话框 Acoustic Wave Model 选 Non Reflecting；密度基选 Exit Pressure Specification；压力基选 Backflow Pressure Specification；sigma/ sigma2（#L48074-#L48098） | 反射系数参数：常数项 D、实极点 λ_k/A_k、复共轭极点 α_l/β_l/B_l/C_l；可导入 pole/residue 文件或由频域实验数据拟合（#L48164-#L48192） | 建入射波强度 profile（波文件或 DEFINE_PROFILE）；Acoustic Wave Model 选 Transparent Flow Forcing；选 Incoming Wave profile（#L48342-#L48368） |
| 稳定化要点 | 密度基隐式建议先收敛再加 turbospecific NRBC 再收敛；发散降 CFL；激活时 pressure-in/out 仅用近似 flux Jacobians（#L47882） | 先得良好稳定解（不必收敛）再启 NRBC；多数情况降 CFL；典型 CFL 密度基隐式约 2.0、压力基约 4.0；sigma2=5.0 不保证达标可调（#L48096、#L48106） | 启 IBC 前域平均流应充分建立；continuity 收敛准则收紧到 1e-4 以增每时间步耦合迭代（#L48188-#L48192） | 启 TFF 前域平均流应充分建立（#L48380） |

## 推荐分支

1. 密度基、稳态、可压缩理想气体单组分、透平机械 pressure-inlet/outlet、3D 结构化 quad 进出面、无回流 → turbo-specific NRBC（#L47648-#L47670）；压力入口须用 cylindrical coordinate flow specification。
2. 密度基但回流强、几何/网格受限或需压力出口通用 → general NRBC（仅压力出口，可压缩理想气体；不用于 wet steam/real gas/组分/混合分数，#L47668、#L47960-#L47972）。
3. 压力基瞬态可压缩，要指定边界部分反射（含频域实验阻抗/反射系数/吸声系数）→ IBC（#L48110、#L48164）；要规定入射波剖面 → TFF（#L48342）。
4. 压力基瞬态可压缩、无反射但不想引入入射波 profile → general NRBC（#L47952、#L48068）。
5. 密度基 sponge layers（边界区基于密度）可作替代，仅压力基求解器瞬态可压缩流；详见 Sponge Layers（p.2701）（#L47620-#L47622）。

## 验证要求（出处）

- 各模型限制为原文列项；未列“gather evidence”类的额外验证步骤。
- 原文 Note：IBC 读实验吸声系数时极点/留数结果可能因 release 或操作系统不同，但拟合同样曲线，不影响解；可写拟合频域数据文件对比验证（#L48198-#L48204）。
- TFF/IBC 的库朗数条件见上表；turbo NRBC 并行分区要求须手动分区（p.4353）（#L47936）。

## 相关

- [[FluentTurbo特定NRBC设置流程]]
- [[FluentTurboNRBC特征波与Fourier修正公式]]
- [[Fluent通用NRBC设置流程]]
- [[Fluent通用NRBC特征波幅与松弛系数公式]]
- [[Fluent阻抗边界条件设置与参数拟合流程]]
- [[Fluent透明流动强迫边界设置流程]]
- [[Ansys Fluent User's Guide]]
