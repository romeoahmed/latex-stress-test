# ================================================================
#  .latexmkrc — Latexmk 构建配置
#  用法：latexmk main.tex
# ================================================================

$pdf_mode  = 4;                # 4 = lualatex
$lualatex  = 'lualatex -synctex=1 -interaction=nonstopmode '
           . '-file-line-error -shell-escape %O %S';
$out_dir   = 'output';
$aux_dir   = 'build';
$biber     = 'biber --input-directory=build %O %S';
