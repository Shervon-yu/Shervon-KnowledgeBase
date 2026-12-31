---
type: concept
title: Fluent求解控制与瞬态设置已知限制
question: Fluent 2024 R2 按主题查瞬态时间推进、flow-time 监控动作、Profile 更新间隔、残差重启、旧算例松弛因子、Fractional Step 分层、WFGC 与 Reference Frame 对话框有哪些已知限制？
description: 依据用户指南 §1.3 的查表页：flow-time 监控到间隔才触发、重启残差跳、旧 19.2 算例 Density 松弛改 0.25、set-limits 不改 solution controls、Fractional Step 分层开关、Profile 更新间隔、WFGC、Reference Frame 对话框。
aliases: [Fluent solver limitations, Fluent transient limitations, flow-time monitor, density relaxation 0.25, Fractional Step layering]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.3
    lines: "#L7880-#L7988"
related: ["[[Fluent压力速度耦合算法与欠松弛]]", "[[Fluent模型兼容性限制]]", "[[Fluent单精度与双精度求解器的选择]]", "[[Fluent检查点与保存退出流程]]", "[[Fluent网格与求解模式切换流程]]", "[[Fluent非线性瞬态统计量不是真实统计]]", "[[Fluent稳态统计采样-向量幅值的两种口径]]", "[[Fluent运行时DFT-单频与频带口径]]", "[[FluentAutosave-控件默认值与文件命名速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent求解控制与瞬态设置已知限制

## 查询对象与口径

本页按“设置主题 → 已知限制/规避”查 2024 R2 用户指南 §1.3 的求解控制与瞬态条目。括号内编号为手册所列缺陷号。

## 键值表

| 主题 | 已知限制与规避 |
|:--|:--|
| flow-time 监控/保存动作的触发时机 | 瞬态推进不由 flow-time 监控间隔决定；下一时间步依据时间步长、收敛判据等输入推进。flow-time 类型 report definitions、自动保存、瞬态导出等只在 flow time **达到或超过**设定间隔时发生；不要把监控/保存间隔当成时间步长 |
| 瞬态 Profile 更新间隔 | 若 profile update interval 大于每时间步最大迭代次数，用 UDF 或 named expression 定义的边界条件不会每时间步更新；要求每步更新时保持默认值 `1` |
| 重启后的残差 | 开启 High Order Term Relaxation 的算例重启后可能小幅残差跳变（178223）；wall-function 且壁面 No Slip 的湍流算例重启后残差历史可能与连续运行略有不同（165935）。长瞬态（LES、SRS、SBES）每时间步未深度收敛时偶尔受影响；重启后应结合其他监控判断，不只看残差曲线 |
| 旧 Release 19.2 或更早 case 的 Density 松弛因子 | 稳态单相、压力基 case 若启用反应流和/或组分输运并配 pseudo time：点击 Solution Controls 的 Default，或新选反应流/组分输运与 pseudo time 同时使用，会把 Density explicit relaxation factor 设为 **1**（匹配 2019 R1 应为 **0.25**，182453）；规避：手动把 Density 设为 `0.25` |
| `set-limits` 文字命令 | 可把 limits 设为默认值，但**不作用于 solution controls 与 AMG controls**（183926）；分别在 Solution Controls 与 Advanced Solution Controls 的 Multigrid 标签点 Default；上述旧稳态单相反应/组分+pseudo time case 仍须手动把 Density explicit relaxation 设为 0.25 |
| Fractional Step 压力-速度耦合 + 动网格分层 | 不支持 layering；若要跑该组合，计算前执行 Scheme 命令 `(rpsetvar 'dynamesh/layering/layering-before-move? #t)` |
| WFGC（warped-face gradient correction）与多层 shell | 自 v17.0 起，若通过 `define/models/shell-conduction/multi-layer-shell` 禁用多层 shell 定义能力，则 shell conduction 不支持 WFGC |
| Reference Frame 对话框的显示 | 显示的参考系总是初始状态（位置与方向）；多时间步瞬态运行中按当前状态显示；计算结束后再打开，triad 又回到初始状态 |
| Reference Frame 对话框的 OK 按钮 | 点 **OK 会把参考系重置为初始状态**；不想修改参考系应点 **Cancel** |

## 例外与未定项

- 瞬态推进、NITA 与 Fractional Step 的模型限制见 [[Fluent模型兼容性限制]]。
- 单精度下 poor mesh numerics 单元数随进程数变化见 [[Fluent模型兼容性限制]] 与 [[Fluent单精度与双精度求解器的选择]]。

## 相关

- [[Fluent压力速度耦合算法与欠松弛]]：Coupled/SIMPLE/SIMPLEC/PISO 与欠松弛。
- [[Fluent模型兼容性限制]]：模型、求解器类型与组合合法性。
- [[Fluent检查点与保存退出流程]]：瞬态检查点与退出。
- [[Ansys Fluent User's Guide]]：章节地图与出处。
