%% ============================================================================
%% sztuthesis.cls — 深圳技术大学本科毕业论文（设计）文档类
%% ----------------------------------------------------------------------------
%% 规范依据：《深圳技术大学本科生毕业论文（设计）撰写规范及要求》（教务部）
%% 开源协议：MIT License (Copyright (c) 2021-2026 SZTU-ACM)
%% ============================================================================

\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{sztuthesis}[2026/12/02 2026.12.005 Shenzhen Technology University Thesis Class]

\ProcessOptions\relax

\LoadClass[a4paper,12pt]{article}
\RequirePackage[zihao=-4,UTF8,fontset=none]{ctex}

\IfFileExists{../../template/sztu-common.sty}{%
  \providecommand\input@path{}%
  \def\input@path{{../../template/}{../template/}{template/}{./}}%
}{}

\RequirePackage{sztu-common}
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{indentfirst}
\RequirePackage[export]{adjustbox}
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
\citestyle{super}
\@namedef{bibstyle@\sztu@templatedir gbt7714-numerical}{\bibstyle@super}
\g@addto@macro\@floatboxreset{\centering}
\RequirePackage{xurl}
\RequirePackage{hyperref}
\RequirePackage{bookmark}

%% ----------------------------------------------------------------------------
%% 1. 页面几何、插图防溢出与全局段落版式
%% ----------------------------------------------------------------------------
\geometry{
  a4paper,
  top        = 25.4mm,
  bottom     = 25.4mm,
  left       = 31.7mm,
  right      = 31.7mm,
  headheight = 15pt,
  headsep    = 10mm,
  footskip   = 10mm
}
\AtEndPreamble{%
  \ifdefempty{\sztu@thesismargin}{}{%
    \geometry{left=\sztu@thesismargin, right=\sztu@thesismargin}%
  }%
}

\graphicspath{{./figures/}{./images/}{\sztu@templatedir assets/}}
\renewcommand{\sztu@maximgheight}{0.76\textheight}

\linespread{1.5}\selectfont
\setlength{\parindent}{2\ccwd}
\setlength{\parskip}{0.45\baselineskip plus 0.1\baselineskip minus 0.05\baselineskip}
\setlength{\emergencystretch}{2em}
\raggedbottom

\AtBeginDocument{%
  \setlength{\abovedisplayskip}{0.5\baselineskip plus 2pt minus 2pt}%
  \setlength{\belowdisplayskip}{0.5\baselineskip plus 2pt minus 2pt}%
  \setlength{\abovedisplayshortskip}{0.25\baselineskip plus 2pt}%
  \setlength{\belowdisplayshortskip}{0.4\baselineskip plus 2pt minus 2pt}%
}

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

\AtBeginDocument{%
  \hypersetup{
    pdftitle  = {\titlecnSingleLine},
    pdfauthor = {\ifblindreview\else\@author\fi}
  }%
}

%% ----------------------------------------------------------------------------
%% 2. 页眉与页脚样式
%% ----------------------------------------------------------------------------
\newcommand{\sztu@headerdash}{\hspace{0.18em}\rule[0.52ex]{1.5em}{0.5pt}\hspace{0.18em}}

\fancypagestyle{sztu@abstract}{%
  \fancyhf{}%
  \fancyhead[C]{\SztuFitWidth{\textwidth}{\songti\zihao{-5} 深圳技术大学本科毕业论文（设计）\sztu@headerdash\titlecnSingleLine}}%
  \fancyfoot[C]{\zihao{-5}\thepage}%
  \renewcommand{\headrulewidth}{0.6pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{sztu@main}{%
  \fancyhf{}%
  \fancyhead[C]{\SztuFitWidth{\textwidth}{\songti\zihao{-5} 深圳技术大学本科毕业论文（设计）\sztu@headerdash\titlecnSingleLine}}%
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

\newcommand{\setheader}{\pagestyle{sztu@main}}
\newcommand{\setabstractfooter}{\pagestyle{sztu@abstract}\pagenumbering{Roman}}
\newcommand{\setfooter}{\pagestyle{sztu@main}\pagenumbering{arabic}}

%% ----------------------------------------------------------------------------
%% 3. 前置部分：封面、诚信声明、人工智能工具使用声明、目录
%% ----------------------------------------------------------------------------
\ExplSyntaxOn

\seq_new:N \l_sztu_title_lines_seq
\tl_new:N \l_sztu_cover_rows_tl
\dim_new:N \l_sztu_title_max_dim
\dim_new:N \l_sztu_title_tmp_dim
\hbox_set:Nn \l_tmpa_box { }

\cs_generate_variant:Nn \seq_set_split:Nnn { NnV }

\cs_new_protected:Npn \sztu_render_cover_title:
  {
    \tl_set:NV \l_tmpa_tl \@titlecn
    \tl_if_in:NnTF \l_tmpa_tl { \\ }
      {
        \seq_set_split:NnV \l_sztu_title_lines_seq { \\ } \l_tmpa_tl
        \dim_zero:N \l_sztu_title_max_dim
        \seq_map_inline:Nn \l_sztu_title_lines_seq
          {
            \hbox_set:Nn \l_tmpa_box { \zihao{2}\bfseries\kaishu ##1 }
            \dim_set:Nn \l_sztu_title_tmp_dim { \box_wd:N \l_tmpa_box + 1.2em }
            \dim_compare:nNnT { \l_sztu_title_tmp_dim } > { \l_sztu_title_max_dim }
              { \dim_set_eq:NN \l_sztu_title_max_dim \l_sztu_title_tmp_dim }
          }
        \dim_compare:nNnT { \l_sztu_title_max_dim } < { 14em }
          { \dim_set:Nn \l_sztu_title_max_dim { 14em } }
        \dim_compare:nNnT { \l_sztu_title_max_dim } > { 0.84\textwidth }
          { \dim_set:Nn \l_sztu_title_max_dim { 0.84\textwidth } }
        \begin{tabular}[t]{@{}l@{\hspace{0.25em}}l@{}}
          {\rule[-0.52em]{0pt}{2.18em}\zihao{3}\bfseries\heiti 题目：} &
          \SztuAutoTitleUline{\l_sztu_title_max_dim}{\zihao{2}\bfseries\kaishu}{\@titlecn}
        \end{tabular}
      }
      {
        \hbox_set:Nn \l_tmpa_box { \zihao{2}\bfseries\kaishu \@titlecn }
        \dim_set:Nn \l_sztu_title_max_dim { \box_wd:N \l_tmpa_box + 1.5em }
        \dim_compare:nNnT { \l_sztu_title_max_dim } < { 14em }
          { \dim_set:Nn \l_sztu_title_max_dim { 14em } }
        \dim_compare:nNnT { \l_sztu_title_max_dim } > { 0.84\textwidth }
          { \dim_set:Nn \l_sztu_title_max_dim { 0.84\textwidth } }
        \begin{tabular}[t]{@{}l@{\hspace{0.25em}}l@{}}
          {\rule[-0.52em]{0pt}{2.18em}\zihao{3}\bfseries\heiti 题目：} &
          \SztuAutoTitleUline{\l_sztu_title_max_dim}{\zihao{2}\bfseries\kaishu}{\@titlecn}
        \end{tabular}
      }
  }

\cs_new_protected:Npn \sztu_cover_row:nn #1#2
  {
    \rule[-0.6em]{0pt}{2.3em}{\zihao{3}\heiti\makebox[4.2em][s]{#1}} &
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
        {supervisor}
          {
            \clist_if_in:NnTF \l_sztu_cover_clist {sub-supervisor}
              { \sztu_cover_row:nn {指导教师} { \ifblindreview \mbox{} \else \@supervisor \fi } }
              { \sztu_cover_row:nn {指导教师} { \ifblindreview \mbox{} \else \SztuSupervisorsCombined \fi } }
          }
        {supervisor-title} { \sztu_cover_row:nn {职称}     { \ifblindreview \mbox{} \else \@supervisortitle \fi } }
        {supervisortitle}  { \sztu_cover_row:nn {职称}     { \ifblindreview \mbox{} \else \@supervisortitle \fi } }
        {sub-supervisor}   { \sztu_cover_row:nn {副指导教师}{ \ifblindreview \mbox{} \else \@subsupervisor \fi } }
        {date}
          {
            \tl_if_blank:eTF {\SztuEffectiveDate}
              { \sztu_cover_row:nn {提交日期} { 年\hspace{1.4em}月\hspace{1.4em}日 } }
              { \sztu_cover_row:nn {提交日期} { \SztuEffectiveDate } }
          }
      }
      { \ClassWarning{sztuthesis}{Unknown cover field `#1' ignored} }
  }

\clist_new:N \l_sztu_cover_clist
\cs_new_protected:Npn \sztu_render_cover_fields:
  {
    \tl_clear:N \l_sztu_cover_rows_tl
    \clist_set:NV \l_sztu_cover_clist \sztu@coverfields
    \clist_map_inline:Nn \l_sztu_cover_clist
      { \tl_put_right:Nn \l_sztu_cover_rows_tl { \sztu_render_cover_field:n {##1} } }
    \begin{tabular}{@{}l@{\hspace{0.8em}}c@{}}
      \tl_use:N \l_sztu_cover_rows_tl
    \end{tabular}
  }

\newcommand{\makecoverpage}{%
  \clearpage
  \pagenumbering{Alph}%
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
    \vspace*{1.0cm}
  \endgroup
  \clearpage
}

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
        \begin{tabular}{@{}r@{\hspace{0.4em}}l@{}}
          毕业论文（设计）作者签名： & \SztuSigOrBlank[14mm]{\ifblindreview\else\@studentsign\fi}{9.0em} \\
          日期： &
          \tl_if_blank:eTF {\SztuStatementDate}
            { \makebox[9.0em][r]{\hspace{2.2em}年\hspace{1.6em}月\hspace{1.6em}日} }
            { \makebox[9.0em][l]{\SztuStatementDate} }
        \end{tabular}
      \end{flushright}
    }%
  \endgroup
  \clearpage
}
\ExplSyntaxOff
\let\announcement\makestatement

%% 《本科毕业论文（设计）人工智能工具使用声明》（《撰写规范》二、装订顺序第 3 项）
\newcommand{\makeaistatement}{%
  \ifsztu@aistatement
    \clearpage
    \pagestyle{empty}%
    \thispagestyle{empty}%
    \ifnum\sztu@ai@cnt=0\relax
      \ifsztu@ai@unused\else
        \IfFileExists{../06-人工智能工具使用声明/内容.tex}{%
          \input{../06-人工智能工具使用声明/内容.tex}%
        }{}%
      \fi
    \fi
    \begingroup
      \linespread{1.0}\selectfont
      \vspace*{-2mm}%
      {\centering\zihao{-2}\bfseries\heiti 本科毕业论文（设计）人工智能工具使用声明\par}%
      \vspace{8pt}%
      \SztuRenderAIStatementBody
      \thispagestyle{empty}%
    \endgroup
    \clearpage
  \fi
}

\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{3}

\newif\ifsztu@toc@appendix
\sztu@toc@appendixfalse
\newcommand{\sztu@toc@enter@appendix}{\global\sztu@toc@appendixtrue}

\titlecontents{section}[1.8em]
  {\zihao{4}\songti\linespread{1.5}\selectfont}
  {%
    \ifsztu@toc@appendix
      \hspace*{-1.8em}附录~\thecontentslabel\hspace{0.8em}%
    \else
      \contentslabel[\thecontentslabel.]{1.8em}%
    \fi
  }
  {\hspace*{-1.8em}}
  {\titlerule*[0.5pc]{.}\contentspage}

\titlecontents{subsection}[4.1em]
  {\zihao{4}\songti\linespread{1.5}\selectfont}
  {\contentslabel{2.3em}}
  {\hspace*{-2.3em}}
  {\titlerule*[0.5pc]{.}\contentspage}

\titlecontents{subsubsection}[7.1em]
  {\zihao{4}\songti\linespread{1.5}\selectfont}
  {\contentslabel{3.0em}}
  {\hspace*{-3.0em}}
  {\titlerule*[0.5pc]{.}\contentspage}

\newcommand{\maketableofcontents}{%
  \clearpage
  \pagestyle{empty}%
  \begingroup
    \hbadness=10000
    \setlength{\parskip}{0pt}%
    \global\sztu@toc@appendixfalse
    \renewcommand{\contentsname}{%
      \vspace*{-0.5cm}%
      {\centering\zihao{-2}\bfseries\heiti 目\quad 录\par}%
      \vspace{0.2cm}%
    }%
    \tableofcontents
    \thispagestyle{empty}%
  \endgroup
  \clearpage
}

%% ----------------------------------------------------------------------------
%% 4. 中英文摘要与关键词
%% ----------------------------------------------------------------------------
\newif\ifsztu@inabstract
\sztu@inabstractfalse

\newcommand{\sztu@ensure@abstract@numbering}{%
  \pagestyle{sztu@abstract}%
  \ifsztu@inabstract\else
    \global\sztu@inabstracttrue
    \pagenumbering{Roman}%
  \fi
}

\newenvironment{abstractcn}{%
  \clearpage
  \sztu@ensure@abstract@numbering
  \phantomsection
  \addcontentsline{toc}{section}{摘要}%
  \begingroup
    \linespread{1.5}\selectfont
    \setlength{\parskip}{0.5\baselineskip}%
    \vspace*{0.2\baselineskip}%
    \begin{center}
      {\zihao{2}\bfseries\huawenzhongsong \@titlecn\par}%
      \ifdefempty{\@subtitlecn}{}{%
        \vspace{0.25\baselineskip}%
        {\zihao{4}\songti \@subtitlecn\par}%
      }%
    \end{center}
    \vspace{0.6\baselineskip}%
    \zihao{-4}\kaishu
    \setlength{\parindent}{2\ccwd}%
    \noindent{\zihao{-4}\kaishu 【}{\zihao{4}\bfseries\kaishu 摘要}{\zihao{-4}\kaishu 】}%
    \ignorespaces
}{%
    \par
    \noindent{\zihao{-4}\kaishu 【}{\zihao{4}\bfseries\kaishu 关键词}{\zihao{-4}\kaishu 】}\@keywordscn\par
  \endgroup
  \clearpage
}

\newenvironment{abstracten}{%
  \clearpage
  \sztu@ensure@abstract@numbering
  \phantomsection
  \addcontentsline{toc}{section}{Abstract}%
  \begingroup
    \linespread{1.5}\selectfont
    \setlength{\parskip}{0.5\baselineskip}%
    \vspace*{0.2\baselineskip}%
    \begin{center}
      {\zihao{2}\bfseries\rmfamily \@titleen\par}%
      \ifdefempty{\@subtitleen}{}{%
        \vspace{0.25\baselineskip}%
        {\zihao{4}\rmfamily \@subtitleen\par}%
      }%
    \end{center}
    \vspace{0.6\baselineskip}%
    \zihao{-4}\rmfamily
    \setlength{\parindent}{2em}%
    \noindent{\CJKsetecglue{}{\zihao{-4}\songti 【}{\zihao{4}\bfseries\rmfamily Abstract}{\zihao{-4}\songti 】}}\hspace{0.35em}%
    \ignorespaces
}{%
    \par
    \noindent{\CJKsetecglue{}{\zihao{-4}\songti 【}{\zihao{4}\bfseries\rmfamily Key words}{\zihao{-4}\songti 】}}\hspace{0.35em}\@keywordsen\par
  \endgroup
  \clearpage
}

%% ----------------------------------------------------------------------------
%% 5. 正文标题与章节样式（《撰写规范》第五种：1. / 1.1 / 1.1.1，小二 / 三号 / 小三）
%% ----------------------------------------------------------------------------
\newcommand{\sectionbreak}{%
  \ifsztu@chapterbreak
    \clearpage
  \fi
}

\renewcommand{\thesection}{\arabic{section}}
\renewcommand{\thesubsection}{\thesection.\arabic{subsection}}
\renewcommand{\thesubsubsection}{\thesubsection.\arabic{subsubsection}}

\titleformat{\section}
  {\centering\zihao{-2}\bfseries\heiti\linespread{1.5}\selectfont}
  {\thesection.}
  {0.6em}
  {}

\titleformat{\subsection}
  {\raggedright\zihao{3}\bfseries\heiti\linespread{1.5}\selectfont}
  {\thesubsection}
  {0.6em}
  {}

\titleformat{\subsubsection}
  {\raggedright\zihao{-3}\bfseries\heiti\linespread{1.5}\selectfont}
  {\thesubsubsection}
  {0.6em}
  {}

\titlespacing*{\section}{0pt}{0.2\baselineskip}{0.5\baselineskip}
\titlespacing*{\subsection}{0pt}{0.5\baselineskip}{0.4\baselineskip}
\titlespacing*{\subsubsection}{0pt}{0.45\baselineskip}{0.35\baselineskip}

\newcommand{\mainmatter}{%
  \clearpage
  \pagestyle{sztu@main}%
  \pagenumbering{arabic}%
  \setcounter{secnumdepth}{3}%
}

%% ----------------------------------------------------------------------------
%% 6. 图表、公式、算法、定理与代码环境
%% ----------------------------------------------------------------------------
\renewcommand{\topfraction}{0.85}
\renewcommand{\bottomfraction}{0.70}
\renewcommand{\textfraction}{0.15}
\renewcommand{\floatpagefraction}{0.75}

\DeclareCaptionFont{sztu@capfont}{\zihao{5}\songti}
\captionsetup{
  format        = plain,
  labelsep      = quad,
  font          = sztu@capfont,
  justification = centering
}
\captionsetup[figure]{position=bottom, aboveskip=6pt, belowskip=2pt}
\captionsetup[table]{position=top, aboveskip=2pt, belowskip=6pt}
\captionsetup[subfigure]{font=sztu@capfont, aboveskip=4pt, belowskip=2pt}

\floatname{algorithm}{算法}
\renewcommand{\algorithmicrequire}{\textbf{输入：}}
\renewcommand{\algorithmicensure}{\textbf{输出：}}
\captionsetup[algorithm]{font=sztu@capfont, labelsep=quad}

\appto\@floatboxreset{%
  \ifdefstring{\@captype}{table}{%
    \zihao{5}\songti
    \renewcommand{\arraystretch}{1.35}%
  }{}%
}
\AtBeginEnvironment{longtable}{%
  \ifsztu@in@aistatement\else
    \zihao{5}\songti
    \renewcommand{\arraystretch}{1.35}%
  \fi
}

\setlist{
  topsep     = 0.15\baselineskip,
  partopsep  = 0pt,
  itemsep    = 0.1\baselineskip,
  parsep     = 0pt,
  leftmargin = 2\ccwd,
  labelsep   = 0.5em
}

\renewcommand{\lstlistingname}{代码}
\lstset{
  basicstyle        = \zihao{5}\ttfamily\linespread{1.2}\selectfont,
  keywordstyle      = \bfseries,
  commentstyle      = \itshape\color{black!60},
  stringstyle       = \color{black!80},
  numbers           = left,
  numberstyle       = \zihao{-5}\ttfamily\color{black!55},
  numbersep         = 8pt,
  frame             = tb,
  framerule         = 0.6pt,
  framesep          = 4pt,
  xrightmargin      = 0.4em,
  breaklines        = true,
  breakatwhitespace = false,
  breakindent       = 1.2em,
  columns           = flexible,
  keepspaces        = true,
  showstringspaces  = false,
  tabsize           = 4,
  captionpos        = b,
  aboveskip         = 0.5\baselineskip,
  belowskip         = 0.5\baselineskip
}
\captionsetup[lstlisting]{format=plain, labelsep=quad, font=sztu@capfont}

\newtheoremstyle{sztu@thmstyle}
  {0.35\baselineskip}
  {0.35\baselineskip}
  {\songti}
  {2\ccwd}
  {\bfseries\heiti}
  {}
  {0.6em}
  {}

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
\renewcommand{\proofname}{\indent\bfseries\heiti 证明}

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
%% 7. 注释、参考文献、致谢与附录（五（四）标题与其他一级标题格式一致，内容五号楷体顶格）
%% ----------------------------------------------------------------------------
\newenvironment{thesisnotes}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{section}{注释}%
  \begingroup
    \linespread{1.5}\selectfont
    \setlength{\parskip}{0.25\baselineskip}%
    \ifdefstring{\sztu@bibheading}{bracket}{%
      {\noindent\zihao{-4}\kaishu 【注释】\par}%
      \vspace{0.25\baselineskip}%
    }{%
      \vspace*{0.2\baselineskip}%
      {\centering\zihao{-2}\bfseries\heiti 注\quad 释\par}%
      \vspace{0.5\baselineskip}%
    }%
    \zihao{5}\kaishu
    \setlength{\parindent}{0pt}%
}{%
  \par\endgroup
}

\newcommand{\makereferences}[1]{%
  \clearpage
  \begingroup
    \renewcommand{\refname}{参考文献}%
    \ifdefstring{\sztu@bibheading}{bracket}{%
      \renewcommand{\bibsection}{%
        \phantomsection
        \addcontentsline{toc}{section}{参考文献}%
        {\noindent\zihao{-4}\kaishu\linespread{1.5}\selectfont 【参考文献】\par}%
        \vspace{0.25\baselineskip}%
      }%
    }{%
      \renewcommand{\bibsection}{%
        \phantomsection
        \addcontentsline{toc}{section}{参考文献}%
        \vspace*{0.2\baselineskip}%
        {\centering\zihao{-2}\bfseries\heiti\linespread{1.5}\selectfont 参考文献\par}%
        \vspace{0.5\baselineskip}%
      }%
    }%
    \zihao{5}\kaishu\linespread{1.5}\selectfont
    \setlength{\bibsep}{0.35ex plus 0.15ex}%
    \setlength{\bibhang}{0pt}%
    \IfFileExists{gbt7714-numerical.bst}{%
      \bibliographystyle{gbt7714-numerical}%
    }{%
      \bibliographystyle{\sztu@templatedir gbt7714-numerical}%
    }%
    \bibliography{#1}%
  \endgroup
}
\newcommand{\setreference}{\makereferences{references}}

\newenvironment{acknowledgements}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{section}{致谢}%
  \begingroup
    \linespread{1.5}\selectfont
    \setlength{\parskip}{0.45\baselineskip plus 0.1\baselineskip minus 0.05\baselineskip}%
    \setlength{\parindent}{2\ccwd}%
    \vspace*{0.2\baselineskip}%
    {\centering\zihao{-2}\bfseries\heiti 致\quad 谢\par}%
    \vspace{0.5\baselineskip}%
    \zihao{-4}\songti
}{%
  \par\endgroup
  \clearpage
}
\newenvironment{thankscontent}{\begin{acknowledgements}}{\end{acknowledgements}}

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
      {\centering\zihao{-2}\bfseries\heiti\linespread{1.5}\selectfont}
      {附录~\thesection}
      {0.8em}
      {}%
    \addtocontents{toc}{\protect\sztu@toc@enter@appendix}%
    \sztu@set@body@numbering
    \renewcommand{\thelstlisting}{\thesection-\arabic{lstlisting}}%
}{%
  \par\endgroup
}

\endinput
