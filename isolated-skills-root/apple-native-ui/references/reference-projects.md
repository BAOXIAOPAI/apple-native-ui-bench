# 参考项目库

用于**分析设计方法与实现细节**，不表示可以直接复制其资源或代码。参照具体代码前必须检查仓库当前许可证与第三方资产授权。

> 链接状态：2026-11-03 初次整理，其中部分链接已在原稿中做过一次核验；本次重构未能逐个二次联网复核，使用前请自行打开确认仓库仍存在、许可证未变。星数为当时近似值，仅供判断活跃度。

## 1. 按交互问题索引（推荐用法）

收到任务时，优先找与**交互问题**相关的参考，而不是与**题材**相同的参考。

| 你的问题 | 依次看 |
|---|---|
| 工具后台 / 管理面板 | Pearcleaner → NetNewsWire → Lobe UI |
| AI 工作台 / 写作工具 | LobeHub → NetNewsWire → macos-ui |
| 待办 / 笔记 / 设置 | DropNote → Pearcleaner → Easydict |
| 内容浏览 / 信息流 | Ice Cubes → NetNewsWire → MeloX 的内容组织 |
| 悬浮工具 / 快捷面板 | Whisk → Easydict → Boring Notch |
| Web 视觉组件落地 | Lobe UI → macos-ui → AspectOS |
| 数据仪表盘 | Mac Dashboard Template（结构起点）→ Pearcleaner（密度）→ Lobe UI（组件） |

以上为研究线索，不是逐像素模仿目标。**不要为当前需求安装全部参考项目。**

## 2. 项目清单

| 项目 | 类别与技术 | 重点研究 | 注意 |
|---|---|---|---|
| [MeloX](https://github.com/youshen2/MeloX) | 原生 SwiftUI | 多栏布局、控件层级、内容与材质协调、沉浸感 | 不要把音乐播放布局照搬到其他业务 |
| [Pearcleaner](https://github.com/alienator88/Pearcleaner) | macOS 系统清理工具 | 侧边栏、列表密度、任务状态与功能分组 | 自定义 Fair 类许可，商用前必读 |
| [NetNewsWire](https://github.com/Ranchero-Software/NetNewsWire) | RSS 阅读器（MIT） | 多栏信息架构、内容可读性、信息密度 | 不要把三栏当所有应用默认结构 |
| [Ice Cubes](https://github.com/Dimillian/IceCubesApp) | SwiftUI 社交客户端（AGPL-3.0） | 跨设备布局、信息流、菜单、导航反馈 | 只可观察学习，不可复制代码进闭源产品 |
| [Easydict](https://github.com/tisfeng/Easydict) | macOS 翻译工具（GPL-3.0） | 浮动窗口、短流程、紧凑信息排布 | 同上；小窗口布局不要放大到全屏 |
| [Whisk](https://github.com/nathan-poncet/whisk) | macOS 剪贴板工具（GPL-3.0） | 浮动玻璃面板、搜索、预览、卡片选中态 | 研究材质作用，不滥用玻璃 |
| [Boring Notch](https://github.com/TheBoredTeam/boring.notch) | macOS 动态交互（GPL-3.0） | 展开收起、过渡、状态连续性 | 不是常规页面布局模板 |
| [Lobe UI](https://github.com/lobehub/lobe-ui) | React 组件库（MIT） | 组件规范、主题、交互一致性 | 不等同于 Apple 官方 UI |
| [LobeHub](https://github.com/lobehub/lobehub) | Web AI 工作空间（许可未声明） | 工作台模块组织与视觉完成度 | 不要把 AI 聊天布局当通用模板 |
| [macos-ui](https://github.com/sylonik/macos-ui) | React + TS + Tailwind | Web 中可实现的 macOS 控件细节 | 示例较小，独立审查质量 |
| [AspectOS](https://github.com/wdzierson/aspect-os) | React + Design Tokens | 颜色/间距/阴影/圆角/动效 token 组织 | 同上 |
| [Mac Dashboard Template](https://github.com/alanbrantley/mac-dashboard-template) | Tauri + React | AppShell、侧边栏、分组视图、材质变量 | 轻量模板，非成熟设计标准 |

**降权项**：`sylonik/macos-ui`、`wdzierson/aspect-os`、`alanbrantley/mac-dashboard-template`、`bastian-js/dropnote` 体量小或长期休眠，只适合当教学样例，不足以作为质量标杆。

## 3. 官方规范优先于第三方猜测

- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [Layout](https://developer.apple.com/design/human-interface-guidelines/layout)
- [Materials](https://developer.apple.com/design/human-interface-guidelines/materials)
- [Buttons](https://developer.apple.com/design/human-interface-guidelines/buttons)
- [Typography](https://developer.apple.com/design/human-interface-guidelines/typography)
- [Motion](https://developer.apple.com/design/human-interface-guidelines/motion)

当本技能与 HIG 冲突时：**HIG > 本技能通用层 > 本项目实现参数**。判定不了就去查对应 HIG 章节。

## 4. 许可证纪律

| 许可 | 可以做 | 不可以做 |
|---|---|---|
| MIT / Apache-2.0 | 参考并复用代码（保留声明） | 删除版权声明 |
| AGPL-3.0 / GPL-3.0 | 观察学习设计 | 复制代码进闭源/商业产品 |
| 自定义许可（Fair、NOASSERTION） | 先读全文再决定 | 默认视为可商用 |
| 未声明许可 | 只观察，不复制 | 视为公有领域 |

**只吸收设计参数与模式**（数值、结构、交互规则），不逐行复制受版权保护的代码与美术资源。

## 5. 吸收方法（从任意项目榨取 token）

1. **量化统计**：对源码跑分布统计，看项目实际在用什么，而不是文档声称用什么。
   ```sh
   # Web
   grep -rhoE "#[0-9a-fA-F]{6}|rgba?\([^)]*\)" src/ | sort | uniq -c | sort -rn | head -30
   grep -rhoE "font-size: [0-9]+px" src/ | sort | uniq -c | sort -rn
   grep -rhoE "border-radius: [0-9]+px" src/ | sort | uniq -c | sort -rn
   grep -rhoE "(transition|animation)[^;]*(0\.[0-9]+s)" src/ | sort | uniq -c | sort -rn
   ```
2. **解读分布**：高频值才是真实 token；孤值（1–2 次）多为特例不吸收；关注比例关系（正文字号:标题、hover:过渡）而非绝对值。
3. **分层归档**：与 HIG 一致 → 通用层；仅本项目有但合理 → 参数层并标注单源；与 HIG 冲突 → 弃用或记录理由。
4. **合入**：在 token 文件加条目并注释 `/* 来源: 项目名@commit, 日期 */`；文档补组件条目。
5. **校准**：用新 token 重做一个已有组件，与原项目截图并排对比，差异可解释才算吸收完成。
