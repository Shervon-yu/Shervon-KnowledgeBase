---
type: concept
title: Fluent后处理数据导出-各格式选项与限制
question: Fluent Export Solution Data 对 ABAQUS、ASCII、CDAT、CGNS、EnSight、FieldView、NASTRAN、TAITherm、Tecplot 等格式各要求怎样的选项、会写出哪些文件与限制？
description: 逐格式梳理 Export 对话框的 File Type、表面/单元区、变量、载荷类型、位置、格式及 TUI 开关，涵盖 CDAT 的 .cas/.cst 配套、CFF-Post 的 NODEHOMEDIR、EnSight 多文件批量导出、FieldView 仅导数据的 TUI、TAITherm 换热系数两种口径与 Tecplot/FEPOINT 限制。
aliases: [Fluent导出格式选项, Fluent Export Solution Data选项, Fluent FieldView导出, Fluent CDT导出, Fluent TAITherm导出]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.15 Exporting Solution Data - Export Dialog Options for Specific Formats
    lines: "#L32727-#L33230"
related:
  - "[[Fluent后处理导出-一般限制与节点力口径]]"
  - "[[Fluent联动导出-CFD-Post与EnSight并行]]"
  - "[[Fluent瞬态计算-自动导出设置与限制]]"
  - "[[Fluent自动保存-命名与保留规则]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent FSI映射-格式变量与换热系数口径]]"
supersedes: []
updated: 2026-12-31
---

# Fluent后处理数据导出-各格式选项与限制

> 覆盖：《Ansys Fluent User's Guide》§3.15（#L32727-#L33230）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义与通用流程

计算完成后 `File → Export → Solution Data...` 打开 Export 对话框（《Ansys Fluent User's Guide》§3.15，#L32727-#L32743；界面截图不引）。对各格式的通用规则（并行/串行、VKI、多面体、多文件成套、节点力）见 [[Fluent后处理导出-一般限制与节点力口径]]。除另有说明外，所有格式都可用 **Automatic Export** 在瞬态计算中按指定间隔自动导出（#L32727-#L32743）。

### 结构/通用格式

| 格式（File Type） | 关键选项与写出内容 | 出处 |
|:---|:---|:---|
| **ABAQUS** | Surfaces 不选则导出整个域；Energy 开启时 Analysis 可选 Structural loads（Force、Pressure、Temperature）或 Thermal loads（Temperature、Heat Flux、Heat Trans Coeff）；Energy 关闭时只有 Structural 的 Force、Pressure；不选 surfaces 全域导出时载荷只写边界壁面；仅对 solid zones 或位于 solid-solid 交界面上的 surfaces 有效；温度可全域导出；输出 `file.inp`，含坐标、连通性、zone groups 与可选载荷 | #L32773-#L32790 |
| **Mechanical APDL Input** | surfaces/全域与 Analysis 载荷规则同 ABAQUS（Energy off 仅 Force/Pressure，全域时载荷仅边界壁面）；输出 ASCII `.cdb`（全平台），含节点、单元与载荷 | #L32791-#L32806 |
| **ASCII** | 选 Surfaces（未选=全域）与 Quantities；Location=`Node` 导节点值，`Cell Center` 导单元中心值（边界面为 face center）；Delimiter 可选 `Comma` 或 `Space`；写出单个 ASCII 文件，含坐标、可选载荷与所选标量函数；支持多面体 | #L32807-#L32824 |
| **FAST** | **仅三角形/四面体网格**；输出 extended Plot3D 网格文件（坐标+连通性）、velocity 文件、每个所选变量/函数一个 scalar 文件 | #L33113-#L33126 |
| **FAST Solution** | **仅三角形/四面体网格**；单文件含 density、velocity、total energy | #L33127-#L33132 |
| **NASTRAN** | 选 Surfaces（不选=全域）与 Quantities；多面体网格只有 zone surfaces 可选（无体数据/用户定义面）；载荷类型规则同 ABAQUS/Mechanical APDL；输出单文件 `file.bdf`，含坐标、连通性、可选载荷、zone groups、velocity；Pressure 写为 `PLOAD4`，heat flux 写为 `QHBDYE` 数据；surfaces 含 wall zones 时写壁面 nodal forces；输出 heat transfer coefficient 时按 wall faces 而非节点计算 | #L33179-#L33198 |
| **TAITherm** | 仅 Energy 方程启用时可用；选 Surfaces（未选=全域）；多面体网格只导边界数据不导体数据；Heat Transfer Coefficient 可选 `Flux Based` 或（启用湍流模型时）`Wall Function based`；flux-based 用原书 Eq. 7.123；无湍流模型时 wall-function based HTC 的分子为导热系数 k、分母为壁面相邻单元高度（原文 OCR 作 `k / h` 并列说明 k 与 h 含义）；写出 PATRAN neutral `file.neu`，含贴壁单元速度分量、heat transfer coefficients、wall temperatures；单侧壁写一侧，双侧 wall-wall shadow pair 只写原始 wall face；支持多面体；并行仅 surface data | #L33199-#L33216 |

### CFD-Post / EnSight 系

| 格式 | 关键规则 | 出处 |
|:---|:---|:---|
| **CDAT for CFD-Post and EnSight** | 默认 `.dat.h5` 是求解器原始数据，CFD-Post/EnSight 直接读可能不一致（legacy `.dat` 更甚且 EnSight 不能读 `.dat`）；`.cdat` 是导出前在 Fluent 内加工过的结果。Structural model 不可用 CDAT，须选 CFF-Post。已知限制：`.cdat` 只含节点值（face zone 也按节点值）；EnSight 最佳性能推荐 EnSight Case Gold。操作：选 `CDAT for CFD-Post & EnSight`；Surfaces 可选特定面（默认所有 cell zones）；Quantities 必须包含创建 iso-surface/clipped surface 所用变量，否则 CFD-Post 读 `.cst` 时该面无法正确创建；Format 选 Binary（更快省空间）或 ASCII；`.cst` 恒 ASCII；同时写 legacy `.cas`；输出 `.cdat`（指定 cell zones 的变量 + 所有 boundary zones）与 `.cst`（点/线/面/iso/clipped surfaces）；imprinted surfaces 不能在 CFD-Post 后处理；CFD-Post 读 `.cdat` 会找同前缀 `.cas`，找不到提示指定；加载 `.cst` 前须已加载 `.cas` 与 `.cdat` | #L32825-#L32862 |
| **CGNS** | 选 cell zones/surfaces 与 Quantities；Format=`HDF5`（内置压缩、不可文本编辑、可用第三方工具查看）或 `ADF`（旧格式）；TUI `file/export/settings/`：`cgns-mesh-type 1`=Mixed（导出 CGNS mixed 元素，即使原网格均一）、`2`=Native（保持原节点顺序，通常体积最小）、`3`=Polyhedral；`cgns-default-cellsize-changes yes` 是否做单元尺寸修正；`cgns-familyname yes` 使边界条件在 CGNS `ZoneBC_t` 中为 FamilySpecified；`cgns-merge-ngons-to-single-ngon yes` 把多个 NGON_n 合并为单个；`cgns-polyhedral-cpu-threads` 用于设置 CGNS Poly 导出线程数（原文取值 OCR 作 yes，待核）；`cgns-separate-cellzones yes` 每个 cell zone 导出为独立 CGNS `zone_t`（仅 conformal mesh 支持）；Location=`Node`/`Cell Center`（边界面用 face center）；zone 名超过 30 字符被截断并追加 zone ID（CGNS 标准）；输出单文件 `file.cgns` 含坐标、连通性、zone 信息、速度与所选标量；支持多面体；Windows 不能 ADF >2GB（HDF5 无此限），ADF 大文件用 Linux | #L32863-#L32938 |
| **Common Fluids Format - Post** | 写 CFF-Post 时在 Fluent 内加工原始数据以减不一致；不含完整网格/拓扑/物理信息，可限定 surfaces/quantities 以减少数据量、提高读取速度；EnSight 最佳性能仍选 EnSight Case Gold；CFD-Post 要完整网格/拓扑/物理用 CDAT；只含节点值（face zones 也是），例外是 cell-related field variables（如 Active Cell Partition、Cell Volume Change 等）；Windows/Linux 混合运行须在启动时指定 remote working directory（Launcher Remote 选项卡 Remote Working Directory、`-nodehomedir=<directory>` 或环境变量 `NODEHOMEDIR=<directory>`）才能导出；选 cell zones/surfaces/quantities，`>>` 添加、`<<` 移除；可对不同表面/单元区导不同量（如壁面 shear-stress、出口 pressure）；写出 HDF5 `<filename>.cas.post` 与 `<filename>.dat.post`；支持多面体 | #L32939-#L32964 |
| **EnSight Case Gold（单 data 文件）** | File Type 选 EnSight Case Gold；Location=Node/Cell Center；Format=Binary（载入更快）/ASCII；Cell Zones 至少选一个（默认全选）；可选 Interior Zone Surfaces（限定 Type=interior 的 zone surfaces，默认整个域）；用户定义/创建表面的数据不能导出到该格式；选 Quantities 后 Write，输出指定 cell zones、指定 interior zone surfaces 与所有 boundary zones；支持多面体 | #L32965-#L33050 |
| **EnSight Case Gold（多文件瞬态批量）** | TUI `file → transient-export → ensight-gold-from-existing-files`：1 提示输出名；2 `Case/Data file selection by base name?`——yes 时 case/data 共享 base name 且全名按字母序须与生成顺序一致（如 `elbow-0001…` 填 `elbow-`），no 时输入工作目录 ASCII 清单文件（每行一个含扩展名的 data 文件名）；3 Skip Value 跳相邻文件数（1=隔一个，2=每第三个）；4 Cell-Centered?（yes=cell center，边界面 face center；no=node points）；5 每时步每变量单独文件？否时把 `.scl1`/`.vel` 各合并为单文件；6 二进制？；7 Data File Frequency；8 每时步单独 case？no=同一 case（静态网格），case 名须与序列首个 data 名同（不含扩展名）；yes=不同 case（滑移/动网格），各 case 名与对应 data 名同；9 Read the case file? no=首个 case 已在内存（静态网格唯一），yes=尚未在内存；10 cell zone id/name(1) 可多个，空 Enter 结束；11 Interior Zone Surfaces(1) 可多个，空 Enter 结束；最后输入标量量名（直接 Enter 打印可用标量清单），输入 `q` 结束并写出。输出 `geometry .geo`（坐标与连通性）、`velocity .vel`、每变量/函数一个 `.scl1`、EnSight case `.encas`。非定常参考系 zone 的速度以相对所选参考系导出；支持多面体；若计划导入 ParaView 等第三方后处理，须保证没有 surface 的 ID 为 0，若有则为该面建 zone surface 并导出新建的 zone surface | #L33051-#L33090 |
| **EnSight DVS** | 选 Cell Zones 或 Surfaces（二者不能同时选）及 Quantities；不能导出重复 surfaces；写出 EnSight DVS 文件 | #L33091-#L33112 |
| **FieldView Unstructured** | 选 cell zones 和/或 surfaces（至少选一个；默认全部 cell zones）与 Quantities；写 binary 文件（如 `.fvuns`，含坐标、连通性与指定标量；并行时每个 partition 写入且每个导出的 cell zone/surface 一个 grid，支持 FieldView 并行后处理）与 regions 文件（如 `.fvuns.fvreg`，含 zones/surfaces 信息与参考系；运动参考系含 origin、axis of rotation、rotation speed；volume data 用绝对参考系）。同网格多次稳态可只导数据不重复写网格：TUI `file/export/fieldview-unstruct-data file_name ( list_of_surfaces ) ( list_of_zones ) list_of_scalars q`（空格分隔无逗号；全部 surfaces/zones 用 `*`；例 `x-velocity cell-zone q`）；只导表面数据：`file/export/fieldview-unstruct-surfaces 2 file_name ( list_of_surfaces ) list_of_scalars q`（`2`=只写 FieldView unstructured results only 文件；例 `x-velocity q`）；支持多面体 | #L33133-#L33178（原文各行见 §3.15.11） |
| **Tecplot** | 选 Surfaces（未选=数据在 cell centers 导出整个域；选了=在其 face centers 导出）与 Quantities；单文件含坐标与标量函数；**fe2ram 只能导入 FEPOINT 格式的 Tecplot 文件**；也可用 Tecplot 自带 Ansys Fluent Data Loader 直接读原生 case/data；支持多面体 | #L33217-#L33230 |

> 注：上表 FieldView 与 EnSight Case Gold 的出处行号以原文 §3.15 对应小节为准；具体段落见 #L32965-#L33230。

### 适用范围与边界

- 格式的可执行性受并行/串行、VKI license、多面体支持、2GB 文件上限等通用限制约束，先看 [[Fluent后处理导出-一般限制与节点力口径]]。
- 瞬态自动导出时各格式是同一组选项，但文件名追加、Separate Files 与 EnSight `.encas` 联动另有规则，见 [[Fluent瞬态计算-自动导出设置与限制]]。
- 导出到 Ansys CFD-Post 对话框、并行 EnSight 导出是独立入口，见 [[Fluent联动导出-CFD-Post与EnSight并行]]。
- 稳态/瞬态粒子轨迹历史数据导出是另一入口，见 [[Fluent粒子历史数据-稳态导出步骤与格式]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent后处理导出-一般限制与节点力口径]]：通用限制与节点力分摊口径。
- [[Fluent联动导出-CFD-Post与EnSight并行]]：CFD-Post 与并行 EnSight 专用流程。
- [[Fluent瞬态计算-自动导出设置与限制]]：自动导出定义。
- [[Fluent粒子历史数据-稳态导出步骤与格式]]：粒子轨迹导出。
- [[Ansys Fluent User's Guide]]：§3.15 原文。