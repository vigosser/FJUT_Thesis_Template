# 福建理工大学本科毕业设计（论文）LaTeX 模板

![LaTeX](https://img.shields.io/badge/LaTeX-XeLaTeX-008080)
![Version](https://img.shields.io/badge/version-v1.0-blue)
![Platform](https://img.shields.io/badge/platform-Overleaf%20%7C%20TeX%20Live-lightgrey)

按福建理工大学教务处本科毕业设计（论文）格式要求排版的 LaTeX 模板：封面导入、摘要、目录、章节标题、页眉页码、图表编号、算法伪代码、参考文献、致谢、附录全部预先配置好。


![模板预览：封面 / 摘要 / 目录](preview.png)

---

## 特性

- **一次编译出成品**：`xelatex` 两遍即可，无需 BibTeX、无需手动排页码
- **官方封面**：直接导入教务处封面 PDF（含作者与指导教师承诺保证书），信息在 Word 里填完即可
- **页眉自动同步**：用 `\fjusection{标题}` 写章标题，页眉自动变为「第 X 章 标题」，不用手动 `\markboth`
- **页码分段**：摘要、Abstract 用罗马数字（I、II），正文从第 1 页重新开始
- **中文字体自动回退**：SimSun / SimHei → Noto CJK → ctex 默认（Fandol），换电脑、上 Overleaf 都不会因缺字体而失败
- **图表按章编号**：图 1-1、表 2-1，题目「图」「表」无冒号，子图不产生额外编号
- **常见排版一应俱全**：三线表、斜线表头（diagbox）、表注（threeparttable）、多图并排（subfigure）、行间公式自动编号
- **算法伪代码**：algorithm + algorithmic，输入/输出已改为中文
- **代码附录**：`mcode` 宏包提供 MATLAB 高亮；参考文献支持超链接跳转

## 目录结构

```
.
├── main.tex            # 论文主文件，示例内容可直接删改
├── fjuthesis.cls       # 模板类：页面、字体、页眉、目录、摘要/附录/参考文献环境
├── mcode.sty           # MATLAB 代码高亮宏包
├── cover.pdf           # 官方封面 + 承诺保证书（共 2 页），由 cover.docx 导出
├── cover.docx          # 封面 Word 源文件
├── 0.jpg               # 示例插图
├── 10.jpg
├── 20.jpg
├── Untitled_dedai.m    # 附录示例 MATLAB 代码
├── preview.png         # README 预览图
└── README.md
```

## 快速开始

### 1. 环境

- 编译器：**XeLaTeX**（必须，`ctex` 与 `xeCJK` 依赖它，pdfLaTeX 会直接报错）
- 发行版：TeX Live / MacTeX 完整安装（需包含 `algorithm`、`diagbox`、`threeparttable` 等宏包，精简安装会缺包）
- 在线：Overleaf → Menu → Compiler 选 **XeLaTeX**

### 2. 编译

```bash
# 方式一：手动两遍（目录、图表引用需要第二遍才正确）
xelatex main.tex
xelatex main.tex

# 方式二：latexmk
latexmk -xelatex main.tex
```

编译产物为 `main.pdf`，示例文档共 14 页。

### 3. 填封面

1. 打开 `cover.docx`，填写题目、学生、指导老师、学院、专业、班级、学号；
2. 导出为 PDF，**重命名为 `cover.pdf`**，放回与 `main.tex` 同一目录；
3. 重新编译，封面与承诺保证书会自动插到首页（`\includepdf[pages=-]{cover.pdf}`）。

> 封面也可以用 LaTeX 重排，但直接导入教务处 PDF 更稳妥，不会出现字号、行距、校徽位置的偏差。

### 章节与页眉

```latex
\fjusection{公式的编辑方法}     % 章标题：黑体三号居中，页眉自动同步
\subsection{复杂公式的输入方法}  % 节标题：黑体四号
\subsubsection{……}              % 小节标题：黑体小四
```

新增章节直接再写一个 `\fjusection{新章标题}` 即可，编号与格式自动处理。



**参考文献条目（带超链接）**

```latex
\begin{fjubibliography}
    \bibitem{ref1}\href{https://doi.org/10.1016/j.aml.2021.107579}{H.G. Lee. A non-iterative and unconditionally energy stable method for the Swift--Hohenberg equation[J]. Applied Mathematics Letters, 2021, 123: 107579.}
\end{fjubibliography}
```

正文中用 `\cite{ref1}` 引用，PDF 里点击即可跳转。

**附录中的代码**

```latex
\begin{fjuappendix}
\lstset{caption={迭代算法}, aboveskip=0pt}
\lstinputlisting[language=Matlab]{Untitled_dedai.m}
\end{fjuappendix}
```

## 格式一览

| 项目 | 设定 |
| --- | --- |
| 纸张 / 页边距 | A4，四边 1 英寸，行距 20pt（1.2 倍） |
| 章标题 | 黑体三号，居中，段前 0 / 段后 20pt |
| 节 / 小节标题 | 黑体四号 / 黑体小四，左对齐 |
| 页眉 | 宋体五号居中 + 0.5pt 横线，依次显示「第 X 章 标题」「摘要」「Abstract」「目录」「附录」「参考文献」「致谢」 |
| 页脚 | 页码居中 |
| 目录 | 三级深度，点线引导，宋体小四 |
| 图表题注 | 「图 1-1」「表 2-1」按章编号，无冒号，题注小五加粗 |
| 页码 | 前置部分罗马数字，正文阿拉伯数字从 1 起 |
| 数学 / 算法 | amsmath 系列；algorithm + algorithmic，中文化输入输出 |

正文默认字号为 10pt（五号）。若学院要求小四，可在 `\begin{document}` 后加 `\zihao{-4}`，或在 `main.tex` 正文开头统一设置。

## 字体说明

模板按以下顺序自动选择字体，装了什么就用什么：

| 用途 | 首选 | 回退 1 | 回退 2 |
| --- | --- | --- | --- |
| 正文宋体 | SimSun（宋体） | Noto Serif CJK SC | ctex 默认 Fandol |
| 标题黑体 | SimHei（黑体） | Noto Sans CJK SC | ctex 默认 Fandol |
| 西文 | Times New Roman | Liberation Serif | Latin Modern |

- Windows / macOS 通常自带宋体、黑体，本地编译最接近学校样张；
- Linux 与 Overleaf 上一般会落到 Noto CJK，字形略有差异但版面一致；
- 模板只用到**宋体**和**黑体**（`\songti`、`\heiti`），楷体并非必需，`SimKai.ttf` 可以不放。

### 字体从哪来

- **Windows 自带**：`C:\Windows\Fonts` 里的 `simsun.ttc`（宋体）、`simhei.ttf`（黑体），复制出来装到自己的系统即可，本机使用是合法的；
- **Office 安装包 / 学校正版软件平台**：部分版本会额外提供楷体、仿宋；
- **不要用第三方「字体下载站」的版本**：这类文件常被改过字重与字宽，排出来和学校样张对不上，也可能夹带恶意程序；
- **macOS**：系统自带的是「宋体-简」「黑体-简」「楷体-简」（STSong / STHeiti / STKaiti），字体名与 SimSun / SimHei 不同，模板不会自动命中，会走 Noto 回退；要严格一致就装 Windows 字体，或接受回退。

> 版权提醒：这些字体的授权只覆盖在你自己的系统上使用，**不包含再分发**。所以字体文件应当由每位使用者自行安装，而不是随仓库分发。

### 安装方法

**Windows**

1. 选中 `simsun.ttc`、`simhei.ttf`，右键 →「安装」或「为所有用户安装」；
2. 关闭并重新打开 TeX 编辑器（必要时重启），让字体缓存刷新；
3. 打开「设置 → 个性化 → 字体」能看到「宋体 / SimSun」「黑体 / SimHei」即安装成功。

**macOS**

1. 双击字体文件 → 字体册（Font Book）→「安装字体」；
2. 或手动复制到 `~/Library/Fonts`（仅当前用户）或 `/Library/Fonts`（所有用户）；
3. 装完重开 TeX 编辑器。

**Linux**

```bash
mkdir -p ~/.fonts
cp SimSun.TTC SimHei.TTF ~/.fonts/
fc-cache -f -v ~/.fonts

# 验证：能列出 SimSun / SimHei 即成功
fc-list :lang=zh | grep -i -E "simsun|simhei"
```

系统级安装把上面两步换成 `sudo cp *.tt[fc] /usr/local/share/fonts/ && sudo fc-cache -fv`。

**Overleaf**

Overleaf 的运行环境里没有中易字体，默认会落到 Noto CJK / Fandol。若必须与样张一致，可以把字体文件上传到项目内的私有目录（如 `fonts/`），再在 `main.tex` 的 `\documentclass` 之后显式指定路径：

```latex
% 前提：SimSun.ttc、SimHei.ttf 已上传到项目的 fonts/ 目录
\setCJKfamilyfont{zhsong}[Path=fonts/, AutoFakeBold=2.5]{SimSun.ttc}
\setCJKfamilyfont{zhhei}[Path=fonts/, AutoFakeBold=1.7]{SimHei.ttf}
\renewcommand{\songti}{\CJKfamily{zhsong}}
\renewcommand{\heiti}{\CJKfamily{zhhei}}
```

字体放在项目内只是自己用，风险小于公开仓库，但仍建议把项目设为私有。

### 验证是否生效

```bash
# Linux / macOS：返回的路径不是 Noto、Fandol 之类，说明命中了目标字体
fc-match "SimSun"
fc-match "SimHei"
```

编译后在 `main.log` 里搜 `Font "SimSun" not found` 一类的警告；没有警告、且 PDF 里正文是标准宋体字形，就说明装好了。模板本身用 `\IfFontExistsTF` 做判断，字体缺失时不会报错、只会静默回退，所以要看字形而不是看编译是否失败。

> ⚠️ 宋体、黑体、楷体属于商业字体，**不要提交到公开仓库**。可在 `.gitignore` 中排除：

```gitignore
*.ttf
*.ttc
*.TTF
*.TTC
*.aux
*.log
*.out
*.toc
main.pdf
```

## 常见问题

**编译报 `File 'algorithm.sty' not found`**
精简版 TeX Live 缺 `algorithms` 宏包。安装 `texlive-science`（Debian/Ubuntu）或改用 TeX Live 完整安装。

**报 `Package siunitx Error: LaTeX kernel too old`**
`siunitx` 3.x 需要较新的 LaTeX 内核。模板本身并未使用该宏包，注释掉 `fjuthesis.cls` 第 50 行的 `\RequirePackage{siunitx}` 即可，或升级 TeX 发行版。

**中文变成方块或乱码**
编译器不是 XeLaTeX。Overleaf 在 Menu → Compiler 中切换；本地用 `xelatex main.tex`。

**页眉没有显示「第 X 章 标题」**
章标题写成了 `\section{}`。请改用 `\fjusection{}`，它内部会调用 `\markboth`。

**图表编号是 1、2、3 而不是 1-1、2-1**
忘记调用 `\setfigtabnumbering`，或调用位置在正文之后。把它放在 `\includepdf` 之后、第一个 `\fjusection` 之前。

**目录页码不对 / 引用显示 `??`**
LaTeX 交叉引用需要编译两遍，第二遍才会把 `.aux`、`.toc` 写回。

**关键词没出现**
`\cnkeywords{}` / `\enkeywords{}` 必须在对应的 `cnabstract` / `enabstract` 环境**之前**声明。

**封面也被编了页码**
封面通过 `\includepdf` 插入，不参与页码计数；若仍异常，检查是否在 `\includepdf` 前写过 `\pagenumbering`。

**要加 Python / C 代码高亮**
`mcode` 只针对 MATLAB。其他语言用 `listings` 的 `\lstset{language=Python}`，或改用 `minted`（需 `-shell-escape`）。

## 参与贡献

欢迎提 Issue 反馈格式偏差（最好附上教务处文件依据与截图），或直接 PR 修正。提交前请确认示例文档仍能一遍编译通过。

## 致谢

- 原始版式参考 Overleaf 上的南京师范大学学位论文模板；
- 模板由福建理工大学计数学院计算机教研室 林巍 整理与维护；
- 封面、校徽版权归福建理工大学所有，仅供本校学生撰写毕业设计（论文）使用。
