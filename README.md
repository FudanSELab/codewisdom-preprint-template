# Fudan CodeWisdom Preprint Template

[![Open in Overleaf](https://img.shields.io/badge/Open%20in-Overleaf-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fgithub.com%2FFudanSELab%2Fcodewisdom-preprint-template%2Freleases%2Flatest%2Fdownload%2Fcodewisdom-preprint-template.zip&engine=pdflatex)
[![Example PDF](https://img.shields.io/badge/Example-PDF-0E419C)](https://github.com/FudanSELab/codewisdom-preprint-template/releases/latest/download/codewisdom-preprint-example.pdf)

复旦大学 CodeWisdom 团队的 arXiv / 技术报告 LaTeX 模板。版式参考了近期带机构品牌的 preprint：首页页眉放机构 logo，标题里的系统名、章节标题、图表标号、链接和强调框统一使用机构色。这里的机构色是复旦蓝 `#0E419C`，取自 fduthesis 宏包中按复旦大学视觉识别规范定义的 `FudanBlue`。

![示例论文前三页](preview.png)

## 文件

| 文件 | 说明 |
| --- | --- |
| `codewisdom.cls` | 模板类文件：版式、配色、字体、首页标题区和摘要框 |
| `codewisdom-common.sty` | 通用宏：缩写、RQ 列表、Finding 等强调框、算法、代码、表格符号、数学、批注。只放所有论文共用的部分，不需要按论文改 |
| `main.tex` | 示例论文，演示全部功能，可以直接在上面改 |
| `references.bib` | 示例参考文献 |
| `figures/` | 放论文图片的文件夹 |
| `logos/cw-fudan-emblem.pdf` | 复旦校徽（矢量，复旦蓝） |
| `logos/cw-codewisdom-logo.png` | CodeWisdom 团队 logo |

复旦校徽的矢量图形来自 TeX Live 自带的 `fduthesis` 宏包（`fdulogo.sty`，LPPL 1.3c），这里重新导出成了复旦蓝。logo 文件名都加了 `cw-` 前缀，因为 TeX Live 里已经有同名的黑色 `fudan-emblem.pdf`，不加前缀会被优先找到。

## 编译

用 pdfLaTeX + BibTeX，和 arXiv 的默认流程一致：

```bash
latexmk -pdf main.tex
```

Overleaf 上把编译器设为 pdfLaTeX 即可。

## 在 Overleaf 上使用

**一键新建**：点击页面顶部的 **Open in Overleaf** 按钮，会在你自己的 Overleaf 账号里新建一个基于模板的项目，编译器已设为 pdfLaTeX，直接在 `main.tex` 上写即可。按钮导入的是最新 release 里的 `codewisdom-preprint-template.zip`，模板更新后按钮自动指向新版本。

**组内维护母版项目**（方便统一更新已有论文）：

1. **建母版项目（只需一个人做一次）**：用上面的按钮新建一个项目，改名作为母版，共享给组员，只读权限即可。
2. **写新论文**：打开母版项目 → Menu → Copy Project，得到一份自己的副本，直接在上面写；也可以直接点按钮新建。
3. **给已有论文换模板**：在论文项目里 New File → From Another Project，从母版项目链接 `codewisdom.cls` 和 `codewisdom-common.sty`，再新建 `logos/` 文件夹并把两个 logo 链接进去。链接文件不能在子项目里编辑，但母版更新后，点击该文件选 Refresh 就能同步。然后把 `main.tex` 的文档类改成 `\documentclass{codewisdom}`，加上 `\usepackage{codewisdom-common}`。

不用 Overleaf 时，可以直接 clone 本仓库，或从 [Releases](https://github.com/FudanSELab/codewisdom-preprint-template/releases/latest) 下载 zip。

## 类选项

```latex
\documentclass[10pt]{codewisdom}
```

| 选项 | 作用 |
| --- | --- |
| `letterpaper`（默认）/ `a4paper` | 纸张大小 |
| `10pt`（默认）/ `11pt` | 正文字号 |
| `times` | 正文改用 Times 风格字体（默认是 Libertinus Serif，与 ACM 模板的 Libertine 风格接近） |
| `authoryear` | 作者–年份引用（默认是数字引用 `[1]`） |
| `lineno` | 加行号，用于组内审稿 |
| `nologos` | 去掉首页的 logo 页眉 |
| `norunninghead` | 去掉第 2 页起的页眉 |

## 常用命令

标题区和摘要框（都写在导言区）：

```latex
\title{\titlehl{ToolName}: The Rest of the Title}   % \titlehl 把系统名设为复旦蓝
\shorttitle{ToolName}                                % 第 2 页起页眉右侧
\author{A\authormark{1,*}, B\authormark{2,*}, C\authormark{1,\dag}}   % 逗号分隔；只在名字之间换行，各行自动均衡，\\ 可强制换行
\affiliation{\authormark{1}College of Computer Science and Artificial Intelligence, Fudan University}  % 多个单位：每个单位调用一次，各占一行
\affiliation{\authormark{2}Another Institution}
\authornote{\authormark{*}Equal contribution.}                  % 首页无编号脚注，每次调用一行
\authornote{\authormark{\dag}Corresponding author.}

\keywords{...}                      % 以下几行显示在摘要框底部，均可省略
\email[A]{a@fudan.edu.cn}           % Email 行，可多次调用；姓名可省略，多个时标签变为 Emails
\email[C]{c@fudan.edu.cn}
\codelink{https://github.com/...}
\projectpage{https://...}
\metainfo[\faCalendar*]{Date}{\today}   % 任意一行：图标、标签、内容

\preprintnote{Preprint.}  % 首页左下角的小字
\groupname{CodeWisdom}                  % 首页右上角 logo 旁的文字
\runningleft{CodeWisdom\,\textperiodcentered\,Fudan University}  % 页眉左侧
```

所有论文共用的宏放在 `codewisdom-common.sty`，在 `\documentclass` 之后用 `\usepackage{codewisdom-common}` 载入；定稿时改成 `\usepackage[final]{codewisdom-common}`，批注会全部隐藏，`\revised` 的文字恢复成黑色。

论文专属的宏（工具名、基准名、每位合作者的批注命令等）写在各自 `main.tex` 的导言区，不要放进 `codewisdom-common.sty`，例如：

```latex
\newcommand{\tool}{\textsc{ToolName}\xspace}
\newcommand{\bench}{\textsc{ToolName-Bench}\xspace}
\newnote{alice}{Alice}{violet}          % \alice{...} -> [Alice: ...]
```

`codewisdom-common.sty` 提供的宏完整列表见示例论文附录的速查表，常用的有：

```latex
\eg \ie \etal \etc \wrt \vs \cf \aka     % 缩写；"\etc." 不会出现两个句号，"\eg," 不会出现两个逗号

\begin{rqs} \item \label{rq:x} ... \end{rqs}        % RQ1:, RQ2:, ...；\cref{rq:x} -> RQ1
\begin{finding}[label=fd:x] ... \end{finding}       % 自动编号 Finding 框；\cref{fd:x} -> Finding 1
\begin{rqanswer}{RQ1} ... \end{rqanswer}            % "Answer to RQ1:" 框
\begin{takeaway}[Implication] ... \end{takeaway}    % 不编号强调框，标题可改
\begin{cwbox}{Case Study} ... \end{cwbox}           % 带标题栏的框
\begin{promptbox}{Prompt} ... \end{promptbox}       % 等宽小字的 prompt 框

\begin{algorithm}[t] \caption{...}\label{alg:x}     % 蓝色线框和关键字的算法
  \begin{algorithmic}[1]
    \Require ...  \Ensure ...                        % 显示为 Input: / Output:
    \For{$i \gets 1$ \To\ $n$} ... \EndFor            % 另有 \ForEach \LineComment \Break \Continue
  \end{algorithmic}
\end{algorithm}

\code{load_config}  \model{GPT-5}                % 行内代码、模型名；代码块用 lstlisting（样式 cwcode）
\headrow  \best{..}  \second{..}                  % 表头底色、最好、次好
\cmark  \pmark  \xmark  \up{3.2}  \down{1.5}       % 支持/部分/不支持；涨跌
\circled{1}                                       % 蓝色实心圆圈数字
\argmax \argmin \E \R \abs{x} \norm{x}            % 数学

\TODO{...}  \tbd  \newnote{alice}{Alice}{violet}  % 写作批注；[final] 选项一键隐藏
\revised{...}                                     % 修改稿高亮；[final] 选项恢复黑色
```

颜色名：`FudanBlue`（= `cwblue`）、`cwtint`（框底色）、`cwframe`（框线）、`cwgray`（次要文字）、`FudanRed`、`CodeWisdomTeal`（团队 logo 的青绿色），画图时可以直接用。

## 提交 arXiv

上传 `main.tex`、`codewisdom.cls`、`codewisdom-common.sty`、`logos/` 文件夹、图片，以及编译生成的 `main.bbl`（arXiv 不运行 BibTeX）。

## 维护

修改模板后，在本地编译确认无警告，然后发布新的 release，附上两个文件（Open in Overleaf 按钮和 Example PDF 徽章都指向最新 release，不用改链接）：

- `codewisdom-preprint-template.zip`：`codewisdom.cls`、`codewisdom-common.sty`、`main.tex`、`references.bib`、`README.md`、`logos/`，文件放在压缩包根目录；
- `codewisdom-preprint-example.pdf`：编译好的 `main.pdf`。
