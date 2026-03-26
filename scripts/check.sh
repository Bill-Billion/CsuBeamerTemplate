#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT_DIR/build"
CHECK_DIR="$BUILD_DIR/check"
GENERATED_DIR="$CHECK_DIR/generated"
SNAPSHOT_DIR="$CHECK_DIR/snapshots"

PUBLIC_EXAMPLES=(main report dark custom english)
SUPPORTED_COVERS=(formal academic minimal)
SUPPORTED_COLORS=(blue red)
SUPPORTED_MODES=(light dark)
SUPPORTED_NAVS=(miniframes infolines default sidebar)
EXPERIMENTAL_NAVS=(smoothbars split shadow tree smoothtree)

LATEXMK_ARGS=(
  -silent
  -xelatex
  -halt-on-error
  -interaction=nonstopmode
  -file-line-error
)

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "缺少命令: $1" >&2
    exit 1
  fi
}

compile_public_example() {
  local name="$1"
  echo "编译公开示例: $name"
  latexmk "${LATEXMK_ARGS[@]}" -outdir="$BUILD_DIR" "$ROOT_DIR/$name.tex"
}

write_matrix_tex() {
  local target="$1"
  local cover="$2"
  local color="$3"
  local mode="$4"
  local nav="$5"

  cat >"$target" <<EOF
% !TeX program = xelatex
% 自动生成，用于回归检查。
\documentclass[aspectratio=169,fontset=fandol]{ctexbeamer}
\usetheme[$cover,$color,$mode,$nav]{csubeamer}

\title[组合检查]{CSUBeamer 组合检查}
\subtitle{$cover / $color / $mode / $nav}
\author{Bill Billion}
\institute[中南大学]{中南大学~~CSUBeamer 回归检查}
\date{2026 年 3 月 25 日}

\begin{document}

\maketitle

\begin{frame}{目录}
  \tableofcontents[hideallsubsections]
\end{frame}

\section{内容页}

\begin{frame}{核心检查}
  \begin{block}{本页用来检查}
    标题是否可见，正文块是否完整，页脚与导航是否互不遮挡。
  \end{block}

  \begin{exampleblock}{当前组合}
    $cover / $color / $mode / $nav
  \end{exampleblock}
\end{frame}

\makebottom

\end{document}
EOF
}

compile_generated_doc() {
  local kind="$1"
  local name="$2"
  local cover="$3"
  local color="$4"
  local mode="$5"
  local nav="$6"
  local dir="$GENERATED_DIR/$kind"
  local tex_path="$dir/$name.tex"

  mkdir -p "$dir"
  write_matrix_tex "$tex_path" "$cover" "$color" "$mode" "$nav"
  echo "编译检查文档: $kind/$name"
  latexmk "${LATEXMK_ARGS[@]}" -outdir="$dir" "$tex_path"
}

render_snapshots() {
  local pdf_path="$1"
  local snapshot_name="$2"
  local toc_page="$3"
  local content_page="$4"
  local page_count
  local target_dir="$SNAPSHOT_DIR/$snapshot_name"

  page_count="$(pdfinfo "$pdf_path" | awk '/Pages:/ {print $2}')"
  if [[ -z "$page_count" || "$page_count" -lt 1 ]]; then
    echo "无法读取页数: $pdf_path" >&2
    exit 1
  fi

  mkdir -p "$target_dir"
  pdftoppm -png -f 1 -l 1 "$pdf_path" "$target_dir/cover" >/dev/null
  pdftoppm -png -f "$toc_page" -l "$toc_page" "$pdf_path" "$target_dir/toc" >/dev/null
  pdftoppm -png -f "$content_page" -l "$content_page" "$pdf_path" "$target_dir/content" >/dev/null
  pdftoppm -png -f "$page_count" -l "$page_count" "$pdf_path" "$target_dir/end" >/dev/null
}

check_logs() {
  local pattern='LaTeX Error|Annotation out of page boundary|Overfull|Underfull'
  if rg -n "$pattern" "$BUILD_DIR" --glob '*.log'; then
    echo "检测到需要处理的日志告警" >&2
    exit 1
  fi
}

write_summary() {
  local summary_path="$CHECK_DIR/summary.txt"
  {
    echo "CSUBeamer 检查完成"
    echo "公开示例: ${PUBLIC_EXAMPLES[*]}"
    echo "完全支持矩阵: ${#SUPPORTED_COVERS[@]} x ${#SUPPORTED_COLORS[@]} x ${#SUPPORTED_MODES[@]} x ${#SUPPORTED_NAVS[@]}"
    echo "实验导航 smoke: ${EXPERIMENTAL_NAVS[*]}"
    echo "渲染快照目录: $SNAPSHOT_DIR"
  } >"$summary_path"
}

main() {
  require_command latexmk
  require_command pdftoppm
  require_command pdfinfo
  require_command rg

  mkdir -p "$BUILD_DIR"
  rm -rf "$CHECK_DIR"
  mkdir -p "$GENERATED_DIR" "$SNAPSHOT_DIR"

  pushd "$ROOT_DIR" >/dev/null

  for example in "${PUBLIC_EXAMPLES[@]}"; do
    compile_public_example "$example"
  done

  for cover in "${SUPPORTED_COVERS[@]}"; do
    for color in "${SUPPORTED_COLORS[@]}"; do
      for mode in "${SUPPORTED_MODES[@]}"; do
        for nav in "${SUPPORTED_NAVS[@]}"; do
          compile_generated_doc "supported" "$cover-$color-$mode-$nav" "$cover" "$color" "$mode" "$nav"
        done
      done
    done
  done

  for nav in "${EXPERIMENTAL_NAVS[@]}"; do
    compile_generated_doc "experimental" "smoke-$nav" "formal" "blue" "light" "$nav"
  done

  check_logs

  for example in "${PUBLIC_EXAMPLES[@]}"; do
    render_snapshots "$BUILD_DIR/$example.pdf" "examples/$example" 2 4
  done

  while IFS= read -r pdf_path; do
    base_name="$(basename "$pdf_path" .pdf)"
    render_snapshots "$pdf_path" "supported/$base_name" 2 3
  done < <(find "$GENERATED_DIR/supported" -name '*.pdf' | sort)

  while IFS= read -r pdf_path; do
    base_name="$(basename "$pdf_path" .pdf)"
    render_snapshots "$pdf_path" "experimental/$base_name" 2 3
  done < <(find "$GENERATED_DIR/experimental" -name '*.pdf' | sort)

  write_summary

  popd >/dev/null

  echo "检查通过。结果已写入 $CHECK_DIR"
}

main "$@"
