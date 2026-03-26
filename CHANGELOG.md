# 更新日志

本文档记录 `CSUBeamer` 的主要变更。`2026-03-25` 起，公开发布线按稳定化版本重新编号，因此 `v1.1.0` 晚于下面保留的内部重构记录。

## [1.1.0] - 2026-03-25

这一版的目标不是换一套视觉语言，而是把现有模板收口成一个更稳定、对新用户更友好的公开版本。

| 模块 | 变更 | 影响 |
| :--- | :--- | :--- |
| 默认体验 | 修复 `formal` 结束页浅色文字问题，重排页脚安全区，修正 `sidebar` 下封面与结束页的整页渲染路径。 | 默认路线不再出现蓝底蓝字、越界热区和半幅封面。 |
| 深浅色语义 | 把 `dark` 从“深色导航条”改成完整页面模式，统一正文背景、标题、Block、目录和页脚语义色。 | 深色示例和深色组合的视觉语义终于一致。 |
| custom 入口 | `custom` 不再是空实现，补齐标题页、结束页和分节页骨架，并修掉 `sidebar` 下的版式告警。 | 用户可以直接从 `custom` 起步，再用原生模板接口继续覆盖。 |
| 视觉资源 | Logo 相关命令保持原名，底层资源解析改成 PDF 优先、PNG 回退。 | 支持矢量资源时得到更干净的渲染，同时不破坏旧仓库资源。 |
| 示例与文档 | 重写 `main.tex`、`report.tex`，新增 `dark.tex`、`custom.tex`、`english.tex`，README 改成最短上手路径和支持等级矩阵。 | 新用户能更快找到稳定入口，也能看清哪些组合属于实验支持。 |
| 构建与回归 | 构建出口固定到 `build/`，新增 `scripts/check.sh`，覆盖公开示例、完全支持矩阵、日志扫描和关键页快照导出。 | 仓库从“能编译”升级到“可重复检查”。 |

## [5.0.0] - 2026-03-11

### 重大变更

完全重写 CSUBeamer，不再依赖 Gotham 主题，改为基于标准 Beamer 四层架构的独立实现。设计参考 SJTUBeamer 的架构理念，结合中南大学官方 VI 标准。

### 新增

- `csuvi.sty`：中南大学 VI 视觉识别库，定义官方色彩 (CSU Blue RGB(24,98,153))、Logo 命令 (`\csubadge`、`\csuwordmark` 等)。
- `csucover.sty`：封面模板库，使用 TikZ + `current page` 绝对定位，提供 formal/academic/minimal/custom 四种风格的标题页、结束页和节页。
- 6 维选项系统：封面风格、色彩方案 (blue/red)、明暗模式 (light/dark)、语言 (zh/en)、导航栏 (9 种)、Logo 位置 (topright/bottomright)。
- `report.tex`：学术报告模板示例（含 TikZ 架构图、pgfplots 图表、对比表格等）。
- 内置功能组件：`\highlight`、`\paragraph`、`stampblock`、`codeblock`、`bibliolist`、pgfplots 自动主题化。
- `figures/`：README 展示图片。

### 变更

- 重写 `beamerthemecsubeamer.sty`：从 Gotham 封装改为独立的选项分派入口。
- 重写 `beamercolorthemecsubeamer.sty`：基于 CSU 官方 VI 的语义色映射 + light/dark 调色板切换。
- 重写 `beamerfontthemecsubeamer.sty`：professionalfonts 配置。
- 重写 `beamerinnerthemecsubeamer.sty`：封面分派、列表、Block、目录、代码块等完整内部主题。
- 重写 `beamerouterthemecsubeamer.sty`：9 种导航栏支持、frametitle Logo、页脚页码。
- 重写 `main.tex`：全面展示模板功能的示例文档。
- 更新 `README.md`：全新文档，参照 SJTUBeamer 风格。
- 更新 `.gitignore`：排除 LaTeX 编译产物。

### 移除

- 移除 Gotham 主题依赖及其全部文件 (`beamerthemegotham.sty` 等)。
- 移除旧版兼容包装层。

### 兼容性

- 保留 `maxplus`/`max`/`min`/`my` 作为封面风格别名。
- 支持 `ctexbeamer`（中文）和 `beamer`（英文）文档类。

---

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

- 移除不再被新主题使用的旧遗留资源与示例内容。

### 兼容性

- 保留旧子主题入口文件名，避免已有文档因 `\useinnertheme{csubeamer}` 等旧写法直接失效。
