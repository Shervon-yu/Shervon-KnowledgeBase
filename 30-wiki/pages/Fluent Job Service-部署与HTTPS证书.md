---
type: concept
title: Fluent Job Service-部署与HTTPS证书
question: Fluent Job Service 如何部署并让远程 HPC 作业在 Web 页面被发现？Fluent Web Server 启用 HTTPS 时证书放哪两处、需要哪些文件，缺失时各有什么后果？
description: 依据用户指南 §47.4：Job Service 为 Fluent Web Server 配套的 RESTful 服务，注册 HPC 作业 URL/token；速查其 Node.js 实现、免费与容量/4 GB RAM 硬件、部署文件与 -u 目录、Linux 服务自启、HTTPS 证书目录及缺文件后果。
aliases: [Fluent Job Service, Fluent job service deployment, FLUENT_WEBSERVER_CERTIFICATE_ROOT, Fluent webserver HTTPS certificate]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §47.4
    lines: "#L128249-#L128328"
related:
  - "[[Fluent Web界面-启动连接与远程访问]]"
  - "[[Fluent Web界面-界面控件与操作速查]]"
  - "[[Fluent启动命令行关键选项与默认值]]"
  - "[[Fluent偏好设置-作用范围与存储位置]]"
  - "[[Fluent许可等级与功能边界]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent Job Service-部署与HTTPS证书

> 覆盖：《Ansys Fluent User's Guide》§47.4（`#L128249-#L128328`），含 §47.4.1 Supporting HTTPS。

## 目标与前提

**目标**：部署 Fluent Job Service，让远程 HPC 作业启动后在网页可被发现并连接；并让 Fluent Web Server 以 HTTPS 启动。

**前提**：Job Service 是 Fluent Web Server 的配套 RESTful 服务（Node.js/Express.js，提供 Winx64 与 Linux 可执行文件），由系统管理员在本地（on-premise）部署（`#L128249-#L128256`）。需要能放置/运行可执行文件并编辑 `config.js`；HTTPS 需准备证书文件。

## 有序步骤：部署 Job Service

1. 确定运行 Job Service 的机器（Winx64 或 Linux；单 CPU、4 GB RAM 虚拟机即可）。
2. 将 Fluent 安装目录下的 Job Service 可执行文件放到该机器任意位置；**无安装步骤**。
3. 将 `config.js` 复制到 `v242/fluent/fluent.24.2.0/web/ui`（原文安装布局路径）。
4. 运行可执行文件。若它不在其父目录而需在任意目录运行，用命令行选项 **`-u`** 提供 `v242/fluent/fluent.24.2.0/web/ui` 的绝对路径（原文完整 usage 块 OCR 缺失，待核）。
5. Linux 上可用系统服务保证自动启动及出错后继续运行（原文 “using system”，疑为 systemd，待核）。

## 工作方式与容量（完成判据）

- Fluent HPC 作业启动时把连接信息（server URL 与 token）注册到 Job Service；用户凭提交作业时指定的 **job token** 访问 Job Service 网页，从网页取得 server URL 进入 Fluent Web 界面（`#L128259-#L128261`）。
- 用户可与同事共享 token 以协作访问同一作业，但原文安全要求：**不得向任何人共享 token 或网络路径**。
- 容量：中等负载（数百并发用户）单个实例已足够；需要时可并行运行多个实例（`#L128257`）。

## 有序步骤：HTTPS 证书

Fluent Web Server 启用 HTTPS 有两种互斥来源：

1. **自定义目录**：设置环境变量 `FLUENT_WEBSERVER_CERTIFICATE_ROOT` 指向证书目录；该目录下必须有 `webserver.crt`（SSL 证书）、`webserver.key`（私钥）、`dh.pem`（DH 参数）三个文件（`#L128309-#L128313`）。
2. 若设置了该变量但任一文件缺失，Web Server **不会启动**（`#L128315-#L128317`）。
3. **默认目录**：未设置该变量时，检查 `FLUENT_PROD_DIR` 定义的 Fluent 安装目录下 `/web/certificate/`（示例 `C:\Program Files\ANSYS Inc\v242\fluent\fluent24.2\web\certificate`）（`#L128319-#L128323`）。
4. 默认目录中证书不存在时，Web Server 以普通 **HTTP 模式**启动（`#L128325`）。

## 许可、打包与硬件（查询口径）

| 项 | 值 |
|:---|:---|
| Licensing | 免费提供 |
| Packaging | Winx64/Linux 可执行文件位于安装目录；具体路径在 OCR 中缺失，待核 |
| Hardware | 单 CPU、4 GB RAM 虚拟机（Winx64 或 Linux） |
| 路径备注 | `v242/fluent/fluent.24.2.0/web/ui` 与示例 `fluent24.2` 印法不同（原文如此），部署时按实际 `v242` 安装目录核对 |

## 注意与未定项

- Job Service 只负责作业注册/发现，不是求解器，也不替代 Web Server；远程 HPC 需作业端把 URL/token 注册进去。
- 自定义证书目录变量一旦设置就只看该目录，缺文件拒绝启动；未设置才看默认目录并允许回退 HTTP。
- OCR 缺失：Winx64/Linux 包装路径、`-u` 完整 usage、Linux 服务管理器名称；本文未补猜。

## 相关

- [[Fluent Web界面-启动连接与远程访问]]：Web Server 启动方式（含 `-ws-js-url`）与 token。
- [[Fluent Web界面-界面控件与操作速查]]：Web 界面操作。
- [[Fluent启动命令行关键选项与默认值]]：命令行通用规则。
- [[Fluent偏好设置-作用范围与存储位置]]：偏好设置存储。
- [[Fluent许可等级与功能边界]]：Pro 许可范围。
- [[Ansys Fluent User's Guide]]：本页出处章。
