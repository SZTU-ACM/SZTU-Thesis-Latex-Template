%% ============================================================================
%% SZTUthesis.cls — 深圳技术大学本科毕业论文（设计）LaTeX 模板文档类
%% ----------------------------------------------------------------------------
%% 规范依据：《深圳技术大学本科生毕业论文（设计）撰写规范及要求》（教务部）
%% 设计原则：严格遵循学校明文规范；规范未作限定处，按学术出版审美与工程实践优化。
%% 开源协议：MIT License (Copyright (c) 2021-2026 SZTU-ACM)
%% ============================================================================

\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{SZTUthesis}[2026/12/01 2026.12.001 Shenzhen Technology University Undergraduate Thesis Class]

\ProcessOptions\relax

%% ----------------------------------------------------------------------------
%% 1. 引擎检查与基类加载
%% ----------------------------------------------------------------------------
\RequirePackage{iftex}
\RequireXeTeX

\LoadClass[a4paper,12pt]{article}
\RequirePackage[zihao=-4,UTF8,fontset=none]{ctex}

%% ----------------------------------------------------------------------------
%% 2. 核心宏包加载（严格控制加载顺序，hyperref 与 bookmark 置于末尾）
%% ----------------------------------------------------------------------------
\RequirePackage{etoolbox}
\RequirePackage{pgfkeys}
\RequirePackage{xstring}
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{indentfirst}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{longtable}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{bigstrut}
\RequirePackage{bigdelim}
\RequirePackage{float}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{enumitem}
\RequirePackage[normalem]{ulem}
\RequirePackage{xeCJKfntef}
\RequirePackage{varwidth}
\RequirePackage{cprotect}
\RequirePackage{listings}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{amsfonts}
\RequirePackage{amsthm}
\RequirePackage{bm}
\RequirePackage{algorithm}
\RequirePackage{algpseudocode}
\RequirePackage{chngcntr}
\RequirePackage{lastpage}
\RequirePackage{gbt7714}
\RequirePackage{xurl}
\RequirePackage{hyperref}
\RequirePackage{bookmark}

%% ----------------------------------------------------------------------------
%% 3. 跨平台字体配置（Windows 规范字体优先 → macOS 系统字体 → Linux / TeX Live 回退）
%% ----------------------------------------------------------------------------
\newcommand{\sztu@select@cjkfont}[5]{%
  % #1: macro to store font name, #2..#5: priority candidates
  \IfFontExistsTF{#2}{\def#1{#2}}{%
    \IfFontExistsTF{#3}{\def#1{#3}}{%
      \IfFontExistsTF{#4}{\def#1{#4}}{\def#1{#5}}%
    }%
  }%
}

\sztu@select@cjkfont{\sztu@font@song}{SimSun}{Songti SC}{STSong}{FandolSong-Regular.otf}
\sztu@select@cjkfont{\sztu@font@hei}{SimHei}{Heiti SC}{STHeiti}{FandolHei-Regular.otf}
\sztu@select@cjkfont{\sztu@font@kai}{KaiTi}{Kaiti SC}{STKaiti}{FandolKai-Regular.otf}
\sztu@select@cjkfont{\sztu@font@fang}{FangSong}{STFangsong}{FangSong_GB2312}{FandolFang-Regular.otf}

% 设置全局 CJK 字体族（配置粗体与楷体斜体映射）
\ifdefstring{\sztu@font@song}{FandolSong-Regular.otf}{%
  \setCJKmainfont{FandolSong-Regular.otf}[
    BoldFont   = FandolSong-Bold.otf,
    ItalicFont = \sztu@font@kai
  ]
  \let\songti\relax
  \newCJKfontfamily[song]\songti{FandolSong-Regular.otf}[BoldFont=FandolSong-Bold.otf]
}{%
  \setCJKmainfont{\sztu@font@song}[
    AutoFakeBold = 2.2,
    ItalicFont   = \sztu@font@kai
  ]
  \let\songti\relax
  \newCJKfontfamily[song]\songti{\sztu@font@song}[AutoFakeBold=2.2]
}

\ifdefstring{\sztu@font@hei}{FandolHei-Regular.otf}{%
  \setCJKsansfont{FandolHei-Regular.otf}[BoldFont=FandolHei-Bold.otf]
  \let\heiti\relax
  \newCJKfontfamily[hei]\heiti{FandolHei-Regular.otf}[BoldFont=FandolHei-Bold.otf]
}{%
  \setCJKsansfont{\sztu@font@hei}[AutoFakeBold=2.2]
  \let\heiti\relax
  \newCJKfontfamily[hei]\heiti{\sztu@font@hei}[AutoFakeBold=2.2]
}

\setCJKmonofont{\sztu@font@fang}[AutoFakeBold=2.2]

\let\kaishu\relax
\newCJKfontfamily[kai]\kaishu{\sztu@font@kai}[AutoFakeBold=2.2]

\let\fangsong\relax
\newCJKfontfamily[fang]\fangsong{\sztu@font@fang}[AutoFakeBold=2.2]

% 华文中宋（《撰写规范》要求主体部分主标题使用二号华文中宋加粗）
\let\huawenzhongsong\relax
\IfFileExists{fonts/STZhongsong.ttf}{%
  \newCJKfontfamily[hwzs]\huawenzhongsong{STZhongsong.ttf}[Path=fonts/,AutoFakeBold=2.2]
}{%
  \IfFileExists{STZhongsong.ttf}{%
    \newCJKfontfamily[hwzs]\huawenzhongsong{STZhongsong.ttf}[AutoFakeBold=2.2]
  }{%
    \IfFontExistsTF{STZhongsong}{%
      \newCJKfontfamily[hwzs]\huawenzhongsong{STZhongsong}[AutoFakeBold=2.2]
    }{%
      \let\huawenzhongsong\songti
    }%
  }%
}

% 兼容历史版本字体命令
\let\huawenxingkai\kaishu
\let\huawenxinwei\songti

% 西文字体配置（优先 Times New Roman / Arial / Courier New，缺失时回退至 TeX Gyre）
\IfFontExistsTF{Times New Roman}{%
  \setmainfont{Times New Roman}
}{%
  \IfFontExistsTF{TeX Gyre Termes}{\setmainfont{TeX Gyre Termes}}{}
}
\IfFontExistsTF{Arial}{%
  \setsansfont{Arial}
}{%
  \IfFontExistsTF{TeX Gyre Heros}{\setsansfont{TeX Gyre Heros}}{}
}
\IfFontExistsTF{Courier New}{%
  \setmonofont{Courier New}
}{%
  \IfFontExistsTF{TeX Gyre Cursor}{\setmonofont{TeX Gyre Cursor}}{}
}

\ClassInfo{SZTUthesis}{Resolved CJK fonts: song=\sztu@font@song, hei=\sztu@font@hei, kai=\sztu@font@kai, fang=\sztu@font@fang}

%% ----------------------------------------------------------------------------
%% 4. 页面几何与全局段落版式
%% ----------------------------------------------------------------------------
%% A4 纸张，上下页边距 25.4mm（1 英寸），左右页边距 31.7mm（1.25 英寸）
\geometry{
  a4paper,
  top        = 25.4mm,
  bottom     = 25.4mm,
  left       = 31.7mm,
  right      = 31.7mm,
  headheight = 15pt,
  headsep    = 10.4mm,
  footskip   = 10.4mm
}

%% 正文默认：小四号（12bp）宋体，1.5 倍行距，段前段后约 0.5 行，首行缩进 2 字符，两端对齐
\linespread{1.5}
\setlength{\parindent}{2\ccwd}
\setlength{\parskip}{0.45\baselineskip plus 0.1\baselineskip minus 0.05\baselineskip}
\setlength{\emergencystretch}{2.5em}
\setlength{\arrayrulewidth}{0.6pt}

%% 公式上下间距微调，避免段距叠加后过于松散
\AtBeginDocument{%
  \setlength{\abovedisplayskip}{0.5\baselineskip plus 2pt minus 2pt}%
  \setlength{\belowdisplayskip}{0.5\baselineskip plus 2pt minus 2pt}%
  \setlength{\abovedisplayshortskip}{0.25\baselineskip plus 2pt}%
  \setlength{\belowdisplayshortskip}{0.4\baselineskip plus 2pt minus 2pt}%
}

%% ----------------------------------------------------------------------------
%% 5. 论文元数据与版式配置接口（\sztusetup 及传统命令兼容层）
%% ----------------------------------------------------------------------------
\newif\ifblindreview
\blindreviewfalse
\newif\ifsztu@chapterbreak
\sztu@chapterbreaktrue
\newif\ifsztu@colorlinks
\sztu@colorlinksfalse

\def\@titlecn{}
\def\@subtitlecn{}
\def\@titleen{}
\def\@subtitleen{}
\def\@author{}
\def\@studentid{}
\def\@department{}
\def\@priormajor{}
\def\@minormajor{}
\def\@interestmajor{}
\def\@supervisor{}
\def\@supervisortitle{}
\def\@subsupervisor{}
\def\@thesisdate{}
\def\@keywordscn{}
\def\@keywordsen{}
\def\@categorycn{}
\def\@categoryen{}
\def\@clcnumber{}
\def\@schoolcode{14655}
\def\@udc{}
\def\@academiccategory{}

\def\sztu@coverfields{author,department,major,student-id,supervisor,supervisor-title,date}
\def\sztu@bibheading{bracket}
\def\sztu@pagestyle{total}

\pgfkeys{
  /sztu/.is family, /sztu,
  title-cn/.store in         = \@titlecn,
  subtitle-cn/.store in      = \@subtitlecn,
  title-en/.store in         = \@titleen,
  subtitle-en/.store in      = \@subtitleen,
  author/.code               = {\gdef\@author{#1}},
  student-id/.store in       = \@studentid,
  department/.store in       = \@department,
  major/.store in            = \@priormajor,
  supervisor/.store in       = \@supervisor,
  supervisor-title/.store in = \@supervisortitle,
  sub-supervisor/.store in   = \@subsupervisor,
  date/.store in             = \@thesisdate,
  keywords-cn/.store in      = \@keywordscn,
  keywords-en/.store in      = \@keywordsen,
  clc/.store in              = \@clcnumber,
  school-code/.store in      = \@schoolcode,
  udc/.store in              = \@udc,
  academic-category/.store in= \@academiccategory,
  cover-fields/.store in     = \sztu@coverfields,
  cover-style/.is choice,
  cover-style/default/.code  = {\def\sztu@coverfields{author,department,major,student-id,supervisor,supervisor-title,date}},
  cover-style/hse/.code      = {\def\sztu@coverfields{author,student-id,major,department,supervisor,supervisor-title,date}},
  bib-heading/.is choice,
  bib-heading/bracket/.code  = {\def\sztu@bibheading{bracket}},
  bib-heading/section/.code  = {\def\sztu@bibheading{section}},
  page-style/.is choice,
  page-style/total/.code     = {\def\sztu@pagestyle{total}},
  page-style/page/.code      = {\def\sztu@pagestyle{page}},
  page-style/plain/.code     = {\def\sztu@pagestyle{plain}},
  chapter-break/.is if       = sztu@chapterbreak,
  color-links/.is choice,
  color-links/true/.code     = {%
    \sztu@colorlinkstrue
    \hypersetup{
      linkcolor   = blue!65!black,
      citecolor   = green!45!black,
      urlcolor    = blue!65!black,
      anchorcolor = black,
      filecolor   = blue!65!black
    }%
  },
  color-links/false/.code    = {%
    \sztu@colorlinksfalse
    \hypersetup{
      linkcolor   = black,
      citecolor   = black,
      urlcolor    = black,
      anchorcolor = black,
      filecolor   = black
    }%
  },
  color-links/.default       = true,
  blind-review/.is if        = blindreview,
}

\ExplSyntaxOn
\tl_new:N \l_sztu_setup_keys_tl
\cs_new_protected:Npn \sztu_apply_keys:n #1
  {
    \pgfkeys { /sztu , #1 }
  }
\cs_generate_variant:Nn \sztu_apply_keys:n { V }
\NewDocumentCommand{\sztusetup}{+m}
  {
    \tl_set:Nn \l_sztu_setup_keys_tl {#1}
    \tl_replace_all:Nnn \l_sztu_setup_keys_tl { \par } { }
    \sztu_apply_keys:V \l_sztu_setup_keys_tl
  }
\ExplSyntaxOff

%% 传统设置命令（完整保留向下兼容性）
\newcommand*{\titlecn}[1]{\gdef\@titlecn{#1}}
\newcommand*{\subtitlecn}[1]{\gdef\@subtitlecn{#1}}
\newcommand*{\titleen}[1]{\gdef\@titleen{#1}}
\newcommand*{\subtitleen}[1]{\gdef\@subtitleen{#1}}
\newcommand*{\priormajor}[1]{\gdef\@priormajor{#1}}
\newcommand*{\minormajor}[1]{\gdef\@minormajor{#1}}
\newcommand*{\interestmajor}[1]{\gdef\@interestmajor{#1}}
\newcommand*{\department}[1]{\gdef\@department{#1}}
\newcommand*{\supervisor}[1]{\gdef\@supervisor{#1}}
\newcommand*{\supervisortitle}[1]{\gdef\@supervisortitle{#1}}
\newcommand*{\subsupervisor}[1]{\gdef\@subsupervisor{#1}}
\newcommand*{\studentid}[1]{\gdef\@studentid{#1}}
\newcommand*{\clcnumber}[1]{\gdef\@clcnumber{#1}}
\newcommand*{\schoolcode}[1]{\gdef\@schoolcode{#1}}
\newcommand*{\udc}[1]{\gdef\@udc{#1}}
\newcommand*{\academiccategory}[1]{\gdef\@academiccategory{#1}}
\newcommand*{\keywordscn}[1]{\gdef\@keywordscn{#1}}
\newcommand*{\keywordsen}[1]{\gdef\@keywordsen{#1}}
\newcommand*{\categorycn}[1]{\gdef\@categorycn{#1}}
\newcommand*{\categoryen}[1]{\gdef\@categoryen{#1}}
\newcommand*{\coverstyle}[1]{\sztusetup{cover-style=#1}}

\def\sztu@date@year{}
\def\sztu@date@month{}
\def\sztu@date@day{}
\pgfkeys{
  /thesisdate/pgf/.cd,
  year/.store in  = \sztu@date@year,
  month/.store in = \sztu@date@month,
  day/.store in   = \sztu@date@day
}
\newcommand{\thesisdate}[1]{%
  \pgfkeys{/thesisdate/pgf/.cd,#1}%
  \gdef\@thesisdate{\sztu@date@year 年\sztu@date@month 月\sztu@date@day 日}%
}

%% 去除换行符的单行标题（用于页眉、诚信声明、PDF 元数据）
\ExplSyntaxOn
\tl_new:N \l_sztu_clean_title_tl
\cs_new_protected:Npn \sztu@set@clean@title #1#2
  {
    \tl_set:NV \l_sztu_clean_title_tl #2
    \tl_replace_all:Nnn \l_sztu_clean_title_tl { \\ } { }
    \tl_trim_spaces:N \l_sztu_clean_title_tl
    \tl_gset_eq:NN #1 \l_sztu_clean_title_tl
  }
\tl_new:N \g_sztu_titlecn_single_tl
\tl_new:N \g_sztu_titleen_single_tl
\newcommand*{\titlecnSingleLine}{%
  \sztu@set@clean@title \g_sztu_titlecn_single_tl \@titlecn
  \tl_use:N \g_sztu_titlecn_single_tl
}
\newcommand*{\titleenSingleLine}{%
  \sztu@set@clean@title \g_sztu_titleen_single_tl \@titleen
  \tl_use:N \g_sztu_titleen_single_tl
}
\ExplSyntaxOff

%% 超链接与 PDF 书签配置
\hypersetup{
  colorlinks        = true,
  linkcolor         = black,
  citecolor         = black,
  urlcolor          = black,
  anchorcolor       = black,
  filecolor         = black,
  bookmarksnumbered = true,
  bookmarksopen     = true,
  pdfstartview      = FitH
}

%% ----------------------------------------------------------------------------
%% 6. 页眉与页脚样式
%% ----------------------------------------------------------------------------
\newcommand{\sztu@headerdash}{\hspace{0.18em}\rule[0.52ex]{1.5em}{0.5pt}\hspace{0.18em}}
\newsavebox{\sztu@header@box}
\newcommand{\sztu@fit@header}[1]{%
  \sbox{\sztu@header@box}{#1}%
  \ifdim\wd\sztu@header@box>\textwidth
    \resizebox{\textwidth}{\height}{\usebox{\sztu@header@box}}%
  \else
    \usebox{\sztu@header@box}%
  \fi
}

\fancypagestyle{sztu@abstract}{%
  \fancyhf{}%
  \fancyhead[C]{\sztu@fit@header{\songti\zihao{-5} 深圳技术大学本科毕业论文（设计）\sztu@headerdash\titlecnSingleLine}}%
  \fancyfoot[C]{\zihao{-5}\thepage}%
  \renewcommand{\headrulewidth}{0.6pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{sztu@main}{%
  \fancyhf{}%
  \fancyhead[C]{\sztu@fit@header{\songti\zihao{-5} 深圳技术大学本科毕业论文（设计）\sztu@headerdash\titlecnSingleLine}}%
  \fancyfoot[C]{%
    \zihao{-5}%
    \ifdefstring{\sztu@pagestyle}{plain}{\thepage}{%
      \ifdefstring{\sztu@pagestyle}{page}{第~\thepage~页}{%
        第~\thepage~页，共~\pageref*{LastPage}~页%
      }%
    }%
  }%
  \renewcommand{\headrulewidth}{0.6pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

% 兼容旧接口
\newcommand{\setheader}{\pagestyle{sztu@main}}
\newcommand{\setabstractfooter}{%
  \pagestyle{sztu@abstract}%
  \pagenumbering{Roman}%
}
\newcommand{\setfooter}{%
  \pagestyle{sztu@main}%
  \pagenumbering{arabic}%
}

%% ----------------------------------------------------------------------------
%% 7. 前置部分：封面、诚信声明、目录
%% ----------------------------------------------------------------------------
\ExplSyntaxOn

\seq_new:N \l_sztu_title_lines_seq
\tl_new:N \l_sztu_title_rows_tl
\tl_new:N \l_sztu_cover_rows_tl
\dim_new:N \l_sztu_title_max_dim
\dim_new:N \l_sztu_title_tmp_dim
\hbox_set:Nn \l_tmpa_box { }

\cs_generate_variant:Nn \seq_set_split:Nnn { NnV }

\box_new:N \l_sztu_fit_box

\cs_new_protected:Npn \sztu_uline_box:nnn #1#2#3
  {
    \leavevmode
    \rlap{\rule[-0.42em]{#1}{0.6pt}}%
    \hbox_set:Nn \l_sztu_fit_box { #2 #3 }
    \dim_compare:nNnTF { \box_wd:N \l_sztu_fit_box } > { #1 - 0.5em }
      {
        \makebox[#1][c]{\resizebox{\dim_eval:n {#1 - 0.5em}}{\height}{\box_use:N \l_sztu_fit_box}}%
      }
      {
        \makebox[#1][c]{\box_use:N \l_sztu_fit_box}%
      }
  }

\cs_new_protected:Npn \sztu_title_line_row:n #1
  {
    \rule[-0.65em]{0pt}{2.35em}\sztu_uline_box:nnn {\l_sztu_title_max_dim} {\zihao{2}\bfseries\kaishu} {#1} \\
  }

\cs_new_protected:Npn \sztu_render_cover_title:
  {
    \tl_set:NV \l_tmpa_tl \@titlecn
    \tl_if_in:NnTF \l_tmpa_tl { \\ }
      {
        \seq_set_split:NnV \l_sztu_title_lines_seq { \\ } \l_tmpa_tl
        \dim_zero:N \l_sztu_title_max_dim
        \tl_clear:N \l_sztu_title_rows_tl
        \seq_map_inline:Nn \l_sztu_title_lines_seq
          {
            \hbox_set:Nn \l_tmpa_box { \zihao{2}\bfseries\kaishu ##1 }
            \dim_set:Nn \l_sztu_title_tmp_dim { \box_wd:N \l_tmpa_box + 0.8em }
            \dim_compare:nNnT { \l_sztu_title_tmp_dim } > { \l_sztu_title_max_dim }
              { \dim_set_eq:NN \l_sztu_title_max_dim \l_sztu_title_tmp_dim }
            \tl_put_right:Nn \l_sztu_title_rows_tl { \sztu_title_line_row:n {##1} }
          }
        \dim_compare:nNnT { \l_sztu_title_max_dim } < { 14em }
          { \dim_set:Nn \l_sztu_title_max_dim { 14em } }
        \dim_compare:nNnT { \l_sztu_title_max_dim } > { 0.86\textwidth }
          { \dim_set:Nn \l_sztu_title_max_dim { 0.86\textwidth } }
        \begin{tabular}[t]{@{}l@{}c@{}}
          {\rule[-0.65em]{0pt}{2.35em}\zihao{3}\bfseries\heiti 题目：} &
          \begin{tabular}[t]{@{}c@{}}
            \tl_use:N \l_sztu_title_rows_tl
          \end{tabular}
        \end{tabular}
      }
      {
        \hbox_set:Nn \l_tmpa_box { \zihao{2}\bfseries\kaishu \@titlecn }
        \dim_set:Nn \l_sztu_title_max_dim { \box_wd:N \l_tmpa_box + 1.5em }
        \dim_compare:nNnTF { \l_sztu_title_max_dim } > { 0.86\textwidth }
          {
            \begin{tabular}[t]{@{}l@{}c@{}}
              {\zihao{3}\bfseries\heiti 题目：} &
              \parbox[t]{0.80\textwidth}{%
                \centering\emergencystretch=2em\linespread{1.55}\selectfont
                \zihao{2}\bfseries\kaishu\CJKunderline[thickness=0.6pt,depth=0.38em]{\@titlecn}\par
              }
            \end{tabular}
          }
          {
            \dim_compare:nNnT { \l_sztu_title_max_dim } < { 14em }
              { \dim_set:Nn \l_sztu_title_max_dim { 14em } }
            \begin{tabular}[t]{@{}l@{}c@{}}
              {\rule[-0.55em]{0pt}{2.05em}\zihao{3}\bfseries\heiti 题目：} &
              \sztu_uline_box:nnn {\l_sztu_title_max_dim} {\zihao{2}\bfseries\kaishu} {\@titlecn}
            \end{tabular}
          }
      }
  }

\cs_new_protected:Npn \sztu_cover_row:nn #1#2
  {
    \rule[-0.6em]{0pt}{2.25em}{\zihao{3}\heiti\makebox[4.2em][s]{#1}} &
    \sztu_uline_box:nnn {15.5em} {\zihao{3}\bfseries\kaishu} {#2} \\
  }

\cs_new_protected:Npn \sztu_render_cover_field:n #1
  {
    \str_case:nnF {#1}
      {
        {author}           { \sztu_cover_row:nn {姓名}     { \ifblindreview \mbox{} \else \@author \fi } }
        {department}       { \sztu_cover_row:nn {学院}     { \@department } }
        {major}            { \sztu_cover_row:nn {专业}     { \@priormajor } }
        {student-id}       { \sztu_cover_row:nn {学号}     { \ifblindreview \mbox{} \else \@studentid \fi } }
        {studentid}        { \sztu_cover_row:nn {学号}     { \ifblindreview \mbox{} \else \@studentid \fi } }
        {supervisor}       { \sztu_cover_row:nn {指导教师} { \ifblindreview \mbox{} \else \@supervisor \fi } }
        {supervisor-title} { \sztu_cover_row:nn {职称}     { \ifblindreview \mbox{} \else \@supervisortitle \fi } }
        {supervisortitle}  { \sztu_cover_row:nn {职称}     { \ifblindreview \mbox{} \else \@supervisortitle \fi } }
        {sub-supervisor}   { \sztu_cover_row:nn {副指导教师}{ \ifblindreview \mbox{} \else \@subsupervisor \fi } }
        {date}             { \sztu_cover_row:nn {提交日期} { \@thesisdate } }
      }
      { \ClassWarning{SZTUthesis}{Unknown cover field `#1' ignored} }
  }

\cs_new_protected:Npn \sztu_render_cover_fields:
  {
    \tl_clear:N \l_sztu_cover_rows_tl
    \clist_set:NV \l_tmpa_clist \sztu@coverfields
    \clist_map_inline:Nn \l_tmpa_clist
      { \tl_put_right:Nn \l_sztu_cover_rows_tl { \sztu_render_cover_field:n {##1} } }
    \begin{tabular}{@{}l@{\hspace{0.8em}}c@{}}
      \tl_use:N \l_sztu_cover_rows_tl
    \end{tabular}
  }

\newcommand{\makecoverpage}{%
  \clearpage
  \pagenumbering{Alph}% 前置无页码部分独立页面标识
  \thispagestyle{empty}%
  \begingroup
    \hbadness=10000
    \setlength{\parskip}{0pt}%
    \setlength{\parindent}{0pt}%
    \renewcommand{\arraystretch}{1.0}%
    \centering
    \vspace*{0.4cm}
    \includegraphics[width=0.74\textwidth]{school_title.pdf}\par
    \vspace{0.7cm}
    {\zihao{2}\bfseries\songti 本科毕业论文（设计）\par}
    \vspace{2.2cm}
    \sztu_render_cover_title:
    \par
    \vfill
    \sztu_render_cover_fields:
    \par
    \vspace*{0.8cm}
  \endgroup
  \clearpage
}

\ExplSyntaxOff

%% 2. 诚信声明页（学校统一设计，学生手签生效）
\newcommand{\makestatement}{%
  \clearpage
  \thispagestyle{empty}%
  \begingroup
    \hbadness=10000
    \linespread{1.6}\selectfont
    \setlength{\parskip}{0pt}%
    \vspace*{2.2cm}
    {\centering\zihao{-2}\bfseries\heiti 深圳技术大学本科毕业论文（设计）诚信声明\par}
    \vspace{1.8cm}
    {\zihao{4}\songti
      \setlength{\parindent}{2\ccwd}%
      本人郑重声明：所呈交的毕业论文（设计），题目《\titlecnSingleLine》是本人在指导教师的指导下，独立进行研究工作所取得的成果。对本文的研究做出重要贡献的个人和集体，均已在文中以明确方式注明。除此之外，本论文不包含任何其他个人或集体已经发表或撰写过的作品成果。本人完全意识到本声明的法律结果。\par
      \vspace{3.8cm}
      \begin{flushright}
        \renewcommand{\arraystretch}{1.8}%
        \begin{tabular}{@{}r@{\hspace{0.2em}}l@{}}
          毕业论文（设计）作者签名： & \makebox[7.5em][c]{} \\
          日期： & \makebox[7.5em][r]{\hspace{2.2em}年\hspace{1.6em}月\hspace{1.6em}日}
        \end{tabular}
      \end{flushright}
    }%
  \endgroup
  \clearpage
}
\let\announcement\makestatement

%% 3. 目录（《撰写规范》：单独成页。四号宋体，1.5 倍行距分散对齐排版）
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{3}

\newif\ifsztu@toc@appendix
\sztu@toc@appendixfalse
\newcommand{\sztu@toc@enter@appendix}{\global\sztu@toc@appendixtrue}

\titlecontents{section}
  [1.8em]
  {\zihao{4}\songti\linespread{1.5}\selectfont}
  {\ifsztu@toc@appendix
     \hspace*{-1.8em}附录~\thecontentslabel\hspace{0.8em}%
   \else
     \contentslabel[\thecontentslabel.]{1.8em}%
   \fi}
  {\hspace*{-1.8em}}
  {\titlerule*[0.5pc]{.}\contentspage}

\titlecontents{subsection}
  [4.1em]
  {\zihao{4}\songti\linespread{1.5}\selectfont}
  {\contentslabel{2.3em}}
  {\hspace*{-4.1em}}
  {\titlerule*[0.5pc]{.}\contentspage}

\titlecontents{subsubsection}
  [7.1em]
  {\zihao{4}\songti\linespread{1.5}\selectfont}
  {\contentslabel{3.0em}}
  {\hspace*{-7.1em}}
  {\titlerule*[0.5pc]{.}\contentspage}

\newcommand{\maketableofcontents}{%
  \clearpage
  \pagestyle{empty}%
  \begingroup
    \global\sztu@toc@appendixfalse
    \setlength{\parskip}{0pt}%
    \linespread{1.45}\selectfont
    \renewcommand{\contentsname}{%
      \vspace*{-0.5cm}%
      {\centering\zihao{-2}\bfseries\heiti 目\quad 录\par}%
      \vspace{0.2cm}%
    }%
    \tableofcontents
    \thispagestyle{empty}%
  \endgroup
  \global\sztu@toc@appendixfalse
  \clearpage
}

%% ----------------------------------------------------------------------------
%% 8. 主体部分：中英文摘要与关键词
%% ----------------------------------------------------------------------------
\newif\ifsztu@abstract@started
\sztu@abstract@startedfalse

\newcommand{\sztu@ensure@abstract@numbering}{%
  \pagestyle{sztu@abstract}%
  \ifsztu@abstract@started\else
    \global\sztu@abstract@startedtrue
    \pagenumbering{Roman}%
  \fi
}

%% 中文摘要与关键词
%% 《撰写规范》：
%% - 标题：主标题二号华文中宋加粗，副标题四号宋体，1.5 倍行距居中排版。
%% - 【摘要】和【关键词】：【】内字符四号楷体加粗，【】外字符小四号楷体。
%%   1.5 倍行距、段前段后 0.5 行、两端对齐排版。
\newenvironment{abstractcn}{%
  \clearpage
  \sztu@ensure@abstract@numbering
  \phantomsection
  \addcontentsline{toc}{section}{摘要}%
  \begingroup
    \linespread{1.5}\selectfont
    \setlength{\parskip}{0.5\baselineskip}%
    \vspace*{0.2cm}
    {\centering
      {\zihao{2}\bfseries\huawenzhongsong \@titlecn\par}%
      \ifdefempty{\@subtitlecn}{}{%
        \vspace{0.25\baselineskip}%
        {\zihao{4}\songti \@subtitlecn\par}%
      }%
    }%
    \vspace{0.6\baselineskip}%
    \zihao{-4}\kaishu
    \setlength{\parindent}{2\ccwd}%
    \noindent{\zihao{-4}\kaishu 【}{\zihao{4}\bfseries\kaishu 摘要}{\zihao{-4}\kaishu 】}%
    \ignorespaces
}{%
    \par
    \noindent{\zihao{-4}\kaishu 【}{\zihao{4}\bfseries\kaishu 关键词}{\zihao{-4}\kaishu 】}%
    {\zihao{-4}\kaishu \@keywordscn}\par
  \endgroup
  \clearpage
}

%% 英文摘要与英文关键词
%% 《撰写规范》：
%% - 【Abstract】和【Key words】：【】内字符四号 Times New Roman 加粗，
%%   【】外字符小四号 Times New Roman。1.5 倍行距、段前段后 0.5 行、两端对齐排版。
\newenvironment{abstracten}{%
  \clearpage
  \sztu@ensure@abstract@numbering
  \phantomsection
  \addcontentsline{toc}{section}{Abstract}%
  \begingroup
    \linespread{1.5}\selectfont
    \setlength{\parskip}{0.5\baselineskip}%
    \vspace*{0.2cm}
    {\centering
      {\zihao{2}\bfseries\rmfamily \@titleen\par}%
      \ifdefempty{\@subtitleen}{}{%
        \vspace{0.25\baselineskip}%
        {\zihao{4}\rmfamily \@subtitleen\par}%
      }%
    }%
    \vspace{0.6\baselineskip}%
    \zihao{-4}\rmfamily
    \setlength{\parindent}{2em}%
    \noindent{\CJKsetecglue{}{\zihao{-4}\songti 【}{\zihao{4}\bfseries\rmfamily Abstract}{\zihao{-4}\songti 】}}\hspace{0.35em}%
    \ignorespaces
}{%
    \par
    \noindent{\CJKsetecglue{}{\zihao{-4}\songti 【}{\zihao{4}\bfseries\rmfamily Key words}{\zihao{-4}\songti 】}}\hspace{0.35em}%
    {\zihao{-4}\rmfamily \@keywordsen}\par
  \endgroup
  \clearpage
}

%% ----------------------------------------------------------------------------
%% 9. 主体部分：正文标题与章节样式
%% ----------------------------------------------------------------------------
%% 《撰写规范》：
%% - 标题层次（第五种）：1. → 1.1 → 1.1.1
%% - 一级标题不大于小二号（小二），黑体加粗；
%% - 二级标题比一级小半号（三号），黑体加粗；
%% - 三级标题比上一级小半号（小三号），黑体加粗；
%% - 正文内容小四号宋体；一律 1.5 倍行距、段前段后 0.5 行、两端对齐排版。
\newcommand{\sectionbreak}{%
  \ifsztu@chapterbreak
    \clearpage
  \fi
}

\titleformat{\section}
  {\zihao{-2}\bfseries\heiti\centering\linespread{1.5}\selectfont}
  {\thesection.}
  {0.5em}
  {}

\titleformat{\subsection}
  {\zihao{3}\bfseries\heiti\raggedright\linespread{1.5}\selectfont}
  {\thesubsection}
  {0.6em}
  {}

\titleformat{\subsubsection}
  {\zihao{-3}\bfseries\heiti\raggedright\linespread{1.5}\selectfont}
  {\thesubsubsection}
  {0.6em}
  {}

\titlespacing{\section}{0pt}{0.3\baselineskip}{0.5\baselineskip}
\titlespacing{\subsection}{0pt}{0.5\baselineskip}{0.4\baselineskip}
\titlespacing{\subsubsection}{0pt}{0.45\baselineskip}{0.35\baselineskip}

\newcommand{\mainmatter}{%
  \clearpage
  \pagestyle{sztu@main}%
  \pagenumbering{arabic}%
  \setcounter{secnumdepth}{3}%
}

%% ----------------------------------------------------------------------------
%% 10. 图表、公式、算法、定理与代码环境
%% ----------------------------------------------------------------------------
\renewcommand*{\textfraction}{0.08}
\renewcommand*{\topfraction}{0.88}
\renewcommand*{\bottomfraction}{0.80}
\renewcommand*{\floatpagefraction}{0.82}

\DeclareGraphicsExtensions{.pdf,.eps,.png,.jpg,.jpeg,.tif}
\graphicspath{{figures/}{figure/}{pictures/}{picture/}{pic/}{pics/}{image/}{images/}}

%% 图表与算法标题：五号宋体，序号与标题间空一格（\quad），图题在下、表题在上
\DeclareCaptionFont{sztu@capfont}{\zihao{5}\songti}
\captionsetup[figure]{
  format   = plain,
  labelsep = quad,
  font     = sztu@capfont,
  position = bottom,
  skip     = 6pt
}
\captionsetup[table]{
  format   = plain,
  labelsep = quad,
  font     = sztu@capfont,
  position = top,
  skip     = 6pt
}
\captionsetup[subfigure]{
  font            = sztu@capfont,
  singlelinecheck = off,
  justification   = centering,
  skip            = 4pt
}

\floatname{algorithm}{算法}
\captionsetup[algorithm]{
  format   = plain,
  labelsep = quad,
  font     = sztu@capfont,
  position = top,
  skip     = 6pt
}
\renewcommand{\algorithmicrequire}{\textbf{输入：}}
\renewcommand{\algorithmicensure}{\textbf{输出：}}

%% 表格字号与行高（浮动表与跨页长表内文字统一设为五号宋体）
\appto\@floatboxreset{%
  \ifdefstring{\@captype}{table}{%
    \zihao{5}\songti
    \renewcommand{\arraystretch}{1.35}%
  }{}%
}
\AtBeginEnvironment{longtable}{%
  \zihao{5}\songti
  \renewcommand{\arraystretch}{1.35}%
}

%% 列表环境紧凑美观配置
\setlist{
  topsep      = 0.15\baselineskip,
  partopsep   = 0pt,
  itemsep     = 0.1\baselineskip,
  parsep      = 0pt,
  leftmargin  = 2\ccwd,
  labelsep    = 0.5em
}

%% 代码环境配置
\renewcommand{\lstlistingname}{代码}
\lstset{
  basicstyle       = \zihao{5}\ttfamily\linespread{1.2}\selectfont,
  keywordstyle     = \bfseries,
  commentstyle     = \itshape\color{black!60},
  stringstyle      = \color{black!80},
  numbers          = left,
  numberstyle      = \zihao{-5}\ttfamily\color{black!55},
  numbersep        = 8pt,
  frame            = tb,
  framerule        = 0.6pt,
  framesep         = 4pt,
  breaklines       = true,
  breakatwhitespace= false,
  columns          = flexible,
  keepspaces       = true,
  showstringspaces = false,
  tabsize          = 4,
  captionpos       = b,
  aboveskip        = 0.5\baselineskip,
  belowskip        = 0.5\baselineskip
}
\captionsetup[lstlisting]{
  format   = plain,
  labelsep = quad,
  font     = sztu@capfont
}

%% 数学定理环境（基于 amsthm，按章编号，证明自带 QED 方框）
\newtheoremstyle{sztu@thmstyle}
  {0.35\baselineskip} % Space above
  {0.35\baselineskip} % Space below
  {\songti}           % Body font
  {2\ccwd}            % Indent amount
  {\bfseries\heiti}   % Theorem head font
  {}                  % Punctuation after theorem head
  {0.6em}             % Space after theorem head
  {}                  % Theorem head spec

\theoremstyle{sztu@thmstyle}
\newtheorem{definition}{定义}[section]
\newtheorem{theorem}{定理}[section]
\newtheorem{lemma}{引理}[section]
\newtheorem{corollary}{推论}[section]
\newtheorem{assumption}{假设}[section]
\newtheorem{conjecture}{猜想}[section]
\newtheorem{axiom}{公理}[section]
\newtheorem{principle}{定律}[section]
\newtheorem{problem}{问题}[section]
\newtheorem{example}{例}[section]
\newtheorem{solution}{解}[section]

\renewcommand{\proofname}{\indent\normalfont\bfseries\heiti 证明}

%% 按章编号：图 1-1、表 1-1、(1-1)、算法 1-1、定理 1-1
\counterwithin{figure}{section}
\counterwithin{table}{section}
\counterwithin{equation}{section}
\counterwithin{algorithm}{section}

\newcommand{\sztu@set@body@numbering}{%
  \renewcommand{\thefigure}{\thesection-\arabic{figure}}%
  \renewcommand{\thetable}{\thesection-\arabic{table}}%
  \renewcommand{\theequation}{\thesection-\arabic{equation}}%
  \renewcommand{\thealgorithm}{\thesection-\arabic{algorithm}}%
  \renewcommand{\thedefinition}{\thesection-\arabic{definition}}%
  \renewcommand{\thetheorem}{\thesection-\arabic{theorem}}%
  \renewcommand{\thelemma}{\thesection-\arabic{lemma}}%
  \renewcommand{\thecorollary}{\thesection-\arabic{corollary}}%
  \renewcommand{\theassumption}{\thesection-\arabic{assumption}}%
  \renewcommand{\theconjecture}{\thesection-\arabic{conjecture}}%
  \renewcommand{\theaxiom}{\thesection-\arabic{axiom}}%
  \renewcommand{\theprinciple}{\thesection-\arabic{principle}}%
  \renewcommand{\theproblem}{\thesection-\arabic{problem}}%
  \renewcommand{\theexample}{\thesection-\arabic{example}}%
  \renewcommand{\thesolution}{\thesection-\arabic{solution}}%
}
\sztu@set@body@numbering

\AtBeginDocument{%
  \counterwithin{lstlisting}{section}%
  \renewcommand{\thelstlisting}{\thesection-\arabic{lstlisting}}%
}

%% ----------------------------------------------------------------------------
%% 11. 注释、参考文献、致谢与附录
%% ----------------------------------------------------------------------------

%% 注释环境（可选，《撰写规范》五（四）：【】标题小四号楷体顶格，内容五号楷体顶格，1.5 倍行距、两端对齐）
\newenvironment{thesisnotes}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{section}{注释}%
  \begingroup
    \linespread{1.5}\selectfont
    \setlength{\parskip}{0.25\baselineskip}%
    {\noindent\zihao{-4}\kaishu 【注释】\par}%
    \vspace{0.25\baselineskip}%
    \zihao{5}\kaishu
    \setlength{\parindent}{0pt}%
}{%
  \par\endgroup
}

%% 参考文献（《撰写规范》五（四）：【】标题小四号楷体顶格，内容五号楷体顶格，1.5 倍行距、两端对齐）
%% 默认采用规范明文的 bracket 样式（【参考文献】小四楷体顶格）；
%% 若学院细则要求与一级标题一致，可在 \sztusetup 中设置 bib-heading = section。
\newcommand{\makereferences}[1]{%
  \clearpage
  \begingroup
    \renewcommand{\refname}{参考文献}%
    \ifdefstring{\sztu@bibheading}{section}{%
      \renewcommand{\bibsection}{%
        \phantomsection
        \addcontentsline{toc}{section}{参考文献}%
        {\centering\zihao{-2}\bfseries\heiti\linespread{1.5}\selectfont 参考文献\par}%
        \vspace{0.5\baselineskip}%
      }%
    }{%
      \renewcommand{\bibsection}{%
        \phantomsection
        \addcontentsline{toc}{section}{参考文献}%
        {\noindent\zihao{-4}\kaishu\linespread{1.5}\selectfont 【参考文献】\par}%
        \vspace{0.25\baselineskip}%
      }%
    }%
    \zihao{5}\kaishu\linespread{1.5}\selectfont
    \setlength{\bibsep}{0.35ex plus 0.15ex}%
    \setlength{\bibhang}{0pt}%
    \bibliographystyle{gbt7714-numerical}%
    \bibliography{#1}%
  \endgroup
  \clearpage
}

% 向下兼容旧命令 \setreference
\newcommand{\setreference}{\makereferences{thesis-references}}

%% 致谢（《撰写规范》五（五）：标题与其他一级标题的格式保持一致，内容小四号宋体，1.5 倍行距、段前段后 0.5 行、两端对齐）
\newenvironment{acknowledgements}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{section}{致谢}%
  \begingroup
    \linespread{1.5}\selectfont
    \setlength{\parskip}{0.45\baselineskip plus 0.1\baselineskip minus 0.05\baselineskip}%
    \setlength{\parindent}{2\ccwd}%
    \vspace*{0.1cm}
    {\centering\zihao{-2}\bfseries\heiti 致\quad 谢\par}%
    \vspace{0.5\baselineskip}%
    \zihao{-4}\songti
}{%
  \par\endgroup
  \clearpage
}
% 向下兼容旧环境 thankscontent
\newenvironment{thankscontent}{\begin{acknowledgements}}{\end{acknowledgements}}

%% 附录环境（《撰写规范》二：装订于致谢之后；自动按 附录 A、附录 B 编排并重置图表公式序号）
\newenvironment{thesisappendix}{%
  \clearpage
  \begingroup
    \setcounter{section}{0}%
    \setcounter{secnumdepth}{3}%
    \renewcommand{\thesection}{\Alph{section}}%
    \renewcommand{\theHsection}{appendix.\Alph{section}}%
    \renewcommand{\theHfigure}{appendix.\Alph{section}.\arabic{figure}}%
    \renewcommand{\theHtable}{appendix.\Alph{section}.\arabic{table}}%
    \renewcommand{\theHequation}{appendix.\Alph{section}.\arabic{equation}}%
    \renewcommand{\theHalgorithm}{appendix.\Alph{section}.\arabic{algorithm}}%
    \renewcommand{\thesubsection}{\thesection.\arabic{subsection}}%
    \renewcommand{\thesubsubsection}{\thesubsection.\arabic{subsubsection}}%
    \titleformat{\section}
      {\zihao{-2}\bfseries\heiti\centering\linespread{1.5}\selectfont}
      {附录~\thesection}
      {0.8em}
      {}%
    \addtocontents{toc}{\protect\sztu@toc@enter@appendix}%
    \sztu@set@body@numbering
    \renewcommand{\thelstlisting}{\thesection-\arabic{lstlisting}}%
}{%
  \par\endgroup
  \clearpage
}

\endinput
