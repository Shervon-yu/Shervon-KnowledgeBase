---
type: concept
title: Fluent支持的场变量-附录分类与命名速查
question: Fluent 用户指南 §5.5 的 Supported Field Variables 附录按哪些 Section 列出哪些标量或向量场变量，变量名和表内异常应如何查读？
description: 依据 §5.5：附录以 Description、Variable、Section、Type 四列列 1177 条场变量（Scalar 1124、Vector 53、53 个 Section）；Structure 变量只可用于固体单元区。本页给出全 Section 索引、命名读法与重复、空格、占位符异常。
aliases: [Supported Field Variables, 场变量附录, Field Variables Appendix, §5.5 场变量]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §5.5
    lines: "#L35311-#L36745"
related: ["[[Fluent表达式的变量来源与引用语法]]", "[[Fluent表达式语法与单位校验]]", "[[Fluent场变量寄存器派生方法与缩放及标记类型速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent支持的场变量-附录分类与命名速查

> 覆盖：《Ansys Fluent User's Guide》§5.5（#L35311-#L36745；#L36741 起为分页注释与空行）。页型：P-04 查表页。

## 查询对象与口径

本附录是 **Supported Field Variables** 的总清单：每条数据行给一个场变量的英文说明、变量写法、所属 Section 与类型，共四列 `Description | Variable | Section | Type`（#L35317）。全节 1177 条数据行中，**Scalar 1124 条、Vector 53 条**，共 **53 个 Section 标签**；按 `Variable` 原文精确去重为 1161 个写法，14 个写法重复且共多出 16 行（其中既有原文/OCR 异常，见「未定项」）。

**结构变量的硬边界**：与 structures、Structural Model 相关的后处理变量**只在 solid cell zones 上可用**；对 `Structure...` 下变量做任何计算时只应包括 solid zones，才能保证求值正确（#L35313-#L35315）。

**查表顺序**：

1. 按物理模型或变量族在下方 Section 索引定位，再按行段回原表；也可在原表数据区 #L35319-#L36740 直接检索英文 Description 或 Variable。
2. 以 `Variable` 列写法为准并核对 `Type`；`Description` 是说明，不是变量写法。
3. 本附录只给清单，不解说定义、公式、单位、方向分量、启用条件或表达式的上下文写法；这些不能从本表推出。

## 键值表

### 表头与读法

| 列 / 现象 | 含义 | 读法示例（出处） |
|---|---|---|
| Description | 英文名称或说明；有些是带选择条件的模板，有些夹有连字符/符号 | `Mass fraction of` → `MassFraction`（#L35968）；`Concentration of` → `SiteConcentration`（#L36211）；`Scalar-` → `UDS`（#L36299） |
| Variable | 变量写法；多数为无空格连写 PascalCase，但大小写、空格与标点不可自行规范化 | `StaticPressure`、`VelocityMagnitude`、`Velocity`（#L35319、#L35338-#L35339）；`Volumefraction`（#L36213）；11 行 token 原样含空格，如 `SSTF1 BlendingFunction`（#L35622） |
| Section | 原表分类标签，均以省略号截断；本页照录 | `Pressure...`、`Solidification / Melting...`、`Two-Temperature Model...`、`Spark ...`（#L35319、#L35440、#L36188、#L36515） |
| Type | 仅 `Scalar`（S）与 `Vector`（V） | `VelocityMagnitude`=Scalar、`Velocity`=Vector（#L35338-#L35339）；`WallShearStress`=Scalar、`WallShearStressVector`=Vector（#L36518-#L36519） |
| 分组与重复 | 原表按 Section 成块排列；同一写法的多行不一定同义 | `PSDofdpdtfor13OctaveBandat125Hz` 在 #L35803、#L35813、#L35828 三次出现，Description 分别为 1.25 Hz、12.5 Hz、125 Hz，不能按 token 去重丢掉描述 |

### 重要变量族与边界

| 变量族 | Section（原表标签） | 代表写法（Type，出处） |
|---|---|---|
| 基本流场量 | `Pressure...`、`Density...`、`Velocity...`、`Temperature...` | `StaticPressure`（S，#L35319）、`Density`（S，#L35335）、`VelocityMagnitude`（S，#L35338）、`Velocity`（V，#L35339）、`StaticTemperature`（S，#L35382）、`TotalPressure`（S，#L35331）、`TotalTemperature`（S，#L35398） |
| 湍流与湍流统计 | `Turbulence...`（89 条）、`Unsteady Statistics...`、`Unsteady Wall Statistics...` | `TurbulentKineticEnergyk`（S，#L35540）、`TurbulenceDissipationRate`（S，#L35555）、`EffectiveViscosity`（S，#L35597）、`dnutd`（V，#L35591）、`MeanStaticPressure`（S，#L35508）、`RMSEVelocityMagnitude`（S，#L35524） |
| 声学 | `Acoustics...`（254 条，本附录最大组） | `SoundPressure`（S，#L35649）、`AcousticPower`（S，#L35664）、`SPLforOctaveBandat8kHzdB`（S）、`PSDofdpdtforOctaveBandat2kHz`（S）；含倍频程/1/3 倍频程/恒带宽 SPL、PSD、声压谱实部/虚部等 |
| 组分、反应与燃烧 | `Species...`、`Reactions...`、`Pdf...`、`Premixed Combustion...`、`PDF Transport...`、`Unsteady Flamelet...`、`NOx...`、`Soot...`、`Ignition...` | `MassFraction`（S，#L35968）、`NetReactionRateof`（S，#L36010）、`MeanMixtureFraction`（S，#L36016）、`ProgressVariable`（S，#L36043）、`FlameletMeanTemperature`（S，#L36105） |
| 多相、离散相与液膜 | `Phases...`、`Discrete Phase Variables...`、`Discrete Phase Sources...`、`Wall Film...`、`Eulerian Wall Film...` | `Volumefraction`（S，#L36213）、`VOFGradientd`（V，#L36227）、`DPMVelocityMagnitude`（S，#L36233）、`DPMMomentumSource`（V，#L36258）、`WallFilmVelocity`（V，#L36293）、`FilmVelocity`（V，#L36368）；`WallFilm...` 与 `Film...` 属两个不同 Section |
| 网格、单元信息、残差与导数 | `Mesh...`（86 条）、`Cell Info...`、`Residuals...`、`Derivatives...`、`Reconstruction...` | `Position`（V，#L36603）、`FaceSkew`（S）、`CellId`（S，#L36566）、`OversetCellType`（S）、`GapID`（S）、`MassImbalance`（S，#L36704）、`dVelocitydx`（V，#L36708）、`VelocityDivergence`（S，#L36706）、`Reconstructiondpd`（V，#L35327）、`HreconNorm`（S，#L36738） |
| 壁面量、敏感性与专用模型 | `Wall Fluxes...`、`Sensitivities...`、`Structure...`、`Battery Variables...`、`Icing...`、其余专用组 | `WallShearStress`（S，#L36518）、`HeatTransferCoefficient`（S）、`ShapeSensitivityComponent`（V，#L36475）、`TotalDisplacement`（S，#L36193）、`CellVoltage`（S，#L36128）、`AirDensity`（S）、`AirVelocity`（V）、`DropletDiameter`（S）、`VaporSaturationVaporPressure`（S）、`IceMasscaught`（S） |

### Section → 变量索引（全 53 组）

记号：S=Scalar，V=Vector；条数为原表数据行数（含原表重复），行段为原表绝对行号。

| Section（原表标签） | 条数 | 原表行段 | 代表 Variable（Type） |
|---|---:|---|---|
| `Pressure...` | 11 | #L35319-#L35334 | `StaticPressure`（S）、`PressureCoefficient`（S）、`Reconstructiondpd`（V） |
| `Density...` | 3 | #L35335-#L35337 | `Density`（S）、`DensityAll`（S）、`Reconstructiondrhod`（V） |
| `Velocity...` | 36 | #L35338-#L35378 | `VelocityMagnitude`（S）、`Velocity`（V）、`Vorticity`（V）、`MachNumber`（S） |
| `Perforated...` | 3 | #L35379-#L35381 | `TaggedFace`（S）、`InjectionHoleMassFlowRate`（S）、`InjectionPressure`（S） |
| `Temperature...` | 34 | #L35382-#L35425 | `StaticTemperature`（S）、`TotalTemperature`（S）、`WallTemperature`（S）、`ReconstructiondTd`（V） |
| `Radiation...` | 14 | #L35426-#L35439 | `IncidentRadiation`（S）、`AbsorptionCoefficient`（S）、`RadiationTemperature`（S） |
| `Solidification / Melting...` | 5 | #L35440-#L35444 | `LiquidFraction`（S）、`PullVelocity`（V）、`LiquidusTemperature`（S） |
| `Icing...` | 53 | #L35445-#L35507 | `AirDensity`（S）、`AirVelocity`（V）、`DropletDiameter`（S）、`VaporSaturationVaporPressure`（S）、`IceMasscaught`（S） |
| `Unsteady Statistics...` | 25 | #L35508-#L35537 | `MeanStaticPressure`（S）、`MeanVelocity`（V）、`RMSEVelocityMagnitude`（S） |
| `Granular Pressure...` | 1 | #L35538-#L35538 | `GranularPressure`（S） |
| `Granular Temperature...` | 1 | #L35539-#L35539 | `GranularTemperature`（S） |
| `Turbulence...` | 89 | #L35540-#L35648 | `TurbulentKineticEnergyk`（S）、`TurbulenceDissipationRate`（S）、`EffectiveViscosity`（S）、`dnutd`（V） |
| `Acoustics...` | 254 | #L35649-#L35967 | `SoundPressure`（S）、`AcousticPower`（S）、`SPLforOctaveBandat8kHzdB`（S）、`PSDofdpdtfor13OctaveBandat315Hz`（S） |
| `Species...` | 37 | #L35968-#L36009 | `MassFraction`（S）、`ConservedMassFraction`（S）、`LaminarFlameSpeed`（S） |
| `Reactions...` | 4 | #L36010-#L36013 | `NetReactionRateof`（S）、`KineticRate`（S）、`HeatofReaction`（S） |
| `Reactor Network...` | 2 | #L36014-#L36015 | `ReactorNetZoneID`（S）、`ReactorNetTemperature`（S） |
| `Pdf...` | 22 | #L36016-#L36042 | `MeanMixtureFraction`（S）、`FmeanAp`（S）、`FmeanSource`（S） |
| `Premixed Combustion...` | 42 | #L36043-#L36094 | `ProgressVariable`（S）、`ProgressVariableVariance`（S）、`ProgressVariableAp`（S） |
| `PDF Transport...` | 10 | #L36095-#L36104 | `Q`（S）、`QTimeAverage`（S）、`PHI`（S） |
| `Unsteady Flamelet...` | 1 | #L36105-#L36105 | `FlameletMeanTemperature`（S） |
| `Potential...` | 12 | #L36106-#L36122 | `ElectricPotential`（S）、`ElectricCurrentMagnitude`（S）、`FaradaicVoltageJump`（S） |
| `Lithium...` | 2 | #L36123-#L36124 | `LithiumConcentration`（S）、`LithiumMigrationSource`（S） |
| `Battery Variables...` | 53 | #L36125-#L36187 | `CathodePotential`（S）、`CellVoltage`（S）、`EchemHeatSource`（S） |
| `Two-Temperature Model...` | 5 | #L36188-#L36192 | `TranslationalRotationalTemperature`（S）、`VibrationalElectronicTemperature`（S）、`InternalEnergy`（S） |
| `Structure...` | 11 | #L36193-#L36208 | `TotalDisplacement`（S）、`SigmaYY`（S）、`vonMisesstress`（S） |
| `NOx...` | 2 | #L36209-#L36210 | `PollutantCorrectionAp`（S）、`PollutantCorrectionSource`（S） |
| `Soot...` | 2 | #L36211-#L36212 | `SiteConcentration`（S）、`SiteFraction`（S） |
| `Phases...` | 17 | #L36213-#L36229 | `Volumefraction`（S）、`PhaseID`（S）、`SmoothedVOFGradientd`（V）、`VOFGradientd`（V） |
| `Phase Interaction...` | 1 | #L36230-#L36230 | `HeatofHeterogeneousReaction`（S） |
| `Discrete Phase Variables...` | 21 | #L36231-#L36256 | `DPMVelocityMagnitude`（S）、`DPMWallForce`（V）、`DPMPressGrad`（V） |
| `Discrete Phase Sources...` | 19 | #L36257-#L36280 | `DPMMassSource`（S）、`DPMMomentumSource`（V）、`DPMSource`（S） |
| `Wall Film...` | 10 | #L36281-#L36295 | `WallFilmHeight`（S）、`WallFilmMass`（S）、`WallFilmVelocity`（V） |
| `Ignition...` | 3 | #L36296-#L36298 | `IgnitionVariable`（S）、`IgnitionVariableProduction`（S）、`LocalIgnitionTime`（S） |
| `User Defined Scalars...` | 2 | #L36299-#L36300 | `UDS`（S）、`UDSDiff`（S） |
| `Population Balance Variables...` | 4 | #L36301-#L36304 | `Cellswithrealizablemoments`（S）、`DQMOMm4`（S）、`SourcesofDQMOMm4`（S） |
| `Interfacial Area Concentration...` | 1 | #L36305-#L36305 | `InterfacialAreaConcentration`（S） |
| `Level-set Function...` | 1 | #L36306-#L36306 | `LevelsetFunction`（S） |
| `User Defined Memory...` | 1 | #L36307-#L36307 | `UDM`（S） |
| `Properties...` | 25 | #L36308-#L36337 | `DynamicViscosity`（S）、`Diameter`（S）、`GranularConductivity`（S）、`CriticalPressure`（S） |
| `Wet Steam...` | 15 | #L36338-#L36357 | `LiquidMassFraction`（S）、`LiquidMassGenerationRate`（S）、`Log10DropletsPerUnitVolume`（S） |
| `Inert...` | 7 | #L36358-#L36364 | `InertMassFraction`（S）、`InertSpecificHeat`（S）、`InertDensity`（S） |
| `Eulerian Wall Film...` | 38 | #L36365-#L36412 | `FilmThickness`（S）、`FilmMass`（S）、`FilmTemperature`（S）、`FilmVelocity`（V） |
| `Sensitivities...` | 82 | #L36413-#L36514 | `AdjointGEKOCSEP`（S）、`ShapeSensitivityComponent`（V）、`SensitivitytoBoundaryVelocity`（V）、`SensitivitytoBodyForceYComponentCellValues`（S） |
| `Spark ...` | 2 | #L36515-#L36516 | `SparkHeatSource`（S）、`SparkDiffusionMultiplier`（S） |
| `Lump Detection...` | 1 | #L36517-#L36517 | `LumpID`（S） |
| `Wall Fluxes...` | 31 | #L36518-#L36553 | `WallShearStress`（S）、`WallShearStressVector`（V）、`HeatTransferCoefficient`（S）、`SkinFrictionCoefficient`（S） |
| `Unsteady Wall Statistics...` | 10 | #L36554-#L36563 | `MeanPressureCoefficient`（S）、`MeanWallShearStressVector`（V）、`MeanSurfaceHeatFlux`（S） |
| `Cell Info...` | 34 | #L36564-#L36602 | `CellId`（S）、`CellZoneType`（S）、`OversetCellType`（S）、`GapID`（S）、`FlowBlockingGapInterface`（S） |
| `Mesh...` | 86 | #L36603-#L36703 | `Position`（V）、`FaceSkew`（S）、`XRelativeMeshDisplacement`（S） |
| `Residuals...` | 2 | #L36704-#L36705 | `MassImbalance`（S）、`Timestep`（S） |
| `Derivatives...` | 26 | #L36706-#L36736 | `VelocityDivergence`（S）、`StrainRate`（S）、`dVelocitydx`（V）、`dpd`（V） |
| `Reconstruction...` | 2 | #L36737-#L36738 | `Reconstructiondvofd`（V）、`HreconNorm`（S） |
| `Runtime DFT...` | 2 | #L36739-#L36740 | `<quantity>-tonal-analysis-<#>-magnitude`（S）、`<quantity>-tonal-analysis-<#>-phase`（S） |

## 未定项

- **只有清单，没有语义说明**：全节除四列表外只有一条 `Structure...` 的 solid-cell-zone 限制（#L35313-#L35315）；未给各变量的定义、公式、单位、正方向、分量约定、启用条件或表达式上下文。本页不从变量名反推这些属性。
- **Helicity 行疑似错位/串列**：`Wall Fluxes...` 最后一行为 Description=`Helicity`、Variable=`WallSurfaceTensionForce`、Type=`Vector`（#L36553），而上一行 Wall Surface Tension Force 的 Variable 同为 `WallSurfaceTensionForce`、Type=`Scalar`（#L36552）。Helicity 的正确变量写法在本附录中不明确，不能直接沿用该行 token。
- **声学 PSD 的写法冲突**：多个 1/3 倍频程 `PSDofdpdt...` 的 Variable 丢失小数点，导致不同频率共用同一写法；例如 `PSDofdpdtfor13OctaveBandat125Hz` 同时对应 1.25、12.5、125 Hz（#L35803、#L35813、#L35828），`...at315Hz` 同时对应 3.15、31.5、315 Hz（#L35807、#L35822、#L35832）。本附录不能给出这些频带的唯一 token。
- **空格与大小写异常**：11 行 Variable 原样含空格，例如 `SSTF1 BlendingFunction`（#L35622）、`F1 DampingFunction`（#L35625）、`SPLforOctaveBandat1 HzdB`（#L35686）、`PSDofdpdtfor13OctaveBandat1 Hz`（#L35802）；另有 `Volumefraction`（#L36213）、`AirVelocitymagnitude`（#L35447）、`IceMasscaught`（#L35485）等大小写不统一的写法。节内未说明空格属于可输入字面量还是排版/OCR 噪声。
- **重复行与通用模板**：`XVelocityMeshSmoothing`、`YVelocityMeshSmoothing`、`ZVelocityMeshSmoothing` 各连续出现两次且 Description、Section、Type 完全相同（#L35367-#L35372），未说明区别。`UDS`/`UDSDiff`（#L36299-#L36300）、`UDM`（#L36307）及 `Runtime DFT...` 的 `<quantity>-tonal-analysis-<#>-magnitude/phase`（#L36739-#L36740）只是通用写法；产物/标量/内存索引、`<quantity>` 与 `<#>` 的展开值不在本节给出。

## 相关

- [[Fluent表达式的变量来源与引用语法]]：§5.2 说明场变量在表达式来源中的位置，以及带上下文变量的引用写法；本页是 §5.5 的完整附录索引。
- [[Fluent表达式语法与单位校验]]：§5.1 的表达式数据类型、运算与单位校验；与本页的 Type（Scalar/Vector）和变量写法配合查读。
- [[Fluent场变量寄存器派生方法与缩放及标记类型速查]]：选定场变量后，如何按场变量值/派生指标创建单元寄存器。
- [[Ansys Fluent User's Guide]]：原书总页；本页覆盖 §5.5（#L35311-#L36745）。
