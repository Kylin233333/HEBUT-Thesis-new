\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hebutthesis}

\LoadClass[twoside,openright]{report}

% ---- Page geometry (写作指南 1.2.1) ----
\RequirePackage[paperwidth=21cm, paperheight=29.7cm,
                top=34mm, bottom=25mm,
                left=27mm, right=27mm,
                headheight=15pt, headsep=18pt,
                footskip=14pt]{geometry}

% ---- Core packages ----
\RequirePackage[heading=true, zihao=-4, linespread=1.25, UTF8, scheme=chinese]{ctex}
\RequirePackage{graphicx}
\RequirePackage[colorlinks=true, linkcolor=black, urlcolor=black,
                citecolor=black, bookmarksopen=true]{hyperref}
\RequirePackage{bookmark}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{bm}
\RequirePackage{mathtools}
\RequirePackage{float}
\RequirePackage{fancybox}
\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{array}
\RequirePackage{ulem}
\RequirePackage{fancyhdr}
\RequirePackage[most]{tcolorbox}
\RequirePackage[font=small]{caption}
\RequirePackage{bicaption}
\RequirePackage[backend=biber, style=gb7714-2025, sorting=none, gbalign=left]{biblatex}
\RequirePackage{parskip}
\RequirePackage{subfig}
\RequirePackage[export]{adjustbox}
\RequirePackage{algorithm}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{ifthen}
\RequirePackage{etoolbox}
\RequirePackage{setspace}
\RequirePackage{fontspec}
% 公式字体采用 Times 风格，对应写作指南中的 Times New Roman 要求
\RequirePackage{newtxmath}
\RequirePackage{pifont}
\RequirePackage[perpage]{footmisc}

% ---- Fonts ----
\setmainfont{Times New Roman}
\setCJKfamilyfont{TheSongTi}
[
    Path = fonts/,
    UprightFont = Songti_SC_Light.ttf,
    BoldFont    = Songti_SC_Bold.ttf
]
{Songti_SC_Light.ttf}
\renewcommand{\songti}{\CJKfamily{TheSongTi}}

\addbibresource{bibliography.bib}
\renewcommand*{\bibfont}{\linespread{1.25}\zihao{5}\selectfont}
\setlength{\bibitemsep}{0pt}
\setlength{\bibparsep}{0pt}
\allowdisplaybreaks
\DeclareMathOperator*{\argmax}{arg\ max\ }
\DeclareMathOperator*{\argmin}{arg\ min\ }
\graphicspath{{./figures/}}

% ---- Document type switch ----
\newif\if@isdesign
\DeclareOption{thesis}{\@isdesigntrue}
\DeclareOption{design}{\@isdesignfalse}

% ---- User variable commands ----
\newcommand{\logo}[1]{\def\hebutthesis@logo{#1}}
\newcommand{\titleone}[1]{\def\hebutthesis@titleone{#1}}
\newcommand{\titletwo}[1]{\def\hebutthesis@titletwo{#1}}
\newcommand{\deletetitletwo}[1]{\def\hebutthesis@deletetitletwo{#1}}
\newcommand{\englishtitle}[1]{\def\hebutthesis@englishtitle{#1}}
\def\hebutthesis@deleteenglishtitle{0}
\newcommand{\deleteenglishtitle}[1]{\def\hebutthesis@deleteenglishtitle{#1}}
\renewcommand{\author}[1]{\def\hebutthesis@author{#1}}
\newcommand{\studentID}[1]{\def\hebutthesis@studentID{#1}}
\newcommand{\college}[1]{\def\hebutthesis@college{#1}}
\newcommand{\major}[1]{\def\hebutthesis@major{#1}}
\newcommand{\classname}[1]{\def\hebutthesis@classname{#1}}
\newcommand{\supervisor}[1]{\def\hebutthesis@supervisor{#1}}
\newcommand{\externalMentor}[1]{\def\hebutthesis@externalMentor{#1}}
\newcommand{\hasExternalMentor}[1]{\def\hebutthesis@hasExternalMentor{#1}}
\newcommand{\cooperationUnit}[1]{\def\hebutthesis@cooperationUnit{#1}}
\newcommand{\hasCooperationUnit}[1]{\def\hebutthesis@hasCooperationUnit{#1}}
% 2026 版“评阅者”字段已从封面移除，保留命令以兼容旧文档
\newcommand{\reviewer}[1]{\def\hebutthesis@reviewer{#1}}
\newcommand{\hebutThesisTime}[1]{\def\hebutthesis@hebutThesisTime{#1}}
\newcommand{\headertitle}[1]{\def\hebutthesis@headertitle{#1}}
\newcommand{\setyear}[1]{\def\theyear{#1}}

% ---- Cover page (写作指南 1.3.1, 论文.md/设计说明书.md 封面) ----
% 封面表格内容框宽度，以四号字（14pt）的24em为基准
\newlength{\coverboxwidth}
\setlength{\coverboxwidth}{24em}

\renewcommand{\maketitle}[0]{%
  \newgeometry{
    top        = 2.6cm,
    bottom     = 2.7cm,
    left       = 3.0cm,
    right      = 3.0cm,
    headheight = 1.0cm,
    headsep    = 0.64cm,
    footskip   = 0.79cm
  }
  \if@isdesign
    \def\doctype{毕业论文}
    \def\doctitle{毕\hspace{0.3em}业\hspace{0.3em}论\hspace{0.3em}文}
  \else
    \def\doctype{毕业设计说明书}
    \def\doctitle{毕业设计说明书}
  \fi
  \begin{titlepage}
    \hfuzz=210pt
    \begin{center}
      \ifdef{\hebutthesis@logo}
        {\IfFileExists{\hebutthesis@logo}
          {\begin{adjustbox}{max width=\textwidth}
            \includegraphics{\hebutthesis@logo}
           \end{adjustbox}\\[16pt]}
          {}}
        {}%
      \vskip 48pt

      {\fontsize{42}{0}\heiti\doctitle}

      \vskip 48pt
      \renewcommand\arraystretch{1.8}
      \begin{tabular}{rl}
        \songti\zihao{4}{题\qquad \qquad \quad 目：} &
        \kaishu\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@titleone}} \\
        \ifthenelse{\equal{\hebutthesis@deletetitletwo}{1}}
          {}
          { &
            \kaishu\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@titletwo}} \\
          }
        \ifdef{\hebutthesis@englishtitle}
          {\ifthenelse{\equal{\hebutthesis@deleteenglishtitle}{1}}
            {}
            { &
              \rmfamily\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@englishtitle}} \\
            }}
          {}
        \songti\zihao{4}{学\qquad \qquad \quad 院：} &
        \kaishu\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@college}} \\
        \songti\zihao{4}{专\qquad \qquad \quad 业：} &
        \kaishu\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@major}} \\
        \songti\zihao{4}{班\qquad \qquad \quad 级：} &
        \kaishu\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@classname}} \\
        \songti\zihao{4}{学\qquad \qquad \quad 生：} &
        \kaishu\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@author\qquad\hebutthesis@studentID}} \\
        \songti\zihao{4}{指\quad 导\quad 教\quad 师：} &
        \kaishu\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@supervisor}} \\
        \ifdef{\hebutthesis@hasExternalMentor}
          {\ifthenelse{\equal{\hebutthesis@hasExternalMentor}{1}}
            {\songti\zihao{4}{校\quad 外\quad 导\quad 师：} &
             \kaishu\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@externalMentor}} \\
            }
            {}
          }
          {}
        \ifdef{\hebutthesis@hasCooperationUnit}
          {\ifthenelse{\equal{\hebutthesis@hasCooperationUnit}{1}}
            {\songti\zihao{4}{合\quad 作\quad 单\quad 位：} &
             \kaishu\zihao{4}\uline{\makebox[\coverboxwidth][c]{\hebutthesis@cooperationUnit}} \\
            }
            {}
          }
          {}
      \end{tabular}

      \vspace*{\fill}
      {\kaishu\zihao{-4}\hebutthesis@hebutThesisTime}
    \end{center}
  \end{titlepage}
  \restoregeometry
}

% ---- 页眉文本 (写作指南 1.2.3) ----
\newcommand{\hebutthesis@runhead}{%
  \songti\zihao{5}{\theyear}届本科\doctype
}
\newcommand{\hebutthesis@headertitletext}{%
  \ifdef{\hebutthesis@headertitle}
    {\hebutthesis@headertitle}
    {\hebutthesis@titleone
     \ifdef{\hebutthesis@deletetitletwo}
       {\ifthenelse{\equal{\hebutthesis@deletetitletwo}{1}}
          {}
          {\ifdef{\hebutthesis@titletwo}{\quad\hebutthesis@titletwo}{}}}
       {\ifdef{\hebutthesis@titletwo}{\quad\hebutthesis@titletwo}{}}}
}

% ---- 原创性声明 & 版权使用授权说明 (写作指南 1.3.2) ----
\fancypagestyle{statement}{%
  \fancyhf{}
  \fancyhead[C]{\hebutthesis@runhead}
  \renewcommand{\headrulewidth}{0.5pt}
}

\newlength{\hebutthesis@oldbaselineskip}
\newcommand{\originalstatement}{%
  \setlength{\hebutthesis@oldbaselineskip}{\baselineskip}%
  \thispagestyle{statement}
  \vspace*{20bp}
  \begin{center}
    {\bfseries\songti\zihao{3}原创性声明}
  \end{center}
  \vspace{20bp}

  \songti\zihao{-4}
  \setlength{\baselineskip}{20bp}
  \if@isdesign
    本人郑重声明：所呈交的毕业论文，是本人在导师指导下，进行研究工作所取得的成果。
    除文中已经注明引用的内容外，本毕业论文不包含任何他人或集体已经发表的作品内容，
    也不包含本人为获得其他学位而使用过的材料。对本毕业论文所涉及的研究工作做出贡献
    的其他个人或集体，均已在文中以明确方式标明。本人承诺使用生成式人工智能工具时，
    严格遵守允许使用范围及要求以及禁止使用场景，确保最终学术成果的原创性和学术诚信，
    不存在学术不端行为。本毕业论文原创性声明的法律责任由本人承担。
  \else
    本人郑重声明：所呈交的毕业设计说明书，是本人在导师指导下，进行研究工作所取得的
    成果。除文中已经注明引用的内容外，本设计不包含任何他人或集体已经发表的作品内容，
    也不包含本人为获得其他学位而使用过的材料。对本设计所涉及的研究工作做出贡献的其
    他个人或集体，均已在文中以明确方式标明。本人承诺使用生成式人工智能工具时，严格
    遵守允许使用范围及要求以及禁止使用场景，确保最终学术成果的原创性和学术诚信，不
    存在学术不端行为。本毕业设计说明书原创性声明的法律责任由本人承担。
  \fi

  \vspace{2\baselineskip}
  \begin{center}
    作者签名： \hspace{8em}日期：\hspace{2em}年\hspace{2em}月\hspace{2em}日
  \end{center}

  \vspace{2\baselineskip}
  \begin{center}
    {\bfseries\songti\zihao{3}
    \if@isdesign
      关于毕业论文版权使用授权的说明
    \else
      关于毕业设计（论文）版权使用授权的说明
    \fi}
  \end{center}
  \vspace{20bp}

  \songti\zihao{-4}
  \setlength{\baselineskip}{20bp}
  \if@isdesign
    本人完全了解河北工业大学关于收集、保存、使用毕业论文的以下规定：本科生在校攻读
    学位期间毕业设计（论文）工作的知识产权单位属河北工业大学，学校有权采用影印、缩
    印、扫描、数字化或其它手段保存毕业论文；学校有权提供毕业设计（论文）全文或者部
    分内容的阅览服务；学校有权将毕业论文的全部或部分内容编入有关数据库进行检索、交
    流；学校有权向国家有关部门或者机构送交毕业论文的复印件和电子版。

    （保密的毕业论文在解密后适用本授权说明）
  \else
    本人完全了解河北工业大学关于收集、保存、使用毕业设计（论文）的以下规定：本科生
    在校攻读学位期间毕业设计（论文）工作的知识产权单位属河北工业大学，学校有权采用
    影印、缩印、扫描、数字化或其它手段保存毕业设计（论文）；学校有权提供本设计全文
    或者部分内容的阅览服务；学校有权将毕业设计（论文）的全部或部分内容编入有关数据
    库进行检索、交流；学校有权向国家有关部门或者机构送交毕业设计（论文）的复印件和
    电子版。

    （保密的毕业设计（论文）在解密后适用本授权说明）
  \fi

  \vspace{2\baselineskip}
  \begin{center}
    作者签名：\hspace{8em}日期：\hspace{2em}年\hspace{2em}月\hspace{2em}日

    \vspace{\baselineskip}
    导师签名：\hspace{8em}日期：\hspace{2em}年\hspace{2em}月\hspace{2em}日
  \end{center}
  \cleardoublepage
  \setlength{\baselineskip}{\hebutthesis@oldbaselineskip}%
}

% ---- Page styles ----
\fancyhfoffset{3pt}
\setlength\headwidth{\textwidth}
\renewcommand{\headrulewidth}{0pt}

\fancypagestyle{frontmatter}{%
  \fancyhf{}
  \fancyhead[CE]{\songti\zihao{5}\hebutthesis@headertitletext}
  \fancyhead[CO]{\hebutthesis@runhead}
  \fancyfoot[RO,LE]{\zihao{5}\thepage}
  \renewcommand{\headrulewidth}{0.5pt}
}

\fancypagestyle{bodymatter}{%
  \fancyhf{}
  \fancyhead[CE]{\songti\zihao{5}\hebutthesis@headertitletext}
  \fancyhead[CO]{\hebutthesis@runhead}
  \fancyfoot[RO,LE]{\zihao{5}-\thepage-}
  \renewcommand{\headrulewidth}{0.5pt}
}

\fancypagestyle{plain}{%
  \fancyhf{}
  \fancyhead[CE]{\songti\zihao{5}\hebutthesis@headertitletext}
  \fancyhead[CO]{\hebutthesis@runhead}
  \fancyfoot[RO,LE]{\zihao{5}\thepage}
  \renewcommand{\headrulewidth}{0.5pt}
}

% ---- Page numbering helpers ----
\newcommand{\frontmatterpagenumbering}{%
  \pagestyle{frontmatter}
  \pagenumbering{Roman}
}
\newcommand{\bodymatterpagenumbering}{%
  \pagestyle{bodymatter}
  \pagenumbering{arabic}
  \fancypagestyle{plain}{%
    \fancyhf{}
    \fancyhead[CE]{\songti\zihao{5}\hebutthesis@headertitletext}
    \fancyhead[CO]{\hebutthesis@runhead}
    \fancyfoot[RO,LE]{\zihao{5}-\thepage-}
    \renewcommand{\headrulewidth}{0.5pt}
  }
}

% ---- Chapter/section heading format (写作指南 1.3.5.1) ----
% Chapter: 黑体小二号居中, 上下各空一行
% Section: 黑体三号居左, 段前段后12磅
% Subsection: 宋体四号加粗居左, 段前段后6磅
% Subsubsection: 宋体小四号不加粗居左, 段前段后6磅, 首行缩进2字符
\ctexset{
    chapter={
        name={第,章},
        number = \chinese{chapter},
        format={\heiti\zihao{-2}\centering},
        numberformat={\heiti\zihao{-2}},
        aftername={\quad},
        beforeskip={22bp},
        afterskip={22bp},
        fixskip=true,
    },
    section={
        format={\heiti\zihao{3}\raggedright},
        numberformat={\heiti\zihao{3}},
        aftername={\quad},
        beforeskip={12bp},
        afterskip={12bp},
    },
    subsection={
        format={\bfseries\songti\zihao{4}\raggedright},
        numberformat={\bfseries\songti\zihao{4}},
        aftername={\quad},
        beforeskip={6bp},
        afterskip={6bp},
    },
    subsubsection={
        format={\songti\zihao{-4}\raggedright},
        aftername={\quad},
        beforeskip={6bp},
        afterskip={6bp},
        indent={2em},
    }
}

% ---- TOC formatting (写作指南 1.3.4) ----
% "目录" 黑体小二号, 之间空两个汉字符, 上下各空一行
\renewcommand{\cfttoctitlefont}{\hfil\heiti\zihao{-2}}
\renewcommand{\contentsname}{目\ \ \ \ \ \ \ 录}
\renewcommand{\cftdotsep}{1.5}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
% 章目录: 黑体小四号
\renewcommand{\cftchapfont}{\heiti\zihao{-4}}
\renewcommand{\cftchappagefont}{\zihao{-4}}
% 一级标题: 宋体小四号, 左缩进1字符
\renewcommand{\cftsecfont}{\songti\zihao{-4}}
\renewcommand{\cftsecpagefont}{\zihao{-4}}
\setlength{\cftsecindent}{1em}
% 二级标题: 宋体小四号, 左缩进2字符
\renewcommand{\cftsubsecfont}{\songti\zihao{-4}}
\renewcommand{\cftsubsecpagefont}{\zihao{-4}}
\setlength{\cftsubsecindent}{2em}
% 不体现三级标题
\setcounter{tocdepth}{2}
\setlength{\cftbeforetoctitleskip}{18bp}
\setlength{\cftaftertoctitleskip}{18bp}
\setlength{\cftbeforechapskip}{0.1pt}
\setlength{\cftbeforesecskip}{0.1pt}
\setlength{\cftbeforesubsecskip}{0.1pt}

% ---- Body text (写作指南 1.3.5.2) ----
\parskip=0pt
\setlength{\parindent}{2em}

% ---- Footnote setup (写作指南 1.3.5.3) ----
\newcommand{\hebutthesis@fnmark}[1]{%
  \ifnum#1>0\relax
    \ifnum#1<21\relax
      \ding{\numexpr171+#1\relax}%
    \else
      \arabic{#1}%
    \fi
  \fi
}
\renewcommand{\thefootnote}{\hebutthesis@fnmark{\value{footnote}}}
\long\def\@makefntext#1{%
  \parindent=0pt
  \noindent
  \begingroup
    \setstretch{1.0}\zihao{-5}\selectfont
    \@thefnmark\hspace{0.5em}#1%
  \endgroup
}

% ---- Caption setup (写作指南 1.3.6, 1.3.7) ----
\captionsetup[table]{labelsep=quad}
\captionsetup[figure]{labelsep=quad}
\captionsetup[bi-first]{labelsep=quad}
\captionsetup[bi-second]{labelsep=quad}
\captionsetup[figure][bi-second]{name=Figure}
\captionsetup[table][bi-second]{name=Table}
\setlength{\heavyrulewidth}{1.5pt}
\setlength{\lightrulewidth}{1pt}
\AtBeginEnvironment{table}{\zihao{5}}

% ---- Float names ----
\floatname{algorithm}{算法}

% ---- Abstract environments (写作指南 1.3.3) ----
\newenvironment{cnabstract}{%
  \vspace*{\baselineskip}
  \begin{center}
    {\heiti\zihao{-2}摘\ \ \ \ \ \ \ 要}
  \end{center}
  \vspace{\baselineskip}
  \setlength{\parindent}{2em}
}{%
  \cleardoublepage
}

\newenvironment{enabstract}{%
  \vspace*{\baselineskip}
  \begin{center}
    {\zihao{-2}ABSTRACT}
  \end{center}
  \vspace{\baselineskip}
}{%
  \cleardoublepage
}

\newcommand{\cnkeywords}[1]{%
  \vspace{\baselineskip}
  \noindent
  {\textbf{关键词：}}#1
}

\newcommand{\enkeywords}[1]{%
  \vspace{\baselineskip}
  \noindent
  {\textbf{Key words：}}#1
}

% ---- 结论 (写作指南 1.3.5) ----
\newcommand{\makeconclusion}{%
  \chapter*{结论}
  \addcontentsline{toc}{chapter}{结论}
}

% ---- 致谢 (写作指南 1.3.11) ----
\newenvironment{acknowledgments}{%
  \clearpage
  \vspace*{\baselineskip}
  \addcontentsline{toc}{chapter}{致谢}
  \begin{center}
    {\heiti\zihao{-2}致\ \ \ \ \ \ \ 谢}
  \end{center}
  \vspace{\baselineskip}
  \setstretch{1.25}\fangsong\zihao{-4}\selectfont
  % 清除 center 环境对紧随其后首段首行缩进的抑制
  \everypar{}%
  \setlength{\parindent}{2em}%
}{}

% ---- 与毕业设计（论文）相关的成果 (写作指南 1.3.10) ----
\newcommand{\hebutthesis@achievementtitle}{%
  \if@isdesign 与毕业论文相关的成果\else 与毕业设计相关的成果\fi
}

\newenvironment{achievements}{%
  \chapter*{\hebutthesis@achievementtitle}
  \addcontentsline{toc}{chapter}{\hebutthesis@achievementtitle}
  \setstretch{1.25}\zihao{5}\selectfont
}{}

\newcommand{\achievementcategory}[1]{%
  \par\vspace{6pt}
  {\songti\bfseries\zihao{-4}#1}
  \par\vspace{3pt}
}

% ---- 附录图表与公式编号 (写作指南 1.3.9) ----
\AtBeginDocument{%
  \apptocmd{\appendix}{%
    \renewcommand{\thefigure}{\thechapter\arabic{figure}}%
    \renewcommand{\thetable}{\thechapter\arabic{table}}%
    \renewcommand{\theequation}{\thechapter\arabic{equation}}%
  }{}{}%
}

% ---- tcolorbox ----
\tcbset{
  height=0.85\textheight,
  colback=white,
  arc=0mm,
  toprule=0.4mm,
  bottomrule=0.4mm,
  leftrule=0.4mm,
  rightrule=0.4mm
}

\ProcessOptions\relax
