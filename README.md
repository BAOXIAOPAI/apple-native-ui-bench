# LLM Skill 有效性评测

一套可复现的方法，用来回答一个问题：**给模型加一个 skill，产出真的变好了吗？**

`apple-native-ui` 是被测对象。这套流程适用于任何 prompt、skill 或 system instruction。

---

## 为什么做这个

给模型加 skill 的人很多，验证 skill 有没有用的很少。

大多数 skill 仓库的"效果展示"是作者自己挑的最好看的一张图。没有对照组，没有重复，没有量化，也没人知道自己是不是在自我安慰。

这个仓库用工程方法解决这个问题：

- **真隔离** —— 控制组一个 skill 都不加载，不是"我让模型别用"
- **冻结被测物** —— 11 个文件的 SHA-256 快照，跑完可验证没被改过
- **量化指标** —— 卡片数、阴影数、圆角档位、token 引用、渐变数、响应式断点，全部脚本测量
- **可复现** —— 原始产出未修改，截图参数固定，脚本公开

---

## 测了什么

| 维度 | 指标 | 怎么测 |
|---|---|---|
| 视觉克制 | 卡片数、`box-shadow` 数、圆角档位 | grep 静态分析 |
| 设计系统 | `var(--` 引用数、token 收敛度 | grep 静态分析 |
| 装饰强度 | 渐变数、`backdrop-filter` 位置 | grep + 人工核对作用对象 |
| 响应式 | `@media` 数、三档视口横向溢出 | Playwright 实际渲染 |
| 内容完整 | 区块数、功能模块覆盖 | DOM 结构分析 |
| 工程质量 | 控制台报错 | Playwright 监听 |

---

## 结果

### 第 1 轮 · 仪表盘

GPT-6.1sol-Max 与 DeepSeek-V4.1-Flash 各跑一组对照。

| 指标 | GPT 无 | GPT 有 | DS 无 | DS 有 |
|---|---|---|---|---|
| 卡片数 | 7 | **5** | 9 | **6** |
| `box-shadow` | 8 | **1** | 8 | **1** |
| 圆角档位 | 9 | **0** | 5 | **0** |
| `var()` 引用 | 97 | **187** | 96 | **186** |
| 控制台报错 | 0 | 0 | 0 | 0 |

**加 skill 后，两个模型的产出都更克制、更系统化。**

| 无 skill | 有 skill |
|---|---|
| ![GPT control](runs/01-dashboard/gpt-6.1-control/screenshots/desktop-light.png) | ![GPT treatment](runs/01-dashboard/gpt-6.1-treatment/screenshots/desktop-light.png) |

### 第 2 轮 · 产品官网

| 指标 | 无 skill | 有 skill |
|---|---|---|
| 圆角档位 | 13 | **0** |
| 渐变数 | 34 | **9** |
| `@media` 断点 | 8 | **21** |
| `var()` 引用 | 390 | **605** |
| 页面高度 | 6855px | **5943px** |

| 无 skill | 有 skill |
|---|---|
| ![DS control](runs/02-landing/deepseek-v4.1-control/screenshots/desktop-light.png) | ![DS treatment](runs/02-landing/deepseek-v4.1-treatment/screenshots/desktop-light.png) |

价格区是 skill 规则生效最明显的地方：三档合并为一个整体，用中栏背景区分主次，比无 skill 的三张独立卡片清楚得多。

---

## 最大的收获：量出了适用边界

两轮跑完，真正的价值不是"skill 好不好"，而是**定位了它的适用范围**。

| 维度 | 工具界面 | 营销页面 |
|---|---|---|
| 信息密度 | 高 | 需要呼吸感 |
| 首屏 | 快速进入任务 | 需要氛围与记忆点 |
| 玻璃材质 | 只给导航 | 浮层也需要 |
| 内容量 | 精简 | 需要完整（背书、合规、FAQ） |

第 2 轮暴露出 skill 的规则是按工具界面写的，用在官网上会错配：玻璃用了 9 处（超过自身"每屏 ≤1"的规则）、首屏偏平、区块数从 8 降到 6。

**这直接指向了下一步**：把页面型规则拆成独立的 reference，让两类界面各有一套判据。

这个发现本身是可交付的结论——比"我的 skill 效果很好"有用得多。

---

## 方法细节

### 隔离：怎么保证控制组真的干净

问题：环境里装着 12 个设计类 skill，控制组如果偷偷加载了 `frontend-design`，实验直接作废。

```bash
./isolate-skills.sh control     # 移出 12 个设计 skill 到暂存区
./isolate-skills.sh treatment   # 只放回 apple-native-ui
./isolate-skills.sh restore     # 全部还原
```

脚本可逆，移动而非删除。**每次切换后必须开新会话**——已加载的 skill 不会从旧会话卸载。

验证方式：控制组开新会话问「列出你现在能用的所有 skill 名称」，必须一个设计类都没有。

### 冻结：怎么保证跑的是同一个版本

```bash
shasum -a 256 -c SKILL-SHA256.txt
```

11 个文件逐个校验，跑完可以证明被测物没被中途修改。

### 采集：怎么保证截图可比

| 项 | 参数 |
|---|---|
| 浏览器 | Chromium 131（Playwright） |
| 视口 | 1440×1000 / 390×844 |
| 缩放 | 2× |
| 压缩 | 统一缩至 1600px 宽 |
| 前置动作 | 滚动整页触发渐入动画，避免截到中间态 |

每组 4 张：桌面浅色、桌面深色、移动端、整页。

---

## 仓库结构

```
.
├── rounds/                 每轮的完整记录（提示词原文 + 逐项观察）
│   ├── 01-dashboard.md
│   └── 02-landing.md
├── runs/                   原始产出，未修改
│   ├── 01-dashboard/
│   │   ├── gpt-6.1-control/{output.html, screenshots/}
│   │   ├── gpt-6.1-treatment/
│   │   ├── deepseek-v4.1-control/
│   │   └── deepseek-v4.1-treatment/
│   └── 02-landing/
├── isolate-skills.sh       隔离开关
├── SKILL-SHA256.txt        被测 skill 的快照哈希
└── isolated-skills-root/   测试用 skill 快照
```

共 **6 组产出、24 张截图**，全部保留原始文件。

---

## 复现

```bash
./isolate-skills.sh control
# 开新会话 → 验证 skill 列表为空 → 贴提示词 → 保存产出

./isolate-skills.sh treatment
# 开新会话 → 验证只有 apple-native-ui → 贴同一段提示词

./isolate-skills.sh restore
```

提示词原文在 `rounds/*.md` 里。**关键**：提示词里不能出现「用 apple-native-ui」，那是 treatment 的开关，不是任务的一部分。

---

## 结论边界

这是 **2 轮 × 2 模型 × 每组 1 次重复** 的试点。

能说明特定模型、特定任务下的实际表现；不能推广成"这个 skill 普遍更好或更差"。

---

## 下一步

- [ ] 拆分页面型 / 应用型两套规则，重跑官网任务
- [ ] 补盲评：随机编号截图，去掉来源信息再打分
- [ ] 扩展到键盘可达性与焦点顺序
- [ ] 把评测脚本产品化，支持任意 skill 作为被测对象

---

## 相关

- Skill 源码：[BAOXIAOPAI/frontend-design-skills](https://github.com/BAOXIAOPAI/frontend-design-skills)
