# CSUBeamer

`CSUBeamer` 是一套独立命名的中南大学 Beamer 主题包。

这个目录已经可以单独使用，不再依赖其他主题名作为底座。入口方式为：

```latex
\usetheme{csubeamer}
```

## 目录结构

- `beamerthemecsubeamer.sty`：独立主题文件
- `main.tex`：示例文档
- `assets/csu/`：官方校徽、字标、校训资源
- `Makefile`：本地编译入口

## 编译

```bash
make build
```

或者直接：

```bash
latexmk -xelatex -outdir=build main.tex
```

## 当前设计特征

- 深蓝加浅灰蓝的正式学术风格
- 独立封面、分节页、正文页眉页脚和结束页
- 自带 `codeblock` 代码块环境
- 示例文档默认使用 `fontset=fandol`，在当前机器上更稳妥

## 资源说明

- `assets/csu/` 中的校徽、校名字标和校训图像来自中南大学官方视觉资源。
- 将模板用于正式对外场景前，请自行确认相应视觉资源的使用边界与授权要求。

## 后续可扩展方向

- 学院级二级标识切换
- 答辩版与课程展示版
- 英文封面与深色变体
