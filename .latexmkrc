# ============================================================================
# latexmk 配置文件（支持命令行直接执行 latexmk 及 Overleaf 自动选用 XeLaTeX）
# ============================================================================
# 禁用对未安装 OpenType 系统字体的 METAFONT (mktextfm) 回退，加快跨平台字体探测并避免生成 missfont.log
$ENV{'MKTEXTFM'} = '0';
$ENV{'MKTEXMF'}  = '0';

@default_files = ('sztuthesis_main.tex');

# 5 = 使用 xelatex 生成 xdv 再由 xdvipdfmx 生成 pdf
$pdf_mode = 5;
$dvi_mode = 0;
$postscript_mode = 0;

$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error %O %S';
$xdvipdfmx = 'xdvipdfmx -E -o %D %O %S';
$bibtex_use = 2;

$clean_ext = 'aux bbl blg fls fdb_latexmk log out toc lof lot loa idx ind ilg synctex.gz synctex(busy) xdv nav snm vrb thm run.xml bcf hd';
