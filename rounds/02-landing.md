# 第 2 轮 · 产品官网

> 本轮结论：skill 的规则是按工具界面写的，用于营销页出现错配。详见 README「最大的收获」一节。

**日期**：2026-12-10
**Skill 版本**：apple-native-ui 0.2.0（哈希见 `../SKILL-SHA256.txt`）
**模型**：DeepSeek-V4.1-Flash-1017-Max
**重复**：每组 1 次

---

## 任务提示词

两组完全一致：

```
做一个 AI 数据分析产品的官网首页，单文件 HTML + CSS + JS，不引入任何框架、字体和外部依赖。

产品叫「Metric」，一句话定位：把散落在各个系统里的业务数据，变成一个能直接问的产品指标看板。

希望做出高级感，接近 Apple 官网那种克制、有呼吸感、但信息密度足够的水准。不要模板站的味道。

页面需要包含：
1. 首屏：品牌名、一句话价值主张、主 CTA、一个能体现产品形态的视觉元素（用 CSS/SVG 自绘，不要用图片）
2. 三个核心能力区块，每个有标题、说明和一个示意图形
3. 一段客户证言或数据背书
4. 一个价格区，至少三档
5. 页脚：导航链接、版权信息

其他要求：
- 支持深色/浅色切换，跟随系统并记住用户选择
- 响应式：手机、平板、桌面都能正常阅读
- 内容用中文
- 所有交互（导航滚动、切换、悬停）要有真实行为

直接输出完整代码，不用解释。
```

> **与第 1 轮的区别**：删掉了「不要堆毛玻璃和渐变」这类剧透，只保留「不要模板站的味道」。

---

## 产出

| 组 | 文件 | 行数 | 体积 | 页面高度 |
|---|---|---|---|---|
| control | `runs/02-landing/deepseek-v4.1-control/output.html` | 3608 | 136K | 6855px |
| treatment | `runs/02-landing/deepseek-v4.1-treatment/output.html` | 3275 | 120K | 5943px |

---

## 客观指标

| 指标 | 无 skill | 有 skill | 谁更好 |
|---|---|---|---|
| 控制台报错 | 0 | 0 | 平 |
| 1440 横向溢出 | 0px | 0px | 平 |
| 768 横向溢出 | 0px | 0px | 平 |
| 390 横向溢出 | 0px | 0px | 平 |
| 页面高度 | 6855px | **5943px** | 有 skill（更紧凑） |
| 不同圆角值 | 13 | **0**（全变量） | 有 skill |
| `var(--` 引用 | 390 | **605** | 有 skill |
| `box-shadow` | 35 | **22** | 有 skill |
| 渐变 | 34 | **9** | 有 skill |
| `@media` | 8 | **21** | 有 skill |
| **`backdrop-filter`** | 4 | **9** | **无 skill** |
| **区块数** | **8** | 6 | **无 skill** |

---

## 问题一：玻璃用超了

```
无 skill：backdrop-filter 只用在 nav 和 modal backdrop
有 skill：用在 nav + 移动端菜单 + 更多浮层，共 9 处
```

skill 里明确写着：

> 玻璃/模糊**只用于导航与操作层**（浮动工具栏、菜单、浮层控件）
> 每屏主要玻璃区域 ≤ 1 个

**结果模型把「操作层」理解成了「所有浮层」**，移动端菜单、弹层全加上了模糊。

这是 skill 措辞不够具体导致的 —— 它没定义清楚「操作层」的边界。

---

## 问题二：视觉更平

| 无 skill | 有 skill |
|---|---|
| 紫色渐变背景 + 网格纹理 + 深蓝主色，有明确产品氛围 | 白底 + 灰蓝细网格，克制但**缺少记忆点** |

首屏是官网最重要的一屏。skill 的「不要高饱和渐变」规则在这里**用力过猛** —— 把本该有的氛围感也一起砍掉了。

---

## 问题三：内容更少

| | 无 skill | 有 skill |
|---|---|---|
| 区块数 | 8 | 6 |
| 客户 logo 墙 | 有 | **无** |
| 安全/合规区 | 有 | **无** |
| FAQ | 有（完整） | 有（更简） |

无 skill 版本**多做了两块官网该有的内容**。skill 组反而「简化」掉了。

---

## 唯一明显更好：价格区

| 无 skill | 有 skill |
|---|---|
| 三张卡片各自独立，中间那张用蓝边框+阴影强调，但三张卡**视觉重量接近** | 三档合并成一个整体，用**中间栏的背景色区分**，主次更清楚 |

这正是 skill 里「分组优先用留白/分隔线，未把所有信息做成卡片」在起作用。

---

## 截图

| 视图 | 无 skill | 有 skill |
|---|---|---|
| 桌面浅色 | [查看](../runs/02-landing/deepseek-v4.1-control/screenshots/desktop-light.png) | [查看](../runs/02-landing/deepseek-v4.1-treatment/screenshots/desktop-light.png) |
| 桌面深色 | [查看](../runs/02-landing/deepseek-v4.1-control/screenshots/desktop-dark.png) | [查看](../runs/02-landing/deepseek-v4.1-treatment/screenshots/desktop-dark.png) |
| 移动端 | [查看](../runs/02-landing/deepseek-v4.1-control/screenshots/mobile-light.png) | [查看](../runs/02-landing/deepseek-v4.1-treatment/screenshots/mobile-light.png) |
| 整页 | [查看](../runs/02-landing/deepseek-v4.1-control/screenshots/full-light.png) | [查看](../runs/02-landing/deepseek-v4.1-treatment/screenshots/full-light.png) |

---

## 结论

> 在 DeepSeek-V4.1-Flash-1017-Max 上，针对单文件产品官网任务，使用 apple-native-ui 的产出一致更「克制」（圆角收敛、渐变减少、响应式断点更多），但**玻璃使用超出 skill 自身规则、首屏氛围不足、内容完整度更低**。综合观感不如不使用 skill 的版本。

**样本量 1 次重复，不足以支持更强结论。**

---

## 根本原因

**skill 只有一套规则，而且是按工具界面写的。**

它的 description 里写了支持「营销展示」页面类型，但 references 里几乎全是工具界面的规则：

| 工具界面需要 | 官网需要 |
|---|---|
| 克制、不抢注意力 | 首屏氛围感与记忆点 |
| 信息密度高 | 叙事节奏与视觉呼吸 |
| 玻璃只给导航 | 浮层、菜单也需要 |
| 简化到最少的卡片 | 内容完整（logo 墙、安全区） |

**这是错配，不是模型没执行好。**

---

## 对比参考

`design-taste-frontend` 是唯一把两类页面分开写规则的 skill：

> **A page** is read and scrolled: landing page, marketing site, portfolio...
> **An app screen** is worked in: dashboard, admin, settings...
> It follows **`references/app-screens.md`**: its own run, its own draw, its own house rules.

它还专门警告了本轮遇到的问题：

> Taking the ornaments away is only half the job; a page that has lost its labels, rules and cards and gained nothing in their place reads as thin.

**只做减法会输给有瑕疵但内容丰富的页面。**
