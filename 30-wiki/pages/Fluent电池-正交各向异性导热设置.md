---
type: concept
title: Fluent电池-正交各向异性导热设置
question: 为什么电池需要正交各向异性导热？Fluent 内置 Orthotropic Thermal Conductivity 对话框如何为全部 active zone 全局设置，对电池几何与多电池有什么要求？
description: 电池为卷叠层状电极夹层，面内与跨面导热系数通常不同（面内常远大于跨面）。可在 Create/Edit Materials 逐电池定义（圆柱坐标需为每个电池单独建材料，繁琐易错），或用 Fluent 内置工具：Advanced Options→Orthotropic Material…。
aliases: [Orthotropic Thermal Conductivity, Orthotropic Material, Layer Normal, Layer In-Plane, 正交各向异性导热]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §31.2
    lines: "#L97818-#L97873"
related: ["[[Fluent电池-经验膨胀模型参数设置]]", "[[Fluent电池-BatteryPackBuilder流程]]", "[[FluentMSMD电池模型-设置流程总览]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent电池-正交各向异性导热设置

> 覆盖：§31.2.3.6.5 Defining Orthotropic Thermal Conductivity（#L97818-#L97873）

![](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图31.33%20The%20Orthotropic%20Thermal%20Conductivity%20Dialog%20Box.jpg)
图31.33：Orthotropic Thermal Conductivity 对话框，含 Use Orthotropic Thermal Conductivity for Each Battery、电池类型、取向向量及 Layer Normal/Layer In-Plane 导热系数输入。

## 背景

- 电池由卷绕或堆叠的层状电极夹层构成，电极面内方向与跨面方向材料物性不同，例如面内导热系数通常远大于跨面方向 #L97820。
- 两种定义方式 #L97822-#L97826：
  - 在 Create/Edit Materials 中定义正交导热（如圆柱坐标下圆柱正交导热）：需为每个电池单独建固体材料并各自给唯一原点与圆柱轴，繁琐耗时且易输错；
  - 用 Fluent 内置工具为每个电池 active zone 全局快速定义正交导热物性（本节推荐）。

## 设置步骤

1. Battery Model 对话框 Advanced Options 点 **Orthotropic Material…** 打开 Orthotropic Thermal Conductivity 对话框 #L97830。
2. 启用 **Use Orthotropic Thermal Conductivity for Each Battery**，对话框展开相关设置 #L97838。
3. 选电池单体类型（电极层取向见图31.22）#L97842-#L97848：Pouch Cell、Cylindrical Cell、Rounded Prismatic Cell。
4. 指定取向信息 #L97850-#L97856：
   - Pouch Cell：Layer Normal Direction 的 X、Y、Z 分量；
   - Cylindrical Cell：Axis Vector 的 X、Y、Z 分量；
   - Rounded Prismatic Cell：两个向量 Axis Vector 与 Vector Connecting Two Origins 的 X、Y、Z 分量。
5. 指定导热系数的 **Layer Normal** 与 **Layer In-Plane** 分量 #L97858。
6. 点 **OK** 关闭；工具确定每个电池 active zone 的原点并把正交材料属性施加到所有 active zone #L97860-#L97862。

## 与 Pack Builder 的联动

- 若用 Battery Pack Builder，按此方式指定的材料属性会延续到每个电池模组：由使用正交导热的模组拼装电池包时，Orthotropic Thermal Conductivity 对话框中的材料属性自动应用到其他所有模组的全部电池；其他模组电池的圆柱原点与轴按模组位置与取向自动更新 #L97866。

## 要求与注意（Note）

- 取向检测方法要求**每个电池为单一 solid active zone**；不满足时检测出的取向可能错误 #L97870。
- 仿真中使用多个电池时，所有电池取向应相同 #L97872。

## 相关

- [[Fluent电池-经验膨胀模型参数设置]]
- [[Fluent电池-BatteryPackBuilder流程]]
- [[FluentMSMD电池模型-设置流程总览]]
