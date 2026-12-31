---
type: concept
title: Fluent非迭代时间推进NITA的设置与兼容性
question: Fluent 压力基求解器的非迭代时间推进（NITA）如何启用、子迭代如何终止，哪些模型兼容、哪些不兼容？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.3.4，列出 NITA 的启用步骤、压力-速度耦合选型、子迭代终止判据与 Hybrid NITA 选项，并给出模型兼容性三档清单与不稳定时的调参策略。
aliases: [NITA, Non-Iterative Time Advancement, 非迭代时间推进, Hybrid NITA, 加速时间推进]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.3.4
    lines: "#L103970-#L104225"
related: ["[[Fluent压力速度耦合算法与欠松弛]]", "[[Fluent空间离散格式的选择]]", "[[Fluent残差定义与收敛判据]]", "[[Ansys Fluent User's Guide]]", "[[Fluent求解器导言-压力基与密度基及算法选型]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent非迭代时间推进NITA的设置与兼容性

## 定义

非迭代时间推进（Non-Iterative Time Advancement, NITA）是 Ansys Fluent 压力基求解器用于提高瞬态仿真效率的一种时间推进方式：每个时间步内各方程只做有限次子迭代而不收敛到全局迭代收敛（《Ansys Fluent User's Guide》§36.3.4，`#L103978`）。启用步骤（`#L103980-#103994`）：

1. 打开 Solution Methods 任务页；
2. 确认 Pressure-Velocity Coupling 未选择 Coupled；
3. 勾选 Non-Iterative Time Advancement；
4. 选择耦合格式：
   - 单相或 VOF/Mixture 多相：Fractional Step 或 PISO。选 PISO 时可设 Neighbor Correction，Skewness Correction 自动确定（可用 `solve/set/multi-grid-amg` 提高多重网格 verbosity 以在控制台打印压力修正方程）；
   - Eulerian 多相：只能选 Phase Coupled SIMPLE（Eulerian 多相唯一允许 NITA 的格式）。
5. 使用 LES 时可选 Accelerated Time Marching（仅无反应、常密度流动）：把 Max. Corrections 改为 Pressure=0、其余方程=1，耦合格式改为 Fractional Step，压力方程改为 F-Cycle 且 Termination=0.01（`#L103994-#104004`）。限制：不适用于 Eulerian 多相；不推荐用于可压缩或变密度流体；动量建议用 Bounded Central Differencing 而非 Central Differencing（`#L104006-#104014`）。

## 子迭代与松弛控制

- **终止规则**（§36.3.4.1，`#L104038-#104048`）：
  - 子迭代总数超过 Max. Corrections 即停止该方程子迭代，不论是否满足收敛判据；
  - 当前子迭代残差与第一个子迭代残差之比小于 Correction Tolerance 时结束该方程子迭代；
  - 中间子迭代的 AMG 循环跑到常规终止判据（默认 0.1，在 Multigrid 页设置）；
  - 最后一个子迭代（达到最大子迭代数或满足 Correction Tolerance）的 AMG 循环继续到"当前循环残差 / 时间步首个 AMG 第 0 次循环残差 < Residual Tolerance"。
- **Residual Tolerance 与时间步匹配**：默认值适合中等时间步（单元 CFL 约 1–10）；单元 CFL ≪ 1 时可进一步降低 Residual Tolerance；CFL ≫ 1 时可能因舍入误差达不到容差、白耗 AMG 循环，此时应增大 Residual Tolerance（`#L104048`）。可用后处理中的 Cell Courant Number 查看单元 CFL（`#L104048`）。
- **显式松弛**（`#L104016-#104028`）：松弛因子定义子迭代之间的显式松弛，可用于防发散。单相不稳定：先把压力松弛降到 0.7–0.8 并减小时间步。多相：显式压力松弛可降到最低 0.5（网格差时尤其有用）；其余流动变量可设 0.8–1.0；可压缩多相密度显式松弛 0.5–0.8；有传质的汽化质量显式松弛 0.5–0.8。
- **Hybrid NITA（VOF/Mixture）**（§36.3.4.2，`#L104050-#104136`）：Solution Methods 中启用 NITA 后点 Options → 勾选 Hybrid NITA。Aggressive（默认）每时间步 2 次外迭代；Conservative 每时间步 3 次外迭代；一般不需再改。Instability Detector：Maximum CFL 默认 25（全局或界面平流 CFL，可用 TUI 切换），Maximum Velocity Magnitude 默认 1000 m/s；局部 Courant 超 Maximum CFL 或速度超 Maximum Velocity Magnitude 判为不稳定事件，求解器对该时间步增加外迭代并做内部调整。默认初始 5 个时间步各用 5 次外迭代；不稳定事件默认 5 次外迭代；初始外迭代设置若大于常规外迭代则覆盖之（`#L104078-#104102`、`#L104104-#104112`）。
- **求解策略**（`#L104124-#104136`）：一般不推荐修改 NITA 的显式松弛因子与专家控制（不恰当收敛会累积误差、产生非物理结果）。发散时可：启用 Instability Detector 并优化 Maximum CFL / Maximum Velocity Magnitude；选 Conservative 选项；压力松弛降到最低 0.5；减小时间步。强方程间耦合（传质、可压缩流动、高粘流动）建议 Conservative；Mixture 模型求解滑移速度时可在 Solution Controls 设 Slip Velocity 显式松弛。

## NITA 专家选项

- `solve/set/nita-expert-controls/set-verbosity` → verbosity [0] 1：打印各方程子迭代收敛诊断，用于判断子迭代数是否足够以及定位发散来源（§36.3.4.3，`#L104140-#104146`）。
- PISO + NITA 时可启用 `solve/set/nita-expert-controls/skewness-neighbor-coupling`（yes）开启偏斜度-邻居修正耦合（`#L104148-#104154`）。

## 模型兼容性三档

依据 §36.3.4.4（`#L104158-#104225`）：

| 档位 | 模型 |
|---|---|
| 兼容 | 无粘流（不含理想气体）、层流、所有湍流模型（含 LES、DES）、S2S 辐射、传热、无反应组分输运、一般可压缩流（多数亚声速及部分跨声速）、VOF（多数应用）、Mixture、Eulerian、相变（凝固/熔化）、多孔介质（各向同性阻力）、Multi-Fluid VOF 多相、多相 RSM |
| 兼容但某些工况可能不稳定/不准确 | RSM、MDM、非牛顿流体、一般可压缩流（航空超声速）、反应组分与各类燃烧（含 PDF） |
| 不兼容 | 除 S2S 外的辐射模型、DPM、火花/缝隙模型、UDS 输运、多孔跃变、多孔介质（各向异性阻力）、RSM（原文两处均列出，存在矛盾）、浮动操作压力 |

## 适用范围与边界

- 原文兼容性表中 RSM 同时出现在"可能不稳定"和"不兼容"两张清单，使用前应以实际算例验证；本页照录并标注矛盾（`#L104190-#104218`）。
- PRESTO! 压力插值配合 NITA 时稳定性低于迭代时间推进，可能需要更小时间步（`#L104222`）。
- 默认控制设置是为获得二阶解而优化；若瞬态精度不是主要目标（时间与空间一阶）或只用 NITA 推进到稳态，可把 Expert 页中除压力外所有输运方程的 Max. Corrections 设为 1 以省 CPU（`#L104224`）。
- 启用 NITA 后不提供残差收敛准则选择（§36.15.1.7，`#L106604`）；NITA 下也不可用 Local Time Step 伪时间方法（§36.14，`#L106223`）。
- 注意：NITA 下残差报告每个外迭代显示两个残差（`#L104120`）。

## 相关

- [[Fluent压力速度耦合算法与欠松弛]]
- [[Fluent空间离散格式的选择]]
- [[Fluent残差定义与收敛判据]]
- [[Fluent伪时间方法-局部与全局时间步及松弛]]
- [[Fluent求解器导言-压力基与密度基及算法选型]]
