---
type: concept
title: FluentVBM叶片桨距与挥舞-周期系数及有效角公式
question: Fluent VBM 的叶片桨距角、有效桨距角与挥舞角如何由总距/锥度角、一阶周期项和扭转角表示，挥舞速度与摆振是否计入？
description: §18.2.4–§18.2.5：叶片桨距角由基准总距 θ0 与余弦/正弦周期变距项构成；有效桨距角再加展向扭转角 τ(r/R)。挥舞角由锥度角 β0 与余弦/正弦周期挥舞项构成；模型不计算挥舞运动本身，但按已知挥舞修正迎角，忽略 ∂β/∂t 与摆振（lead-lag）运动，盘保持平面。
aliases: [Blade Pitch, Effective Pitch Angle, Blade Flapping, 桨距角, 挥舞角, 扭角]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §18.2 The Virtual Blade Model (VBM)
  lines: "#L68745-#L68984"
- book: Ansys Fluent User's Guide
  section: §18.2.4 Blade Pitch; §18.2.5 Blade Flapping
  lines: "#L68839-#L68880"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示]]", "[[FluentVBM载荷系数与配平-叶尖速度口径与牛顿迭代]]", "[[FluentVBM旋翼输入-默认参数与保存口径]]"]
supersedes: []
updated: 2026-12-31
---

# FluentVBM叶片桨距与挥舞-周期系数及有效角公式

## 叶片桨距角

叶片桨距角是叶片相对旋翼盘平面的角度；一阶近似（忽略叶片扭转变形与其他谐波）由基准总距角与周期变距项组成（§18.2.4 #L68841）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\theta(\psi)=\theta_0-\theta_{1c}\cos\psi-\theta_{1s}\sin\psi$ | （18-1） |
| **文字式** | $\text{桨距角}=\text{基准总距角}-\text{周期余弦桨距系数}\cos\text{方位角}-\text{周期正弦桨距系数}\sin\text{方位角}$ |  |

其中 θ0 为总距角（collective），θ1c、θ1s 为正弦与余弦周期变距分量的幅值（#L68845）。三者可由用户给定，或由自动旋翼配平程序计算；周期变距幅值与多数直升机自动倾斜器（swash plate）角度直接相关，用于控制俯仰/滚转姿态（#L68845）。

- 沿展的扭转角 τ(r/R) 是归一化半径 r/R 的函数；它加到总距上，因此总距与扭角参考点可任意选在展向某处，只要二者之和给出正确旋翼桨距角（#L68845）。
- 直升机主旋翼通常把扭角参考点放在约 **3/4 叶展**，叶尖方向常为负扭：逐渐减小叶尖附近迎角，提高失速与抖振裕度，卸载外叶展并提高挥舞稳定性（#L68845）。
- 有效桨距角还包含扭角 τ(r/R)（#L68849）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\theta_e(\psi,\tau,r)=\theta_0-\theta_{1c}\cos\psi-\theta_{1s}\sin\psi+\tau(r/R)$ | （18-2） |
| **文字式** | $\text{有效桨距角}=\text{基准总距角}-\text{周期余弦桨距系数}\cos\text{方位角}-\text{周期正弦桨距系数}\sin\text{方位角}+\text{扭转角}(\text{归一化半径})$ |  |

VBM 把整个旋翼上的有效桨距角作为 VBM 数据场之一保存到求解结果文件（#L68847）。

## 叶片挥舞

- 铰接式直升机旋翼叶片在离心力与气动力下可挥舞；**模型本身不计算挥舞运动**，但若已知挥舞特性，可计入旋翼锥度角与一阶挥舞谐波，方法是把速度分量从旋翼盘平面变换到实际叶尖轨迹平面（§18.2.5 #L68861）。
- 挥舞角由基准锥度角与纵向/横向挥舞系数给出（#L68863）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $\beta(\psi)=\beta_0-\beta_{1c}\cos\psi-\beta_{1s}\sin\psi$ | （18-3） |
| **文字式** | $\text{挥舞角}=\text{锥度角}-\text{挥舞余弦系数}\cos\text{方位角}-\text{挥舞正弦系数}\sin\text{方位角}$ |  |

其中 β0 为基准锥度角（coning angle），β1c、β1s 为纵向/横向挥舞系数（#L68861）。旋翼盘本身保持平面，但挥舞的作用被模拟；因挥舞引起的迎角变化会被计算，而较小、应加到叶片法向速度上的挥舞速度 ∂β/∂t 被忽略；因效应较小，叶片摆振（lead-lag）运动也被忽略（#L68867-#L68879）。

## 相关

- [[FluentVBM旋翼盘几何-姿态旋转顺序与叶片堆叠表示]]
- [[FluentVBM载荷系数与配平-叶尖速度口径与牛顿迭代]]
- [[FluentVBM旋翼输入-默认参数与保存口径]]
- [[Ansys Fluent User's Guide]]
