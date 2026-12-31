# 索引：计算流体力学 · notes —— 经验页（note + howto）

> 由 90-tool\scripts\wiki-index.ps1 生成，单册上限 300 行。返回总目录：index.md
> 生成时间：2026-12-31 19:46

## notes —— 经验页（note + howto）

| 页面 | 摘要 |
|:---|:---|
| [[FluentDO半透明外壁-外部辐照参数设置流程]] | 已启用 DO 模型；操作对象为外部壁面（external wall）；若是内部双面壁只需设 BC Type 与 Diff… |
| [[FluentPCB模型-ECAD文件工作流程]] | 1. Zone Selection：列出全部 solid cell zone（凡在此列表者即非 PCB zone）；选择… |
| [[FluentPCB模型-板配置文件工作流程]] | 1. 在 PCB Model 对话框选 Board Configuration File（图 16.93），点 Read… |
| [[Fluent传导管理器-壳体导热设置流程]] | 1. （可选）若已有包含各壁面壳层设置的 CSV 文件，点击底部 Read... 读入；层和壁面很多时用 CSV 有用。… |
| [[Fluent传热后处理-热平衡与平均换热系数报告]] | 1. 打开 Results → Reports → Fluxes Edit...（#L64415-#L64417）。 |
| [[Fluent双单元换热器-设置流程]] | 1. 读网格并准备区域（#L66873-#L66887）： |
| [[Fluent周期传热-先流场后能量分步求解流程]] | 1. 打开 Solution → Controls → Equations...，关闭能量方程（#L66738-#L66… |
| [[Fluent周期传热-稳态周期温度场设置流程]] | 典型计算分两步（#L66674）：先不计温度场把周期速度场解到收敛；再冻结速度场求温度场。 |
| [[Fluent太阳辐射-SolarIrradiation半透明壁设置流程]] | 1. 打开作为太阳辐照源的半透明壁的 Wall 边界对话框 → Radiation 标签（图 16.56，#L66400… |
| [[Fluent太阳辐射-光线追踪边界条件设置流程]] | 1. 入口/出口边界（每个要参与太阳负荷的 inlet/exit）（#L66302-#L66320）： |
| [[Fluent太阳辐射-模型启用与太阳计算器设置流程]] | 1. 打开 Setup → Models → Radiation Edit...（#L66190）。 |
| [[Fluent宏换热器-分组模型设置流程]] | 1. 读网格，确认换热器入口、出口为两个独立 zone（#L67417）。 |
| [[Fluent宏换热器-非分组模型设置流程]] | 1. 读网格，确认换热器入口与出口是两个独立 zone（#L67147）。 |
| [[Fluent导热与对流传热求解设置流程]] | 模型为压力基或密度基都可在流体和/或固体域中包含传热；需启用相关物理模型、提供热边界条件、输入随温度变化的热物性（#L6… |
| [[Fluent时间平均显式热耦合-设置流程与网格分割警告]] | 1. 打开 Physics → Model Specific → Explicit Thermal Coupling..… |
| [[Fluent曲线坐标系各向异性导热-设置流程]] | 1. 对固体材料，把 Thermal Conductivity 设为 orthotropic：Physics → Mat… |
| [[Fluent松弛耦合CHT-耦合方法与频率设置流程]] | 1. 在 Options 下启用 Loosely Coupled Conjugate Heat Transfer（#L6… |

