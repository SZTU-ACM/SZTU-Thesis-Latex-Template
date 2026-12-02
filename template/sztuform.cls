%% ============================================================================
%% sztuform.cls — 深圳技术大学本科毕业论文（设计）全流程表格与文书统一样式类
%% ----------------------------------------------------------------------------
%% 覆盖文书：01 任务书、02 开题报告、03 指导过程记录表、04 中期检查表、
%%           06 人工智能工具使用声明、07 指导教师评审表、08 评阅人评审表、
%%           10 答辩记录表、11 成绩考核表、12 答辩修改意见表、
%%           13 优秀毕业论文推荐表、14 档案袋封面。
%% 开源协议：MIT License (Copyright (c) 2021-2026 SZTU-ACM)
%% ============================================================================

\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{sztuform}[2026/12/02 2026.12.006 SZTU Graduation Forms Class]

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
\RequirePackage[export]{adjustbox}
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{longtable}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{makecell}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{enumitem}
\RequirePackage{listings}
\RequirePackage{amsmath,amssymb}
\RequirePackage[most]{tcolorbox}
\RequirePackage{xurl}
\RequirePackage{hyperref}

%% ----------------------------------------------------------------------------
%% 1. 页面几何与基础排版参数（A4 四边均衡 25mm 边距，版心净宽 160mm）
%% ----------------------------------------------------------------------------
\geometry{
  a4paper,
  top        = 25.0mm,
  bottom     = 25.0mm,
  left       = 25.0mm,
  right      = 25.0mm,
  headheight = 0pt,
  headsep    = 0pt,
  footskip   = 10mm
}
\AtEndPreamble{%
  \ifdefempty{\sztu@formmargin}{}{%
    \geometry{left=\sztu@formmargin, right=\sztu@formmargin}%
  }%
}

\graphicspath{{./figures/}{./images/}{\sztu@templatedir assets/}}
\renewcommand{\sztu@maximgheight}{0.60\textheight}

\hypersetup{
  colorlinks = true,
  linkcolor  = black,
  citecolor  = black,
  urlcolor   = black,
  pdfborder  = {0 0 0}
}

\linespread{1.38}\selectfont
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\setlength{\arrayrulewidth}{0.4pt}
\setlength{\tabcolsep}{4pt}
\renewcommand{\arraystretch}{1.0}
\raggedbottom

\fancypagestyle{sztu@formpage}{%
  \fancyhf{}%
  \fancyfoot[C]{\zihao{-5}\songti \thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\pagestyle{empty}

%% ----------------------------------------------------------------------------
%% 2. 框内非浮动图表与代码清单支持（允许在任意跨页表框内直接使用 figure / table / lstlisting）
%% ----------------------------------------------------------------------------
\DeclareCaptionFont{sztu@formcap}{\zihao{5}\songti}
\captionsetup{
  format        = plain,
  labelsep      = quad,
  font          = sztu@formcap,
  justification = centering,
  hypcap        = false
}
\captionsetup[figure]{position=bottom, aboveskip=5pt, belowskip=2pt}
\captionsetup[table]{position=top, aboveskip=2pt, belowskip=5pt}
\captionsetup[subfigure]{font=sztu@formcap, aboveskip=3pt, belowskip=2pt}

\RenewDocumentEnvironment{figure}{O{htbp}}{%
  \par\addvspace{6pt}%
  \noindent\begin{minipage}{\linewidth}%
    \centering
    \setlength{\parindent}{0pt}%
    \def\@captype{figure}%
}{%
    \par
  \end{minipage}\par
  \addvspace{6pt}%
}

\RenewDocumentEnvironment{table}{O{htbp}}{%
  \par\addvspace{6pt}%
  \noindent\begin{minipage}{\linewidth}%
    \centering
    \setlength{\parindent}{0pt}%
    \zihao{5}\songti
    \renewcommand{\arraystretch}{1.3}%
    \def\@captype{table}%
}{%
    \par
  \end{minipage}\par
  \addvspace{6pt}%
}

\setlist{
  topsep     = 2pt,
  partopsep  = 0pt,
  itemsep    = 2pt,
  parsep     = 0pt,
  leftmargin = 2\ccwd,
  labelsep   = 0.45em
}

\renewcommand{\lstlistingname}{代码}
\lstset{
  basicstyle        = \zihao{5}\ttfamily\linespread{1.18}\selectfont,
  keywordstyle      = \bfseries,
  commentstyle      = \itshape\color{black!60},
  stringstyle       = \color{black!80},
  numbers           = left,
  numberstyle       = \zihao{-5}\ttfamily\color{black!55},
  numbersep         = 7pt,
  frame             = tb,
  framerule         = 0.5pt,
  framesep          = 3pt,
  xleftmargin       = 1.6em,
  xrightmargin      = 0.4em,
  breaklines        = true,
  breakatwhitespace = false,
  breakindent       = 1.2em,
  columns           = flexible,
  keepspaces        = true,
  showstringspaces  = false,
  tabsize           = 4,
  captionpos        = b,
  aboveskip         = 6pt,
  belowskip         = 6pt
}
\captionsetup[lstlisting]{format=plain, labelsep=quad, font=sztu@formcap}

%% ----------------------------------------------------------------------------
%% 3. 几何对称垂直居中表格列、底端锚定签名容器与可跨页单栏表框
%% ----------------------------------------------------------------------------
%% 精确匹配小四号汉字与西文数字字形中轴（+3.70pt）的对称支柱与上下等距内边距
\newcommand{\sztu@cellstrut}{\rule[-2.2pt]{0pt}{11.8pt}}
\newcommand{\sztu@mcell@begin}{\vspace*{6.0pt}\emergencystretch=1.5em\leavevmode\sztu@cellstrut\ignorespaces}
\newcommand{\sztu@mcell@end}{\unskip\sztu@cellstrut\par\vspace*{6.0pt}}

\newcolumntype{C}[1]{>{\sztu@mcell@begin\centering\arraybackslash}m{#1}<{\sztu@mcell@end}}
\newcolumntype{L}[1]{>{\sztu@mcell@begin\raggedright\arraybackslash}m{#1}<{\sztu@mcell@end}}

%% 紧接上一格的可跨页单栏表框（共享上方 0.4pt 水平线，跨页断行时自动闭合上下框线）
\newtcolorbox{sztu@formcell}[1][]{
  enhanced jigsaw,
  breakable,
  sharp corners,
  colback            = white,
  colframe           = black,
  leftrule           = 0.4pt,
  rightrule          = 0.4pt,
  toprule            = 0pt,
  bottomrule         = 0.4pt,
  pad at break*      = 6pt,
  overlay first      = {
    \draw[black, line width=0.4pt] ([yshift=0.2pt]frame.south west) -- ([yshift=0.2pt]frame.south east);
  },
  overlay middle     = {
    \draw[black, line width=0.4pt] ([yshift=-0.2pt]frame.north west) -- ([yshift=-0.2pt]frame.north east);
    \draw[black, line width=0.4pt] ([yshift=0.2pt]frame.south west) -- ([yshift=0.2pt]frame.south east);
  },
  overlay last       = {
    \draw[black, line width=0.4pt] ([yshift=-0.2pt]frame.north west) -- ([yshift=-0.2pt]frame.north east);
  },
  width              = \linewidth,
  left               = 8pt,
  right              = 8pt,
  top                = 6.5pt,
  bottom             = 7pt,
  parbox             = false,
  before             = {\par\nointerlineskip},
  after              = {\par\nointerlineskip},
  #1
}

%% \sztu@bottombox{最小净高}{上部标题与评语}{底部签名与日期落款}
%% 内容未超最小净高时将签名落款精确锚定在单元格底部；超长时自然伸展（可跨页）
\newsavebox{\sztu@fill@sbox}
\newcommand{\sztu@bottombox}[3]{%
  \sbox{\sztu@fill@sbox}{%
    \begin{minipage}{\linewidth}
      \setlength{\parindent}{0pt}\setlength{\parskip}{0pt}%
      #2\par\vspace{8pt}#3\par
    \end{minipage}%
  }%
  \ifdim\dimexpr\ht\sztu@fill@sbox+\dp\sztu@fill@sbox\relax < #1\relax
    \noindent\begin{minipage}[t][#1][s]{\linewidth}
      \setlength{\parindent}{0pt}\setlength{\parskip}{0pt}%
      #2\par
      \vfill
      #3\par
    \end{minipage}\par
  \else
    #2\par\vspace{8pt}#3\par
  \fi
}

%% 框内段落排版预设（首行缩进 2 字符，适度段距，防超宽断行）
\newcommand{\sztu@boxprose}{%
  \zihao{-4}\songti\linespread{1.42}\selectfont
  \emergencystretch=2em
  \setlength{\parindent}{2\ccwd}%
  \setlength{\parskip}{3pt}%
}

%% 表格上方双栏元信息行（如：学院：____  专业：____）
\newcommand{\sztu@topmeta@two}[4]{%
  \noindent\hbox to \linewidth{%
    {\zihao{4}\heiti #1：}%
    \SztuUlineBox{56mm}{\zihao{4}\songti}{#2}%
    \hfill
    {\zihao{4}\heiti #3：}%
    \SztuUlineBox{52mm}{\zihao{4}\songti}{#4}%
  }\par\vspace{5pt}%
}

%% 原生文件流块环境生成器（支持框内无转义使用 lstlisting、\verb、# 注释与 % 符号）
\newcommand{\sztu@def@stream}[3]{%
  \expandafter\def\csname sztu@has@#1\endcsname{0}%
  \newenvironment{#2}{%
    \global\expandafter\def\csname sztu@has@#1\endcsname{1}%
    \tcbset{listing file={\jobname-#1.tmp}}%
    \tcboutputlisting
  }{%
    \endtcboutputlisting
  }%
  \expandafter\newcommand\csname sztu@use@#1\endcsname{%
    \ifnum\csname sztu@has@#1\endcsname=1\relax
      \input{\jobname-#1.tmp}%
    \else
      #3%
    \fi
  }%
}

%% ============================================================================
%% 文书 01：本科毕业论文（设计）任务书
%% ============================================================================
\newcommand{\sztu@task@req}{}
\newcommand{\sztu@task@sched}{}
\newcommand{\sztu@task@refs}{}
\newcommand{\sztu@task@leaderop}{}
\newcommand{\sztu@task@leaderdate}{}

\def\sztu@task@type{论文}
\def\sztu@task@source{自拟}
\def\sztu@task@selftype{教师自拟}
\def\sztu@task@projlevel{}
\def\sztu@task@projother{}
\def\sztu@task@projid{}

\pgfkeys{
  /sztu/task/.is family, /sztu/task,
  type/.store in          = \sztu@task@type,
  source/.store in        = \sztu@task@source,
  self-type/.store in     = \sztu@task@selftype,
  project-level/.store in = \sztu@task@projlevel,
  project-other/.store in = \sztu@task@projother,
  project-id/.store in    = \sztu@task@projid,
}

\newcommand{\SetTaskRequirements}[1]{\long\def\sztu@task@req{#1}}
\newcommand{\SetTaskSchedule}[1]{\long\def\sztu@task@sched{#1}}
\newcommand{\SetTaskReferences}[1]{\long\def\sztu@task@refs{#1}}
\newcommand{\SetTaskSelection}[1]{\pgfkeys{/sztu/task,#1}}
\newcommand{\SetTaskLeaderOpinion}[1]{\long\def\sztu@task@leaderop{#1}}
\newcommand{\SetTaskLeaderDate}[1]{\def\sztu@task@leaderdate{#1}}

\sztu@def@stream{taskreq}{TaskRequirements}{\sztu@task@req}
\sztu@def@stream{tasksched}{TaskSchedule}{\sztu@task@sched}
\sztu@def@stream{taskrefs}{TaskReferences}{\sztu@task@refs}

\newcommand{\RenderTaskBook}{%
  \pagestyle{empty}%
  %% 第 1 页：任务书封面（长题名自动多行等宽下划线折行，绝不横向压扁）
  \begingroup
    \setlength{\parindent}{0pt}%
    {\zihao{4}\songti 编号（学号）：\SztuUlineBox{42mm}{\zihao{4}\songti}{\SztuStudentID}\par}
    \vspace{20mm}
    \begin{center}
      {\fontsize{34pt}{42pt}\selectfont\bfseries\huawenzhongsong 深圳技术大学\par}
      \vspace{5mm}
      {\fontsize{24pt}{32pt}\selectfont\bfseries\heiti 本科毕业论文（设计）任务书\par}
      \vspace{4mm}
      {\zihao{4}\bfseries\heiti （~\ifdefempty{\@gradyear}{\hspace{2em}}{\@gradyear}~届）\par}
    \end{center}
    \vspace{20mm}
    \begin{center}
      \begin{tabular}[t]{@{}l@{\hspace{0.25em}}l@{}}
        {\rule[-0.52em]{0pt}{2.18em}\zihao{3}\heiti 题目：} &
        \SztuAutoTitleUline{126mm}{\zihao{3}\songti}{\@titlecn}
      \end{tabular}
    \end{center}
    \vfill
    \begin{center}
      \renewcommand{\arraystretch}{2.2}%
      \begin{tabular}{@{}l@{}c@{\hspace{1.0em}}l@{}c@{}}
        {\zihao{3}\heiti\makebox[4.2em][s]{学院}：} &
          \SztuUlineBox{48mm}{\zihao{4}\songti}{\SztuDepartment} &
        {\zihao{3}\heiti\makebox[4.2em][s]{专业}：} &
          \SztuUlineBox{48mm}{\zihao{4}\songti}{\SztuMajor} \\
        {\zihao{3}\heiti\makebox[4.2em][s]{班级}：} &
          \SztuUlineBox{48mm}{\zihao{4}\songti}{\SztuClass} &
        {\zihao{3}\heiti\makebox[4.2em][s]{学号}：} &
          \SztuUlineBox{48mm}{\zihao{4}\songti}{\SztuStudentID} \\
        {\zihao{3}\heiti\makebox[4.2em][s]{学生姓名}：} &
          \SztuUlineBox{48mm}{\zihao{4}\songti}{\SztuAuthor} &
        {\zihao{3}\heiti\makebox[4.2em][s]{指导教师}：} &
          \SztuUlineBox{48mm}{\zihao{4}\songti}{\SztuSupervisorsCombined} \\
      \end{tabular}
    \end{center}
    \vspace{16mm}
  \endgroup
  \clearpage

  %% 第 2 页：毕业论文（设计）须知
  \begingroup
    \vspace*{14mm}
    {\centering\zihao{4}\bfseries\heiti 本科生毕业论文（设计）须知\par}
    \vspace{12mm}
    {\zihao{-4}\songti\linespread{2.1}\selectfont
      \begin{enumerate}[label=\arabic*．, leftmargin=2.6em, rightmargin=0.6em, itemsep=8pt]
        \item 努力学习、勤于实践、勇于创新，保质保量地完成任务书规定的内容。
        \item 独立完成规定的工作任务，不弄虚作假，不抄袭别人的工作内容。
        \item 实验时，爱护仪器设备，节约材料，严格遵守操作规程及实验室有关制度。
        \item 毕业论文（设计）必须符合深圳技术大学本科生毕业论文（设计）撰写规范与要求，否则不能取得考核成绩。
        \item 毕业论文（设计）成果、资料应于答辩结束后及时交给学院收存，学生不得擅自带离学校。经指导教师推荐可作为论文发表。
        \item 妥善保存《深圳技术大学本科毕业论文（设计）任务书》。
      \end{enumerate}\par
    }
  \endgroup
  \clearpage

  %% 第 3 页起：任务书主体跨页表格（题目名称同行左起宋体排版，超长自动悬挂折行）
  \pagestyle{sztu@formpage}%
  \setcounter{page}{1}%
  \begin{sztu@formcell}[toprule=0.4pt, breakable=false, top=7.5pt, bottom=7.5pt]
    \noindent\begin{tabular}{@{}l@{\hspace{0.35em}}p{\dimexpr\linewidth-5.4em\relax}@{}}
      {\zihao{-4}\heiti 题目名称：} &
      {\zihao{-4}\songti\linespread{1.38}\selectfont\emergencystretch=2em \titlecnSingleLine}
    \end{tabular}
  \end{sztu@formcell}
  \begin{sztu@formcell}[height from=62mm to 500cm]
    {\zihao{-4}\heiti 一、毕业论文（设计）基本内容与要求：}\par\vspace{4pt}
    {\sztu@boxprose \sztu@use@taskreq\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[height from=48mm to 500cm]
    {\zihao{-4}\heiti 二、进度安排：}\par\vspace{4pt}
    {\sztu@boxprose \sztu@use@tasksched\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[height from=54mm to 500cm]
    {\zihao{-4}\heiti 三、需收集的资料和指导性参考文献：}\par\vspace{4pt}
    {\zihao{5}\songti\linespread{1.38}\selectfont\emergencystretch=2em
     \setlength{\parindent}{0pt}\setlength{\parskip}{2.5pt}%
     \sztu@use@taskrefs\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false]
    {\zihao{-4}\heiti 四、选题信息：}\par\vspace{4pt}
    {\zihao{-4}\songti\linespread{1.65}\selectfont
      选题性质：毕业设计~\IfSubStr{\sztu@task@type}{设计}{\SztuCheckbox{1}}{\SztuCheckbox{0}}\hspace{2em}%
                毕业论文~\IfSubStr{\sztu@task@type}{论文}{\SztuCheckbox{1}}{\SztuCheckbox{0}}\par
      选题来源：1.~科研项目\hspace{1.0em}%
                国家级~\IfStrEq{\sztu@task@projlevel}{国家级}{\SztuCheckbox{1}}{\SztuCheckbox{0}}\hspace{1.0em}%
                省部级~\IfStrEq{\sztu@task@projlevel}{省部级}{\SztuCheckbox{1}}{\SztuCheckbox{0}}\hspace{1.0em}%
                其他：\SztuUlineBox{28mm}{\zihao{-4}\songti}{\sztu@task@projother}\par
      \hspace*{5.0em}项目编号：\SztuUlineBox{56mm}{\zihao{-4}\songti}{\sztu@task@projid}\par
      \hspace*{5.0em}2.~实践项目~\IfSubStr{\sztu@task@source}{实践}{\SztuCheckbox{1}}{\SztuCheckbox{0}}\par
      \hspace*{5.0em}3.~自拟题目\hspace{1.2em}%
                教师自拟~\IfStrEq{\sztu@task@selftype}{教师自拟}{\SztuCheckbox{1}}{\SztuCheckbox{0}}\hspace{1.2em}%
                学生自拟~\IfStrEq{\sztu@task@selftype}{学生自拟}{\SztuCheckbox{1}}{\SztuCheckbox{0}}\hspace{1.2em}%
                师生共拟~\IfStrEq{\sztu@task@selftype}{师生共拟}{\SztuCheckbox{1}}{\SztuCheckbox{0}}\par
      \vspace{4pt}
      \hfill 指导教师签名：\SztuSigOrBlank{\@supervisorsign}{32mm}\hspace{8mm}\par
    }
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false]
    \sztu@bottombox{28mm}{%
      {\zihao{-4}\heiti 学院领导意见：}\par\vspace{4pt}%
      {\sztu@boxprose \sztu@task@leaderop\par}%
    }{%
      \begin{flushright}
        \zihao{-4}\songti
        签名：\SztuSigOrBlank{\@leadersign}{32mm}\hspace{14mm}\par
        \vspace{3pt}
        \SztuDateOrBlank{\sztu@task@leaderdate}\hspace{8mm}
      \end{flushright}%
    }%
  \end{sztu@formcell}
}

%% ============================================================================
%% 文书 02：开题报告
%% ============================================================================
\newcommand{\sztu@prop@bg}{}
\newcommand{\sztu@prop@content}{}
\newcommand{\sztu@prop@methods}{}
\newcommand{\sztu@prop@refs}{}
\newcommand{\sztu@prop@studate}{}
\newcommand{\sztu@prop@advop}{}
\newcommand{\sztu@prop@advdate}{}
\newcommand{\sztu@prop@leadop}{}
\newcommand{\sztu@prop@leaddate}{}

\newcommand{\SetProposalBackground}[1]{\long\def\sztu@prop@bg{#1}}
\newcommand{\SetProposalContent}[1]{\long\def\sztu@prop@content{#1}}
\newcommand{\SetProposalMethods}[1]{\long\def\sztu@prop@methods{#1}}
\newcommand{\SetProposalReferences}[1]{\long\def\sztu@prop@refs{#1}}
\newcommand{\SetProposalStudentDate}[1]{\def\sztu@prop@studate{#1}}
\newcommand{\SetProposalAdvisorOpinion}[1]{\long\def\sztu@prop@advop{#1}}
\newcommand{\SetProposalAdvisorDate}[1]{\def\sztu@prop@advdate{#1}}
\newcommand{\SetProposalLeaderOpinion}[1]{\long\def\sztu@prop@leadop{#1}}
\newcommand{\SetProposalLeaderDate}[1]{\def\sztu@prop@leaddate{#1}}

\sztu@def@stream{propbg}{ProposalBackground}{\sztu@prop@bg}
\sztu@def@stream{propcontent}{ProposalContent}{\sztu@prop@content}
\sztu@def@stream{propmethods}{ProposalMethods}{\sztu@prop@methods}
\sztu@def@stream{proprefs}{ProposalReferences}{\sztu@prop@refs}

\newlength{\sztu@prop@sum}
\newlength{\sztu@prop@cA}\newlength{\sztu@prop@cB}\newlength{\sztu@prop@cC}
\newlength{\sztu@prop@cD}\newlength{\sztu@prop@cE}\newlength{\sztu@prop@cF}

\newcommand{\RenderProposalReport}{%
  \pagestyle{sztu@formpage}%
  {\centering\zihao{-2}\bfseries\heiti\linespread{1.35}\selectfont
    深圳技术大学本科毕业论文（设计）\par 开题报告\par}
  \vspace{6pt}%
  %% 6 列精确几何垂直居中网格表头
  \setlength{\sztu@prop@sum}{\dimexpr\linewidth - 12\tabcolsep - 7\arrayrulewidth\relax}%
  \setlength{\sztu@prop@cA}{\dimexpr 0.15\sztu@prop@sum\relax}%
  \setlength{\sztu@prop@cB}{\dimexpr 0.17\sztu@prop@sum\relax}%
  \setlength{\sztu@prop@cC}{\dimexpr 0.09\sztu@prop@sum\relax}%
  \setlength{\sztu@prop@cD}{\dimexpr 0.21\sztu@prop@sum\relax}%
  \setlength{\sztu@prop@cE}{\dimexpr 0.09\sztu@prop@sum\relax}%
  \setlength{\sztu@prop@cF}{\dimexpr \sztu@prop@sum - \sztu@prop@cA - \sztu@prop@cB - \sztu@prop@cC - \sztu@prop@cD - \sztu@prop@cE\relax}%
  \begingroup
    \renewcommand{\arraystretch}{0}%
    \noindent
    \begin{tabular}{|C{\sztu@prop@cA}|C{\sztu@prop@cB}|C{\sztu@prop@cC}|C{\sztu@prop@cD}|C{\sztu@prop@cE}|C{\sztu@prop@cF}|}
      \hline
      {\heiti\makebox[3.8em][s]{题目}} &
      \multicolumn{5}{L{\dimexpr\sztu@prop@cB+\sztu@prop@cC+\sztu@prop@cD+\sztu@prop@cE+\sztu@prop@cF+8\tabcolsep+4\arrayrulewidth\relax}|}{\titlecnSingleLine} \\
      \hline
      {\heiti 学生姓名} & \SztuAuthor &
      {\heiti 学号} & \SztuStudentID &
      {\heiti 专业} & \SztuMajor \\
      \hline
      {\heiti\makebox[3.8em][s]{学院}} &
      \multicolumn{2}{C{\dimexpr\sztu@prop@cB+\sztu@prop@cC+2\tabcolsep+\arrayrulewidth\relax}|}{\SztuDepartment} &
      {\heiti 指导教师} &
      \multicolumn{2}{C{\dimexpr\sztu@prop@cE+\sztu@prop@cF+2\tabcolsep+\arrayrulewidth\relax}|}{\SztuSupervisorsCombined} \\
      \hline
    \end{tabular}\par
  \endgroup\nointerlineskip

  \begin{sztu@formcell}[height from=48mm to 500cm]
    {\zihao{-4}\bfseries\heiti 本选题的意义及国内外发展状况：}\par\vspace{4pt}
    {\sztu@boxprose \sztu@use@propbg\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[height from=48mm to 500cm]
    {\zihao{-4}\bfseries\heiti 研究内容：}\par\vspace{4pt}
    {\sztu@boxprose \sztu@use@propcontent\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[height from=44mm to 500cm]
    {\zihao{-4}\bfseries\heiti 研究方法、手段及步骤：}\par\vspace{4pt}
    {\sztu@boxprose \sztu@use@propmethods\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[height from=42mm to 500cm]
    {\zihao{-4}\bfseries\heiti 参考文献：}\par\vspace{4pt}
    {\zihao{5}\songti\linespread{1.38}\selectfont\emergencystretch=2em
     \setlength{\parindent}{0pt}\setlength{\parskip}{2.5pt}%
     \sztu@use@proprefs\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false]
    \sztu@bottombox{16mm}{%
      {\zihao{-4}\songti 学生签名：\SztuSigOrBlank{\@studentsign}{36mm}}%
    }{%
      \begin{flushright}
        \zihao{-4}\songti \SztuDateOrBlank{\sztu@prop@studate}\hspace{6mm}
      \end{flushright}%
    }%
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false]
    \sztu@bottombox{27mm}{%
      {\zihao{-4}\bfseries\heiti 指导教师意见：}\par\vspace{3pt}%
      {\sztu@boxprose \sztu@prop@advop\par}%
    }{%
      \begin{flushright}
        \zihao{-4}\songti
        签名：\SztuSigOrBlank{\@supervisorsign}{32mm}\hspace{14mm}\par
        \vspace{2pt}
        \SztuDateOrBlank{\sztu@prop@advdate}\hspace{6mm}
      \end{flushright}%
    }%
    \vspace{6pt}%
    \sztu@bottombox{27mm}{%
      {\zihao{-4}\bfseries\heiti 学院领导意见：}\par\vspace{3pt}%
      {\sztu@boxprose \sztu@prop@leadop\par}%
    }{%
      \begin{flushright}
        \zihao{-4}\songti
        签名：\SztuSigOrBlank{\@leadersign}{32mm}\hspace{14mm}\par
        \vspace{2pt}
        \SztuDateOrBlank{\sztu@prop@leaddate}\hspace{6mm}
      \end{flushright}%
    }%
  \end{sztu@formcell}
}

%% ============================================================================
%% 文书 03：指导过程记录表（支持切换「进展情况记录表」及任意行数自动跨页）
%% ============================================================================
\def\sztu@guid@title{指导过程记录表}
\newcount\sztu@guid@cnt
\newcount\sztu@guid@minrows
\sztu@guid@minrows=8
\newcommand{\sztu@guid@rows}{}

\newcommand{\SetGuidanceFormTitle}[1]{\def\sztu@guid@title{#1}}
\newcommand{\SetGuidanceMinRows}[1]{\sztu@guid@minrows=#1\relax}

\newlength{\sztu@guid@sum}
\newlength{\sztu@guid@cA}\newlength{\sztu@guid@cB}\newlength{\sztu@guid@cC}

%% 对称保底行高容器（确保空白行手写空间充足且日期与多行记录均精确垂直居中）
\newcommand{\sztu@guid@emit}[3]{%
  \multicolumn{1}{|c|}{\parbox[c][16.0mm][c]{\sztu@guid@cA}{\centering #1}} &
  #2 &
  \SztuSigOrBlank[10mm]{#3}{0pt} \\
  \hline
}

\NewDocumentCommand{\AddGuidanceRecord}{O{\@supervisorsign} m +m}{%
  \global\advance\sztu@guid@cnt by 1\relax
  \g@addto@macro\sztu@guid@rows{\sztu@guid@emit{#2}{#3}{#1}}%
}

\newcommand{\RenderGuidanceLog}{%
  \pagestyle{sztu@formpage}%
  {\centering\zihao{-2}\bfseries\heiti\linespread{1.35}\selectfont
    深圳技术大学本科毕业论文（设计）\par \sztu@guid@title\par}
  \vspace{8pt}%
  {\zihao{-4}\heiti\linespread{1.65}\selectfont
    \noindent\begin{tabular}{@{}l@{\hspace{0.55em}}p{\dimexpr\linewidth-5.6em\relax}@{}}
      \makebox[4.0em][s]{题目}： & {\songti\emergencystretch=2em \titlecnSingleLine} \\
      \makebox[4.0em][s]{学生姓名}： & {\songti \SztuAuthor}
    \end{tabular}\par}
  \vspace{6pt}%

  \loop\ifnum\sztu@guid@cnt<\sztu@guid@minrows
    \global\advance\sztu@guid@cnt by 1\relax
    \g@addto@macro\sztu@guid@rows{\sztu@guid@emit{}{}{}}%
  \repeat

  \setlength{\sztu@guid@sum}{\dimexpr\linewidth - 6\tabcolsep - 4\arrayrulewidth\relax}%
  \setlength{\sztu@guid@cA}{\dimexpr 0.15\sztu@guid@sum\relax}%
  \setlength{\sztu@guid@cB}{\dimexpr 0.64\sztu@guid@sum\relax}%
  \setlength{\sztu@guid@cC}{\dimexpr \sztu@guid@sum - \sztu@guid@cA - \sztu@guid@cB\relax}%

  \begingroup
    \zihao{5}\songti
    \renewcommand{\arraystretch}{0}%
    \setlength{\LTpre}{0pt}%
    \setlength{\LTpost}{0pt}%
    \begin{longtable}{|C{\sztu@guid@cA}|L{\sztu@guid@cB}|C{\sztu@guid@cC}|}
      \hline
      \multicolumn{3}{|C{\dimexpr\linewidth-2\tabcolsep-2\arrayrulewidth\relax}|}{\zihao{4}\heiti 指导教师对学生论文（设计）指导过程记录} \\
      \hline
      {\heiti 时间} &
      \multicolumn{1}{C{\sztu@guid@cB}|}{\heiti 讨论内容（包括存在的问题和改进措施）} &
      {\heiti 指导教师签名} \\
      \hline
      \endfirsthead
      \hline
      \multicolumn{3}{|C{\dimexpr\linewidth-2\tabcolsep-2\arrayrulewidth\relax}|}{\zihao{4}\heiti 指导教师对学生论文（设计）指导过程记录（续）} \\
      \hline
      {\heiti 时间} &
      \multicolumn{1}{C{\sztu@guid@cB}|}{\heiti 讨论内容（包括存在的问题和改进措施）} &
      {\heiti 指导教师签名} \\
      \hline
      \endhead
      \sztu@guid@rows
    \end{longtable}%
  \endgroup
}

%% ============================================================================
%% 文书 04：中期检查表
%% ============================================================================
\newcommand{\sztu@mid@outline}{}
\newcommand{\sztu@mid@progress}{}
\newcommand{\sztu@mid@advop}{}
\newcommand{\sztu@mid@advdate}{}
\newcommand{\sztu@mid@grpop}{}
\newcommand{\sztu@mid@grpdate}{}

\def\sztu@mid@rA{0}
\def\sztu@mid@rB{0}
\def\sztu@mid@rC{0}
\def\sztu@mid@rD{0}
\def\sztu@mid@rE{0}
\def\sztu@mid@rF{0}

\pgfkeys{
  /sztu/midterm/.is family, /sztu/midterm,
  progress/.store in   = \sztu@mid@rA,
  attitude/.store in   = \sztu@mid@rB,
  literature/.store in = \sztu@mid@rC,
  quality/.store in    = \sztu@mid@rD,
  changed/.store in    = \sztu@mid@rE,
  ontime/.store in     = \sztu@mid@rF,
}

\newcommand{\SetMidtermOutline}[1]{\long\def\sztu@mid@outline{#1}}
\newcommand{\SetMidtermProgress}[1]{\long\def\sztu@mid@progress{#1}}
\newcommand{\SetMidtermEvaluation}[1]{\pgfkeys{/sztu/midterm,#1}}
\newcommand{\SetMidtermAdvisorOpinion}[1]{\long\def\sztu@mid@advop{#1}}
\newcommand{\SetMidtermAdvisorDate}[1]{\def\sztu@mid@advdate{#1}}
\newcommand{\SetMidtermGroupOpinion}[1]{\long\def\sztu@mid@grpop{#1}}
\newcommand{\SetMidtermGroupDate}[1]{\def\sztu@mid@grpdate{#1}}

\sztu@def@stream{midoutline}{MidtermOutline}{\sztu@mid@outline}
\sztu@def@stream{midprogress}{MidtermProgress}{\sztu@mid@progress}

\newlength{\sztu@mid@sum}
\newlength{\sztu@mid@cA}\newlength{\sztu@mid@cB}\newlength{\sztu@mid@cC}\newlength{\sztu@mid@cD}

\newcommand{\sztu@chk@eq}[2]{\ifnum#1=#2\relax\SztuCheckbox{1}\else\SztuCheckbox{0}\fi}

\newcommand{\RenderMidtermCheck}{%
  \pagestyle{sztu@formpage}%
  {\centering\zihao{-2}\bfseries\xiaobiaosong\linespread{1.35}\selectfont
    深圳技术大学本科毕业论文（设计）\par 中期检查表\par}
  \vspace{6pt}%
  \setlength{\sztu@mid@sum}{\dimexpr\linewidth - 8\tabcolsep - 5\arrayrulewidth\relax}%
  \setlength{\sztu@mid@cA}{\dimexpr 0.17\sztu@mid@sum\relax}%
  \setlength{\sztu@mid@cB}{\dimexpr 0.32\sztu@mid@sum\relax}%
  \setlength{\sztu@mid@cC}{\dimexpr 0.20\sztu@mid@sum\relax}%
  \setlength{\sztu@mid@cD}{\dimexpr \sztu@mid@sum - \sztu@mid@cA - \sztu@mid@cB - \sztu@mid@cC\relax}%

  \begingroup
    \renewcommand{\arraystretch}{0}%
    \noindent
    \begin{tabular}{|C{\sztu@mid@cA}|C{\sztu@mid@cB}|C{\sztu@mid@cC}|C{\sztu@mid@cD}|}
      \hline
      {\heiti 学生姓名} & \SztuAuthor & {\heiti 学院} & \SztuDepartment \\
      \hline
      {\heiti 专业} & \SztuMajor & {\heiti 班级} & \SztuClass \\
      \hline
      {\heiti 指导教师} & \SztuSupervisorsCombined & {\heiti 中期检查时间} & \SztuMidtermDate \\
      \hline
      {\heiti 论文题目} &
      \multicolumn{3}{L{\dimexpr\sztu@mid@cB+\sztu@mid@cC+\sztu@mid@cD+4\tabcolsep+2\arrayrulewidth\relax}|}{\titlecnSingleLine} \\
      \hline
    \end{tabular}\par
  \endgroup\nointerlineskip

  \begin{sztu@formcell}[height from=64mm to 500cm]
    {\zihao{-4}\bfseries\songti 毕业论文（设计）的目录和主要研究内容：}\par\vspace{4pt}
    {\sztu@boxprose \sztu@use@midoutline\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[height from=64mm to 500cm]
    {\zihao{-4}\bfseries\songti 毕业论文（设计）工作进展情况（详述）：}\par\vspace{4pt}
    {\sztu@boxprose \sztu@use@midprogress\par}
  \end{sztu@formcell}

  %% 指导教师与审查小组栏目
  \begin{sztu@formcell}[breakable=false, top=4pt, bottom=4pt]
    {\zihao{-4}\bfseries\heiti 指导教师填写栏目（在正确项后方框内划$\surd$）}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, top=4pt, bottom=4pt]
    1、毕业论文（设计）进展情况：\par\vspace{2pt}
    \hspace*{1.5em}（1）提前完成~\sztu@chk@eq{\sztu@mid@rA}{1}；\hspace{2.2em}%
    （2）正常进行~\sztu@chk@eq{\sztu@mid@rA}{2}；\hspace{2.2em}%
    （3）延期滞后~\sztu@chk@eq{\sztu@mid@rA}{3}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, top=4pt, bottom=4pt]
    2、学生对毕业论文（设计）的认真程度：\par\vspace{2pt}
    \hspace*{1.5em}（1）认真~\sztu@chk@eq{\sztu@mid@rB}{1}；\hspace{3.2em}%
    （2）较认真~\sztu@chk@eq{\sztu@mid@rB}{2}；\hspace{2.7em}%
    （3）不认真~\sztu@chk@eq{\sztu@mid@rB}{3}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, top=4pt, bottom=4pt]
    3、查阅文献资料的能力：\par\vspace{2pt}
    \hspace*{1.5em}（1）强~\sztu@chk@eq{\sztu@mid@rC}{1}；\hspace{3.7em}%
    （2）一般~\sztu@chk@eq{\sztu@mid@rC}{2}；\hspace{3.2em}%
    （3）差~\sztu@chk@eq{\sztu@mid@rC}{3}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, top=4pt, bottom=4pt]
    4、已完成的毕业论文（设计）中期质量评价：\par\vspace{2pt}
    \hspace*{1.5em}（1）好~\sztu@chk@eq{\sztu@mid@rD}{1}；\hspace{3.7em}%
    （2）中~\sztu@chk@eq{\sztu@mid@rD}{2}；\hspace{3.7em}%
    （3）差~\sztu@chk@eq{\sztu@mid@rD}{3}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, top=4pt, bottom=4pt]
    5、毕业论文（设计）方向有无更改：\hspace{1.2em}%
    （1）有~\sztu@chk@eq{\sztu@mid@rE}{1}；\hspace{3.2em}%
    （2）无~\sztu@chk@eq{\sztu@mid@rE}{2}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, top=4pt, bottom=4pt]
    6、对能否按期完成毕业论文（设计）的评估：\hspace{0.8em}%
    （1）能~\sztu@chk@eq{\sztu@mid@rF}{1}；\hspace{2.6em}%
    （2）否~\sztu@chk@eq{\sztu@mid@rF}{2}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false]
    \sztu@bottombox{36mm}{%
      {\zihao{-4}\songti 存在的问题及后期指导工作意见：}\par\vspace{4pt}%
      {\sztu@boxprose \sztu@mid@advop\par}%
    }{%
      \begin{flushright}
        \zihao{-4}\songti
        指导教师签名：\SztuSigOrBlank{\@supervisorsign}{32mm}\hspace{12mm}\par
        \vspace{2pt}
        \SztuDateOrBlank{\sztu@mid@advdate}\hspace{6mm}
      \end{flushright}%
    }%
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false]
    \sztu@bottombox{28mm}{%
      {\zihao{-4}\songti 审查小组检查意见：}\par\vspace{4pt}%
      {\sztu@boxprose \sztu@mid@grpop\par}%
    }{%
      \begin{flushright}
        \zihao{-4}\songti
        审查小组负责人签名：\SztuSigOrBlank{\@leadersign}{32mm}\hspace{12mm}\par
        \vspace{2pt}
        \SztuDateOrBlank{\sztu@mid@grpdate}\hspace{6mm}
      \end{flushright}%
    }%
  \end{sztu@formcell}
}

%% ============================================================================
%% 文书 06：人工智能工具使用声明（独立归档表，与 05-毕业论文共享同一套登记数据）
%% ============================================================================
\newcommand{\RenderAIStatement}{%
  \pagestyle{empty}%
  \begingroup
    \linespread{1.0}\selectfont
    \vspace*{-3mm}%
    {\centering\fontsize{19pt}{25pt}\selectfont\bfseries\xiaobiaosong
      深圳技术大学本科毕业论文（设计）\par 人工智能工具使用声明\par}%
    \vspace{7pt}%
    \SztuRenderAIStatementBody
  \endgroup
}

%% ============================================================================
%% 文书 07：指导教师评审表
%% ============================================================================
\newcommand{\sztu@adv@comment}{}
\newcommand{\sztu@adv@division}{}
\newcommand{\sztu@adv@score}{}
\newcommand{\sztu@adv@signdate}{}

\newcommand{\SetAdvisorComment}[1]{\long\def\sztu@adv@comment{#1}}
\newcommand{\SetAdvisorDivision}[1]{\long\def\sztu@adv@division{#1}}
\newcommand{\SetAdvisorScore}[1]{\def\sztu@adv@score{#1}}
\newcommand{\SetAdvisorSignDate}[1]{\def\sztu@adv@signdate{#1}}

\newlength{\sztu@two@sum}
\newlength{\sztu@two@cA}\newlength{\sztu@two@cB}

\newcommand{\sztu@init@twocol}{%
  \setlength{\sztu@two@sum}{\dimexpr\linewidth - 4\tabcolsep - 3\arrayrulewidth\relax}%
  \setlength{\sztu@two@cA}{\dimexpr 0.50\sztu@two@sum\relax}%
  \setlength{\sztu@two@cB}{\dimexpr \sztu@two@sum - \sztu@two@cA\relax}%
}

\newcommand{\RenderAdvisorReview}{%
  \pagestyle{empty}%
  {\centering\zihao{-2}\bfseries\heiti\linespread{1.35}\selectfont
    深圳技术大学本科毕业论文（设计）\par 指导教师评审表\par}
  \vspace{8pt}%
  \sztu@topmeta@two{学院}{\SztuDepartment}{专业}{\SztuMajor}%
  \sztu@init@twocol
  \begingroup
    \renewcommand{\arraystretch}{0}%
    \noindent
    \begin{tabular}{|L{\sztu@two@cA}|L{\sztu@two@cB}|}
      \hline
      \multicolumn{2}{|L{\dimexpr\sztu@two@cA+\sztu@two@cB+2\tabcolsep+\arrayrulewidth\relax}|}{{\heiti 论文（设计）题目：}\hspace{0.25em}\titlecnSingleLine} \\
      \hline
      {\heiti 姓名：}\hspace{0.25em}\SztuAuthor & {\heiti 学号：}\hspace{0.25em}\SztuStudentID \\
      \hline
      {\heiti 指导教师姓名：}\hspace{0.25em}\SztuSupervisorsCombined & {\heiti 职称：}\hspace{0.25em}\SztuSupervisorTitle \\
      \hline
    \end{tabular}\par
  \endgroup\nointerlineskip

  \begin{sztu@formcell}[breakable=false]
    \sztu@bottombox{104mm}{%
      {\zihao{-4}\heiti 指导教师评语}{\zihao{5}\songti （从选题价值和难度、工作量、工作态度、材料翔实性与论证严密性、创新性、撰写水平与规范性等方面进行评述）：}\par\vspace{5pt}%
      {\sztu@boxprose \sztu@adv@comment\par}%
    }{%
      \noindent\hbox to \linewidth{%
        \hspace*{28mm}{\zihao{-4}\heiti 指导教师签名：}\SztuSigOrBlank{\@supervisorsign}{32mm}%
        \hfill
        {\zihao{-4}\songti \SztuDateOrBlank{\sztu@adv@signdate}}\hspace{4mm}%
      }%
    }%
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, height from=28mm to 60mm]
    {\zihao{-4}\heiti 毕业论文（设计）的分工情况：}{\zihao{5}\songti （合作一个论文（设计）题目时填写）}\par\vspace{4pt}
    {\sztu@boxprose \sztu@adv@division\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, top=6pt, bottom=6pt]
    {\zihao{-4}\heiti 建议成绩：}\hspace{0.5em}{\zihao{4}\songti \sztu@adv@score}
  \end{sztu@formcell}
}

%% ============================================================================
%% 文书 08：评阅人评审表
%% ============================================================================
\newcommand{\sztu@rev@comment}{}
\newcommand{\sztu@rev@score}{}
\newcommand{\sztu@rev@signdate}{}

\newcommand{\SetReviewerComment}[1]{\long\def\sztu@rev@comment{#1}}
\newcommand{\SetReviewerScore}[1]{\def\sztu@rev@score{#1}}
\newcommand{\SetReviewerSignDate}[1]{\def\sztu@rev@signdate{#1}}

\newcommand{\RenderPeerReview}{%
  \pagestyle{empty}%
  {\centering\zihao{-2}\bfseries\heiti\linespread{1.35}\selectfont
    深圳技术大学本科毕业论文（设计）\par 评阅人评审表\par}
  \vspace{8pt}%
  \sztu@topmeta@two{学院}{\SztuDepartment}{专业}{\SztuMajor}%
  \sztu@init@twocol
  \begingroup
    \renewcommand{\arraystretch}{0}%
    \noindent
    \begin{tabular}{|L{\sztu@two@cA}|L{\sztu@two@cB}|}
      \hline
      \multicolumn{2}{|L{\dimexpr\sztu@two@cA+\sztu@two@cB+2\tabcolsep+\arrayrulewidth\relax}|}{{\heiti 论文（设计）题目：}\hspace{0.25em}\titlecnSingleLine} \\
      \hline
      {\heiti 姓名：}\hspace{0.25em}\SztuAuthor & {\heiti 学号：}\hspace{0.25em}\SztuStudentID \\
      \hline
      {\heiti 评阅教师姓名：}\hspace{0.25em}\SztuReviewer & {\heiti 职称：}\hspace{0.25em}\SztuReviewerTitle \\
      \hline
    \end{tabular}\par
  \endgroup\nointerlineskip

  \begin{sztu@formcell}[breakable=false]
    \sztu@bottombox{136mm}{%
      {\zihao{-4}\heiti 评阅教师评语}{\zihao{5}\songti （从选题价值和难度、工作量、材料翔实性与论证严密性、创新性、撰写的水平与规范性等方面进行评述）：}\par\vspace{5pt}%
      {\sztu@boxprose \sztu@rev@comment\par}%
    }{%
      \noindent\hbox to \linewidth{%
        \hspace*{34mm}{\zihao{-4}\heiti 签名：}\SztuSigOrBlank{\@reviewersign}{32mm}%
        \hfill
        {\zihao{-4}\songti \SztuDateOrBlank{\sztu@rev@signdate}}\hspace{4mm}%
      }%
    }%
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, top=6pt, bottom=6pt]
    {\zihao{-4}\heiti 建议成绩：}\hspace{0.5em}{\zihao{4}\songti \sztu@rev@score}
  \end{sztu@formcell}
}

%% ============================================================================
%% 文书 10 & 12 公共 7 列表头（答辩记录表 / 答辩修改意见表）
%% ============================================================================
\newlength{\sztu@def@sum}
\newlength{\sztu@def@cA}\newlength{\sztu@def@cB}\newlength{\sztu@def@cC}
\newlength{\sztu@def@cD}\newlength{\sztu@def@cE}\newlength{\sztu@def@cF}\newlength{\sztu@def@cG}

\newcommand{\sztu@render@defense@header}{%
  \noindent\hbox to \linewidth{%
    {\zihao{-4}\heiti 答辩时间：}\SztuUlineBox{54mm}{\zihao{-4}\songti}{\SztuDefenseDate}%
    \hfill
    {\zihao{-4}\heiti 地点：}\SztuUlineBox{46mm}{\zihao{-4}\songti}{\SztuDefensePlace}%
  }\par\vspace{5pt}%
  \setlength{\sztu@def@sum}{\dimexpr\linewidth - 14\tabcolsep - 8\arrayrulewidth\relax}%
  \setlength{\sztu@def@cA}{\dimexpr 0.13\sztu@def@sum\relax}%
  \setlength{\sztu@def@cB}{\dimexpr 0.13\sztu@def@sum\relax}%
  \setlength{\sztu@def@cC}{\dimexpr 0.09\sztu@def@sum\relax}%
  \setlength{\sztu@def@cD}{\dimexpr 0.25\sztu@def@sum\relax}%
  \setlength{\sztu@def@cE}{\dimexpr 0.11\sztu@def@sum\relax}%
  \setlength{\sztu@def@cF}{\dimexpr 0.09\sztu@def@sum\relax}%
  \setlength{\sztu@def@cG}{\dimexpr \sztu@def@sum - \sztu@def@cA - \sztu@def@cB - \sztu@def@cC - \sztu@def@cD - \sztu@def@cE - \sztu@def@cF\relax}%
  \begingroup
    \renewcommand{\arraystretch}{0}%
    \noindent
    \begin{tabular}{|C{\sztu@def@cA}|C{\sztu@def@cB}|C{\sztu@def@cC}|C{\sztu@def@cD}|C{\sztu@def@cE}|C{\sztu@def@cF}|C{\sztu@def@cG}|}
      \hline
      {\heiti 题\quad 目} &
      \multicolumn{2}{L{\dimexpr\sztu@def@cB+\sztu@def@cC+2\tabcolsep+\arrayrulewidth\relax}|}{\titlecnSingleLine} &
      {\heiti 指导教师} & \SztuSupervisorsCombined &
      {\heiti 职称} & \SztuSupervisorTitle \\
      \hline
      {\heiti 学生姓名} & \SztuAuthor &
      {\heiti 专业} & \SztuMajor &
      {\heiti 学号} &
      \multicolumn{2}{C{\dimexpr\sztu@def@cF+\sztu@def@cG+2\tabcolsep+\arrayrulewidth\relax}|}{\SztuStudentID} \\
      \hline
    \end{tabular}\par
  \endgroup\nointerlineskip
}

%% 文书 10：答辩记录表
\newcount\sztu@qa@cnt
\newcommand{\sztu@qa@list}{}
\newcommand{\sztu@def@freetext}{}
\newcommand{\sztu@def@members}{}
\newcommand{\sztu@def@recorder}{}
\newcommand{\sztu@def@chair}{}
\newcommand{\sztu@def@signdate}{}

\NewDocumentCommand{\AddDefenseQA}{+m +m}{%
  \global\advance\sztu@qa@cnt by 1\relax
  \edef\sztu@tmp@idx{\the\sztu@qa@cnt}%
  \expandafter\g@addto@macro\expandafter\sztu@qa@list\expandafter{%
    \expandafter\sztu@emit@qa\expandafter{\sztu@tmp@idx}{#1}{#2}%
  }%
}
\newcommand{\sztu@emit@qa}[3]{%
  \noindent\textbf{问题~#1：}#2\par
  \noindent\textbf{回\quad 答：}#3\par\vspace{4pt}%
}
\newcommand{\SetDefenseRecordFreeText}[1]{\long\def\sztu@def@freetext{#1}}
\newcommand{\SetDefenseMembers}[1]{\def\sztu@def@members{#1}}
\newcommand{\SetDefenseRecorder}[1]{\def\sztu@def@recorder{#1}}
\newcommand{\SetDefenseChair}[1]{\def\sztu@def@chair{#1}}
\newcommand{\SetDefenseSignDate}[1]{\def\sztu@def@signdate{#1}}

\newcommand{\RenderDefenseRecord}{%
  \pagestyle{empty}%
  {\centering\zihao{-2}\bfseries\heiti\linespread{1.35}\selectfont
    深圳技术大学本科毕业论文（设计）\par 答辩记录表\par}
  \vspace{8pt}%
  \sztu@render@defense@header
  \begin{sztu@formcell}
    \sztu@bottombox{154mm}{%
      {\zihao{5}\songti 答辩小组（学院答辩委员会）对学生毕业设计（论文）的陈述提出的问题及学生的回答情况：}\par\vspace{5pt}%
      {\zihao{-4}\songti\linespread{1.38}\selectfont\emergencystretch=2em
        \sztu@qa@list
        \sztu@def@freetext\par}%
    }{%
      {\zihao{5}\songti 答辩小组（学院答辩委员会）成员名单：\sztu@def@members}\par
      \vspace{12mm}%
    }%
  \end{sztu@formcell}
  \vspace{6pt}%
  \noindent\hbox to \linewidth{%
    \zihao{5}\songti
    记录员：\makebox[26mm][l]{\sztu@def@recorder}%
    \hfill
    答辩小组（答辩委员会）组长：\makebox[28mm][l]{\sztu@def@chair}%
    \hfill
    \SztuDateOrBlank{\sztu@def@signdate}%
  }\par
}

%% ============================================================================
%% 文书 11：成绩考核表
%% ============================================================================
\newcommand{\sztu@score@members}{}
\newcommand{\sztu@score@comment}{}
\newcommand{\sztu@score@final}{}
\newcommand{\sztu@score@signdate}{}

\newcommand{\SetCommitteeMembersSign}[1]{\def\sztu@score@members{#1}}
\newcommand{\SetCommitteeComment}[1]{\long\def\sztu@score@comment{#1}}
\newcommand{\SetFinalScore}[1]{\def\sztu@score@final{#1}}
\newcommand{\SetCommitteeSignDate}[1]{\def\sztu@score@signdate{#1}}

\newcommand{\RenderScoreSheet}{%
  \pagestyle{empty}%
  {\centering\zihao{-2}\bfseries\heiti\linespread{1.35}\selectfont
    深圳技术大学本科毕业论文（设计）\par 成绩考核表\par}
  \vspace{8pt}%
  \sztu@topmeta@two{学院}{\SztuDepartment}{专业}{\SztuMajor}%
  \sztu@init@twocol
  \begingroup
    \renewcommand{\arraystretch}{0}%
    \noindent
    \begin{tabular}{|L{\sztu@two@cA}|L{\sztu@two@cB}|}
      \hline
      \multicolumn{2}{|L{\dimexpr\sztu@two@cA+\sztu@two@cB+2\tabcolsep+\arrayrulewidth\relax}|}{{\heiti 论文（设计）题目：}\hspace{0.25em}\titlecnSingleLine} \\
      \hline
      {\heiti 姓名：}\hspace{0.25em}\SztuAuthor & {\heiti 学号：}\hspace{0.25em}\SztuStudentID \\
      \hline
    \end{tabular}\par
  \endgroup\nointerlineskip

  \begin{sztu@formcell}[breakable=false, height from=26mm to 45mm]
    {\zihao{-4}\heiti 答辩小组成员签名：}\par\vspace{4pt}
    {\zihao{-4}\songti \sztu@score@members\par}
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false]
    \sztu@bottombox{108mm}{%
      {\zihao{-4}\heiti 答辩小组意见：}{\zihao{5}\songti （从选题价值和难度、工作量、工作态度、论文的创新性、论证的严密性和论文撰写规范性、答辩中表现等方面给予评价）}\par\vspace{5pt}%
      {\sztu@boxprose \sztu@score@comment\par}%
    }{%
      \noindent\hbox to \linewidth{%
        \hspace*{30mm}{\zihao{-4}\heiti 组长签名：}\SztuSigOrBlank{\@leadersign}{32mm}%
        \hfill
        {\zihao{-4}\songti \SztuDateOrBlank{\sztu@score@signdate}}\hspace{4mm}%
      }%
    }%
  \end{sztu@formcell}
  \begin{sztu@formcell}[breakable=false, top=6pt, bottom=6pt]
    {\zihao{-4}\heiti 毕业论文（设计）成绩}{\zihao{5}\heiti （如有小数点，请四舍五入保留整数）：}\hspace{0.5em}{\zihao{4}\bfseries\songti \sztu@score@final}
  \end{sztu@formcell}
}

%% ============================================================================
%% 文书 12：答辩修改意见表
%% ============================================================================
\newcommand{\sztu@revform@opinion}{}
\newcommand{\sztu@revform@members}{}
\newcommand{\sztu@revform@chair}{}
\newcommand{\sztu@revform@signdate}{}

\newcommand{\SetRevisionOpinion}[1]{\long\def\sztu@revform@opinion{#1}}
\newcommand{\SetRevisionMembers}[1]{\def\sztu@revform@members{#1}}
\newcommand{\SetRevisionChair}[1]{\def\sztu@revform@chair{#1}}
\newcommand{\SetRevisionSignDate}[1]{\def\sztu@revform@signdate{#1}}

\newcommand{\RenderRevisionForm}{%
  \pagestyle{empty}%
  {\centering\zihao{-2}\bfseries\heiti\linespread{1.35}\selectfont
    深圳技术大学本科毕业论文（设计）答辩意见表\par}
  \vspace{10pt}%
  \sztu@render@defense@header
  \begin{sztu@formcell}
    \sztu@bottombox{158mm}{%
      {\zihao{-4}\heiti 答辩小组（学院答辩委员会）对学生毕业设计（论文）提出的修改意见：}\par\vspace{6pt}%
      {\sztu@boxprose \sztu@revform@opinion\par}%
    }{%
      {\zihao{-4}\songti 答辩小组（学院答辩委员会）成员名单：\sztu@revform@members}\par
      \vspace{12mm}%
    }%
  \end{sztu@formcell}
  \vspace{6pt}%
  \noindent\hbox to \linewidth{%
    \zihao{-4}\songti
    答辩小组（答辩委员会）组长签字：\makebox[32mm][l]{\sztu@revform@chair}%
    \hfill
    \SztuDateOrBlank{\sztu@revform@signdate}\hspace{4mm}%
  }\par
}

%% ============================================================================
%% 文书 13：优秀本科毕业论文（设计）推荐表
%% ============================================================================
\def\sztu@exc@total{}
\newcommand{\sztu@exc@highlights}{}
\newcommand{\sztu@exc@advop}{}
\newcommand{\sztu@exc@advdate}{}
\newcommand{\sztu@exc@commop}{}
\newcommand{\sztu@exc@commdate}{}
\newcommand{\sztu@exc@univop}{}
\newcommand{\sztu@exc@univdate}{}

\newcommand{\SetMajorTotalStudents}[1]{\def\sztu@exc@total{#1}}
\newcommand{\SetExcellentHighlights}[1]{\long\def\sztu@exc@highlights{#1}}
\newcommand{\SetExcellentAdvisorOpinion}[1]{\long\def\sztu@exc@advop{#1}}
\newcommand{\SetExcellentAdvisorDate}[1]{\def\sztu@exc@advdate{#1}}
\newcommand{\SetExcellentCommitteeOpinion}[1]{\long\def\sztu@exc@commop{#1}}
\newcommand{\SetExcellentCommitteeDate}[1]{\def\sztu@exc@commdate{#1}}
\newcommand{\SetExcellentUnivOpinion}[1]{\long\def\sztu@exc@univop{#1}}
\newcommand{\SetExcellentUnivDate}[1]{\def\sztu@exc@univdate{#1}}

\newlength{\sztu@exc@sum}
\newlength{\sztu@exc@cA}\newlength{\sztu@exc@cB}\newlength{\sztu@exc@cC}
\newlength{\sztu@exc@cD}\newlength{\sztu@exc@cE}\newlength{\sztu@exc@cF}
\newlength{\sztu@exc@leftW}\newlength{\sztu@exc@rightW}

\newsavebox{\sztu@exc@box}
\newcommand{\sztu@exc@splitrow}[3]{%
  \begingroup
    \renewcommand{\arraystretch}{0}%
    \noindent
    \begin{tabular}{|C{\sztu@exc@leftW}|>{\raggedright\arraybackslash}m{\sztu@exc@rightW}|}
      #1 &
      \sbox{\sztu@exc@box}{%
        \begin{minipage}{\sztu@exc@rightW}
          \vspace*{5pt}%
          #3
          \vspace*{5pt}%
        \end{minipage}%
      }%
      \ifdim\dimexpr\ht\sztu@exc@box+\dp\sztu@exc@box\relax < #2\relax
        \begin{minipage}[c][#2][s]{\sztu@exc@rightW}
          \vspace*{5pt}%
          #3
          \vspace*{5pt}%
        \end{minipage}%
      \else
        \begin{minipage}[c]{\sztu@exc@rightW}
          \vspace*{5pt}%
          #3
          \vspace*{5pt}%
        \end{minipage}%
      \fi \\
      \hline
    \end{tabular}\par
  \endgroup\nointerlineskip
}

\newcommand{\RenderExcellentNomination}{%
  \pagestyle{empty}%
  {\centering\zihao{-2}\bfseries\songti 深圳技术大学优秀本科毕业论文（设计）推荐表\par}
  \vspace{6pt}%
  \sztu@topmeta@two{学院}{\SztuDepartment}{专业}{\SztuMajor}%

  \setlength{\sztu@exc@sum}{\dimexpr\linewidth - 12\tabcolsep - 7\arrayrulewidth\relax}%
  \setlength{\sztu@exc@cA}{\dimexpr 0.11\sztu@exc@sum\relax}%
  \setlength{\sztu@exc@cB}{\dimexpr 0.16\sztu@exc@sum\relax}%
  \setlength{\sztu@exc@cC}{\dimexpr 0.10\sztu@exc@sum\relax}%
  \setlength{\sztu@exc@cD}{\dimexpr 0.21\sztu@exc@sum\relax}%
  \setlength{\sztu@exc@cE}{\dimexpr 0.22\sztu@exc@sum\relax}%
  \setlength{\sztu@exc@cF}{\dimexpr \sztu@exc@sum - \sztu@exc@cA - \sztu@exc@cB - \sztu@exc@cC - \sztu@exc@cD - \sztu@exc@cE\relax}%

  \setlength{\sztu@exc@leftW}{\dimexpr \sztu@exc@cA + \sztu@exc@cB + 2\tabcolsep + \arrayrulewidth\relax}%
  \setlength{\sztu@exc@rightW}{\dimexpr \linewidth - \sztu@exc@leftW - 4\tabcolsep - 3\arrayrulewidth\relax}%

  \begingroup
    \renewcommand{\arraystretch}{0}%
    \noindent
    \begin{tabular}{|C{\sztu@exc@cA}|C{\sztu@exc@cB}|C{\sztu@exc@cC}|C{\sztu@exc@cD}|C{\sztu@exc@cE}|C{\sztu@exc@cF}|}
      \hline
      {\heiti 姓名} & \SztuAuthor &
      {\heiti 学号} & \SztuStudentID &
      {\heiti 指导教师} & \SztuSupervisorsCombined \\
      \hline
      \multicolumn{2}{|C{\sztu@exc@leftW}|}{{\heiti 论文题目}} &
      \multicolumn{4}{L{\sztu@exc@rightW}|}{\titlecnSingleLine} \\
      \hline
      \multicolumn{2}{|C{\sztu@exc@leftW}|}{{\heiti 论文答辩日期\par（是否通过）}} &
      \multicolumn{2}{C{\dimexpr\sztu@exc@cC+\sztu@exc@cD+2\tabcolsep+\arrayrulewidth\relax}|}{通过~\ifdefempty{\@defensedate}{20\quad 年\quad 月\quad 日}{\@defensedate}\par 本科论文答辩} &
      {\heiti 所在专业毕\par 业总人数} &
      \sztu@exc@total \\
      \hline
    \end{tabular}\par
  \endgroup\nointerlineskip

  \sztu@exc@splitrow{{\heiti 论文的主要新\par 见解、理论意\par 义或应用价值}}{40mm}{%
    {\zihao{5}\songti\linespread{1.35}\selectfont\emergencystretch=2em
     \setlength{\parindent}{2\ccwd}\sztu@exc@highlights\par}%
    \vfill
  }
  \sztu@exc@splitrow{{\heiti 指导教师\par 推荐意见}}{39mm}{%
    {\zihao{5}\songti\linespread{1.35}\selectfont\emergencystretch=2em
     \setlength{\parindent}{2\ccwd}\sztu@exc@advop\par}%
    \vfill
    \begin{flushright}
      \zihao{5}\songti
      指导教师：\SztuSigOrBlank[10mm]{\@supervisorsign}{26mm}\hspace{8mm}\par
      \SztuDateOrBlank{\sztu@exc@advdate}\hspace{4mm}
    \end{flushright}
  }
  \sztu@exc@splitrow{{\heiti 答辩委员会\par 意见}}{30mm}{%
    {\zihao{5}\songti\linespread{1.35}\selectfont\emergencystretch=2em
     \setlength{\parindent}{2\ccwd}\sztu@exc@commop\par}%
    \vfill
    \begin{flushright}
      \zihao{5}\songti
      签字：\SztuSigOrBlank[10mm]{\@leadersign}{26mm}\hspace{10mm}\par
      学院公章：\SztuSigOrBlank[16mm]{\@collegeseal}{26mm}\hspace{10mm}\par
      \SztuDateOrBlank{\sztu@exc@commdate}\hspace{4mm}
    \end{flushright}
  }
  \sztu@exc@splitrow{{\heiti 学校意见}}{22mm}{%
    {\zihao{5}\songti\linespread{1.35}\selectfont\emergencystretch=2em
     \setlength{\parindent}{2\ccwd}\sztu@exc@univop\par}%
    \vfill
    \begin{flushright}
      \zihao{5}\songti
      签字（公章）：\hspace{30mm}\par
      \SztuDateOrBlank{\sztu@exc@univdate}\hspace{4mm}
    \end{flushright}
  }
  \vspace{4pt}%
  {\noindent\zihao{5}\bfseries\songti 注：此表一式三份，教务部一份，学院两份，一份学院留档，另一份存入学生毕业论文（设计）档案袋中。\par}
}

%% ============================================================================
%% 文书 14：毕业论文（设计）档案袋封面
%% ============================================================================
\def\sztu@arch@score{}
\newcommand{\SetArchiveScore}[1]{\def\sztu@arch@score{#1}}

\newcommand{\sztu@arch@items}{%
  1.~任务书         & 7.~答辩记录表 \\
  2.~开题报告       & 8.~成绩考核表 \\
  3.~指导过程记录表 & 9.~毕业论文（设计）（含诚信声明） \\
  4.~中期检查表     & 10.~人工智能工具使用声明 \\
  5.~指导教师评审表 & 11.~其他 \\
  6.~评阅人评审表   & \\
}
\newcommand{\SetArchiveItems}[1]{\long\def\sztu@arch@items{#1}}

\newcommand{\RenderArchiveCover}{%
  \pagestyle{empty}%
  \begingroup
    \setlength{\parindent}{0pt}%
    \vspace*{4mm}
    {\centering
      \includegraphics[width=26mm]{sztu.png}\par
      \vspace{13mm}
      {\fontsize{21pt}{28pt}\selectfont\bfseries\xiaobiaosong 深圳技术大学本科毕业论文（设计）\par}
    }
    \vspace{14mm}
    {\centering
      \renewcommand{\arraystretch}{2.2}%
      \begin{tabular}{@{}l@{}c@{\hspace{1.4em}}l@{}c@{}}
        {\zihao{3}\xiaobiaosong\makebox[4.2em][s]{学院}：} &
          \SztuUlineBox{44mm}{\zihao{4}\songti}{\SztuDepartment} &
        {\zihao{3}\xiaobiaosong\makebox[4.2em][s]{专业}：} &
          \SztuUlineBox{44mm}{\zihao{4}\songti}{\SztuMajor} \\
        {\zihao{3}\xiaobiaosong\makebox[4.2em][s]{学生姓名}：} &
          \SztuUlineBox{44mm}{\zihao{4}\songti}{\SztuAuthor} &
        {\zihao{3}\xiaobiaosong\makebox[4.2em][s]{学号}：} &
          \SztuUlineBox{44mm}{\zihao{4}\songti}{\SztuStudentID} \\
        {\zihao{3}\xiaobiaosong\makebox[4.2em][s]{导师姓名}：} &
          \SztuUlineBox{44mm}{\zihao{4}\songti}{\SztuSupervisorsCombined} &
        {\zihao{3}\xiaobiaosong\makebox[4.2em][s]{论文成绩}：} &
          \SztuUlineBox{44mm}{\zihao{4}\songti}{\sztu@arch@score} \\
      \end{tabular}\par
    }
    \vspace{14mm}
    {\centering
      \begin{minipage}{150mm}
        {\zihao{3}\xiaobiaosong 档案内容：\par}
        \vspace{4mm}
        {\zihao{4}\xiaobiaosong\renewcommand{\arraystretch}{1.85}%
          \noindent
          \begin{tabular}{@{}p{64mm}@{\hspace{4mm}}p{82mm}@{}}
            \sztu@arch@items
          \end{tabular}\par
        }
      \end{minipage}\par
    }
  \endgroup
}

\endinput
