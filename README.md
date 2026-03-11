# CSUBeamer

[![GitHub](https://img.shields.io/github/license/Bill-Billion/CsuBeamerTemplate)](LICENSE.txt)
[![XeLaTeX](https://img.shields.io/badge/compiler-XeLaTeX-blue)](https://www.tug.org/xetex/)

CSUBeamer 是中南大学的 Beamer 演示文稿模板。基于中南大学官方视觉识别标准 (VI) 设计，采用标准 Beamer 四层主题架构，提供 **formal / academic / minimal** 三种封面风格、**blue / red** 双色系、**light / dark** 明暗模式，以及 9 种导航栏样式。

本仓库包含 CSUBeamer 主题宏包和两个示例文档（`main.tex` 通用示例、`report.tex` 学术报告模板）。

## 展示

<p align="center">
  <img src="figures/cover-formal.png" width="80%" alt="CSUBeamer Formal 封面"/>
</p>

<p align="center">
  <img src="figures/content-sample.png" width="80%" alt="CSUBeamer 内容页"/>
</p>

<p align="center">
  <img src="figures/bottom-formal.png" width="80%" alt="CSUBeamer 结束页"/>
</p>

## 快速上手

编辑 `main.tex` 即可开始使用。下面是一个最小示例：

<details>
<summary>点击展开代码片段</summary>

```latex
% !TeX program = xelatex
\documentclass[aspectratio=169,fontset=fandol]{ctexbeamer}
% 纯英文幻灯片可改用 beamer 文档类

\usetheme[formal]{csubeamer}
% 可选组合：
%   formal / academic / minimal  — 封面风格
%   blue / red                   — 主色调
%   light / dark                 — 明暗模式

\title{报告标题}
\subtitle{副标题}
\author{姓名}
\institute{中南大学~~学院名}
\date{\today}

\begin{document}

\maketitle

\section{第一节}
\begin{frame}{帧标题}
  正文内容
\end{frame}

\makebottom

\end{document}
```

</details>

## 使用方法

### 模板下载与编译

**在线平台 (Overleaf / TeXPage)**

1. 下载本仓库压缩包（页面右上角 Code → Download Zip），上传至在线平台。
2. 设置编译器为 **XeLaTeX**。
3. 如遇字体问题，可在 `\documentclass` 选项中添加 `fontset=ubuntu`。

**本地使用**

1. 安装 TeX Live 或 MiKTeX。
2. 克隆仓库：

   ```bash
   git clone https://github.com/Bill-Billion/CsuBeamerTemplate.git
   ```

3. 编译：

   ```bash
   make build          # 编译 main.tex
   make report         # 编译 report.tex
   ```

   或直接使用 `latexmk`：

   ```bash
   latexmk -xelatex main.tex
   ```

## 选项说明

| 选项类别 | 取值 | 说明 |
| :------- | :--- | :--- |
| 封面风格 | `formal` / `academic` / `minimal` / `custom` | 默认 `formal`，分别对应正式答辩、学术报告、日常汇报、自定义 |
| 色彩方案 | `blue` / `red` | 默认 `blue`，中南蓝 RGB(24,98,153) |
| 明暗模式 | `light` / `dark` | 默认 `light` |
| 语言 | `zh` / `en` | 自动检测（`ctexbeamer` → 中文，`beamer` → 英文） |
| 导航栏 | `miniframes` / `infolines` / `sidebar` / `default` / `smoothbars` / `split` / `shadow` / `tree` / `smoothtree` | 默认 `miniframes` |
| Logo 位置 | `topright` / `bottomright` | 默认 `topright` |

使用逗号分隔即可组合多个选项：

```latex
\usetheme[formal,blue,light]{csubeamer}
\usetheme[academic,red,dark]{csubeamer}
\usetheme[minimal,blue,infolines]{csubeamer}
```

## 架构设计

CSUBeamer 遵循标准 Beamer 四层主题架构：

```
beamerthemecsubeamer.sty          主入口（选项分派）
  ├─ beamercolorthemecsubeamer.sty  颜色主题（语义色 + 明暗切换）
  ├─ beamerfontthemecsubeamer.sty   字体主题
  ├─ beamerinnerthemecsubeamer.sty  内部主题（封面、列表、Block、代码块）
  └─ beamerouterthemecsubeamer.sty  外部主题（导航栏、标题栏、页脚）

csuvi.sty                         VI 视觉识别库（颜色、Logo 命令）
csucover.sty                      封面模板库（3+1 种风格的标题/结束/节页）
```

## 目录说明

| 文件 / 目录 | 说明 |
| :---------- | :--- |
| `beamerthemecsubeamer.sty` | 主题入口，6 维选项系统 |
| `beamercolorthemecsubeamer.sty` | 颜色主题，blue/red 双色系 + light/dark |
| `beamerfontthemecsubeamer.sty` | 字体主题 |
| `beamerinnerthemecsubeamer.sty` | 内部主题：封面分派、列表、Block、目录、代码块、stampblock |
| `beamerouterthemecsubeamer.sty` | 外部主题：9 种导航栏、frametitle、页脚 |
| `csuvi.sty` | 中南大学 VI 库：颜色定义、`\csubadge`、`\csuwordmark` 等 Logo 命令 |
| `csucover.sty` | 封面模板库：formal/academic/minimal/custom × 标题页/结束页/节页 |
| `assets/csu/` | 中南大学视觉资源（校徽、文字标、校训等 PNG） |
| `main.tex` | 通用示例文档 |
| `report.tex` | 学术报告模板 |
| `figures/` | README 展示图片 |

## 内置功能组件

- **高亮**：`\highlight{文本}` / `\highlight[颜色]{文本}`
- **标签段落**：`\paragraph{标签}` 后续正文
- **编号块**：`\begin{stampblock}{标题} ... \end{stampblock}`
- **装饰框**：`\begin{stampbox} ... \end{stampbox}`
- **代码块**：`\begin{codeblock}[language=python]{标题} ... \end{codeblock}`
- **代码文件导入**：`\codeblockinput[language=c]{标题}{file.c}`
- **行高亮**：`\highlightline` （在代码块中使用）
- **参考文献**：`\begin{bibliolist}{99} \articleitem / \bookitem / \onlineitem \end{bibliolist}`
- **pgfplots 集成**：自动主题化坐标轴、cycle list

## 兼容性

- 支持 `maxplus` / `max` / `min` / `my` 作为封面风格的别名，对应 `formal` / `academic` / `minimal` / `custom`。
- 支持 `ctexbeamer`（中文）和 `beamer`（英文）文档类。
- 推荐使用 XeLaTeX 编译，默认 `fontset=fandol` 适用于大多数 TeX 发行版。

## 许可证

- CSUBeamer 宏包使用 [Apache License 2.0](LICENSE.txt)。
- 示例文档使用 CC-BY-SA 4.0 许可。
- `assets/csu/` 目录中的校徽、校名等视觉资源由中南大学持有版权。校属各单位及个人以经营为目的使用视觉形象识别系统，须向学校申请使用许可。
