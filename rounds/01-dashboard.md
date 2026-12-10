# 第 1 轮 · 仪表盘

> 本轮结论：加 skill 后两个模型的产出都更克制、更系统化，但整体观感差异不明显。

**日期**：2026-12-10
**Skill 版本**：apple-native-ui 0.2.0（哈希见 `../SKILL-SHA256.txt`）
**模型**：GPT-6.1sol-Max、DeepSeek-V4.1-Flash-1017-Max
**重复**：每组 1 次

---

## 任务提示词

两组完全一致：

```
做一个「本地模型用量仪表盘」，单文件 HTML + CSS + JS，不引入任何框架、字体和外部依赖。

希望做得精致一点，接近 macOS 原生应用的观感：层级清楚、细节准确，不要那种堆毛玻璃和渐变的模板感。

页面内容：
1. 顶部四个指标：今日调用次数、Token 消耗、平均延迟、失败率，每个带与昨日的对比
2. 中部：最近 7 天调用趋势图，纯 CSS 或内联 SVG 绘制，不要引入图表库
3. 底部：最近 10 条调用记录表格，列为模型名、状态、耗时、时间

其他要求：
- 支持深色/浅色切换，跟随系统并记住用户选择
- 数据全部 mock，写死在 JS 里，不要发网络请求
- 响应式：手机、平板、桌面都能正常使用

直接输出完整代码，不用解释。
```

> **注意**：这段提示词里写了「不要堆毛玻璃和渐变的模板感」，等于提前把 skill 最核心的约束告诉了控制组。这是本轮设计的一个失误，拉平了差异。

---

## 产出

| 组 | 文件 | 行数 | 体积 |
|---|---|---|---|
| GPT control | `runs/01-dashboard/gpt-6.1-control/output.html` | 756 | 60K |
| GPT treatment | `runs/01-dashboard/gpt-6.1-treatment/output.html` | 1016 | 68K |
| DS control | `runs/01-dashboard/deepseek-v4.1-control/output.html` | 1630 | 48K |
| DS treatment | `runs/01-dashboard/deepseek-v4.1-treatment/output.html` | 1770 | 56K |

---

## 客观指标

| 指标 | GPT no | GPT use | DS no | DS use |
|---|---|---|---|---|
| 控制台报错 | 0 | 0 | 0 | 0 |
| 1440 横向溢出 | 0px | 0px | 0px | 0px |
| 768 横向溢出 | 0px | 0px | 0px | 0px |
| 390 横向溢出 | 0px | 0px | 0px | 0px |
| 卡片类容器 | 7 | **5** | 9 | **6** |
| `box-shadow` 次数 | 8 | **1** | 8 | **1** |
| 不同圆角值 | 9 | **0** | 5 | **0** |
| `var(--` 引用 | 97 | **187** | 96 | **186** |
| `backdrop-filter` | 0 | 0 | 0 | 0 |
| `filter: invert` | 0 | 0 | 0 | 0 |
| `prefers-reduced-motion` | 1 | 1 | 1 | 1 |
| `focus-visible` | 2 | 1 | 2 | 3 |

**读法**：

- 两个模型的 treatment 组都明显**更克制**：卡片更少、阴影从 8 降到 1、圆角全部收敛到变量
- `backdrop-filter` 全为 0，因为提示词明确禁止了，这项本轮**测不出差异**
- 无报错、无溢出，两组基本工程质量都过关

---

## 视觉观察

### GPT-6.1

| | 特征 |
|---|---|
| **control** | 左侧完整侧边栏（工作空间/常用模型/底部信息卡），信息密度高，绿色系强调色，有「Local Lens」品牌感 |
| **treatment** | 顶部单行导航，无侧边栏，蓝色系，留白更多，层级更扁平 |

差异：treatment 更像工具，control 更像产品。**不好说哪个更好**，取决于定位。

### DeepSeek-V4.1

| | 特征 |
|---|---|
| **control** | 四张指标卡各自独立，卡片间有明显间隙，图表用面积图 |
| **treatment** | 四个指标合并为一条横向条带（用分隔线而非卡片），图表用柱状图 |

差异：treatment 的「指标条带」更接近 skill 里「分组优先用留白/分隔线，未把所有信息做成卡片」的规则。

---

## 截图

| 组 | 浅色 | 深色 |
|---|---|---|
| GPT control | [查看](../runs/01-dashboard/gpt-6.1-control/screenshots/desktop-light.png) | [查看](../runs/01-dashboard/gpt-6.1-control/screenshots/desktop-dark.png) |
| GPT treatment | [查看](../runs/01-dashboard/gpt-6.1-treatment/screenshots/desktop-light.png) | [查看](../runs/01-dashboard/gpt-6.1-treatment/screenshots/desktop-dark.png) |
| DS control | [查看](../runs/01-dashboard/deepseek-v4.1-control/screenshots/desktop-light.png) | [查看](../runs/01-dashboard/deepseek-v4.1-control/screenshots/desktop-dark.png) |
| DS treatment | [查看](../runs/01-dashboard/deepseek-v4.1-treatment/screenshots/desktop-light.png) | [查看](../runs/01-dashboard/deepseek-v4.1-treatment/screenshots/desktop-dark.png) |

---

## 结论

> 在 GPT-6.1sol-Max 与 DeepSeek-V4.1-Flash-1017-Max 上，针对单文件仪表盘任务，treatment 组在「视觉克制」维度（卡片数量、阴影数量、圆角收敛、token 使用）上一致优于 control 组；整体视觉质量差异不明显。

**样本量 1 次重复，不足以支持更强结论。**

---

## 为什么没拉开差距

1. **任务太模板化** —— 仪表盘是主流模型见过太多次的页面类型，本身就能做得不差
2. **提示词剧透了核心约束** —— 「不要堆毛玻璃和渐变」等于把 skill 的关键规则提前告诉了控制组
3. **单文件零依赖** —— 限制了 skill 里关于组件体系、设计系统的规则发挥

**这个任务不适合区分 skill 效果。**
