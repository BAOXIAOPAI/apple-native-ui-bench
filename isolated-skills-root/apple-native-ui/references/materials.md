# 材质、表面与降级

Apple 把 Liquid Glass 主要用于**导航与控件的功能层**，不是大面积内容层。Web 上 `backdrop-filter: blur()` 只能近似其中一部分，**不等于系统原生材质**，不得这样宣传。

官方参考：[Apple HIG · Materials](https://developer.apple.com/design/human-interface-guidelines/materials)

## 1. 三层表面模型

先把界面的每个区域归到一层，再决定材质：

| 层 | 内容 | 默认材质 | 是否透明 |
|---|---|---|---|
| **内容层** | 正文、列表、表格、表单、图表、卡片 | 实色 surface + 细分隔线 | 否（或极轻微） |
| **操作层** | 工具栏、浮动工具条、搜索框、底部导航、快捷操作组 | 半透明 + 模糊 + 边缘高光 | 是，受控 |
| **临时浮层** | 弹窗、Popover、Sheet、菜单、Toast | 高不透明度表面 + 强阴影 | 部分，正文区域用实色 |

**层级检查**：拿掉所有边框和阴影后，用户仍应看得出哪个是主要操作、哪个是内容、哪个会浮动。

## 2. 玻璃的使用边界

### 应当考虑玻璃

- 浮动工具栏、短暂出现的控制条、弹出菜单、局部导航覆盖层。
- 叠加在丰富视觉内容之上的小型操作控件，且有可靠对比度保障。

### 必须用实色/稳定表面

- 长文本阅读区、表格、设置分组、表单、连续卡片、数据主面板。
- 需要持续扫描和对比的数据区。
- 任何「文字背后有复杂纹理」的区域。

**每屏原则上一个主要玻璃区域**（设计启发式，非硬限制）。玻璃要覆盖真实内容纹理才有意义，但不能以牺牲可读性为代价。

## 3. Web 实现要求

- 必须配置透明度、边缘对比与兼容降级；**内容可读性优先**。
- 对低性能设备和不支持浏览器提供不透明 fallback。
- 不要让背景噪声穿过文字区域；遇到复杂背景，优先提高不透明度，而不是无限增大 blur。
- 大面积多层 `backdrop-filter` 是主要性能杀手，尤其列表滚动时。默认不给每行加。
- 无法确认 `prefers-reduced-transparency` 支持时，在设置里提供手动关闭透明度的开关。

```css
/* 操作层：默认半透明，支持 blur 时增强 */
.chrome {
  background: var(--chrome-fill-fallback);
  border: 1px solid var(--chrome-stroke);
  box-shadow: var(--shadow-popover);
}
@supports ((backdrop-filter: blur(1px)) or (-webkit-backdrop-filter: blur(1px))) {
  .chrome {
    background: var(--chrome-fill);
    backdrop-filter: blur(20px) saturate(1.25);
    -webkit-backdrop-filter: blur(20px) saturate(1.25);
  }
}
/* 降级：不支持 / 用户要求降低透明度 / 高对比 */
@supports not ((backdrop-filter: blur(1px)) or (-webkit-backdrop-filter: blur(1px))) {
  .chrome { background: var(--surface); }
}
@media (prefers-reduced-transparency: reduce) {
  .chrome { backdrop-filter: none; -webkit-backdrop-filter: none; background: var(--surface); }
}
@media (prefers-contrast: more) {
  .chrome { backdrop-filter: none; -webkit-backdrop-filter: none; background: var(--surface); border-color: currentColor; }
}
```

## 4. 表面、分隔与阴影

- **优先 surface-first**：用 2–3 级表面亮度差 + 1px 分隔线构建层次，而不是给每块加阴影。
- 阴影只用于**真正悬浮**的元素：Popover、菜单、弹窗、拖动中的对象。
- 内容分组优先用低对比背景或分隔线；卡片底色与页面底色的差异通常 2–4% 就够。
- 分隔线：浅色 `rgba(30,30,36,0.10)`，深色 `rgba(255,255,255,0.10)`；不要用纯黑/纯白实线。
- 圆角层级要少：控件 8–10、分组 12–14、面板 16–18、胶囊 999。**不要一个界面出现五六种圆角**。

## 5. 深浅色

- 浅色与深色必须**分别校准**，不能只用 `filter: invert()`。
- 深色下不要简单反转：表面用 `#1c1c1e` 级别的低饱和中性色，分隔线用白色低透明度，阴影更深更弥散。
- 深色模式正文对比度仍要满足 WCAG AA（4.5:1）；不要用 `rgba(255,255,255,0.4)` 当正文色。
- 跟随系统用 `color-scheme` + `prefers-color-scheme`；需要手动切换时用 `data-theme` 属性覆盖，两者要能共存。

## 5.1 对比度要按「最终合成结果」算

透明度叠加后，屏幕上真正显示的颜色往往和 token 里写的差很远。深色下尤其明显。

举例：`rgba(10,132,255,0.30)` 的图表柱叠在 `#1c1c1e` 面板上，实际是 `rgb(23,59,98)`，与面板的对比度只有约 1.5:1。看上去「有颜色」，低视力用户基本看不见。

规则：

- **文字**：正文 ≥ 4.5:1，大字（≥ 24px 或 ≥ 19px 粗体）≥ 3:1。深浅色分别算。
- **非文本**（图表标记、控件边界、状态指示、图标）：与相邻色 ≥ 3:1（WCAG 1.4.11）。
- **算法**：先按 alpha 合成出实际 RGB，再算相对亮度与对比度。不要直接拿 token 里的颜色去比。
- **补偿方式**：低对比填充可以配清晰边线（≥ 1px，3:1）、直接在图上标注数值、或用图案/形状区分，不必一味加深填充。
- **ARIA / title / hover tooltip 不算数**：它们帮助屏幕阅读器，但解决不了低视力用户看不清的问题。
- 装饰性图形（纯氛围的渐变、背景纹理）不受此约束，不要为了数字把装饰做重。

## 6. 色彩纪律

- 一个界面只选一个品牌强调色，用于：主按钮、选中态、焦点环、开关/滑杆。
- **不要把每个按钮都用品牌色填满**：主按钮实心，次级按钮描边或低对比底，三级按钮纯文字。
- 语义色（成功/警告/危险）独立于品牌色，且不靠颜色单独传达信息。
- 背景不要用高饱和渐变；需要氛围时用极低饱和的环境光，且不得干扰文字对比度。
