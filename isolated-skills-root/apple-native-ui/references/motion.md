# 动效规范

动画服务于**状态变化、空间连续性、反馈确认**，不是持续表演。

## 1. 时长区间（校准起点，非 Apple 官方常量）

| 场景 | 时长 | 曲线 |
|---|---|---|
| 点击/按压反馈 | 90–160ms | ease-out |
| hover 状态切换 | 120–180ms | ease-out |
| 控件状态变化（开关、选中片） | 160–260ms | ease-in-out |
| 面板/Popover 出现收起 | 180–320ms | ease-out 进，ease-in 出 |
| 页面/视图转场 | 240–360ms | ease-in-out |
| 大面积背景/主题切换 | 300–480ms | ease-in-out |

- 关闭通常比打开**更快**（约为打开时长的 70–80%）。
- 位移幅度 ≤ 24px，缩放 ≤ 1.06（交互反馈）；大幅位移只用于明确的空间转场。

## 2. 曲线

```css
--ease-out:    cubic-bezier(0.22, 1, 0.36, 1);     /* 出现、反馈 */
--ease-in-out: cubic-bezier(0.4, 0, 0.2, 1);       /* 状态切换 */
--ease-in:     cubic-bezier(0.4, 0, 1, 1);         /* 消失 */
--ease-spring: cubic-bezier(0.34, 1.4, 0.64, 1);   /* 轻微回弹，慎用 */
```

- 回弹只用于「用户直接操作后落位」的场景（如开关、拖动结束），不要用于弹窗、菜单、列表。
- 同一界面内的动效曲线不超过 2–3 条。

## 3. 性能约束

- 优先动画 `transform` 与 `opacity`（走合成层）。
- 谨慎动画 `filter`、`box-shadow`、`width/height/top/left` —— 会触发布局或昂贵重绘。
- 需要动画高度时用 `grid-template-rows: 0fr → 1fr` 或 `max-height` 配合固定上限。
- 页面结构稳定：从 skeleton 到真实内容不得整体跳动（预留等高占位）。
- 大面积 `backdrop-filter` 动画是性能陷阱；滚动容器内尤其避免。

## 4. 减弱动态效果

**每个动画都必须有降级**，且降级后状态变化仍可感知。

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

- JS 驱动的动画要读 `window.matchMedia('(prefers-reduced-motion: reduce)')`，并在其变化时更新（`addEventListener('change')`）。
- 降级不是「直接切到终态且无反馈」：仍需保留颜色/透明度等非位移动画，或给即时状态提示。

## 5. 反馈的冗余

- 重要反馈不只靠动画：同时给文字、状态色或可访问提示（`aria-live`）。
- 加载超过 300ms 才显示 spinner（避免闪烁）；超过 1s 给文字说明；超过 5s 给可取消。
- 乐观更新失败时必须回滚并提示。

## 6. 禁止项

- 无限循环的装饰动画（漂浮、呼吸光、渐变流动）出现在工作界面。
- 页面加载时的全屏入场动画。
- 滚动视差在工具型界面中出现。
- 悬停时元素大幅位移导致点击脱靶。
- 只靠 hover 表达的交互（触屏不可用）。
