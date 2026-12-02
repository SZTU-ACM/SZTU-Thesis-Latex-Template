%% ============================================================================
%% sztubeamer.cls — 深圳技术大学本科毕业论文（设计）答辩汇报幻灯片文档类
%% ----------------------------------------------------------------------------
%% 设计规格：16:9 宽屏学术简报，自动同步 00-全局信息配置.tex 元数据，
%%           支持多栏排版、三线表、子图、算法与程序代码高亮。
%% 开源协议：MIT License (Copyright (c) 2021-2026 SZTU-ACM)
%% ============================================================================

\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{sztubeamer}[2026/12/02 2026.12.004 SZTU Thesis Defense Beamer Class]

\ProcessOptions\relax

\LoadClass[aspectratio=169,10pt,UTF8]{beamer}
\RequirePackage[UTF8,fontset=none]{ctex}

\IfFileExists{../../template/sztu-common.sty}{%
  \providecommand\input@path{}%
  \def\input@path{{../../template/}{../template/}{template/}{./}}%
}{}

\RequirePackage{sztu-common}
\RequirePackage[export]{adjustbox}
\RequirePackage{booktabs,tabularx,array,multirow}
\RequirePackage{subcaption}
\RequirePackage{listings}
\RequirePackage{amsmath,amssymb}

\graphicspath{{./figures/}{./images/}{\sztu@templatedir assets/}}
\renewcommand{\sztu@maximgheight}{0.58\textheight}

%% ----------------------------------------------------------------------------
%% 1. 主题色彩与字体层次
%% ----------------------------------------------------------------------------
\setbeamertemplate{navigation symbols}{}
\setbeamersize{text margin left=11mm, text margin right=11mm}

\definecolor{sztuSlideBlue}{RGB}{2,54,146}
\definecolor{sztuSlideDark}{RGB}{15,29,51}
\definecolor{sztuSlideMuted}{RGB}{98,112,132}
\definecolor{sztuSlideSurface}{RGB}{244,247,252}
\definecolor{sztuSlideBorder}{RGB}{214,224,238}

\setbeamercolor{normal text}{fg=sztuSlideDark, bg=white}
\setbeamercolor{structure}{fg=sztuSlideBlue}
\setbeamercolor{frametitle}{fg=sztuSlideDark, bg=white}
\setbeamercolor{block title}{fg=white, bg=sztuSlideBlue}
\setbeamercolor{block body}{fg=sztuSlideDark, bg=sztuSlideSurface}
\setbeamercolor{block title alerted}{fg=white, bg=red!65!black}
\setbeamercolor{block body alerted}{fg=sztuSlideDark, bg=red!4}
\setbeamercolor{itemize item}{fg=sztuSlideBlue}
\setbeamercolor{itemize subitem}{fg=sztuSlideBlue!80}
\setbeamercolor{enumerate item}{fg=sztuSlideBlue}
\setbeamercolor{caption name}{fg=sztuSlideBlue}

\usefonttheme{professionalfonts}
\setbeamerfont{frametitle}{size=\Large, series=\bfseries, family=\sffamily}
\setbeamerfont{framesubtitle}{size=\footnotesize, series=\mdseries, family=\sffamily}
\setbeamerfont{block title}{size=\normalsize, series=\bfseries}
\setbeamertemplate{itemize items}[circle]
\setbeamertemplate{enumerate items}[default]
\setbeamertemplate{blocks}[rounded][shadow=false]
\captionsetup{font=footnotesize, labelfont=bf, labelsep=quad}

%% ----------------------------------------------------------------------------
%% 2. 正文页眉与页脚样式
%% ----------------------------------------------------------------------------
\setbeamertemplate{frametitle}{%
  \vspace*{3.5mm}%
  \nointerlineskip
  \begin{beamercolorbox}[wd=\textwidth,leftskip=0pt,rightskip=0pt]{frametitle}%
    \hbox to \textwidth{%
      \vbox{\hsize=0.86\textwidth
        \usebeamerfont{frametitle}\insertframetitle\par
        \ifx\insertframesubtitle\@empty\else
          \vspace{0.6mm}%
          {\usebeamerfont{framesubtitle}\color{sztuSlideMuted}\insertframesubtitle\par}%
        \fi
      }%
      \hfill
      \raisebox{-1.2mm}{\sztu@orig@includegraphics[height=7.5mm]{sztu.png}}%
    }%
    \vspace{2.2mm}%
    {\color{sztuSlideBorder}\hrule height 0.6pt}%
  \end{beamercolorbox}%
  \vspace*{-1.5mm}%
}

\setbeamertemplate{footline}{%
  \ifnum\c@framenumber>1\relax
    \vbox{%
      {\color{sztuSlideBorder}\hrule height 0.4pt}%
      \hbox to \paperwidth{%
        \hspace{11mm}%
        \parbox{0.52\paperwidth}{\vspace{2mm}\scriptsize\color{sztuSlideMuted}\SztuFitWidth{0.50\paperwidth}{\titlecnSingleLine}\vspace{2mm}}%
        \hfill
        {\scriptsize\color{sztuSlideMuted}\SztuFitWidth{0.30\paperwidth}{\SztuAuthor\quad|\quad\insertframenumber~/~\inserttotalframenumber}}%
        \hspace{11mm}%
      }%
    }%
  \fi
}

%% 节分隔过渡页自动生成
\AtBeginSection[]{%
  \begin{frame}[plain]
    \begin{tikzpicture}[remember picture, overlay]
      \fill[sztuSlideSurface] (current page.south west) rectangle ([xshift=6mm]current page.north west);
      \fill[sztuSlideBlue] (current page.south west) rectangle ([xshift=2.2mm]current page.north west);
    \end{tikzpicture}
    \vspace*{14mm}
    {\footnotesize\bfseries\color{sztuSlideBlue} SECTION 0\thesection\par}
    \vspace{3mm}
    {\LARGE\bfseries\heiti\color{sztuSlideDark}\insertsectionhead\par}
    \vspace{4mm}
    {\color{sztuSlideBlue}\rule{24mm}{1.4pt}\par}
  \end{frame}
}

%% ----------------------------------------------------------------------------
%% 3. 封面页与致谢结束页
%% ----------------------------------------------------------------------------
\newcommand{\makebeamercover}{%
  \begin{frame}[plain]
    \begin{tikzpicture}[remember picture, overlay]
      \fill[sztuSlideBlue] (current page.north west) rectangle ([yshift=-3.2mm]current page.north east);
      \fill[sztuSlideSurface] (current page.south west) rectangle ([yshift=26mm]current page.south east);
      \draw[sztuSlideBorder, line width=0.5pt] ([yshift=26mm]current page.south west) -- ([yshift=26mm]current page.south east);
    \end{tikzpicture}
    \vspace*{6mm}
    \noindent\hbox to \textwidth{%
      \includegraphics[height=11.5mm]{school_title.pdf}%
      \hfill
      {\small\bfseries\color{sztuSlideBlue} 本科毕业论文（设计）答辩汇报}%
    }\par
    \setbox0=\hbox{\fontsize{18.5pt}{25pt}\selectfont\bfseries\heiti\titlecnSingleLine}%
    \ifdim\wd0>1.65\textwidth
      \vspace{5mm}%
      \noindent\parbox{0.94\textwidth}{%
        \raggedright\emergencystretch=2em
        \fontsize{15pt}{20.5pt}\selectfont\bfseries\heiti\color{sztuSlideDark}\@titlecn\par
      }\par
    \else
      \vspace{8.5mm}%
      \noindent\parbox{0.94\textwidth}{%
        \raggedright\emergencystretch=2em
        \fontsize{18.5pt}{25pt}\selectfont\bfseries\heiti\color{sztuSlideDark}\@titlecn\par
      }\par
    \fi
    \ifdefempty{\@subtitlecn}{}{%
      \vspace{2.2mm}%
      \noindent\parbox{0.94\textwidth}{\raggedright\small\color{sztuSlideMuted}\@subtitlecn\par}\par
    }%
    \vfill
    \vspace{3mm}
    {\small\color{sztuSlideDark}%
      \renewcommand{\arraystretch}{1.35}%
      \begin{tabular}{@{}l@{\hspace{8mm}}l@{}}
        \textbf{答辩学生：}\SztuFitWidth{50mm}{\SztuAuthor（\SztuStudentID）} & \textbf{所在学院：}\SztuFitWidth{48mm}{\SztuDepartment} \\
        \textbf{指导教师：}\SztuFitWidth{50mm}{\SztuSupervisor~\SztuSupervisorTitle} & \textbf{专业名称：}\SztuFitWidth{48mm}{\SztuMajor} \\
      \end{tabular}\par
    }%
    \vspace{2mm}
  \end{frame}
}

\newcommand{\makebeamerthanks}[1][恳请各位评委老师批评指正]{%
  \begin{frame}[plain]
    \begin{tikzpicture}[remember picture, overlay]
      \fill[sztuSlideBlue] (current page.north west) rectangle ([yshift=-3.2mm]current page.north east);
    \end{tikzpicture}
    \vfill
    \begin{center}
      \includegraphics[height=16mm]{sztu.png}\par
      \vspace{5mm}
      {\fontsize{22pt}{28pt}\selectfont\bfseries\heiti\color{sztuSlideDark} 感\quad 谢\quad 聆\quad 听\par}
      \vspace{3mm}
      {\normalsize\color{sztuSlideMuted} #1\par}
      \vspace{6mm}
      {\footnotesize\color{sztuSlideMuted}\SztuFitWidth{0.88\textwidth}{\SztuAuthor\quad·\quad\SztuDepartment\quad·\quad\SztuDefenseDate}\par}
    \end{center}
    \vfill
  \end{frame}
}

%% 代码清单紧凑样式
\lstset{
  basicstyle        = \ttfamily\scriptsize\linespread{1.15}\selectfont,
  keywordstyle      = \bfseries\color{sztuSlideBlue},
  commentstyle      = \itshape\color{sztuSlideMuted},
  stringstyle       = \color{teal!60!black},
  backgroundcolor   = \color{sztuSlideSurface},
  frame             = single,
  rulecolor         = \color{sztuSlideBorder},
  framesep          = 4pt,
  xleftmargin       = 0.4em,
  xrightmargin      = 0.4em,
  breaklines        = true,
  breakatwhitespace = false,
  breakindent       = 1.0em,
  columns           = flexible,
  keepspaces        = true,
  showstringspaces  = false
}

\endinput
