%% ====================================================================
%%  fjuthesis.cls — 福建理工大学本科毕业设计（论文）文档类
%%  基于 article 文档类构建，兼容 XeLaTeX 编译
%%  用法：\documentclass{fjuthesis}
%% ====================================================================

% ---------------- 类文件标识 ----------------
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{fjuthesis}[2025/06/30 v1.0 福建理工大学本科毕业设计模板]

% ---------------- 加载基础文档类 ----------------
\LoadClass[10pt,a4paper]{article}

% ============================================================
%  1. 基础宏包
% ============================================================

% 页面布局
\RequirePackage[margin=1in]{geometry}

% 中文支持（必须在其他宏包之前加载）
\RequirePackage[UTF8,heading=true]{ctex}
\RequirePackage{xeCJK}

% 数学
\RequirePackage{amsmath,amssymb,amsfonts,mathrsfs}

% 图表（subfigure 必须在 tocloft 之前加载）
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{array,tabularx,longtable}
\RequirePackage{multirow}
\RequirePackage{subfigure}  % subfigure 必须先于 tocloft 加载
\RequirePackage{float}
\RequirePackage{threeparttable}
\RequirePackage{diagbox}

% 代码高亮（保留 mcode.sty 作为独立宏包）
\RequirePackage{listings}

% 算法环境
\RequirePackage{algorithm,algorithmic}

% TikZ 绘图
\RequirePackage{tikz}
\RequirePackage{tikz-qtree,tikz-qtree-compat}
\usetikzlibrary{arrows}

% 其他工具
\RequirePackage{siunitx}
\RequirePackage{anyfontsize}
\RequirePackage{ulem}
\RequirePackage{pdfpages}
\RequirePackage{lipsum}
\RequirePackage{enumerate}
\RequirePackage{setspace}
\RequirePackage{color}
\RequirePackage{caption}
\RequirePackage{afterpage}

% 参考文献
\RequirePackage[comma]{natbib}
\setcitestyle{numbers,square}

% 章节标题格式（必须在 tocloft 之前）
\RequirePackage[explicit]{titlesec}

% 目录格式（tocloft 必须在 subfigure 之后加载，带 [subfigure] 选项）
\RequirePackage{titletoc}
\RequirePackage[subfigure]{tocloft}

% ============================================================
%  2. 字体设置
% ============================================================

% 英文/数字字体：优先 Times New Roman，回退 Liberation Serif / Latin Modern
\IfFontExistsTF{Times New Roman}{
    \setmainfont{Times New Roman}
}{
    \IfFontExistsTF{Liberation Serif}{
        \setmainfont{Liberation Serif}
    }{
        \setmainfont{Latin Modern Roman}
    }
}

% 中文字体：优先 SimHei/SimSun，回退 Noto CJK / Fandol（ctex 默认）
\let\heiti\relax
\let\songti\relax

\IfFontExistsTF{SimHei}{
    \newCJKfontfamily{\heiti}[AutoFakeBold={1.7}]{SimHei}
}{
    \IfFontExistsTF{Noto Sans CJK SC}{
        \newCJKfontfamily{\heiti}[AutoFakeBold={1.7}]{Noto Sans CJK SC}
    }{
        % 回退：使用 ctex 默认定义
        \newCJKfontfamily{\heiti}{}
    }
}

\IfFontExistsTF{SimSun}{
    \newCJKfontfamily{\songti}[AutoFakeBold={2.5}]{SimSun}
}{
    \IfFontExistsTF{Noto Serif CJK SC}{
        \newCJKfontfamily{\songti}[AutoFakeBold={2.5}]{Noto Serif CJK SC}
    }{
        % 回退：使用 ctex 默认定义
        \newCJKfontfamily{\songti}{}
    }
}

% ============================================================
%  3. 页面设置
% ============================================================

% 行距
\setlength{\baselineskip}{20pt}
\renewcommand{\baselinestretch}{1.2}

% 页眉高度
\setlength{\headheight}{15pt}

% 目录深度：显示到三级标题
\setcounter{tocdepth}{3}
\setcounter{secnumdepth}{4}

% ============================================================
%  4. 章节标题格式
% ============================================================

\ctexset{
    section={
        name={第,章},
        format=\bfseries\centering\heiti\zihao{3},
        numberformat=\bfseries\heiti\zihao{3},
    },
    subsection={
        format=\bfseries\heiti\zihao{4},
        numberformat=\bfseries\heiti\zihao{4}
    },
    subsubsection={
        format=\bfseries\heiti\zihao{-4}
    }
}

% 章节标题间距
\titlespacing{\section}{0pt}{0pt plus .0pt}{20pt plus .0pt}
\titlespacing{\subsection}{0pt}{6pt plus .0pt}{6pt plus .0pt}

% ============================================================
%  5. 目录格式
% ============================================================

% 目录标题
\renewcommand{\contentsname}{\zihao{-2}\heiti\textbf{目\quad 录}}

% 目录条目间距（article 类最高层级为 section）
\setlength{\cftbeforesecskip}{6pt}
\setlength{\cftbeforesubsecskip}{2pt}
\setlength{\cftbeforesubsubsecskip}{2pt}

% 目录引导线
\renewcommand{\cftsecleader}{\cftdotfill{0.6}}
\renewcommand{\cftsubsecleader}{\cftdotfill{0.6}}
\renewcommand{\cftsubsubsecleader}{\cftdotfill{0.6}}

% 目录字体
\renewcommand{\cftsecfont}{\zihao{-4}\songti}
\renewcommand{\cftsubsecfont}{\zihao{-4}\songti}
\renewcommand{\cftsubsubsecfont}{\zihao{-4}\songti}

% ============================================================
%  6. 页眉页脚
% ============================================================

\RequirePackage{fancyhdr}
\pagestyle{fancy}

% 正文页眉页脚样式
\fancypagestyle{yemei}{
    \fancyhf{}
    \fancyhead[C]{\zihao{5}\songti{\nouppercase{\leftmark}}}
    \fancyfoot[C]{\thepage}
    \renewcommand{\headrulewidth}{0.5pt}
}

% 目录页眉页脚样式
\fancypagestyle{mulu}{
    \fancyhf{}
    \fancyhead[C]{\zihao{5}\songti{目录}}
    \renewcommand{\headrulewidth}{0.5pt}
}

% 摘要页眉样式
\fancypagestyle{abstractzh}{
    \fancyhf{}
    \fancyhead[C]{\zihao{5}\songti{摘要}}
}

\fancypagestyle{abstracten}{
    \fancyhf{}
    \fancyhead[C]{\zihao{5}\songti{Abstract}}
}

% ============================================================
%  7. 图表编号与格式
% ============================================================

% 图表编号按章节编号（如 图1-1, 表2-1）
% 注意：用户需在正文中手动设置，因为计数器重置时机
% 此处提供便捷命令
\newcommand{\setfigtabnumbering}{%
    \renewcommand{\thetable}{\thesection.\arabic{table}}%
    \renewcommand{\thefigure}{\thesection.\arabic{figure}}%
}

% 图表标题中文
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}

% 取消 caption 标签后的冒号/点
\captionsetup{labelformat=default,labelsep=default}

% 取消 subfigure 子编号
\renewcommand{\thesubfigure}{\empty}

% ============================================================
%  8. 超链接设置
% ============================================================

\RequirePackage[
    colorlinks,
    linkcolor=blue,
    citecolor=blue,
    bookmarks=true,
    bookmarksnumbered=true,
    unicode=true
]{hyperref}

% 参考文献链接不显示颜色
\hypersetup{
    filecolor=black,
    urlcolor=black,
}

% ============================================================
%  9. 便捷命令与环境
% ============================================================

% --- 摘要环境（中文）---
\newenvironment{cnabstract}[1][]{%
    \clearpage
    \pagestyle{abstractzh}
    \phantomsection
    \addcontentsline{toc}{section}{摘\quad 要}
    \vspace*{0pt}
    \centerline{\zihao{-2}\heiti\bfseries 摘\quad 要}
    \vspace*{16pt}
    \baselineskip=20pt
    \zihao{-4}\songti
}{%
    \bigskip
    \noindent{\zihao{4}\songti\textbf{关键词：}}\@cnkeywords
    \newpage
}

\newcommand{\@cnkeywords}{}
\newcommand{\cnkeywords}[1]{\renewcommand{\@cnkeywords}{#1}}

% --- 摘要环境（英文）---
\newenvironment{enabstract}[1][]{%
    \clearpage
    \pagestyle{abstracten}
    \phantomsection
    \addcontentsline{toc}{section}{Abstract}
    \vspace*{0pt}
    \centerline{\zihao{-2}\bfseries Abstract}
    \vspace*{20pt}
    \baselineskip=20pt\zihao{-4}
}{%
    \bigskip
    \noindent\textbf{\zihao{4} Keywords: }\@enkeywords
    \newpage
}

\newcommand{\@enkeywords}{}
\newcommand{\enkeywords}[1]{\renewcommand{\@enkeywords}{#1}}

% --- 生成目录 ---
\newcommand{\makefjutoc}{%
    \setcounter{secnumdepth}{4}
    \setcounter{tocdepth}{3}
    \renewcommand{\contentsname}{\zihao{-2}\heiti\textbf{目\quad 录}}
    \begin{spacing}{1.5}
        {\centering\tableofcontents}
    \end{spacing}
    \thispagestyle{mulu}
    \vspace*{16pt}
    \setcounter{page}{0}
    \newpage
    \pagestyle{yemei}
    \pagenumbering{arabic}
    \setcounter{page}{1}
}

% --- 参考文献环境 ---
\newenvironment{fjubibliography}{%
    \newpage
    \section*{参考文献}
    \phantomsection
    \addcontentsline{toc}{section}{参考文献}
    \fancyhead[C]{\zihao{5}\songti{参考文献}}
    \bgroup
    \renewcommand{\section}[2]{}
    \begin{thebibliography}{99}
    \addtolength{\itemsep}{0em}
    \setlength{\itemsep}{0pt}
}{%
    \end{thebibliography}
    \egroup
}

% --- 致谢环境 ---
\newenvironment{fjuthanks}{%
    \newpage
    \section*{致谢}
    \phantomsection
    \addcontentsline{toc}{section}{致谢}
    \fancyhead[C]{\zihao{5}\songti{致谢}}
}{%
    \newpage
}

% --- 附录环境 ---
\newenvironment{fjuappendix}{%
    \newpage
    \section*{附录}
    \phantomsection
    \addcontentsline{toc}{section}{附录}
    \fancyhead[C]{\zihao{5}\songti{附录}}
}{%
    \newpage
}

% --- 章首页自动设置页眉 ---
% 封装 section 命令，自动处理 markboth
\newcommand{\fjusection}[1]{%
    \section{#1}%
    \markboth{\text{第}\thesection\text{章}\quad #1}{\text{第}\thesection\text{章}\quad #1}%
}

% ============================================================
%  10. 算法环境中文设置
% ============================================================

\renewcommand{\algorithmicrequire}{\textbf{输入：}}
\renewcommand{\algorithmicensure}{\textbf{输出：}}

% ============================================================
%  11. 辅助列类型
% ============================================================
\newcolumntype{Y}{>{\centering\arraybackslash}X}

% ============================================================
%  12. PDF 元数据
% ============================================================
\AtBeginDocument{
    \hypersetup{
        pdftitle={福建理工大学本科毕业设计（论文）},
        pdfauthor={},
        pdfsubject={毕业设计},
        pdfkeywords={福建理工大学, 毕业设计}
    }
}

\endinput
%% ==================== END OF fjuthesis.cls ====================
