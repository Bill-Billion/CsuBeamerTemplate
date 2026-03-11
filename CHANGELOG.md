# 更新日志

本文档记录 `CSUBeamer` 的主要变更。

## [4.0.0] - 2026-03-11

### 新增

- 引入 `beamertheme-gotham` 的本地副本，作为新的中南大学 Beamer 模板底座。
- 新增中南大学专用主题入口 `beamerthemecsubeamer.sty` 的 Gotham 化实现。
- 新增 `assets/csu/csu-badge.png`，补齐标题页、分节页和页眉所需的校徽资源。
- 新增 `LICENSE.txt`，保留 Gotham 上游授权文本。

### 变更

- 将 `CSUBeamer` 从旧版 `CsuBeamerTemplate` 骨架重构为基于 Gotham 的中南大学专用模板。
- 重写示例文档 `main.tex`，改为展示新的中南大学主题版式与用法。
- 更新 `README.md`，说明新的主题入口、可选项、编译方式和目录结构。
- 将 `beamerinner/outer/color/fontthemecsubeamer.sty` 改为兼容包装，统一转发到新的主题入口。

### 清理

- 移除不再被新主题使用的旧遗留资源与示例内容，包括 `contents/`、`figures/`、`vi/`、`csucover.sty`、`csuvi.sty` 和 `ref.bib`。
- 从示例文档中移除对旧 `figures/` 目录的路径依赖，避免悬空引用。

### 兼容性

- 保留旧子主题入口文件名，避免已有文档因 `\useinnertheme{csubeamer}` 等旧写法直接失效。
- 旧入口会提示迁移到 `\usetheme{csubeamer}`，但仍可继续加载新的 Gotham 版主题。
