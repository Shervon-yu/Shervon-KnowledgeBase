---
type: concept
title: Fluent辐射后处理-变量类别与符号约定
question: 辐射后处理的 Radiation 与 Wall Fluxes 变量各适用哪些模型，辐射热流正方向及 Incident Radiation 与 Surface Incident Radiation 的区别是什么？
description: 依据 §16.3.10.1：Radiation 类含 Incident Radiation（P-1/DO/MC）、按波段值、Absorption/Scattering Coefficient、Refractive Index、Radiation Temperature、Surface Cluster ID（S2S）、Volumetric Absorbed 等；并给出适用模型与辐射热流正方向约定。
aliases: [Available Variables for Postprocessing radiation, Radiation Heat Flux sign, Surface Incident Radiation, Wall Irradiation Flux, 辐射后处理变量表]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.3.10.1 Available Variables for Postprocessing
    lines: "#L65800-#L65852"
related:
  - "[[Fluent辐射模型-启用入口与六种可选模型]]"
  - "[[FluentDTRM-Graphics-簇与射线显示选项]]"
  - "[[FluentS2S信息报告-视因子与辐射量报告流程]]"
supersedes: []
updated: 2026-12-31
---

# Fluent辐射后处理-变量类别与符号约定

## 查询对象与口径

查询 §16.3.10.1：后处理中 `Radiation` 与 `Wall Fluxes` 两类变量的名称、适用辐射模型与符号口径（`#L65800-#L65852`）。键为变量名，值为可用的辐射模型或含义；变量定义另见 Field Function Definitions（p.4201，`#L65844`）。

## 键值表

### Radiation 类变量

| 键（变量） | 对应值（适用模型 / 含义） | 出处 |
|:---|:---|:---|
| Incident Radiation | P-1、DO、MC；体量，穿过该单元（全方向）的总辐射负荷 | `#L65806`、`#L65852` |
| Incident Radiation (Band n) | 非灰 P-1、非灰 DO、非灰 MC | `#L65808` |
| Absorption Coefficient | DTRM、P-1、DO、Rosseland | `#L65810` |
| Scattering Coefficient | P-1、DO、Rosseland | `#L65812` |
| Refractive Index | P-1、DO、Rosseland | `#L65814` |
| Radiation Temperature | P-1、DO、MC | `#L65816` |
| Surface Cluster ID | S2S | `#L65820` |
| Volumetric Absorbed Radiation | P-1、DO、MC | `#L65822` |
| Volumetric Emitted Radiation | P-1、DO、MC | `#L65824` |
| Radiation Intensity.Normalized Std Deviation | MC | `#L65826` |
| Wall Irradiation Flux.Normalized Std Deviation | MC | `#L65828` |

### Wall Fluxes 类变量

| 键（变量） | 对应值（适用模型 / 含义） | 出处 |
|:---|:---|:---|
| Radiation Heat Flux | 所有模型（All）；从壁面表面流出（离开壁面）为正 | `#L65832`、`#L65848` |
| Surface Incident Radiation | S2S、DTRM、DO、MC；打击表面的总辐射负荷（随后被吸收、透射、反射） | `#L65834`、`#L65852` |
| Absorbed Radiation Flux | DO、MC | `#L65836` |
| Reflected Radiation Flux | DO、MC | `#L65838` |
| Transmitted Radiation Flux | DO、MC | `#L65840` |
| Beam Irradiation Flux | DO、MC | `#L65842` |
| 非灰 DO 按波段通量 | incident、transmitted、reflected、absorbed radiation flux | `#L65844` |

## 未定项与边界

- **符号约定**：辐射热流从壁面表面流出（离开壁面）为正（`#L65848`）；壁面热流（含辐射）可导出到通用文件供外部程序检查（`#L65850`）。
- **易混口径**：Incident Radiation 是体量（穿过单元全方向的总辐射负荷），Surface Incident Radiation 是面量（打击表面的总负荷）；Fluent **没有直接手段**报告单元内吸收/发射/散射了多少辐射（`#L65852`）。
- **未定项**：非灰按波段通量的逐项定义原文指向 Field Function Definitions（p.4201），不在本行段内；各模型具体启用与后处理设置见对应页。
- 边界辐射传热还可用 Flux Reports（Results → Reports → Fluxes）计算，见 §16.3.10.2（`#L65854-#L65862`）。

## 相关

- [[Fluent辐射模型-启用入口与六种可选模型]]
- [[FluentDTRM-Graphics-簇与射线显示选项]]
- [[FluentS2S信息报告-视因子与辐射量报告流程]]
