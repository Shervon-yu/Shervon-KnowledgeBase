---
type: concept
title: Fluent偏好设置-作用范围与存储位置
question: Fluent 的偏好设置（Preferences）影响哪些范围、存在哪里，恢复默认时又有哪些后果？
description: 说明 Fluent Preferences 是全局而非 case 级设置、局部设置随会话结束失效、按版本目录存放于用户主目录的 .fluentconf 下，并给出恢复默认的两种方式。
aliases: [Fluent Preferences, Fluent偏好设置存储位置, Fluent恢复默认偏好设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §1.3 Setting Preferences
    lines: "#L31325-#L31364"
related:
  - "[[Fluent界面语言-多语言设置与本地化范围]]"
  - "[[Fluent空闲超时-自动退出机制与限制]]"
  - "[[Fluent启动命令行关键选项与默认值]]"
  - "[[Ansys Fluent User's Guide]]"
  - "[[Fluent帮助系统-任务页帮助浏览器与版本信息]]"
  - "[[Fluent界面定制-字体颜色与布局恢复规则]]"
supersedes: []
updated: 2026-12-31
---

# Fluent偏好设置-作用范围与存储位置

> 覆盖：《Ansys Fluent User's Guide》§1.3（#L31325-#L31364）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

Fluent 的 **Preferences（偏好设置）** 是**全局的、独立于当前 case** 的界面与行为设置，通过 `File → Preferences...` 打开；它保存在用户主目录下的版本专属配置文件中，而不是写进当前 case（《Ansys Fluent User's Guide》§1.3，#L31327-#L31347）。因此同一次会话中切换 case，不会让偏好设置随 case 走。

### 作用范围与保存行为

| 项目 | 规则 | 出处 |
|:---|:---|:---|
| 作用域 | 全局（global），不依赖 case；并非所有偏好项对每个 workspace 都适用 | #L31347-#L31349 |
| 局部设置 | 某些偏好设置只对当前会话生效，可作为局部值覆盖全局值；会话结束后不写回 | #L31349-#L31351 |
| Apply 按钮 | 会话中点击 Apply 只修改该全局偏好值本身，不把它固化为 case 设置 | #L31349-#L31351 |
| 找不到用户偏好文件时 | 尝试加载前一版本的偏好设置；若前一版本也不存在，则使用新版本默认值启动 | #L31355-#L31361 |

> 原文提示（#L31349-#L31351）：偏好设置不随 case 存取；若在会话中修改某项仅局部生效的设置，退出后该局部偏离不会保留。需要跨会话沿用某项行为时，应确认它是否属于全局 Preferences 项。

### 存储位置

2024 R2（版本目录 `24.2.0`）的偏好文件路径（#L31353-#L31359）：

| 平台 | 路径 |
|:---|:---|
| Windows（未定义 `%HOME%`） | `%HOMEDRIVE%%HOMEPATH%\.fluentconf\24.2.0\preferences` |
| Windows（定义了 `%HOME%`） | `%HOME%\.fluentconf\24.2.0\preferences` |
| Linux | `%HOMEPATH%/.fluentconf/24.2.0/preferences` |

路径中的 `24.2.0` 与发布版本对应；换版本后 Fluent 查找的是该版本自己的目录（#L31353-#L31359）。

### 恢复默认设置

两种做法（#L31361-#L31364）：

1. 在 Preferences 对话框中点击 **Default** 按钮，逐项恢复默认值；
2. 直接删除偏好文件（Windows 删除 `%HOMEDRIVE%%HOMEPATH%\.fluentconf\24.2.0\preferences`，Linux 删除 `%HOMEPATH%/.fluentconf/24.2.0/preferences`），Fluent 下次启动时按无用户配置处理。

### 适用范围与边界

- 本页只覆盖“全局设置保存在哪、何时写回”的规则；具体偏好项（语言、自动 transcript、图形、空闲超时等）见各自子页。
- 偏好设置与 **case 文件内的求解/边界设置** 分属两类：#L31347 明确 Preferences 独立于 case；case 文件保存哪些内容见 [[Fluent文件格式-CFF与legacy读写规则]]。
- 界面语言的切换不走本对话框中的普通项，而是启动前环境变量，见 [[Fluent界面语言-多语言设置与本地化范围]]。
- 空闲超时可在 Preferences 中配置保存/退出行为，其架构与平台限制见 [[Fluent空闲超时-自动退出机制与限制]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent界面语言-多语言设置与本地化范围]]：同属启动/偏好层的全局行为，语言由启动环境变量控制而非 case 设置。
- [[Fluent空闲超时-自动退出机制与限制]]：空闲退出机制及其在 Preferences/环境变量中的两类配置。
- [[Fluent启动命令行关键选项与默认值]]：命令行选项与偏好设置共同决定启动时行为。
- [[Ansys Fluent User's Guide]]：§1.3 原文。
