# apple-native-ui 对比实验

同一个提示词，对比**使用**与**不使用** `apple-native-ui` 的产出差异。

本仓库是实验记录，不是 skill 本体。Skill 源码在 [BAOXIAOPAI/frontend-design-skills](https://github.com/BAOXIAOPAI/frontend-design-skills)。

---

## 结论速览

| 轮次 | 任务 | 模型 | 结论 |
|---|---|---|---|
| [第 1 轮](rounds/01-dashboard.md) | 本地模型用量仪表盘 | GPT-6.1、DeepSeek-V4.1 | 差异不明显，任务区分度不足 |
| [第 2 轮](rounds/02-landing.md) | Metric 产品官网 | DeepSeek-V4.1 | **使用 skill 反而更差** |

**两轮都不支持「这个 skill 普遍提升前端质量」的结论。**

---

## 第 1 轮：仪表盘

### 浅色对比

| 无 skill | 有 skill |
|---|---|
| ![GPT control](runs/01-dashboard/gpt-6.1-control/screenshots/desktop-light.png) | ![GPT treatment](runs/01-dashboard/gpt-6.1-treatment/screenshots/desktop-light.png) |

*上排左：GPT 无 skill，右：GPT 有 skill*

### 深色对比

| 无 skill | 有 skill |
|---|---|
| ![GPT control dark](runs/01-dashboard/gpt-6.1-control/screenshots/desktop-dark.png) | ![GPT treatment dark](runs/01-dashboard/gpt-6.1-treatment/screenshots/desktop-dark.png) |

### 客观指标

| 指标 | GPT no | GPT use | DS no | DS use |
|---|---|---|---|---|
| 卡片数 | 7 | **5** | 9 | **6** |
| `box-shadow` | 8 | **1** | 8 | **1** |
| 圆角档位 | 9 | **0**（全变量） | 5 | **0**（全变量） |
| `var()` 引用 | 97 | **187** | 96 | **186** |
| 控制台报错 | 0 | 0 | 0 | 0 |
| 横向溢出 | 0px | 0px | 0px | 0px |

**结论**：treatment 组在「视觉克制」上一致占优，但整体观感差异不明显。

**原因**：仪表盘太模板化；提示词里写了「不要堆毛玻璃」，等于提前把 skill 的核心约束告诉了控制组。

---

## 第 2 轮：产品官网

### 浅色对比

| 无 skill | 有 skill |
|---|---|
| ![DS control](runs/02-landing/deepseek-v4.1-control/screenshots/desktop-light.png) | ![DS treatment](runs/02-landing/deepseek-v4.1-treatment/screenshots/desktop-light.png) |

*左：无 skill（紫色渐变 + 网格纹理），右：有 skill（白底 + 灰蓝细网格）*

### 深色对比

| 无 skill | 有 skill |
|---|---|
| ![DS control dark](runs/02-landing/deepseek-v4.1-control/screenshots/desktop-dark.png) | ![DS treatment dark](runs/02-landing/deepseek-v4.1-treatment/screenshots/desktop-dark.png) |

### 移动端

| 无 skill | 有 skill |
|---|---|
| ![DS control mobile](runs/02-landing/deepseek-v4.1-control/screenshots/mobile-light.png) | ![DS treatment mobile](runs/02-landing/deepseek-v4.1-treatment/screenshots/mobile-light.png) |

### 客观指标

| 指标 | 无 skill | 有 skill | 谁更好 |
|---|---|---|---|
| 页面高度 | 6855px | **5943px** | 有 skill（更紧凑） |
| 圆角档位 | 13 | **0** | 有 skill |
| 渐变 | 34 | **9** | 有 skill |
| `@media` | 8 | **21** | 有 skill |
| **`backdrop-filter`** | 4 | **9** | **无 skill** |
| **区块数** | **8** | 6 | **无 skill**（内容更完整） |
| 控制台报错 | 0 | 0 | 平 |
| 横向溢出 | 0px | 0px | 平 |

**结论**：**使用 skill 反而更差**。

三个具体问题：

1. **玻璃用超了** —— skill 写「玻璃只用于操作层」，模型理解成「所有浮层都算」，结果用了 9 处（无 skill 只用 4 处）
2. **视觉更平** —— 首屏缺氛围感，skill 的「不要高饱和渐变」把该有的记忆点也砍掉了
3. **内容更少** —— 少了客户 logo 墙和安全合规模块，官网该有的信息被「简化」掉了

唯一明显更好的是**价格区**：三档合并成整体，用中间栏背景区分，主次比无 skill 的三张独立卡片清楚。

---

## 为什么第 2 轮会变差

**根本原因是 skill 只有一套规则，而且是按工具界面写的。**

它自称支持「营销展示」页面，但 references 里几乎没有营销页的规则。两类页面的需求是冲突的：

| 工具界面需要 | 官网需要 |
|---|---|
| 克制、不抢注意力 | 首屏氛围感与记忆点 |
| 信息密度高 | 叙事节奏与视觉呼吸 |
| 玻璃只给导航 | 浮层、菜单也需要 |
| 简化到最少的卡片 | 内容完整（logo 墙、安全区、FAQ） |

**这是错配，不是模型没执行好。**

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

### 关键差距

**1. 没有区分「页面」和「应用界面」**

`design-taste-frontend` 是唯一把两类写成独立规则的：

> **A page** is read and scrolled: landing page, marketing site, portfolio... It follows **the run**.
> **An app screen** is worked in: dashboard, admin, settings... It follows **`references/app-screens.md`**: its own run, its own draw, its own house rules.

它还配了不同的检查器（`inspect.mjs` vs `inspect.mjs --app`）。

**2. 缺少「该做什么」的指导**

`frontend-design` 有明确的产出指导：

> - Use the H1 for the literal product, brand, person, place, offer, or category.
> - Avoid the default split hero with text on one side and a decorative card or mockup on the other.
> - Write concrete, domain-specific copy. Avoid empty SaaS phrases.
> - Let the first viewport hint at the next section instead of making the hero feel like a sealed poster.

`apple-native-ui` 几乎全是「不要什么」，没说「应该做什么」。模型只知道要克制，不知道克制之后该填什么。

**3. 没有可执行的检查**

| | 检查方式 |
|---|---|
| `design-taste-frontend` | `inspect.mjs` 在真实浏览器里量，`lint.mjs` 检测 tells，banned 直接判失败 |
| `ui-ux-pro-max` | Python 脚本查 192 套配色、74 组字体 |
| **`apple-native-ui`** | 一张清单，靠模型自觉 |

这就是为什么 skill 组把 `backdrop-filter` 用到 9 处还觉得自己没错。

### 一个值得记住的警告

`design-taste-frontend` 专门写了这段，正好命中本次结果：

> Taking the ornaments away is only half the job; a page that has lost its labels, rules and cards and gained nothing in their place reads as thin, and blind jurors rightly prefer a richer page with tells over an empty page without them.

**只做减法会输给有瑕疵但内容丰富的页面。** 这正是第 2 轮的结果。

---

## 结论边界

这是 **2 轮 × 2 模型 × 1 次重复** 的试点，样本量很小。

- **能说明**：在特定模型和任务下，这套 skill 的实际表现
- **不能说明**：这个 skill 普遍更好或更差

引用时请用：

> 在 <模型版本> + <任务> + <设置> 下，使用 apple-native-ui 的那一组在 <指标> 上表现为 …

不要写「这个 skill 显著提升前端质量」。

---

## 仓库结构

```
.
├── README.md                    本文件
├── rounds/
│   ├── 01-dashboard.md          第 1 轮详细记录（提示词 + 完整指标）
│   └── 02-landing.md            第 2 轮详细记录
├── runs/
│   ├── 01-dashboard/
│   │   ├── gpt-6.1-control/
│   │   ├── gpt-6.1-treatment/
│   │   ├── deepseek-v4.1-control/
│   │   └── deepseek-v4.1-treatment/
│   └── 02-landing/
│       ├── deepseek-v4.1-control/
│       └── deepseek-v4.1-treatment/
├── isolate-skills.sh            隔离开关脚本
├── SKILL-SHA256.txt             测试用 skill 快照哈希
└── isolated-skills-root/        测试用 skill 快照
```

---

## 每个 run 目录包含什么

```
runs/<轮次>/<组>/
├── output.html                   模型原始产出，未做任何修改
└── screenshots/
    ├── desktop-light.png         1440×1000 浅色
    ├── desktop-dark.png          1440×1000 深色
    ├── mobile-light.png          390×844 浅色
    └── full-light.png            整页浅色
```

**共 6 组 × 4 张 = 24 张截图**，全部由 Playwright 在 Chromium 131 下渲染，统一 2× 缩放后压缩到 1600px 宽。

截图前会滚动整页触发渐入动画，避免截到动画中间态。

---

## 复现方法

```bash
./isolate-skills.sh control     # 移出 12 个设计类 skill
# 开新会话 → 验证「列出所有 skill」为空 → 贴提示词

./isolate-skills.sh treatment   # 只保留 apple-native-ui
# 开新会话 → 验证只有 apple-native-ui → 贴同一段提示词

./isolate-skills.sh restore     # 收尾还原
```

**两个关键点**：

1. **提示词里不写「用 apple-native-ui」** —— 那是 treatment 的开关，不是任务的一部分。两组看到的内容必须完全一致。
2. **每次切换开新会话** —— 旧会话里已加载的 skill 不会卸载。

### 隔离验证

控制组开新会话后先问：

```
列出你现在能用的所有 skill 名称。
```

应该**一个设计类 skill 都没有**。如果还有 `frontend-design` 或 `ui-ux-pro-max`，说明没清干净，那次运行作废。

---

## 数据可靠性

| 项 | 说明 |
|---|---|
| 原始产出 | 未修改，保留在 `runs/` |
| 截图 | 统一浏览器、视口、缩放、压缩参数 |
| 指标 | 通过 grep 和 Playwright 实际渲染测量，非人工估计 |
| 失败记录 | 无失败运行；两轮均正常产出 |
| 局限 | 每组仅 1 次重复，无法排除模型随机性 |

**未做的事**：

- 没有做盲评（视觉评分是作者主观判断）
- 没有测键盘可达性、焦点顺序
- 没有测真实 API 接入下的加载态
- 对比度只做了抽样，未覆盖全部元素

---

## 这次实验最大的收获

不是「skill 好不好」，而是**发现了 skill 的适用范围问题**。

它写的是「Apple 原生感 Web 界面」，但实际约束的是**工具型应用**的规范。用在官网上就出现错配。

这个发现本身比再写一个 skill 有价值 —— 市面上写 skill 的人，绝大多数不会做对照组，也不会公开「这次不如不用」。
