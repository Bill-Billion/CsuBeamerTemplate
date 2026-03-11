# CSUBeamer

`CSUBeamer` 现已改为一套基于 `beamertheme-gotham` 的中南大学专用 Beamer 模板。

这次改造不再沿用旧版 `CsuBeamerTemplate` 的 inner/outer theme 骨架，而是直接以 Gotham 的字体、配色、页脚、进度条和分节页机制为底座，在其上叠加中南大学的视觉识别元素。

## 当前默认风格

- 主色：中南大学蓝
- 正文：亮色背景，适合答辩与课程汇报
- 标题页：定制的 CSU 签名式封面
- 分节页：定制 CSU 版 section page
- 页眉页脚：沿用 Gotham 的进度条和页脚布局

推荐入口：

```latex
\usetheme{csubeamer}
```

## 可选项

```latex
\usetheme[dark]{csubeamer}
```

- `dark`：切换为深色正文背景
- `red`：切换为红色主色变体
- `max`：使用 Gotham 原生 `splitvert` 封面
- `min`：使用 Gotham 原生简洁封面
- `zh` / `en`：切换结束页文案语言

未被 `csubeamer` 自身消费的选项会继续透传给 Gotham，因此仍然可以结合：

```latex
\gothamset{
  numbering=framenumber,
  progressbar position=foot
}
```

## 目录说明

- `beamerthemecsubeamer.sty`：新的主题入口，直接封装 Gotham
- `beamerinner/outer/color/fontthemecsubeamer.sty`：旧入口兼容包装，统一转发到新的主题入口
- `beamerthemegotham.sty` 及相关 `gotham` 文件：上游 Gotham 样式副本
- `main.tex`：新的最小示例
- `assets/csu/`：中南大学字标、校徽等视觉资源
- `Makefile`：本地编译入口

## 编译

```bash
make build
```

或直接：

```bash
latexmk -xelatex -halt-on-error -outdir=build main.tex
```

## 说明

- 默认示例使用 `ctexbeamer + fontset=fandol`，便于在常见 TeX 环境下稳定编译中文。
- 模板已经替换原有 `CsuBeamerTemplate` 的展示入口，直接以当前 `CSUBeamer/main.tex` 为示例文档。
- 视觉资源来自仓库内现有的中南大学素材；若用于正式对外场景，请自行确认授权边界。
