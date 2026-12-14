---
name: ui-reconstruction-verify
description: Use when reconstructing UI from a Figma design (or any visual spec) via MCP-read design data, before claiming the reconstruction is complete - requires a screenshot-vs-design comparison loop with evidence. UI 还原的视觉验证闸门：截图与设计稿并排比对出差异清单，修一轮再验，证据先于断言。
---

# UI 还原视觉验证（截图 × 设计稿比对循环）

## Overview

**Core principle:** 还原度的真值是设计稿本身。代码合法 ≠ 长得像——类型检查、lint、build 都证明不了视觉还原，唯一有效证据是**实现截图与设计稿的并排比对**。

本 skill 是 `superpowers:verification-before-completion` 在 UI 还原场景下的执行形态：后端用测试证明，UI 还原用截图比对证明。

## The Iron Law

```
NO "还原完成" CLAIMS WITHOUT FRESH SCREENSHOT COMPARISON EVIDENCE
```

没有「实现截图 × 设计稿」并排证据就声称还原完成，等同于没跑测试就声称后端修好了。

## The Loop（红绿循环的 UI 版）

```
1. 取证基线：从设计稿导出/截取目标 frame 的参考图（figma MCP 读节点数据时一并留存）
2. 实现后截图：用浏览器工具（Playwright/内置浏览器）打开实现页面，按设计稿同视口尺寸截图
3. 并排比对：逐区域过一遍——布局层级 / 间距与尺寸 / 色值与字号 / 组件形态（圆角、阴影、边框）/ 图标切图
4. 出差异清单：每个差异写成「区域 + 设计稿值 vs 实现值」两列，按可见影响排优先级
5. 修一轮 → 回到第 2 步重截
6. 收敛判定：清单清零（或剩余项均为设计稿本身无法在 Web 端表达并已显式声明）→ 才能声称还原完成
```

两轮未收敛即停：把残留差异清单原样交给用户裁决，不要进入无限修图循环。

## 比对口径（哪些信、哪些不信）

| 信 | 不信 |
|---|---|
| 布局层级与相对位置、间距/尺寸/色值/字号/圆角/阴影的数值（figma 节点数据） | figma 的 DOM 结构建议（Auto-layout ≠ 真实 flex/grid，只当意图参考） |
| 实现页面真实渲染截图 | AI 对自己产出代码的「应该长得像」判断 |
| 同视口宽度下的对比（还原哪端就按哪端视口截） | 不同视口下的像素差异（响应式差异不是还原缺陷） |

## 无截图能力时的降级口径

宿主当前没有可用的浏览器截图工具时：**不得声称「还原完成」**，改为输出「未做视觉验证」的显式声明 + 基于节点数据的数值核对清单（间距/色值/字号逐项对过），并把「需人工打开页面对比」列入交付说明。这与 `superpowers:verification-before-completion` 的 partial 语义一致：partial/failed 不得升格为完成。

## 与取数纪律的衔接

取数与实现纪律见团队规则 `qg-figma-ui-reconstruction`（figma 数据哪些字段可信、组件必须对齐项目既有库、禁绝对定位）——本 skill 只管验证段，不重复取数规则。

## Common Failures

| Claim | Requires | Not Sufficient |
|-------|----------|----------------|
| 还原完成 | 两轮内清零的截图比对清单 + 终态截图 | 「代码写完了」「类型检查过了」「应该和设计稿一致」 |
| 间距/色值一致 | 节点数据数值 vs 实现值（DevTools computed style）逐项对过 | 目测截图「差不多」 |
| 视觉验证做过 | 截图文件 + 差异清单存档 | 「我看过了没问题」 |
