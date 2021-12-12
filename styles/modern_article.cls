% This class file is provided for authors submitting to the
% Genetics Society of America's G3: Genes | Genomes |
% Genetics Journal
%
% Version: 1.7, 2019/12/10
%
% Produced by Overleaf (www.overleaf.com)
%
% modified bh 2020

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{styles/modern_article}[2019/12/10 v1.7]

%% v1.6: add line numbers toggle
\RequirePackage{xifthen}
\newboolean{displaylineno}
\setboolean{displaylineno}{false}

\AtEndOfClass{\RequirePackage[tracking=smallcaps]{microtype}}
%% v1.6: add line numbers toggle
\DeclareOption{lineno}{\setboolean{displaylineno}{true}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions*
\LoadClass{extarticle}

% Fonts and language
\RequirePackage[utf8]{inputenc}
\RequirePackage[english]{babel}
\RequirePackage{amsmath,amsfonts,amssymb}
\usepackage{textcomp}
\RequirePackage{siunitx}[=v2]%[=v3]
\sisetup{
detect-family = true,
detect-inline-family = math,
detect-weight = true,
detect-inline-weight = math,
detect-shape = true,
%  detect-display-math=true, % new
%   detect-inline-family=math,% <== NEWLY ADDED
detect-all = true
}

% manual adjustment for font family used
\sisetup{
math-degree=\mbox{\!\!\:\textdegree}
,text-degree=\!\!\:\textdegree
} % \! is negative space
\sisetup{
math-celsius=\mbox{\!\!\!\:\textdegree}C
,text-celsius=\!\!\!\:\textdegree{}C
}
% \sisetup{
% %   text-degree=°,
%     % math-degree=\textup{°},
% text-degree=$^{\circ}$,
% math-degree=\textup{^{\circ}},
%   text-celsius=℃,
%   math-celsius=\textup{℃},
% }
% \sisetup{
% propagate-math-font = true ,
% reset-math-version = false
% } % only works with siunitx v3
\RequirePackage{mathpazo}
\RequirePackage[scaled]{helvet}
\RequirePackage[T1]{fontenc} 
\RequirePackage{url}
%\RequirePackage[colorlinks=true, allcolors=black]{hyperref}
\RequirePackage[colorlinks=true, citecolor=color4, linkcolor=color4, urlcolor=color4]{hyperref}
\RequirePackage{pifont}
\RequirePackage{enumitem}

%% v1.6: add line numbers toggle
\iftwocolumn
\RequirePackage[switch]{lineno} % for two column
\else
\RequirePackage[running]{lineno}
\fi

\RequirePackage{floatrow}
% \RequirePackage{multicol}

\renewcommand{\linenumberfont}{\normalfont\sffamily\tiny\color{gray}}

\newcommand{\watermarkfont}{\color{black50}\normalfont\fontsize{10}{12}\selectfont}
\newcommand{\headerfont}{\normalfont\sffamily\fontsize{8}{10}\selectfont}
\newcommand{\titlefont}{\color{color3}\normalfont\sffamily\bfseries\fontsize{21}{23}\selectfont}
\newcommand{\datesfont}{\normalfont\sffamily\itshape\fontsize{8}{10}\selectfont}
\renewcommand\UrlFont{\color{color4}\sffamily}
\newcommand{\absfont}{\bf\sffamily\linespread{1.2}\fontsize{10}{12}\selectfont}
\newcommand{\keywordstitlefont}{\color{color4}\normalfont\sffamily\linespread{1.2}\fontsize{8}{10}\selectfont}
\newcommand{\keywordsfont}{\normalfont\sffamily\linespread{1.0}\fontsize{8}{10}\selectfont}
\newcommand{\copyrightfont}{\normalfont\sffamily\fontsize{7}{9}\selectfont}
\newcommand{\footerfont}{\normalfont\sffamily\fontsize{8}{10}\selectfont}

% \SetMathAlphabet\mathsf{normal}{OT1}{cmms}{m}{n}
% \RequirePackage{sansmath}



% \DeclareMathVersion{sans}
% \SetSymbolFont{operators}{sans}{OT1}{cmsmf}{m}{n}
% \SetSymbolFont{letters}{sans}{OML}{cmssm}{m}{it}
% \SetSymbolFont{symbols}{sans}{OMS}{cmsssy}{m}{n}
% \SetMathAlphabet{\mathit}{sans}{OT1}{cmssm}{m}{sl}
% \SetMathAlphabet{\mathbf}{sans}{OT1}{cmsssy}{bx}{n}
% \SetMathAlphabet{\mathtt}{sans}{OT1}{cmssex}{m}{n}
% \SetSymbolFont{largesymbols}{sans}{OMX}{cmssex}{m}{n}

% \DeclareMathVersion{boldsans}
% \SetSymbolFont{operators}{boldsans}{OT1}{cmsmf}{b}{n}
% \SetSymbolFont{letters}{boldsans}{OML}{cmssm}{b}{it}
% \SetSymbolFont{symbols}{boldsans}{OMS}{cmsssy}{b}{n}
% \SetMathAlphabet{\mathit}{boldsans}{OT1}{cmssm}{b}{sl}
% \SetMathAlphabet{\mathbf}{boldsans}{OT1}{cmsssy}{bx}{n}
% \SetMathAlphabet{\mathtt}{boldsans}{OT1}{cmssex}{b}{n}
% \SetSymbolFont{largesymbols}{boldsans}{OMX}{cmssexx}{bx}{n}

% \newif\IfInSansMode
% \let\oldsf\sffamily
% \renewcommand*{\sffamily}{\oldsf\mathversion{sans}\InSansModetrue}
% \let\oldbf\bfseries
% \renewcommand*{\bfseries}{\oldbf\IfInSansMode\mathversion{boldsans}\else\mathversion{bold}\fi\relax}
% \let\oldnorm\normalfont
% \renewcommand*{\normalfont}{\oldnorm\InSansModefalse\mathversion{normal}}
% \let\oldrm\rmfamily
% \renewcommand*{\rmfamily}{\oldrm\InSansModefalse\mathversion{normal}}


\RequirePackage{datetime}

\newdateformat{monthyeardate}{%
  \monthname[\THEMONTH] \THEYEAR}

\RequirePackage{enumitem} 
\setlist[itemize]{noitemsep}


% Author and affiliation
\RequirePackage{authblk}
\setlength{\affilsep}{0.1em}
\renewcommand\Authfont{\color{color0}\normalfont\sffamily\bfseries\fontsize{12}{13}\selectfont}
\renewcommand\Affilfont{\color{color0}\normalfont\sffamily\fontsize{8}{10}\selectfont}
% \makeatletter
% \makeatletter
\renewcommand\AB@authnote[1]{\normalfont\sffamily\textsuperscript{#1}}
\renewcommand\AB@affilnote[1]{\normalfont\sffamily\textsuperscript{#1}}
\renewcommand\AB@affilsepx{\newline \protect\Affilfont}
% \makeatother
\renewcommand\Authands{, }

% Choose article type
\newcommand*{\articletype}[1]{%
  \RequirePackage{styles/#1}}
  
% Options for element switching
\RequirePackage{xifthen}
\RequirePackage{etoolbox}
\newboolean{displaycopyright}

% Copyright statement
\RequirePackage{textcomp} % For copyright symbol styling
% \makeatletter
% \newcommand{\copyrightstatement}{Copyright  \textcopyright{} \the\year{} by the Genetics Society of America}
% \makeatother

% v1.4: Remove copyright statement in PDF
\AtBeginDocument{\setboolean{displaycopyright}{false}}


% Graphics, tables and other formatting
\RequirePackage{graphicx,xcolor}
\RequirePackage{colortbl}
\RequirePackage{booktabs}
\RequirePackage{tikz}
\RequirePackage{algorithm}
\RequirePackage[noend]{algpseudocode}
\RequirePackage{changepage}
\RequirePackage[left=36pt,%
                right=36pt,%
                top=48pt,%
                bottom=60pt,%
                headheight=40pt,%
                headsep=10pt,%
                letterpaper,twoside]{geometry}%
\RequirePackage[labelfont={bf,sf},%
                labelsep=space,%
                figurename=Figure,%
                singlelinecheck=off,%
                justification=RaggedRight]{caption}
\RequirePackage{gensymb}
\setlength{\columnsep}{24pt} % Distance between the two columns of text
\setlength{\parindent}{12pt} % Paragraph indent
\setlength{\parskip}{6pt}

% Set document color scheme
\definecolor{black50}{gray}{0.5} % 50% black for hrules
\definecolor{color0}{RGB}{0,0,0} % Base color
\definecolor{color1}{RGB}{246, 245, 209} % Table column heads background% color2 defined by the specific article type style file
% \definecolor{color3}{RGB}{0,55,123} % Article Titles
% \definecolor{color4}{RGB}{134,0,55} % Subheadings: A heads and “Abstract”
\definecolor{tabledingbat}{RGB}{184,108,108} % Table dingbat icon

\usepackage[all]{nowidow} % prevent orphan lines (primarily for bibliography)

\usepackage{cleveref} % crossref range of captions

% Bibliography
\ifsupercite
    \usepackage[super,sort&compress]{natbib} \bibpunct{}{}{,}{s}{}{,}
\else
    \usepackage[sort&compress]{natbib} \bibpunct{(}{)}{;}{author-year}{}{,} % removed option [nonamebreak] (prevents names breaking across lines)
\fi
\bibliographystyle{bib/modern}

\addto{\captionsenglish}{\renewcommand{\refname}{References}}
% \setlength{\bibsep}{4pt}
% \def\bibfont{\small}
%\makeatletter 
\renewcommand\@biblabel[1]{#1.\hspace{0.2cm}} 
%\makeatother


% Table style
\arrayrulecolor{color0} % Set the color of the horizontal rules
\renewcommand{\arraystretch}{1.4} % Increased line spacing
\captionsetup[table]{position=below} % Reduce spacing below caption
\colorlet{tableheadcolor}{color1} % Set table header colour
\newcommand{\header}{\rowcolor{tableheadcolor}} % create the command for the header
\captionsetup[table]{name={{\color{tabledingbat}\textrm{\ding{110}}}\hspace{0.8em}Table}} % Add the icon to the left of the table name

% Algorithm style
% \makeatletter
\newcommand\fs@coloruled{\def\@fs@cfont{\bfseries}\let\@fs@capt\floatc@coloruled
  \def\@fs@pre{\kern2pt}%
  \def\@fs@post{\kern2pt{\color{color2}\hrule}\relax}%
  \def\@fs@mid{\kern2pt{\color{color2}\hrule}\kern2pt}%
  \let\@fs@iftopcapt\iftrue}
% \makeatother

% \floatstyle{coloruled}
\restylefloat{algorithm}

% Headers and footers
\RequirePackage{fancyhdr}  % custom headers/footers
\RequirePackage{lastpage}  % Number of pages in the document
\pagestyle{fancy}          % Enables the custom headers/footers

\fancypagestyle{firststyle}{
   \fancyhead[L]{}
   \fancyhead[R]{}
    \fancyfoot[L]{}
    %{\includegraphics[height=1em]{G3Logo_Horiz}}
    % v1.4: Remove volume and month
%    \fancyfoot[R]{{\footerfont Volume X\hspace{1em}|\hspace{1em}\monthyeardate\today\hspace{1em}|\hspace{1em}\thepage\ }}
    \fancyfoot[C]{\footerfont\thepage/\pageref*{LastPage}}
}

% Headers
\fancyhead[LO,RE,LE,RO]{} % Blank headers for non-title pages.
% Footers
\lfoot{}
\cfoot{}
\rfoot{}
% \makeatletter
\fancyfoot[LE]{}
% {{\footerfont \thepage\hspace{1em}|\hspace{1em}\@runningauthor \hspace{0.2em}}}
% v1.4: Remove volume and month
% \fancyfoot[RO]{{\footerfont Volume X\hspace{1em}\monthyeardate\today\hspace{1em}|\hspace{1em}\@runningtitle\hspace{1em}|\hspace{1em}\thepage\ }}
\fancyfoot[c]{\footerfont\thepage/\pageref*{LastPage}}
% \makeatother
\fancyfoot[LO,RE]{}
\renewcommand{\headrulewidth}{0pt}% % No header rule
\renewcommand{\footrulewidth}{0pt}% % No footer rule

% Article type header box
%\newcommand{\logomark}{
%\begin{textblock}{200}(36,36)
%\begin{flushleft}
%\includegraphics[width=1.7129in]{G3Logo_Vert}
%\end{flushleft}
%\end{textblock}
%}

% Article type header box
%\newcommand{\articletypemark}{
%\begin{textblock}{200}(378,36)
%\begin{flushright}
%{\raggedleft \headerfont\color{black} \textls[96]{\articletypename}}
%\end{flushright}
%\end{textblock}
%}

% Colored margin box
%\newcommand{\marginmark}{
%\begin{textblock}{72}(506,0) 
%\noindent
%\begin{tikzpicture}[x=1,y=1]
%\fill[color=color2] (0,0) rectangle (72,36);
%\end{tikzpicture}
%\end{textblock}
%}

%% 13 July 2016: make sure sections are unnumbered
\setcounter{secnumdepth}{0}
\setcounter{tocdepth}{0}

% Section/subsection/paragraph set-up
\RequirePackage[explicit]{titlesec}
\renewcommand{\thesubsection}{\Alph{subsection}}

\titleformat{\section}
  {\large\sffamily\bfseries\color{color4}}
  {\thesection.}
  {0.5em}
  {\MakeUppercase{#1}}
  []
\titleformat{name=\section,numberless}
  {\large\sffamily\bfseries\color{color4}}
  {}
  {0em}
  {\MakeUppercase{#1}}
  []
\titleformat{\subsection}
  {\sffamily\bfseries}
  {\thesubsection.}
  {0.5em}
  {#1}
  []
% \titleformat{\subsubsection}[runin]
%   {\sffamily\bfseries\itshape}
%   {\thesubsubsection.}
%   {0.5em}
%   {#1}
%   []
\titleformat{\subsubsection}[runin]
{\sffamily\bfseries\color{color4}}
{\thesubsubsection.}
{0.5em}
{#1}
[]
\titleformat{\paragraph}[runin]
  {\sffamily\small\bfseries}
  {}
  {0em}
  {#1}
% \titlespacing*{\section}{0pc}{3ex \@plus3pt \@minus2pt}{5pt}
% %% \titlespacing*{\subsection}{0pc}{2.5ex \@plus3pt \@minus2pt}{2pt} %original
% \titlespacing*{\subsection}{0pc}{1.5ex \@plus2pt \@minus1pt}{-\parskip}
% %% \titlespacing*{\subsubsection}{0pc}{2ex \@plus2.5pt \@minus1.5pt}{2pt} %original
% \titlespacing*{\subsubsection}{0pc}{1.5ex \@plus2pt \@minus1pt}{4pt}
% \titlespacing*{\paragraph}{0pc}{1.5ex \@plus2pt \@minus1pt}{12pt}
\titlespacing*{\section}{0pc}{2.5ex plus 0.5ex minus 0.5ex}{4pt}
% \titlespacing*{\subsection}{0pc}{2.5ex \@plus3pt \@minus2pt}{2pt} %original
\titlespacing*{\subsection}{0pc}{0.5ex plus 2pt minus 1pt}{-\parskip}
% \titlespacing*{\subsubsection}{0pc}{2ex \@plus2.5pt \@minus1.5pt}{2pt} %original
\titlespacing*{\subsubsection}{0pc}{2pt plus 2pt minus 1pt}{4pt}
\titlespacing*{\paragraph}{0pc}{1.5ex \@plus2pt \@minus1pt}{4pt}

% Article meta data additional fields
\newcommand{\runningauthor}[1]{\def\@runningauthor{#1}}
%% Backward compatibility
\newcommand{\correspondingauthor}[1]{\runningauthor{#1}}
\newcommand{\keywords}[1]{\def\@keywords{ #1}}
\newcommand{\runningtitle}[1]{\def\@runningtitle{#1}}

\newcommand{\keywordname}{KEYWORDS} % Defines the keywords heading name

\def\xabstract{abstract}
\long\def\abstract#1\end#2{\def\two{#2}\ifx\two\xabstract
\long\gdef\theabstract{\ignorespaces#1}
\def\go{\end{abstract}}\else
\typeout{^^J^^J PLEASE DO NOT USE ANY \string\begin\space \string\end^^J
COMMANDS WITHIN ABSTRACT^^J^^J}#1\end{#2}
\gdef\theabstract{\vskip12pt BADLY FORMED ABSTRACT: PLEASE DO
NOT USE {\tt\string\begin...\string\end} COMMANDS WITHIN
THE ABSTRACT\vskip12pt}\let\go\relax\fi
\go}

% Set environment for abstract content and styling
\newcommand{\abscontent}{%
\ifthenelse{\boolean{displaylineno}}{\linenumbers}{}
%  \begin{minipage}[t]{\linewidth}
% % v1.6: add line numbers toggle
% \ifthenelse{\boolean{displaylineno}}{\internallinenumbers}{}
% {\color{black50}\rule{\linewidth}{0.5pt}}
% \vskip9pt%
% {\absfont\bfseries\color{color4} SUMMARY} \absfont\theabstract%
{\section{SUMMARY}} \absfont\theabstract%
% \vskip1pt%
{\color{gray}\rule{\linewidth}{0.5pt}}
% \end{minipage}\hspace{15pt}
%  \begin{minipage}[t]{72pt}
%  \vskip18.3pt%
{\keywordstitlefont\bfseries\keywordname}\keywordsfont \@keywords 
%  \end{minipage}
 \vskip27pt%
}%

\def\xsigstatement{sigstatement}
\long\def\sigstatement#1\end#2{\def\two{#2}\ifx\two\xsigstatement
\long\gdef\thesigstatement{\ignorespaces#1}
\def\go{\end{sigstatement}}\else
\typeout{^^J^^J PLEASE DO NOT USE ANY \string\begin\space \string\end^^J
COMMANDS WITHIN sigstatement^^J^^J}#1\end{#2}
\gdef\thesigstatement{\vskip12pt BADLY FORMED sigstatement: PLEASE DO
NOT USE {\tt\string\begin...\string\end} COMMANDS WITHIN
THE sigstatement\vskip12pt}\let\go\relax\fi
\go}

% Custom significance statement box 
\newcommand{\sigstatementcontent}{
\afterpage{%\clearpage
% \begin{minipage}[c]{0.5\textwidth}
\sffamily
\mdfdefinestyle{pnassigstyle}{linewidth=0.5pt,backgroundcolor=color2,linecolor=black50,fontcolor=color3,innertopmargin=6pt,innerrightmargin=6pt,innerbottommargin=6pt,innerleftmargin=6pt}%
\begin{mdframed}[style=pnassigstyle]    
\subsubsection{\MakeUppercase{Significance Statement}}
{\thesigstatement}
\end{mdframed}
% \end{minipage}
}
}%

% Custom title page
\renewcommand{\@maketitle}{\bgroup\setlength{\parindent}{0pt}%
\begin{adjustwidth}{0pt}{24pt}
\begin{flushleft}
{%
% \vskip56pt%
% \vskip46pt%
% \vskip16pt%
\vskip8pt%
{\raggedright \titlefont \@title\par}%
\vskip11pt%
{\raggedright \@author\par}
\vskip20pt%
}%
\end{flushleft}
\end{adjustwidth}
\egroup
{%
\abscontent
}%
{%
% \@additionalelement% alternative method for sigstatement -- see pnas template
% \ifpnas
\sigstatementcontent
% \else\fi
}%
% \vskip20pt%
}%

%% v1.6: add line numbers toggle
\ifthenelse{\boolean{displaylineno}}{\appto{\maketitle}{\linenumbers}}{}

% Other packages
\RequirePackage{enumitem} % For reducing bullet list item separation
\renewcommand{\labelenumii}{\Alph{enumii}}

\RequirePackage{tabularx}

\RequirePackage[flushmargin,ragged]{footmisc}


\newlength{\myFootnoteWidth}%
\newlength{\myFootnoteLabel}%
\setlength{\myFootnoteLabel}{0.5em}
\renewcommand{\@makefntext}[1]{%
  \setlength{\myFootnoteWidth}{\columnwidth}%
  \addtolength{\myFootnoteWidth}{-\myFootnoteLabel}%
  \noindent\makebox[\myFootnoteLabel][r]{\@makefnmark\ }%
  \parbox[t]{\myFootnoteWidth}{#1}
  }

% Commands to set the footnote for the front page.
\renewcommand{\footnoterule}{%
  \kern -3pt
  {\color{black50} \hrule width \columnwidth height 0.5pt}
  \kern 2.5pt
}

\newcommand{\@authfootnote}[2]{%
  \nolinenumbers\begingroup
  \setlength{\myFootnoteLabel}{0em}
  \renewcommand\thefootnote{}\footnote{\footnotelayout\copyrightfont\textsuperscript{#1}#2}%
   \endgroup%
}

\newcommand\blfootnote[1]{%
  \@authfootnote{}{#1}%
%   \begingroup
%   \setlength{\myFootnoteLabel}{0em}
%   \renewcommand\thefootnote{}\footnote{#1}%
%   \addtocounter{footnote}{-1}%
%   \addtocounter{Hfootnote}{-1}%
%   \endgroup%
}

\newcommand\correspondingauthoraffiliation[2]{%
  \@authfootnote{#1}{#2}%
%   \begingroup
%   \setlength{\myFootnoteLabel}{0em}
%   \renewcommand\thefootnote{}\footnote{\footnotelayout\copyrightfont\textsuperscript{1}#1}%
%   \endgroup
  %% v1.6: add line numbers toggle
  \ifthenelse{\boolean{displaylineno}}{\par\linenumbers}{}
}

\newcommand{\equalcontrib}[1]{\@authfootnote{#1}{These authors contributed equally to this work.}}

\newcommand{\footnotestatement}[1]{\@authfootnote{}{#1}}

\newcommand{\firstpagefootnote}{\blfootnote{\copyrightfont \ifthenelse{\boolean{displaycopyright}}{\copyrightstatement}{}\\%
Manuscript compiled: \today%
}}

\newenvironment{tableminipage}[1]{\begin{minipage}{#1}\renewcommand\footnoterule{ \kern -1ex}%
\setlength{\myFootnoteLabel}{0.5em}%
}{\end{minipage}}

% Package to enable absolute positioning of figures
\RequirePackage[absolute,overlay]{textpos}
\setlength{\TPHorizModule}{1pt}
\setlength{\TPVertModule}{1pt}
\textblockorigin{0pt}{0pt} % start everything near the top-left corner

\RequirePackage{soul}


%% following moved to .sty file
% \DeclareCaptionLabelFormat{F}{Figure #2 ---}
% \DeclareCaptionLabelFormat{S}{Figure S#2 ---}
% \DeclareCaptionLabelFormat{M}{Movie #2 ---}
% % Use once at the start of a section to apply to all following figs, or within fig env:
% % %  \captionsetup{labelformat=F}

\AtBeginDocument{\sffamily\linespread{1.2}\fontsize{10}{12}}% removed: \parskip=0pt

\setlength{\dbltextfloatsep}{12.0pt plus 2.0pt minus 2.0pt}
\setlength{\intextsep}{12.0pt plus 2.0pt minus 2.0pt}

\AtBeginEnvironment{figure*}{
\renewcommand{\familydefault}{\sfdefault}\normalfont\linespread{1}
\setlist[enumerate]{itemsep=0pt,topsep=3pt,partopsep=0pt,label=\textbf{\Alph*:}}
} % copy below (note figure* vs figure)
\AtBeginEnvironment{figure}{
\renewcommand{\familydefault}{\sfdefault}\normalfont\linespread{1}
\setlist[enumerate]{itemsep=0pt,topsep=3pt,partopsep=0pt,label=\textbf{\Alph*:}}
}

%% For the Significance Statement & footnote on the first page
\RequirePackage{afterpage}
\RequirePackage[framemethod=tikz]{mdframed}

%% Article meta data additional fields
% \newcommand{\additionalelement}[1]{\def\@additionalelement{#1}}
% \newcommand{\significancestatement}[1]{\def\@significancestatement{#1}}

% %% Set up the first page footnote/fact box here
% \RequirePackage{float}
% \floatstyle{plain}
% \newfloat{sigstatement}{b!}{stt}

% \additionalelement{%
% \afterpage{\begin{sigstatement}
% \sffamily
% \mdfdefinestyle{pnassigstyle}{linewidth=0.5pt,backgroundcolor=color2,linecolor=black50,fontcolor=color3,innertopmargin=6pt,innerrightmargin=6pt,innerbottommargin=6pt,innerleftmargin=6pt}%
% \@ifundefined{@significancestatement}{}{%	
% 	\begin{mdframed}[style=pnassigstyle]%
% 	\nolinenumbers
% 	\section*{Significance Statement}%
% 	\@significancestatement
% 	\end{mdframed}
% 	}
% %     \medskip
% % \scriptsize
% % \@ifundefined{@authorcontributions}{}{\@authorcontributions}
% % \vskip5pt%
% % \@ifundefined{@authordeclaration}{}{\@authordeclaration}
% % \vskip5pt%
% % \@ifundefined{@equalauthors}{}{\@equalauthors}
% % \vskip5pt%
% % \@ifundefined{@correspondingauthor}{}{\@correspondingauthor}
% \end{sigstatement}}
% }

\RequirePackage{subfiles} % Best loaded last in the preamble

