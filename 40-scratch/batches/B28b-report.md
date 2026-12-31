# B28b 报告（B28 补建：§42.3 Field Variables Listed by Category、§42.4 Alphabetical Listing of Field Variables and Their Definitions）

- 执行者：builder-06；任务 t53（attempt `968ea766-ebe7-490d-bd09-73c9223590df`）；原 B28（t19）由 builder-05 执行，本次仅补建原报告“未建”的两项纯查表附录，不碰 B08。
- 原文：`20-md/流体仿真/Ansys Fluent User's Guide_Ansys 2024 R2_2024.md`
- 任务要求：每节建 1 个可独立引用 P-04 速查页；讲清分类/命名/基本量与派生量/缩写标志/常用量与查表入口，不逐条照抄全表；sources.lines 覆盖各自整节。

## 一、五列台账（2 行）

| 节号 | 行范围 | 判定 | 摘要 | 去向 |
|---|---|---|---|---|
| §42.3 Field Variables Listed by Category | L118515–L119033 | 补建 P-04 | 22 张类别表（Table 42.1 Expressions → Table 42.22 Structure）索引与主题；变量名括注缩写标志即可用条件（2d/2da/2dasw/3d、bnv/cv/cve/fv/nv/nvs、seg/cpl、cmp/id/rg、e/t/v/w、mp/emm/mix、dpm/ddpm、ewf/lwf、uds/udm、melt/trn/dm/fm/mm/os、ke/kw/sa/les/sst/rsm、rad/do/s2s/p1、adj/stat、turbo/pot/strc 等高频项）；基本量与派生量区分；Expressions 表三条支持条件；查表入口“类别→变量→标志→§42.4 定义” | [[Fluent场变量分类-22类变量表与缩写标志速查]] |
| §42.4 Alphabetical Listing of Field Variables and Their Definitions | L119034–L122219 | 补建 P-04 | 字母序场变量定义字典（3186 行、627 粗体词条、590 条类别括注、103 处公式行）；条目五要素（粗体词条/类别括注/定义句/单位量纲/公式）；命名族：Runtime DFT 的 `-ba-mag/-ta-mag/-ta-phase`、Abs 透平坐标、Absolute/Total Pressure、速度/涡量派生、X Relative vs X Total Mesh Displacement、X Face Area、Accum Parcels vs Accum Particles in Cell、Absorbed Radiation Flux (Band-n)、Absorption Coefficient、Acentric Factor、Acoustic Power、Structure X Displacement、X Current、X Lithium Mass Flux、X Pull Velocity 等；查表入口与边界 | [[Fluent场变量定义-字母序条目与命名族速查]] |

## 二、新建页（2 页，均 reference / P-04）

| 页名 | 页型 | sources.section | sources.lines | 正文行数 |
|---|---|---|---|---|
| Fluent场变量分类-22类变量表与缩写标志速查.md | P-04 (reference) | §42.3 Field Variables Listed by Category | #L118515-#L119033 | 118 |
| Fluent场变量定义-字母序条目与命名族速查.md | P-04 (reference) | §42.4 Alphabetical Listing of Field Variables and Their Definitions | #L119034-#L122219 | 89 |

## 三、修改清单（只改 related，不改正文）

- 以下 B28 页 frontmatter 的 `related` 追加 `[[Fluent场变量分类-22类变量表与缩写标志速查]]`、`[[Fluent场变量定义-字母序条目与命名族速查]]`（其余 related 与正文未动）：
  1. Fluent后处理值类型-单元值节点值与面值计算口径速查
  2. Fluent速度报告-柱坐标分量与相对速度参考系速查
  3. Fluent自定义场函数-计算器按钮与FieldFunctions列表
  4. Fluent自定义场函数-SI单位口径与面值限制
  5. Fluent自定义场函数-创建步骤与管理操作
  6. Fluent表达式报告定义-花括号引用对象须写显示名
- 未修改其他批次页面；未改 `rules-page.md`、`B28-report.md`、`B28.json`；未运行 git/wiki-index/kb-search。

## 四、自查（脚本校验）

- 两页：title=文件名 ✓；question 全库唯一（全文匹配计数各为 1）✓；description ≤200 ✓（压缩后：分类页 164 字符、定义页 170 字符）；正文 ≤300 行 ✓（118、89）；related ≥2 且全部为有效链接 ✓（6、7 条，含 [[Ansys Fluent User's Guide]] 及互链）；正文/相关入链无死链 ✓；全库反链各 7 条 ✓（互链 + 上述 6 个 B28 页）。
- sources.lines：分类页 `#L118515-#L119033`（§42.3 整段）；定义页 `#L119034-#L122219`（§42.4 整段）。
- frontmatter 字段序与既有页一致：type,title,question,description,aliases,domain,status,confidence,sources,related,supersedes,updated。
- 未验证：未渲染预览；未跑全库 coverage（本任务只补两节，源行段已由脚本核对）。

## 五、边界与未定项

- §42.3 原文缩写标志表约百项，其中 `netm`/`nox` 附近有 OCR 粘连/错位；本页只收录可确认的高频标志，并明确标注不逐条照抄、不补造含义。
- §42.4 导语写“Table 42.2 – Table 42.21 are defined”，但字母序条目中亦含 `(in the Structure... category)`（Table 42.22）；页面按原条目收录并如实说明该表号差异，不推断原因。
- §42.4 个别条目公式/坐标轴符号在抽取文本中 OCR 缺印（如坐标轴符号、括号），页面只引用可确认文字，不补造公式；残差等按类别整体定义的条目未逐变量展开。
- 本页未复制 627 条词条全表与 103 处公式，按任务要求给命名族代表条目与查表入口。
