---
type: concept
title: Fluent图片保存-格式选择与限制
question: Fluent 的 Save Picture 支持哪些格式、AVZ 与 GLB/VRML 各有什么导出限制，分辨率和颜色模式又怎样设置？
description: 说明 Save Picture 对话框的保存步骤与最佳实践（Cortex/独立于节点0/非空驱动/Fast hardcopy），列出 EPS/JPEG/PPM/PostScript/TIFF/PNG/HSF/AVZ/GLB/VRML/Window Dump 的性质与限制（AVZ 不导反射/地面网格/等值线/2D 图等；GLB 不能存动画且只导面或面+边；
aliases: [Fluent Save Picture, Fluent保存图片, Fluent图片格式, Fluent AVZ导出, Fluent图片分辨率]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.23 Saving Picture Files
    lines: "#L33799-#L34058"
related:
  - "[[Fluent文件读写-快捷约定与自动编号]]"
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent图片保存-格式选择与限制

> 覆盖：《Ansys Fluent User's Guide》§3.23（#L33799-#L34058）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义与渲染差异

图形窗口显示内容可保存为多种 2D/3D 格式（《Ansys Fluent User's Guide》§3.23，#L33799-#L33801）。图片可能由内部软件渲染器生成，而图形窗口可能使用专用图形硬件加速，因此图片与显示窗口可能有轻微差异（#L33801-#L33801）。

### 最佳实践（消除差异、最快保存）

- Cortex 跑在带合适显卡和最新驱动的机器上；可用 `-gui_machine=<hostname>` 或 Fluent Launcher 的 Scheduler → Graphics Display Machine 中选 `Specify Machine` 指定（#L33803-#L33803）。
- Cortex/host 进程应与计算节点 0 **分开**：不要把 `-gui_machine` 指定的机器放在 hosts 文件/机器列表首位（如 `-cnf=x` 指定的列表）（#L33805-#L33805）。
- 图形驱动不要设为 `null`、Linux 的 `x11`、Windows 的 `msw`（#L33807-#L33807）。
- 保存图片时在 Preferences → Graphics 启用 **Fast hardcopy**（#L33809-#L33809）。
- 外部“窗口转储”工具最快且保证与窗口一致（#L33811-#L33811）。
- 保存图片的线宽由 Preferences → Save Picture Settings → Line width 控制（#L33813-#L33815）。

### Save Picture 对话框步骤（§3.23.1）

`File → Save Picture...` 或标准工具栏 Save Picture 按钮（图 3.20 界面截图不引，#L33825-#L33835）：

1.（可选）启用 **Raytracer Image** 在保存前用光线跟踪渲染（#L33839-#L33839）。
2. 选 **Format**（见下表）。
3. 设 **Coloring**（见颜色模式）。
4. 如适用，设 **File Type**（Raster/Vector）。
5. 如适用，设 **Resolution**。
6. 设 **Options**。
7. 若生成 window dump，指定 **Window Dump Command**。
8.（可选）`Preview` 预览。
9. `Save...` 并在 Select File 中输入文件名；文件名支持 §3.1 自动编号（见 [[Fluent文件读写-快捷约定与自动编号]]）。
10. 若暂不保存、只想保存当前图片设置为后续默认，点 `Apply` 而非 `Save...`（#L33861-#L33863）。

### 格式一览（§3.23.1.1）

| 格式 | 性质与关键限制 | 出处 |
|:---|:---|:---|
| EPS | Encapsulated PostScript，等同 PostScript 输出另加 Adobe DSC v2 语句；当前不含预览位图（导入程序常靠预览位图在屏幕显示，但打印用真正 PostScript 矢量信息）；可存为 Raster 或 Vector | #L33869-#L33871 |
| JPEG | 常见栅格格式 | #L33873-#L33875 |
| PPM | 常见栅格格式；可用 ImageMagick 等第三方工具把序列帧合成 GIF | #L33877-#L33879 |
| PostScript | 常见矢量格式，也可存为 Raster | #L33881-#L33883 |
| TIFF | 常见栅格格式 | #L33885-#L33887 |
| PNG | 常见栅格格式 | #L33889-#L33891 |
| HSF | HOOPS Visualize Stream Format，高可压缩、可流式传输的 2D/3D 格式；可在 iOS/Android HOOPS Viewer 查看交互 | #L33895-#L33897 |
| AVZ | 免费 Ansys Viewer 3D 格式，可可视化、分享、协作与交互操作；限制见下 | #L33899-#L33901 |
| GLB | glTF 二进制，VR/AR 常用 3D 格式，文件较小；**不能保存动画文件**；只能导出并成功查看面或面+边，**仅导出边不支持** | #L33939-#L33947 |
| VRML | 3D 几何交换格式，可供 VR 系统/浏览器窗口查看操作；**文本、标题、色标、方向轴等非几何对象不导出**，光照、着色方式、透明、面/边可见性、正面透明等大多不显式导出而由查看软件控制 | #L33949-#L33955 |
| Window Dump | **仅 Linux**；用指定 Window Dump Command 生成，须填写命令；见下 | #L33957-#L33959 |

#### AVZ 导出限制（#L33903-#L33937）

- 反射、地面网格等图形效果不导出到 AVZ。
- Ansys Viewer 只能显示 mesh faces 与 edges，不显示 nodes。
- 保存 `.avz` 时若禁用了 Node Values，Ansys Viewer 中等值云图值可能显示错误。
- 等值线（contour lines）不导出到 AVZ。
- 光照效果与显示亮度可能与 Fluent 图形窗口不同。
- 整个 colormap 只表示单一值时，表面颜色在 Ansys Viewer 中可能与 Fluent 不同。
- 含多个 colormap 的场景在 Ansys Viewer 中色标可能重叠；保存前可在 Fluent 图形窗口拖动色标到不同位置（顶/底/右）以避免。
- colormap 的字体类型/大小、数字格式导入 Ansys Viewer 后不保留。
- Ansys Viewer 对 pathline 与 particle track 显示采用固定尺寸，可能不匹配保存时的设置。
- **2D 图（包括 report plots、residuals、XY plots）不能保存为 `.avz`**。
- 场景中的 mesh 若透明度被改离 0，可能显示为黑色。
- 悬停查看单个矢量值在 Ansys Viewer 不可用；pathline 显示样式为 line/point/sphere 时同样不可用。
- colormap 类型与精度显示可能与保存时不同。
- 圆柱/球形轮廓线（圆滑表面的 silhouette 人工边）不能被正确保留显示。
- 按 material 着色的 mesh 显示在 Ansys Viewer 中渲染不正确。

### 颜色模式（§3.23.1.2）

除 VRML、HSF 与 window dump 外，所有格式可选 Coloring（#L33971-#L33985）：

- `Color`：彩色副本；
- `Gray Scale`：灰度副本；
- `Monochrome`：黑白副本。单色预览可能显示灰色而保存后为黑色；多数单色 PostScript 设备会把彩色渲染成灰度，若希望色带呈线性递增灰阶，应选 `Gray Scale`。

### 文件类型（Raster/Vector）与分辨率（§3.23.1.3–1.4）

- 保存 **EPS/PostScript** 时可选 `File Type`：`Raster` 按像素着色、分辨率固定（支持的栅格格式为 EPS、JPEG、PPM、PostScript、TIFF、PNG）；`Vector` 用线、多边形、文字等几何图元表示、可缩放到任意分辨率（支持 EPS、PostScript、VRML）（#L33987-#L33993）。
- 打印最快：简单 2D 显示存矢量，复杂场景存栅格（#L33995-#L33997）。
- 栅格图片（JPEG、PPM、TIFF、PNG）可设 Width/Height 像素分辨率；两者都为 0 时按当前活动图形窗口分辨率输出；可在 Display Options 点 `Info` 查看窗口像素尺寸（#L33999-#L34001）。
- EPS/PostScript 用 **DPI** 指定分辨率而非宽高（#L34003-#L34005）。

### Options 与 PostScript 驱动（§3.23.1.5、§3.23.2）

- 除 VRML、HSF 与 window dump 外可设：`Landscape Orientation`（横向，否则纵向）；`White Background`（白底，2D 图坐标轴与标签用黑色，使 Dark theme 或自定义背景下图片一致）（#L34007-#L34013）。
- PostScript 的 TUI `display/set/picture/driver/post-format` 可选（#L34015-#L34033）：`fast-raster`（文件可能更大但打印快很多）、`raster`（标准栅格）、`rle-raster`（游程编码，文件与标准栅格相当、打印略快，**默认**）、`vector`（标准矢量）。

### Window Dump（Linux，§3.23.2.1）与预览

- 选 Window Dump 后程序用指定命令保存图片；命令中 `%w` 自动解释为活动窗口 ID，例如 `xwd -id %w`；`Save...` 后的 Select File 中输入输出文件名（如 `myfile.xwd`）（#L34035-#L34043）。
- 做动画可把窗口转储存成编号文件：文件名用 `%n`（如 `myfile%n.xwd`），每生成一幅 `%n` 加 1（#L34045-#L34045）。
- 用 ImageMagick `animate` 时，存成其原生 MIFF 格式更高效（用 ImageMagick `import` 工具，文件名用 `.miff` 后缀）（#L34047-#L34049）。
- Window dump 与系统和图形驱动相关；它精确捕获窗口的显示分辨率、颜色、透明度等，因此启用后 Save Picture 对话框中控制这些特征的选项被禁用；8-bit 图形显示建议改用内置栅格驱动（如 TIFF）生成更高质量的 24-bit 彩色（#L34051-#L34053）。
- `Preview` 在新窗口按当前设置显示图片，便于在保存前交互比较选项（#L34055-#L34057）。

### 适用范围与边界

- 图片格式选择（尤其是否保留矢量/文字/色标）取决于去向：打印/简单 2D 矢量快，复杂场景栅格保真；VR/AR 用 GLB 时不能带边以外的动画或仅边内容。
- 保存图片的文件名自动编号规则见 [[Fluent文件读写-快捷约定与自动编号]]；Graphics 偏好项归属见 [[Fluent偏好设置-作用范围与存储位置]]。
- 动画的 HSF/PPM 序列生成仅是保存方式，不改变动画本身的设置。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent文件读写-快捷约定与自动编号]]：`%n` 等图片文件名编号。
- [[Fluent偏好设置-作用范围与存储位置]]：Preferences 的 Graphics/Line width 归属。
- [[Ansys Fluent User's Guide]]：§3.23 原文。