%% hebrew-academic-template.cls
%% Version: V7.3.0 (2026-03-16)
%% Description: Class file for bilingual academic review papers at Bar-Ilan University.
%% Under CC BY-NC-ND license.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hebrew-academic-template}[2026/03/16 V7.3.0 Academic Hebrew-English LaTeX Class]

% Load base class
\LoadClass[twoside,11pt]{article}

% Required Packages
\RequirePackage{geometry}
\geometry{a4paper, margin=2.5cm, headheight=20pt}

% Fix for older LuaTeX distributions where certain math primitives are not defined
\ifx\matheqdirmode\undefined
  \newcount\matheqdirmode
\fi
\ifx\mathemptydisplaymode\undefined
  \newcount\mathemptydisplaymode
\fi

% Use babel with bidi=basic instead of polyglossia to avoid luabidi crashes
\RequirePackage[bidi=basic,english,hebrew]{babel}
\RequirePackage{fontspec}
\RequirePackage{fancyhdr}
\RequirePackage{graphicx}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{multirow}
\RequirePackage{longtable}
\RequirePackage{tcolorbox}
\tcbuselibrary{skins,breakable,listings}
\RequirePackage{xcolor}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{caption}
\RequirePackage{multicol}
\RequirePackage{float}
\RequirePackage{rotating}
\RequirePackage{floatpag}
\RequirePackage{setspace}
\doublespacing

% TikZ and graphics libraries
\RequirePackage{tikz}
\usetikzlibrary{shapes.geometric, arrows, positioning}

% Preamble Typesetting Fixes
\emergencystretch=3em

% Color Definitions (Academic Dark Blue Theme)
\definecolor{primaryblue}{HTML}{1A365D}
\definecolor{secondaryblue}{HTML}{2B6CB0}
\definecolor{softblue}{HTML}{EBF8FF}
\definecolor{softorange}{HTML}{FFFAF0}
\definecolor{borderorange}{HTML}{DD6B20}
\definecolor{softgreen}{HTML}{F0FFF4}
\definecolor{bordergreen}{HTML}{38A169}

% Load System Fonts using babel font configuration
\babelfont[hebrew]{rm}{David}
\babelfont[hebrew]{sf}{Arial}
\babelfont[hebrew]{tt}{Courier New}
\babelfont{rm}{Times New Roman}

% Heading styles using Hebrew Fonts
\RequirePackage{titlesec}
\titleformat{\section}{\large\bfseries\color{primaryblue}}{\thesection}{1em}{}
\titleformat{\subsection}{\normalsize\bfseries\color{secondaryblue}}{\thesubsection}{1em}{}

% Custom Document Metadata Fields
\newcommand{\logoPath}{}
\newcommand{\logo}[1]{\renewcommand{\logoPath}{#1}}
\newcommand{\affiliationText}{}
\newcommand{\affiliation}[1]{\renewcommand{\affiliationText}{#1}}

% Custom Maketitle for Academic Elsevier Style
\renewcommand{\maketitle}{
  \begin{center}
    \ifx\logoPath\empty\else
      \begin{center}
        \includegraphics[height=1.8cm]{\logoPath}
      \end{center}
      \vspace{0.3cm}
    \fi
    \begin{center}
      {\color{secondaryblue}\hrule height 1.5pt}
      \vspace{0.4cm}
      {\LARGE\bfseries\color{primaryblue} \@title \par}
      \vspace{0.4cm}
      {\large \@author \par}
      \vspace{0.2cm}
      {\small\itshape \affiliationText \par}
      \vspace{0.4cm}
      {\color{secondaryblue}\hrule height 1pt}
    \end{center}
  \end{center}
  \vspace{0.4cm}
}

% Short running title commands
\newcommand{\shorttitlePath}{}
\newcommand{\shorttitle}[1]{\renewcommand{\shorttitlePath}{#1}}

% Header and Footer (fancyhdr) and \hebfoot
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\small\affiliationText}
\fancyhead[R]{\small\foreignlanguage{english}{\shorttitlePath}}
\fancyfoot[C]{\thepage}

\newcommand{\hebfoot}[1]{
  \fancyfoot[L]{\small #1}
  \fancyfoot[R]{\small\foreignlanguage{english}{Page \thepage}}
  \fancyfoot[C]{}
}

% Custom BiDi Commands compatible with babel
\newcommand{\en}[1]{\foreignlanguage{english}{#1}}
\newcommand{\hebrewsection}[1]{\section{#1}}
\newcommand{\entoc}[1]{\addcontentsline{toc}{section}{\foreignlanguage{english}{#1}}}
\newcommand{\mixedcell}[1]{\begin{tabular}{@{}c@{}}#1\end{tabular}}

% english environment using babel otherlanguage
\newenvironment{english}{\begin{otherlanguage}{english}}{\end{otherlanguage}}

% fancytable environment
\newenvironment{fancytable}[3]{
  \begin{table}[#1]
  \centering
  \caption{#2}
  \label{#3}
  \rowcolors{2}{softblue}{white}
  \begin{tabular}
}{
  \end{tabular}
  \end{table}
}

% pythonbox environment for code block
\newtcblisting{pythonbox}[2]{
  colback=softblue,
  colframe=secondaryblue,
  arc=3mm,
  title={#1},
  label={#2},
  fonttitle=\bfseries,
  breakable,
  listing only,
  listing options={
    language=Python,
    basicstyle=\small\ttfamily,
    breaklines=true,
    columns=fullflexible,
    showstringspaces=false,
    keywordstyle=\color{blue}\bfseries,
    commentstyle=\color{gray},
    stringstyle=\color{purple}
  }
}

% notebox environment
\newtcolorbox{notebox}[2]{
  colback=softgreen,
  colframe=bordergreen,
  arc=2mm,
  title={#1},
  fonttitle=\bfseries,
  breakable,
  #2
}

% warningbox environment
\newtcolorbox{warningbox}[2]{
  colback=softorange,
  colframe=borderorange,
  arc=2mm,
  title={#1},
  fonttitle=\bfseries,
  breakable,
  #2
}

% abstract and article info boxes
\newtcolorbox{abstractbox}[1]{
  colback=white,
  colframe=primaryblue,
  arc=1mm,
  title={ABSTRACT},
  fonttitle=\bfseries,
  breakable,
  #1
}

\newtcolorbox{infobox}[1]{
  colback=softblue,
  colframe=secondaryblue,
  arc=1mm,
  title={ARTICLE INFO},
  fonttitle=\bfseries,
  breakable,
  #1
}
