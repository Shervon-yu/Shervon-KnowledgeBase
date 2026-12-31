---
type: concept
title: Fluent空闲超时-自动退出机制与限制
question: Fluent 空闲超时自动退出如何配置，退出前会保存什么，哪些运行方式下不可用？
description: 说明 File→Idle Timeout 对话框与 FLUENT_MAX_IDLE_TIMEOUT 环境变量两种配置、5 分钟倒计时及退出前保存 case/data 到工作目录的行为，并列出 Meshing、Windows 图形启动等限制。
aliases: [Fluent Idle Timeout, Fluent空闲超时, FLUENT_MAX_IDLE_TIMEOUT, Fluent自动退出]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.5 Setting the Idle Timeout
    lines: "#L31425-#L31468"
related:
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Fluent启动命令行关键选项与默认值]]"
  - "[[Fluent批处理运行与ExitOnError]]"
  - "[[Fluent检查点与保存退出流程]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent空闲超时-自动退出机制与限制

> 覆盖：《Ansys Fluent User's Guide》§1.5（#L31425-#L31468）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

空闲超时机制在 Fluent 客户端一段时间无用户操作时自动关闭会话（《Ansys Fluent User's Guide》§1.5，#L31427-#L31429）。它可按会话临时设置，也可由管理员用环境变量设上限强制约束，适用于集群/HPC 或批处理占位管理。

### 配置方式一：Idle Timeout 对话框

1. `File → Idle Timeout...` 打开对话框（#L31431）。
2. 勾选 **Automatically exit after timeout** 启用自动退出（#L31433）。
3. 在 **Idle timeout (min)** 中输入空闲分钟数（#L31433）。
4. 超时前会弹出倒计时对话框（原文称约 5 分钟前提示 “Application About to Exit”），显示剩余时间并询问是否取消退出；取消则继续会话（#L31433）。
5. 退出发生时，Fluent 把当前 case 与 data 保存到工作目录（#L31433）。
6. 若勾选 **Remember this choice for future sessions**，只记住“启用/不启用”这一选择本身，并不会让下次启动时自动勾选该选项（#L31433-#L31439）。

### 配置方式二：环境变量

设置 `FLUENT_MAX_IDLE_TIMEOUT`（单位：分钟）可设定空闲超时上限；管理员据此限制用户无限制延长空闲时间（#L31439-#L31441）。该方式适合集群/HPC 与批处理环境，不需要用户打开对话框（#L31441）。

### 限制

| 场景 | 规则 | 出处 |
|:---|:---|:---|
| Fluent Meshing | 不可用；Workbench 内的 Fluent Meshing 除外 | #L31455-#L31463 |
| Windows + `-g` / `-gu` | Windows 上不能与 `-g` 或 `-gu` 图形启动方式同时使用 | #L31463-#L31468 |
| 强制上限来源 | 管理员环境变量可限制用户把超时调大；对话框设置受该上限约束 | #L31439-#L31441 |

### 适用范围与边界

- 超时退出前的保存只保证写入当前工作目录，**不保证**在长时间计算中形成可续算检查点；续算与检查点见 [[Fluent检查点与保存退出流程]]。
- 批量/无人值守运行时空闲超时与 `ExitOnError` 等退出行为分属不同机制，见 [[Fluent批处理运行与ExitOnError]]。
- 偏好文件的存放位置见 [[Fluent偏好设置-作用范围与存储位置]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent偏好设置-作用范围与存储位置]]：偏好设置与版本目录的存储规则。
- [[Fluent启动命令行关键选项与默认值]]：`-g`/`-gu` 等启动方式影响该功能可用性。
- [[Fluent批处理运行与ExitOnError]]：无人值守运行的退出控制。
- [[Fluent检查点与保存退出流程]]：计算中断后的续算与进程状态。
- [[Ansys Fluent User's Guide]]：§1.5 原文。