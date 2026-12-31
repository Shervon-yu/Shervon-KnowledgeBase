---
type: concept
title: Fluent FSI映射-格式变量与换热系数口径
question: Fluent 的 FSI Mapping 能把哪些变量映射到 FEA 网格、支持哪些格式与维度，换热系数 h_eff 的三种口径分别是什么？
description: 说明 File→FSI Mapping→Volume/Surface 的零阶映射：支持 ABAQUS/I-deas/ANSYS/NASTRAN/PATRAN 输入输出格式，只能映射 3D 体积或表面且网格须空间重合（可缩放），体积只可映射 Temperature…
aliases: [Fluent FSI Mapping, Fluent FSI映射, Fluent FEA映射, Fluent换热系数映射]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.22 Mapping Data for Fluid-Structure Interaction (FSI) Applications
    lines: "#L33633-#L33798"
related:
  - "[[Fluent后处理数据导出-各格式选项与限制]]"
  - "[[Fluent模型兼容性限制]]"
  - "[[Fluent移动固体壁面传热通量报告含对流项]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent FSI映射-格式变量与换热系数口径

> 覆盖：《Ansys Fluent User's Guide》§3.22（#L33633-#L33798）。页型：P-02 操作流程页。

## 目标与前提

FSI Mapping 把 Fluent 模拟中 cell zones 或 face zones 上的变量（如温度、压力）以**零阶插值**映射到有限元分析（FEA）网格的位置，并写入供 FEA 求解器读取的文件；映射期间可同时查看原始网格与新网格（《Ansys Fluent User's Guide》§3.22，#L33635-#L33641）。当 CFD 网格通常比 FEA 网格更细时，映射比直接导出 Fluent data 文件更合适（#L33641-#L33641）。


## 有序步骤
### 兼容的 FEA 软件与文件后缀（Table 3.2）

| FEA 类型 | 输入文件 | 输出文件 | 出处 |
|:---|:---|:---|:---|
| ABAQUS | `.inp` | `.inp` | #L33655-#L33661 |
| I-deas | `.unv` | `.unv` | #L33657-#L33657 |
| ANSYS（界面中称 Mechanical APDL） | `.cdb`、`.neu` | `.cdb` | #L33659-#L33659 |
| NASTRAN | `.bdf` | `.bdf` | #L33660-#L33660 |
| PATRAN | `.neu`、`.out`、`.pat` | `.out` | #L33661-#L33661 |


### 输入网格要求

- 输入文件可以是 FEA 整体模型的一部分（可排除不需要映射的区域），但其节点编号与单元编号必须与完整 FEA 文件中的编号一致（#L33673-#L33673）。
- 读入 Fluent 时可对输入文件缩放（通过 Length Units），但被映射的体/面必须与 Fluent 模拟中的对应体/面**空间重合**（#L33669-#L33671）。
- Fluent `File → FSI Mapping → Volume/Surface...` 时，输入文件读到内存后只保留到写出输出文件或关闭 FSI Mapping 对话框（#L33721-#L33725）。


### 操作流程

1. 先在 Fluent 读入 case 并准备好要映射的数据（运行计算或读 data 文件）（#L33677-#L33681）。
2. 打开映射对话框：
   - 体积数据（如固体区 cell zone）：`File → FSI Mapping → Volume...`（图 3.18 界面截图不引；#L33681-#L33687）；
   - 表面数据（如 face boundary zone）：`File → FSI Mapping → Surface...`（图 3.19 界面截图不引；#L33687-#L33689）。
3. 在 **Input File** 组：
   - `Type` 选 ABAQUS、I-deas、Mechanical APDL、NASTRAN 或 PATRAN；
   - `FEA File` 输入文件名与扩展名（可含路径）或 `Browse...`；
   - `Length Units` 选输入文件生成时的长度单位，使输入网格相对 Fluent 网格正确缩放；
   - 点 `Read` 读入（#L33699-#L33725）。
4. 在 **Display Options** 勾选 `FEA Mesh` 与 `Fluent - Mesh`，点 `Display` 目视确认缩放与对齐；Fluent 网格只显示 Fluent Zones 中选中的 zone（#L33727-#L33735）。
5. 在 **Analysis** 组选 `Structural` 或 `Thermal`，再在 **Structural Loads** 或 **Thermal Loads** 组勾选要映射的变量（#L33737-#L33741）：
   - 体积数据：只能启用 `Temperature`；
   - 表面数据·结构分析：`Force`、`Pressure`、`Temperature`；
   - 表面数据·热分析：`Temperature`、`Heat Flux`、`Heat Trans Coeff`。
6. **能量方程前提**：结构分析要映射温度，或热分析要映射任何变量，必须在 Energy 对话框中启用 Energy Equation（#L33743-#L33745）。
7. 在 **Fluent Zones** 组选数据来源：可按 `Cell Zones` / `Face Zones` 单选，或按 `Zone Type` 选某类全部 zone；改动默认选择后应重新 Display（#L33747-#L33747）。
   - 表面映射时 `Face Zones` 默认选中**所有 wall zones**，包括双侧壁产生的 shadow walls；若含 wall/shadow 对（例如固液交界面），必须确保只选正确的那一侧（#L33749-#L33755）。
   - **Inlet zones 没有 heat transfer coefficient 数据**，尝试把 inlet 与 HTC 映射会被忽略（#L33757-#L33757）。
8. 在 **Output File** 组：`Type` 选输出格式（可与输入类型不同），`File Name` 输入输出名；可选 `Include FEA Mesh`（默认关闭，因此默认只导出所选边界条件值，不导出节点/单元等额外 FEA 信息）；`Temperature Units` 选 K/C/F；映射 HTC 时用 `HTC Type` 选口径（见下）；点 `Write` 写出，输入文件随后从内存释放（#L33759-#L33797）。


### 温度单位与输出单位（Table 3.3）

| Temperature Units 选择 | Temperature | Heat Flux | Heat Transfer Coefficient | 出处 |
|:---|:---|:---|:---|:---|
| K | K | W/（面积单位原文 OCR 缺失，物理为 W/m²） | W/（m²·K，原文 OCR 缺失面积因子） | #L33771-#L33777 |
| C | °C | W/（面积单位 OCR 缺失） | W/（m²·°C，原文 OCR 缺失面积因子） | #L33773-#L33777 |
| F | °F | BTU/（面积·hr，原文 OCR 缺失面积因子） | BTU/（面积·hr·°F，原文 OCR 缺失面积因子） | #L33775-#L33777 |

> 原文 Table 3.3 分母分子符号被 OCR 丢失（显示为 `W/ -K` 等），上表括号内为按量纲的常规形式，标「OCR 待核」；选单位时应以 Fluent 界面实际显示为准。


### 换热系数 `h_eff` 的三种 HTC Type

| 口径 | 定义/计算 | 出处 |
|:---|:---|:---|
| `ref-temp` | 用原书 Eq. 42.50 计算 `h_eff`，其中 `T_ref` 为 Reference Values 任务页中定义的参考温度；与场变量 `Surface Heat Transfer Coef.` 定义相同 | #L33779-#L33783 |
| `cell-temp` | 用 Eq. 42.50 的一般形式，但把 `T_ref` 定义为**与面相邻的单元温度** | #L33787-#L33789 |
| `wall-func-htc` | 用原书 Eq. 42.69 计算 `h_eff`；与场变量 `Wall Func. Heat Tran. Coef.` 定义相同 | #L33791-#L33793 |


## 完成判据与注意

- 只能映射 **3D** 的体数据与面数据；**2D 不支持**，因为不支持边（edge）的数据映射（#L33671-#L33671）。
- 映射采用零阶插值；输入网格须与 Fluent 对应体/面空间重合，仅允许整体缩放（#L33639-#L33671）。
- 体积映射只允许 Temperature；HTC 只对表面数据、且只在开启能量方程时可用（inlet 无 HTC 数据）（#L33737-#L33757）。
- HTC Type 三种口径的另一种证据来自对话框参考资料 §52.1.60.1，见既有页 [[FluentFSI映射HTC-三种温度口径]]；本页从 §3.22 操作流程角度给出完整上下文，两页可互证。
- FSI Mapping 与普通 Export Solution Data 不同：前者面向 FEA 网格（可较粗），后者面向 CFD 后处理格式；后者见 [[Fluent后处理数据导出-各格式选项与限制]]。
- HTC 的不同口径对应不同的参考温度/壁面函数定义，引用结果时应注明所用口径；相关壁面函数与湍流模型见 [[Fluent湍流模型选择要点]]。


## 相关

- [[Fluent后处理数据导出-各格式选项与限制]]：普通后处理导出格式与选项。
- [[Fluent湍流模型选择要点]]：壁面函数与 HTC 口径的模型背景。
- [[Fluent移动固体壁面传热通量报告含对流项]]：壁面热流/换热统计的报告口径。
- [[Ansys Fluent User's Guide]]：§3.22 原文。