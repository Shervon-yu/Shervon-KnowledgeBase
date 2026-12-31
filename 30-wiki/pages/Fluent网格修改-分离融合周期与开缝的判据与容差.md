---
type: concept
title: Fluent网格修改-分离融合周期与开缝的判据与容差
question: 在 Fluent 中分离 zone、融合面区、创建周期对与开缝 face zone 分别按什么步骤操作，各有哪些容差上限、选择规则和完成判据，开缝与分离有何本质区别？
description: 依据 §6.12.1–§6.12.7：分离先选方法并 Report 预看再 Separate；融合用 Combine→Fuse、容差≤0.5；周期对选两边界，容差≤0.5；开缝先把类型改 wall 生成 shadow，再 slit-face-zone；修改前另存新 case/data。
aliases: [Separating Zones, Fusing Face Zones, Create Periodic, Slitting Face Zones, Orienting Face Zones]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §6.12
    lines: "#L39934-#L40998"
related: ["[[Fluent网格修改-分离融合周期与开缝的硬限制]]", "[[Fluent网格变换-缩放平移旋转的生效时机与限制]]", "[[Fluent网格区替换删除-格式与数据限制]]", "[[Fluent网格光滑与面交换-适用条件与默认参数]]", "[[Fluent网格拓扑与网格类型选择]]", "[[Fluent网格统计-规模内存与分区信息]]", "[[Fluent网格修改-相邻Zone识别重命名与域重排序速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent网格修改-分离融合周期与开缝的判据与容差

## 目标与操作前检查

目标：用 §6.12.1–§6.12.7 的 zone 修改工具重新组织已有网格拓扑（合并/分离/融合、生成周期或 interface、开缝、开定向）。操作前检查：是否已有 data（修改后旧 data 不能用于新 case，须写新 data 或另存）；是否含 hanging nodes（先分离后做 hanging adaption）；是否接近容差上限 0.5（`#L39940`、`#L39992`、`#L40228`、`#L40263`）。

## 操作步骤

1. **合并 face zones（§6.12.1，`#L39942-#L39982`）**：Domain 功能区 Zones 组 → Combine → Fuse...（原文入口，按用户手册）；选待合并 face zones 设容差 Fuse；合并多个子域拼装边界见 §6.12.3（`#L40123`）。
2. **分离 face/cell zone（§6.12.2）**：Domain 功能区 Mesh 组的 Separate 相关菜单；face 可选 `Angle` / `Face` / `Mark`（cell register）/ `Region`，cell 可选 `Mark` / `Region`；先设选项并点 **Report** 预看将生成多少 zone、节点/面各归属哪个新 zone；确认后点 **Separate**；cell zone 若共享内部边界是 interior，先把边界类型改成其他双面面区类型再分离（`#L39988`、`#L40002`、`#L40014-#L40020`、`#L40060`、`#L40072`）。
3. **融合 face zones（§6.12.3）**：Domain → Zones → Combine → Fuse...；选相互一致的 face zones；必要时关闭 `Use default name for new fused zone`；按需增大容差后点 Fuse；结果应消除人为内部边界（`#L40123`、`#L40149`、`#L40153`）。
4. **创建周期（§6.12.4）**：Outline View 的 Setup/Boundary Conditions 下 Ctrl 多选两个非 interior、非 periodic 边界 → Create Periodic；填 Zone Name；Creation Method 选 `Conformal` / `Non-Conformal` / `Auto`；Type 选 Translational 或 Rotational；默认 `Auto Compute Offset` 自动算偏移，手算则关闭后输入偏移/角度及旋转轴原点与方向；点 Create；成功后按 conformal/non-conformal 检查 zone 类型和 interface（`#L40185-#L40223`）。
   - TUI：`define/boundary-conditions/modify-zones/create-periodic-interface`（`#L40231`）。
5. **解耦周期（§6.12.5）**：Setup → Boundary Conditions → Periodic 下右键周期 zone → Delete；检查 conformal 对变 symmetry、non-conformal 的 mesh interface 与 periodic zone 被删（`#L40237-#L40241`）。
6. **开缝（§6.12.6）**：先把目标 interior 类型改为 `wall`（生成 shadow zone）；再用 TUI `mesh/modify-zones/slit-face-zone` 对 wall 或 shadow 执行；确认 wall 保留原 zone id 与面方向、shadow 得新 zone id；随后可按需把合适一侧 wall 改为所需边界类型（`#L40253-#L40271`）。
7. **定向（§6.12.7）**：internal face zones 面法向方向不统一时用对应 TUI 命令统一法向（原文命令名 OCR 缺，按控制台/原书）；fan 等靠法向定方向的边界务必检查（`#L40279-#L40281`）。

## 完成判据

- Report 给出的新 zone 数/面归属与预期一致；Separate 后单元总数不因分离改变（只重新分配已有面/节点）。
- Fuse 后重复节点/内部人为界面按预期消失，无错配节点（容差未超 0.5）；周期创建后类型为 periodic 对或 interface+periodic zone；slit 后得到两个 wall 且面/节点已复制、端部/棱边节点共享。
- 所有步骤完成后已另存新 case（有数据则写新 data），没有继续在旧 data 上算。

## 注意

- 容差、网格类型、并行限制与不能做的边界情况见 [[Fluent网格修改-分离融合周期与开缝的硬限制]]；不能只把一条断言当操作依据。

## 相关

- [[Fluent网格修改-分离融合周期与开缝的硬限制]]
- [[Fluent网格拓扑与网格类型选择]]
- [[Fluent网格光滑与面交换-适用条件与默认参数]]
- [[Fluent网格统计-规模内存与分区信息]]
- [[Fluent网格修改-相邻Zone识别重命名与域重排序速查]]
- [[Ansys Fluent User's Guide]]
