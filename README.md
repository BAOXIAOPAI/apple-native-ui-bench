# apple-native-ui 对比实验

同一个提示词，对比**使用**与**不使用** `apple-native-ui` 的产出差异。

本仓库是实验记录，不是 skill 本体。Skill 源码在 [BAOXIAOPAI/frontend-design-skills](https://github.com/BAOXIAOPAI/frontend-design-skills)。

---

## 两轮结果速览

| 轮次 | 任务 | 模型 | 结论 |
|---|---|---|---|
| [第 1 轮](rounds/01-dashboard.md) | 本地模型用量仪表盘 | GPT-6.1、DeepSeek-V4.1 | 差异不明显，任务区分度不足 |
| [第 2 轮](rounds/02-landing.md) | Metric 产品官网 | DeepSeek-V4.1 | **使用 skill 反而更差** |

---

## 第 1 轮：仪表盘

| 无 skill | 有 skill |
|---|---|
| ![GPT control](runs/01-dashboard/gpt-6.1-control/screenshots/desktop-light.png) | ![GPT treatment](runs/01-dashboard/gpt-6.1-treatment/screenshots/desktop-light.png) |

| 指标 | GPT no | GPT use | DS no | DS use |
|---|---|---|---|---|
| 卡片数 | 7 | **5** | 9 | **6** |
| `box-shadow` | 8 | **1** | 8 | **1** |
| 圆角档位 | 9 | **0**（全变量） | 5 | **0**（全变量） |
| `var()` 引用 | 97 | **187** | 96 | **186** |

**结论**：treatment 组在「视觉克制」上一致占优，但整体观感差异不明显。

**原因**：仪表盘太模板化；提示词里写了「不要堆毛玻璃」，等于提前把 skill 的核心约束告诉了控制组。

---

## 第 2 轮：产品官网

| 无 skill | 有 skill |
|---|---|
| ![DS control](runs/02-landing/deepseek-v4.1-control/screenshots/desktop-light.png) | ![DS treatment](runs/02-landing/deepseek-v4.1-treatment/screenshots/desktop-light.png) |

| 指标 | 无 skill | 有 skill | 谁更好 |
|---|---|---|---|
| 页面高度 | 6855px | 5943px | 有 skill（更紧凑） |
| 圆角档位 | 13 | **0** | 有 skill |
| 渐变 | 34 | **9** | 有 skill |
| `backdrop-filter` | 4 | **9** | **无 skill** |
| `@media` | 8 | **21** | 有 skill |
| 区块数 | 8 | 6 | **无 skill**（内容更完整） |

**结论**：**使用 skill 反而更差**。

三个具体问题：

1. **玻璃用超了** —— skill 写「玻璃只用于操作层」，模型理解成「所有浮层都算」，结果用了 9 处（无 skill 只用 4 处）
2. **视觉更平** —— 首屏缺氛围感，skill 的「不要高饱和渐变」把该有的记忆点也砍掉了
3. **内容更少** —— 少了客户 logo 墙和安全合规模块，官网该有的信息被「简化」掉了

唯一明显更好的是**价格区**：三档合并成整体，用中间栏背景区分，主次比无 skill 的三张独立卡片清楚。

---

## 为什么第 2 轮会变差

**根本原因是 skill 只有一套规则，而且是按工具界面写的。**

它自称支持「营销展示」页面，但 references 里几乎没有营销页的规则。营销页需要：

- 首屏氛围感与记忆点
- 叙事节奏与视觉呼吸
- 内容完整度（logo 墙、安全区、FAQ）

而 skill 的规则全是按工具界面写的：克制、不要抢注意力、信息密度高。**这些在官网上是错配的。**

---

## 与市面同类 skill 的对比

| skill | 文件 | SKILL.md 行 | 有脚本 | 区分页面/应用 |
|---|---|---|---|---|
| `web-design-guidelines` | 1 | 39 | ❌ | ❌ |
| `frontend-design` | 2 | 95 | ❌ | ❌ |
| **`apple-native-ui`** | 11 | 78 | ❌ | ❌ |
| `design` | 35 | 313 | ✅ | ❌ |
| `ui-ux-pro-max` | 68 | 425 | ✅ | ❌ |
| `design-taste-frontend` | 39 | 542 | ✅ | **✅** |

`design-taste-frontend` 是唯一把「页面」和「应用界面」写成两套规则的：

> **A page** is read and scrolled... It follows **the run**.
> **An app screen** is worked in... It follows **`references/app-screens.md`**: its own run, its own draw, its own house rules.

它还专门警告了本次遇到的问题：

> Taking the ornaments away is only half the job; a page that has lost its labels, rules and cards and gained nothing in their place reads as thin, and blind jurors rightly prefer a richer page with tells over an empty page without them.

**只做减法会输给有瑕疵但内容丰富的页面。** 这正是第 2 轮的结果。

---

## 结论边界

这是 **2 轮 × 2 模型 × 1 次重复** 的试点，样本量很小。

能说明：在特定模型和任务下，这套 skill 的实际表现。
不能说明：这个 skill 普遍更好或更差。

引用时请用：

> 在 <模型版本> + <任务> + <设置> 下，使用 apple-native-ui 的那一组在 <指标> 上表现为 …

---

## 仓库结构

```
.
├── README.md                    本文件
├── rounds/
│   ├── 01-dashboard.md          第 1 轮详细记录
│   └── 02-landing.md            第 2 轮详细记录
├── runs/
│   ├── 01-dashboard/
│   │   ├── gpt-6.1-control/
│   │   │   ├── output.html
│   │   │   └── screenshots/
│   │   └── ...
│   └── 02-landing/
├── isolate-skills.sh            隔离开关脚本
├── SKILL-SHA256.txt             测试用 skill 快照哈希
└── isolated-skills-root/        测试用 skill 快照
```

每个 run 目录下：

- `output.html` —— 模型原始产出，未修改
- `screenshots/desktop-light.png` —— 1440×1000 浅色
- `screenshots/desktop-dark.png` —— 1440×1000 深色
- `screenshots/mobile-light.png` —— 390×844 浅色
- `screenshots/full-light.png` —— 整页浅色

---

## 复现方法

```bash
./isolate-skills.sh control     # 移出 12 个设计类 skill
# 开新会话 → 验证「列出所有 skill」为空 → 贴提示词

./isolate-skills.sh treatment   # 只保留 apple-native-ui
# 开新会话 → 验证只有 apple-native-ui → 贴同一段提示词

./isolate-skills.sh restore     # 收尾还原
```

**关键**：提示词里不写「用 apple-native-ui」，两组看到的内容必须完全一致。

---

## 这次实验最大的收获

不是「skill 好不好」，而是**发现了 skill 的适用范围问题**：

它写的是「Apple 原生感 Web 界面」，但实际约束的是**工具型应用**的规范。用在官网上就出现错配。

这个发现本身比再写一个 skill 有价值 —— 市面上写 skill 的人，绝大多数不会做对照组，也不会公开「这次不如不用」。
