%% ==========================================================================
%%  codewisdom.cls -- Preprint class of the CodeWisdom Team, Fudan University
%%
%%  Usage:   \documentclass[<options>]{codewisdom}
%%
%%  Options (all optional):
%%    letterpaper | a4paper   paper size                    (default: letterpaper)
%%    10pt | 11pt             body font size                (default: 10pt)
%%    times                   Times-like body font instead of Libertinus
%%    authoryear              author-year citations (default: numeric [1])
%%    lineno                  line numbers, for internal review drafts
%%    nologos                 drop the logo header on the first page
%%    norunninghead           drop the running head on pages 2..n
%%
%%  Compile with pdfLaTeX (arXiv-friendly):  latexmk -pdf main.tex
%% ==========================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{codewisdom}[2026/12/14 v1.0 Fudan CodeWisdom preprint class]

%% ----------------------------- options -----------------------------------
\newif\ifcw@logos        \cw@logostrue
\newif\ifcw@times        \cw@timesfalse
\newif\ifcw@authoryear   \cw@authoryearfalse
\newif\ifcw@lineno       \cw@linenofalse
\newif\ifcw@runninghead  \cw@runningheadtrue
\def\cw@paper{letterpaper}
\DeclareOption{nologos}{\cw@logosfalse}
\DeclareOption{times}{\cw@timestrue}
\DeclareOption{authoryear}{\cw@authoryeartrue}
\DeclareOption{lineno}{\cw@linenotrue}
\DeclareOption{norunninghead}{\cw@runningheadfalse}
\DeclareOption{a4paper}{\def\cw@paper{a4paper}}
\DeclareOption{letterpaper}{\def\cw@paper{letterpaper}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}

%% ----------------------------- page layout -------------------------------
\RequirePackage[\cw@paper, top=1in, bottom=1in, left=1in, right=1in,
  headheight=14pt, headsep=16pt, footskip=30pt]{geometry}

%% ----------------------------- fonts -------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage{mathtools}                % amsmath + extras, before the math fonts
\ifcw@times
  \RequirePackage{newtxtext}
  \RequirePackage{newtxmath}              % provides the amssymb symbols
\else
  \RequirePackage[lining]{libertinus}      % Libertinus Serif (text)
  \RequirePackage{libertinust1math}        % matching math, incl. amssymb symbols
\fi
\RequirePackage[type1, lining, semibold, scale=0.92]{FiraSans} % headings
\RequirePackage[scaled=0.95, varqu]{zi4}  % Inconsolata for code
% Inconsolata has no italic: print italic/slanted code upright, without warnings
\begingroup\fontencoding{T1}\fontfamily{zi4}\selectfont\endgroup
\@for\cw@w:={m,b,bx}\do{\@for\cw@s:={it,sl}\do{%
  \DeclareFontShape{T1}{zi4}{\cw@w}{\cw@s}{<->ssub*zi4/\cw@w/n}{}}}
\RequirePackage{fontawesome5}
\RequirePackage{microtype}

%% ----------------------------- colors ------------------------------------
%% FudanBlue follows Fudan University's visual identity (as in fdulogo.sty).
\PassOptionsToPackage{table}{xcolor}
\RequirePackage{xcolor}
\RequirePackage{colortbl}
\definecolor{FudanBlue}{HTML}{0E419C}
\definecolor{FudanRed}{HTML}{C80000}
\definecolor{CodeWisdomTeal}{HTML}{00B298}   % from the CodeWisdom logo
\colorlet{cwblue}{FudanBlue}                  % main accent
\colorlet{cwtint}{FudanBlue!5}                % box background
\colorlet{cwframe}{FudanBlue!40}              % box frame
\colorlet{cwrule}{FudanBlue!55}               % thin rules
\definecolor{cwgray}{HTML}{5B6573}            % secondary text
\colorlet{cwheadrow}{FudanBlue!9}             % table header rows

%% ----------------------------- packages ----------------------------------
\RequirePackage{graphicx}
\RequirePackage{booktabs, multirow, array, tabularx}
\RequirePackage{enumitem}
\RequirePackage[skip=6pt]{caption}
\RequirePackage{subcaption}
\RequirePackage{titlesec}
\RequirePackage{fancyhdr}
\RequirePackage[most]{tcolorbox}
\usetikzlibrary{positioning, arrows.meta}
\RequirePackage{listings}
\RequirePackage{xspace}
\RequirePackage{etoolbox}
\RequirePackage{pifont}                   % \ding symbols (check marks, circled digits)
\RequirePackage{algorithm}                % loaded before hyperref on purpose
\RequirePackage{algpseudocode}
\ifcw@authoryear
  \RequirePackage[authoryear, round]{natbib}
\else
  \RequirePackage[numbers, sort&compress]{natbib}
\fi
\ifcw@lineno
  \RequirePackage[switch]{lineno}
  \renewcommand\linenumberfont{\normalfont\tiny\sffamily\color{cwgray}}
  \AtBeginDocument{\linenumbers}
\fi

\graphicspath{{figures/}}
\def\cw@logodir{logos/}   % folder holding the cw-*.pdf/png logo files

%% ----------------------------- paragraphs --------------------------------
\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt plus 1pt minus 1pt}
\linespread{1.04}
\setlength{\emergencystretch}{3em}   % helps lines with long \texttt identifiers

%% ----------------------------- sections ----------------------------------
\titleformat{\section}
  {\sffamily\bfseries\fontsize{12.5}{15}\selectfont\color{cwblue}}
  {\thesection}{0.75em}{}
\titleformat{\subsection}
  {\sffamily\bfseries\fontsize{11}{13.5}\selectfont\color{cwblue}}
  {\thesubsection}{0.7em}{}
\titleformat{\subsubsection}
  {\sffamily\bfseries\normalsize}
  {\thesubsubsection}{0.6em}{}
\titleformat{\paragraph}[runin]      % write the full stop yourself:
  {\normalfont\bfseries}{}{}{}         % \paragraph{Run-in heading.}
\titlespacing*{\section}{0pt}{14pt plus 4pt minus 2pt}{6pt plus 1pt}
\titlespacing*{\subsection}{0pt}{10pt plus 3pt minus 2pt}{4pt plus 1pt}
\titlespacing*{\subsubsection}{0pt}{8pt plus 2pt minus 1pt}{2pt}
\titlespacing*{\paragraph}{0pt}{4pt plus 1pt}{0.6em}

%% ----------------------------- captions ----------------------------------
\DeclareCaptionFont{cwlabel}{\sffamily\bfseries\color{cwblue}}
\captionsetup{font=small, labelfont=cwlabel, labelsep=quad,
  justification=justified, singlelinecheck=true}
\captionsetup[table]{position=top}
\captionsetup[sub]{font=small, labelfont={sf,bf}}

%% ----------------------------- lists -------------------------------------
\setlist{itemsep=2pt, topsep=3pt, parsep=0pt, partopsep=0pt}
\setlist[itemize]{leftmargin=1.4em}
\setlist[enumerate]{leftmargin=1.8em}
\setlist[itemize,1]{label={\color{cwblue}\small$\bullet$}}
\setlist[itemize,2]{label={\color{cwblue}\scriptsize$\blacktriangleright$}}

%% ----------------------------- tables ------------------------------------
\setlength{\aboverulesep}{0.3ex}
\setlength{\belowrulesep}{0.5ex}

%% Common content macros (RQ lists, finding boxes, algorithms, code style,
%% table helpers, abbreviations, notes) live in codewisdom-common.sty:
%% \usepackage{codewisdom-common} after \documentclass{codewisdom}.

%% ----------------------------- links -------------------------------------
\RequirePackage[hyphens]{xurl}
\RequirePackage{hyperref}
\hypersetup{colorlinks=true, linkcolor=cwblue, citecolor=cwblue,
  urlcolor=cwblue, filecolor=cwblue, bookmarksnumbered=true,
  pdfcreator={codewisdom.cls}}
\RequirePackage[capitalise, nameinlink, noabbrev]{cleveref}

%% ----------------------------- bibliography ------------------------------
\renewcommand{\bibfont}{\small}
\setlength{\bibsep}{2.5pt plus 0.5pt}

%% ----------------------------- metadata API ------------------------------
% \authormark{1,*}: superscript mark after a name, before an affiliation or a
% footnote line; it links authors to affiliations and notes
\newcommand{\authormark}[1]{\textsuperscript{#1}}
\def\cw@affils{}
\newcommand{\affiliation}[1]{%
  \ifx\cw@affils\@empty\gdef\cw@affils{#1}%
  \else\g@addto@macro\cw@affils{\par #1}\fi}
% \authornote{...}: equal-contribution / corresponding-author notes, printed as
% an unnumbered footnote on page 1; repeat it for several lines.
\def\cw@authornote{}
\newcommand{\authornote}[1]{%
  \ifx\cw@authornote\@empty\gdef\cw@authornote{#1}%
  \else\g@addto@macro\cw@authornote{\par #1}\fi}
\newcommand{\cw@authorfootnote}{%
  \begingroup
    \def\@thefnmark{}%
    \renewcommand\authormark[1]{\textsuperscript{\sffamily##1}}% marks as in the author line
    \renewcommand\@makefntext[1]{\noindent##1}%
    \H@@footnotetext{\cw@authornote}%   % hyperref's saved original: no anchor
  \endgroup}
\def\cw@shorttitle{}
\newcommand{\shorttitle}[1]{\gdef\cw@shorttitle{#1}}
\newcommand{\titlehl}[1]{{\color{cwblue}#1}}   % coloured system name in title
\def\cw@preprintnote{}
\newcommand{\preprintnote}[1]{\gdef\cw@preprintnote{#1}}
\def\cw@group{CodeWisdom}
\newcommand{\groupname}[1]{\gdef\cw@group{#1}}
\def\cw@runningleft{CodeWisdom\,\textperiodcentered\,Fudan University}
\newcommand{\runningleft}[1]{\gdef\cw@runningleft{#1}}

% Lines printed at the bottom of the abstract box
\def\cw@meta{}
\newcommand{\cw@addmeta}[3]{\g@addto@macro\cw@meta{\cw@metaline{#1}{#2}{#3}}}
\newcommand{\cw@metaline}[3]{%
  \par\noindent\hangindent=1.6em\hangafter=1
  \makebox[1.6em][l]{\color{cwblue}\small #1}%
  {\sffamily\bfseries\small\color{cwblue}#2:}\ #3\par}
\newcommand{\metainfo}[3][\faInfoCircle]{\cw@addmeta{#1}{#2}{#3}}
\newcommand{\keywords}[1]{\cw@addmeta{\faTags}{Keywords}{#1}}
\newcommand{\codelink}[1]{\cw@addmeta{\faGithub}{Code \& Data}{\url{#1}}}
\newcommand{\projectpage}[1]{\cw@addmeta{\faGlobe}{Project Page}{\url{#1}}}
% \email[Name]{address}: one entry of the "Email" line (repeatable; the label
% becomes "Emails" for several). The name is optional.
\newcount\cw@nemails
\def\cw@emails{}
\newcommand{\cw@emaillabel}{\ifnum\cw@nemails>\@ne Emails\else Email\fi}
\newcommand{\cw@emailentry}[2]{%
  \if\relax\detokenize{#1}\relax\else#1 (\fi
  \href{mailto:#2}{\nolinkurl{#2}}%
  \if\relax\detokenize{#1}\relax\else)\fi}
\newcommand{\email}[2][]{%
  \global\advance\cw@nemails\@ne
  \ifnum\cw@nemails=\@ne
    \gdef\cw@emails{\cw@emailentry{#1}{#2}}%
    \cw@addmeta{\faEnvelope[regular]}{\cw@emaillabel}{\cw@emails}%
  \else
    \g@addto@macro\cw@emails{, \cw@emailentry{#1}{#2}}%
  \fi}

\AtBeginDocument{\pdfstringdefDisableCommands{%
  \let\titlehl\@firstofone \def\\{ }\let\authormark\@gobble
  \def\quad{}\def\qquad{}}}

%% ----------------------------- first-page header -------------------------
\newlength{\cw@logoh}\setlength{\cw@logoh}{1.15cm}
\newcommand{\cw@vc}[1]{\raisebox{-0.5\height}{#1}}  % vertically centre
\newcommand{\cw@header}{%
  \noindent
  \cw@vc{\includegraphics[height=\cw@logoh]{\cw@logodir cw-fudan-emblem}}%
  \hfill
  \cw@vc{\includegraphics[height=\cw@logoh]{\cw@logodir cw-codewisdom-logo}}%
  \hspace{5pt}%
  \cw@vc{\sffamily\bfseries\fontsize{15}{18}\selectfont\color{cwblue}\cw@group}%
  \par\vspace{7pt}%
  {\color{cwblue}\hrule height 1.1pt}%
  \vspace{18pt}}

%% ----------------------------- author list -------------------------------
%% \author{A\authormark{1}, B\authormark{2}, ...}: names separated by commas. A line
%% breaks only between names (never inside one), and the lines are balanced
%% (12 names give 4/4/4, not 8/4). An explicit \\ still forces a break.
\newsavebox\cw@namebox
\newif\ifcw@firstname
\newif\ifcw@firstline
\newcommand{\cw@authorsep}{,\hskip 0.6em\relax}   % fixed gap; slack goes to the sides
\def\cw@authorline#1{%
  \cw@firstnametrue
  \def\cw@list{#1}%
  \@for\cw@a:=\cw@list\do{%
    \sbox\cw@namebox{\ignorespaces\cw@a\unskip}%
    \ifdim\wd\cw@namebox>\z@
      \ifcw@firstname
        \cw@firstnamefalse
        \ifcw@firstline\cw@firstlinefalse\else,\@centercr\fi
      \else\cw@authorsep\fi
      \usebox\cw@namebox
    \fi}}
\long\def\cw@authorlines#1\\#2\cw@end{%
  \cw@authorline{#1}%
  \if\relax\detokenize{#2}\relax\else\cw@authorlines#2\cw@end\fi}
\newcommand{\cw@printauthors}{%
  \begingroup
    \let\ \relax \let\quad\relax \let\qquad\relax  % old-style spacing is ignored
    \leftskip=\z@ plus 0.25\linewidth \rightskip=\leftskip
    \parfillskip=\z@ \parindent=\z@ \tolerance=\@M \hbadness=\@M
    \cw@firstlinetrue
    \expandafter\cw@authorlines\@author\\\cw@end
    \par
  \endgroup}

%% ----------------------------- title block -------------------------------
\renewcommand{\maketitle}{%
  \thispagestyle{cwfirst}%
  \hypersetup{pdftitle={\@title}, pdfauthor={\@author}}%
  \begingroup
    \ifcw@logos\cw@header\else\vspace*{4pt}\fi
    \begin{center}
      {\sffamily\bfseries\fontsize{19}{24}\selectfont\@title\par}
      \vspace{12pt}
      {\color{cwrule}\hrule height 0.5pt}
      \vspace{12pt}
      {\sffamily\fontsize{11}{15.5}\selectfont\cw@printauthors}
      \ifx\cw@affils\@empty\else
        \vspace{6pt}
        {\sffamily\small\color{black!85}\cw@affils\par}
      \fi
    \end{center}
    \vspace{6pt}
  \endgroup
  \ifx\cw@authornote\@empty\else\cw@authorfootnote\fi
  \suppressfloats[t]%                 % no top floats above the header
  \global\let\maketitle\relax}

%% ----------------------------- abstract ----------------------------------
\newtcolorbox{cw@abstractbox}{enhanced, colback=cwtint, colframe=cwframe,
  boxrule=0.6pt, arc=6pt, left=14pt, right=14pt, top=8pt, bottom=10pt,
  before skip=2pt, after skip=16pt}
\renewenvironment{abstract}{%
  \begin{cw@abstractbox}
  {\centering\sffamily\bfseries\fontsize{12}{14}\selectfont\color{cwblue}%
    \abstractname\par}\vspace{5pt}%
  \setlength{\parskip}{3pt}%
}{%
  \ifx\cw@meta\@empty\else
    \par\vspace{6pt}{\color{cwframe}\hrule height 0.4pt}\vspace{6pt}%
    \setlength{\parskip}{1.5pt}\cw@meta
  \fi
  \end{cw@abstractbox}}

%% ----------------------------- page styles -------------------------------
\fancypagestyle{cwfirst}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\headrule}{}%
  \fancyfoot[C]{\small\thepage}%
  \fancyfoot[L]{\footnotesize\sffamily\color{cwgray}\cw@preprintnote}}
\fancypagestyle{cwmain}{%
  \fancyhf{}%
  \ifcw@runninghead
    \fancyhead[L]{\footnotesize\sffamily\color{cwblue}\cw@runningleft}%
    \fancyhead[R]{\footnotesize\sffamily\color{cwblue}\cw@shorttitle}%
    \renewcommand{\headrule}{{\color{cwrule}\hrule height 0.4pt}}%
  \else
    \renewcommand{\headrulewidth}{0pt}%
    \renewcommand{\headrule}{}%
  \fi
  \fancyfoot[C]{\small\thepage}}
\pagestyle{cwmain}
% float pages and \chapter-free article: keep the running head everywhere
\let\ps@plain\ps@cwmain

%% ----------------------------- floats ------------------------------------
\renewcommand{\topfraction}{0.9}
\renewcommand{\bottomfraction}{0.8}
\renewcommand{\textfraction}{0.07}
\renewcommand{\floatpagefraction}{0.8}
\setcounter{topnumber}{3}
\setlength{\textfloatsep}{14pt plus 2pt minus 4pt}
\setlength{\floatsep}{12pt plus 2pt minus 2pt}
% float-only pages: stack floats from the top instead of centring them
\setlength{\@fptop}{0pt}
\setlength{\@fpsep}{14pt plus 4pt}
\setlength{\@fpbot}{0pt plus 1fil}

%% ----------------------------- footnotes ---------------------------------
\renewcommand{\footnoterule}{\vspace*{-3pt}{\color{cwrule}\hrule width 0.3\columnwidth height 0.4pt}\vspace*{2.6pt}}

\endinput
