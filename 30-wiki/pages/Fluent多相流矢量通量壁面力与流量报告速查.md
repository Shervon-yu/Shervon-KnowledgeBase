---
type: concept
title: Fluent多相流矢量通量壁面力与流量报告速查
question: Fluent 多相流如何查看相速度矢量、通量与显焓、壁面力和各相质量流量，有哪些报告口径？
description: 多相后处理报告速查：按相速度矢量、Fluxes 通量（显焓公式、沸腾热流注意）、壁面力 Force Reports（按相）、各相质量流量 report/fluxes/mass-flow 与 interior zones 净流量为零提示。
aliases: ["多相流矢量图", "多相通量", "相质量流量报告"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.10.2–§26.10.5
    lines: "#L93366-#L93420"
related: ["[[Fluent多相流后处理与算例检查]]", "[[Fluent多相流模型专属后处理变量速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多相流矢量通量壁面力与流量报告速查

> 覆盖：《Ansys Fluent User's Guide》（#L93366-#L93420）。页型：P-04 查表页。

## 查询对象与口径
查询键为后处理对象（矢量、通量、壁面力、流量）与对应入口、公式和注意事项。

## 键值表


### 速度矢量、通量、壁面力与流量（§26.10.2–§26.10.5 `#L93366-#L93420`）

- **速度矢量**：Results → Graphics → Vectors → Edit...；Vectors of 选 Velocity，Phase 下拉选相；Relative Velocity 显示相对运动参考系下的相速度；Mixture 模型可显示混合物速度（Velocity 或 Relative Velocity，Phase 选 mixture）；Color by 可选任意可用变量及任意相的 Phase。
- **通量（Fluxes）**：Reports → Fluxes → Edit...；底部 Phase 下拉选 mixture 或某一相。含传质时报告焓与总传热率默认用显焓 $H(T)=H(T_{\mathrm{ref}})+\int_{T_{\mathrm{ref}}}^{T}C_p(T)\,dT$：Eulerian 的 $T$ 为相温，其他多相模型为混合物温度；$H(T_{\mathrm{ref}})$ 为生成焓，$C_p$ 为比热（Create/Edit Materials 取值）；混合物焓为各相焓质量加权平均。**Note**：用 Boiling 作传质机制时，后处理可能报告等于沸腾热流的热流不平衡（无外部热源时），属显式处理沸腾热流所致、非问题；替代能量源公式见 Alternative Modeling of Energy Sources。
- **壁面力**：Eulerian 用 Force Reports 可指定单相：Results → Reports → Forces → Edit...，左侧 Phase 下拉选相。
- **各相质量流量**：TUI `report/fluxes/mass-flow` 报告各相与混合物通过各流动边界的质量流量；指定相后可逐 zone 列出或汇总全部 zone；注意仅指定 interior zones 时净质量流量可能为 0（算净进出时应跳过内部边界）。

## 相关
- [[Fluent多相流后处理与算例检查]]
- [[Fluent多相流模型专属后处理变量速查]]
- [[Ansys Fluent User's Guide]]
