% Esta plantillla es de carácter académico.
% Prohibida su distirbución comercial
% Plantilla desarrollada por
% Ing. Jairo Coy para la USB


\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{usbmed}[2025/10/28 Clase personalizada para Ingenierías USBMed]

% ---------------------------
% usbmed.cls
% Clase LaTeX personalizada USBMed (comentarios en español)
% Doble columna, estilo tipo revista, encabezados/pies y tipografía
% NOTA: No incluye logotipos ni imágenes protegidas.
% ---------------------------

\LoadClass[10pt,twoside]{article}

% Paquetes básicos
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[spanish,english]{babel}
\RequirePackage{csquotes}
\RequirePackage{microtype}
\RequirePackage{graphicx}
\RequirePackage{adjustbox}
\RequirePackage{booktabs}
\RequirePackage{amsmath,amsfonts,amssymb}
\RequirePackage{caption}
\RequirePackage{float}
\RequirePackage{enumitem}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{fancyhdr}
\RequirePackage{geometry}
\RequirePackage{xcolor}
\RequirePackage{tcolorbox}
\RequirePackage{tikz}
\RequirePackage{titlesec}
\usetikzlibrary{calc}
\RequirePackage{xparse}
\RequirePackage{newtxtext,newtxmath} % fuentes similares a Times / serif condensada
% \RequirePackage{sectsty}

% Márgenes y layout
\geometry{
  paper=a4paper,
  inner=20mm,
  outer=20mm,
  top=2.5cm,
  bottom=2.5cm,
  columnsep=8mm
}

\renewcommand{\refname}{} % Suprime el título automático de \bibliography


% Definición de colores personalizados
% \definecolor{usbmedblue}{RGB}{3,81,137}
\definecolor{usbmedblue}{rgb}{0.0, 0.3, 0.5}
\definecolor{usbmedgray}{RGB}{120,120,120}

% Estilo de secciones (titulares parecidos a revista)
% \allsectionsfont{\normalfont\scshape}
\titleformat{\section}
    {\normalfont\bfseries\large}
    {\thesection.}
    {0.2em}
    {}

\addto\captionsspanish{%
  \renewcommand{\thesubsection}{\Alph{subsection}}%
}

\renewcommand{\thesubsection}{\Alph{subsection}}

\titleformat{\subsection}
    {\normalfont\bfseries}
    {\thesubsection}
    {0.2em}
    {}

\newcommand{\subtitle}[1]{\def\@subtitle{#1}}

% Encabezado y pie de página
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}

\setlength{\headheight}{40pt}

% Encabezado con tres columnas

% --- PORTADA ---
% Márgenes y altura del encabezado
% \geometry{top=2.5cm, bottom=2.5cm, left=2.5cm, right=2.5cm}
\geometry{top=2.5cm, bottom=2.5cm}
% contenido de la portada aquí...
\setlength{\headheight}{45pt}

\pagestyle{fancy}
\fancyhf{}
% --- Izquierda: logo USBMed ---
\fancyhead[L]{%
  \begin{minipage}[c]{0.85\textwidth}
    \vspace{0.15cm} % Ajuste vertical opcional
    \begin{tikzpicture}[baseline=(picircle.base)]
      % --- Círculo con π blanco ---
      \node (picircle) at (0,0) [inner sep=0pt] {
        \begin{tikzpicture}[baseline]
          \fill[usbmedblue] (0,0) circle[radius=0.8cm];
          \node[text=white, font=\bfseries\fontsize{44}{1}\usefont{T1}{cmr}{m}{it}] at (0,0) {$\pi$};
        \end{tikzpicture}
      };
      % --- Texto a la derecha del círculo ---
      \hspace{0.5cm}
      \node[anchor=west] (titletext) at (0.55,0) {
        \begin{minipage}[t]{0.75\textwidth}
          {\fontsize{11}{1}\usefont{T1}{cmr}{b}{n}\selectfont\color{usbmedblue}INGENIERÍAS\\[0.1em]
          \fontsize{20}{1}\usefont{T1}{cmr}{m}{n}\selectfont\color{usbmedgray}USBMed}
        \end{minipage}
      };
    \end{tikzpicture}
  \end{minipage}%
}

% --- Centro: URL de la revista ---
\fancyhead[C]{%
  \begin{minipage}[c]{0.45\textwidth}
    \centering
    {\color{usbmedblue}\footnotesize
      \href{https://revistas.usb.edu.co/index.php/ingUSBmed}{https://revistas.usb.edu.co/index.php/ingUSBmed}
    }
  \end{minipage}
}

% --- Derecha: tipo de artículo ---
\fancyhead[R]{%
  \begin{minipage}[c]{0.33\textwidth}
    \raggedleft
    {\color{usbmedblue}\footnotesize\bfseries ARTÍCULO DE INVESTIGACIÓN}
  \end{minipage}
}

% --- Línea azul inferior del encabezado ---
\renewcommand{\headrulewidth}{1.4pt}
\renewcommand{\headrule}{\vspace{0.15cm}\hbox to\headwidth{\color{usbmedblue}\leaders\hrule height \headrulewidth\hfill}}

% Pie de página: número de página centrado
\fancyfoot[C]{\thepage}

\makeatletter
\renewcommand{\maketitle}{
  \vspace*{0.5cm}
  {\raggedright
    {\color{usbmedblue}\fontsize{20}{1}\usefont{T1}{cmr}{m}{n}\selectfont \textbf{\@title} \par}
    {\color{usbmedgray}\LARGE \@subtitle \par}
    % \vspace{0.8em}
    % {\color{usbmedgray}\large \@author \par}
  }
  \vspace{0.5em}
}
\makeatother

% Bloque de autores en doble columna
% --- Autor en línea con superíndice ---

\ExplSyntaxOn

% --- Colores de respaldo ---
\providecolor{usbmeddark}{RGB}{0,0,0}

% --- Autor en línea con superíndice ---
\NewDocumentCommand{\USBMedAuthorInline}{mm}{%
  {\fontsize{10}{11}\selectfont\color{usbmeddark}#1\textsuperscript{#2}}%
}

% --- Afiliación con salto de línea ---
\NewDocumentCommand{\USBMedAuthorAffiliation}{mmm}{%
  {\fontsize{7}{9}\selectfont\color{usbmedgray}\textsuperscript{#1} #2}.
  {\fontsize{7}{9}\selectfont\color{usbmedgray}Email: \textcolor{usbmedblue}{#3}}\\[0.5em]
}

%--------------------------------------------------------------------------------------------------%
% --- Entorno para lista de autores y afiliaciones ---
\NewDocumentEnvironment{USBMedAuthorList}{+m}
 {
  \seq_set_split:Nnn \l_usbmed_author_seq { ; } { #1 } % separar autores por ";"

  \tl_clear_new:N \l_usbmed_names_tl
  \tl_clear_new:N \l_usbmed_affils_tl

  % recorrer cada autor
  \seq_map_inline:Nn \l_usbmed_author_seq
    {
      \seq_set_split:Nnn \l_tmpa_seq { , } { ##1 }

      % si hay menos de 4 campos, continuar
      \int_compare:nNnF { \seq_count:N \l_tmpa_seq } = {4} { \seq_put_right:Nn \l_tmpa_seq {~} }

      \tl_set:Nx \l_tmpa_tl { \seq_item:Nn \l_tmpa_seq {1} } % nombre
      \tl_set:Nx \l_tmpb_tl { \seq_item:Nn \l_tmpa_seq {2} } % número
      \tl_set:Nx \l_tmpc_tl { \seq_item:Nn \l_tmpa_seq {3} } % afiliación
      \tl_set:Nx \l_tmpd_tl { \seq_item:Nn \l_tmpa_seq {4} } % correo

      % acumular nombres
      \tl_put_right:Nx \l_usbmed_names_tl { \USBMedAuthorInline{\l_tmpa_tl}{\l_tmpb_tl},\quad }

      % acumular afiliaciones
      \tl_put_right:Nx \l_usbmed_affils_tl { \USBMedAuthorAffiliation{\l_tmpb_tl}{\l_tmpc_tl}{\l_tmpd_tl} }
    }

% salida
\begin{center}
  \renewcommand{\arraystretch}{2.0}
  \setlength{\tabcolsep}{10pt}
  \begin{tabular}{@{}p{0.4\textwidth}c p{0.5\textwidth}@{}}
  % \begin{tabular}{@{}p{0.35\textwidth}@{\hspace{4pt}}c@{\hspace{4pt}}p{0.5\textwidth}@{}}
    % Columna izquierda
    \begin{minipage}[t]{\linewidth}
      \raggedright \tl_use:N \l_usbmed_names_tl
    \end{minipage}
    \vspace{1.5cm}
    % \hline
    &
    % Línea vertical centrada
    % \raisebox{-1.4cm}{\color{usbmedgray}\rule{0.6pt}{1.2cm}} % ajusta -altura/2 para centrar
    \centering \raisebox{-1.4cm}{\color{usbmeddark}\rule{0.4pt}{1.2cm} } 
    &
    % Columna derecha
    \begin{minipage}[t]{\linewidth}
      \raggedright \fontsize{8.0}{1}\usefont{T1}{cmr}{m}{n}\selectfont\color{usbmedgray}\textit{\tl_use:N \l_usbmed_affils_tl}
    \end{minipage}
  \end{tabular}
\end{center}
 }
{}

\ExplSyntaxOff

% -------------------------------------------------------------%
% % Footer usbmed
% Izquierda: información de la revista
\fancyfoot[L]{\fontsize{8pt}{10pt}\selectfont\color{usbmedblue}%
INGENIERÍAS USBMED\ | Vol.\ 16, N\textsuperscript{o}\ 1\ | ENERO--JUNIO--2025\ | MEDELLÍN--COLOMBIA\ | E-ISSN\ 2027-5846}

% Derecha: número de página
\fancyfoot[R]{\fontsize{8pt}{10pt}\selectfont\color{usbmedblue}\thepage}

% Línea azul USBmed
\renewcommand{\footrulewidth}{0.1pt}
\renewcommand{\footrule}{%
  \color{usbmedblue}\hrule width\headwidth height\footrulewidth
}

%===================================================================================%
%===================================================================================%

% Encabezado replicable tipo portada
\newcommand{\USBMedReplicatedHeader}[1]{%
  \fancyhf{} % Limpiar encabezado/pie
  % Izquierda
  \fancyhead[L]{%
    \begin{minipage}[c]{0.85\textwidth}
      \vspace{0.15cm}
      \begin{tikzpicture}[baseline=(picircle.base)]
        \node (picircle) at (0,0) [inner sep=0pt] {
          \begin{tikzpicture}[baseline]
            \fill[usbmedblue] (0,0) circle[radius=0.6cm];
            \node[text=white, font=\bfseries\fontsize{44}{1}\usefont{T1}{cmr}{m}{it}] at (0,0) {$\pi$};
          \end{tikzpicture}
        };
      \end{tikzpicture}
    \end{minipage}
  }
  
  % Derecha: tipo de sección
\fancyhead[R]{%
  \vspace*{-16pt} % Ajusta este valor según el diseño
  \begin{minipage}[t][0pt][b]{0.33\textwidth}
    \raggedleft
    {\color{usbmedblue}\footnotesize\bfseries #1}
  \end{minipage}
}

% \fancyhead[R]{%
%   \begin{minipage}[b]{0.33\textwidth}
%     \raggedleft
%     {\color{usbmedblue}\footnotesize\bfseries \autores}
%   \end{minipage}
% }



  % Línea azul inferior
  \renewcommand{\headrulewidth}{0.8pt}
  \renewcommand{\headrule}{\vspace{0.15cm}\hbox to\headwidth{\color{usbmedblue}\leaders\hrule height \headrulewidth\hfill}}

  % Pie de página
  \fancyfoot[L]{\fontsize{8pt}{10pt}\selectfont\color{usbmedblue}%
  INGENIERÍAS USBMED\ | Vol.\ 16, N\textsuperscript{o}\ 1\ | ENERO--JUNIO--2025\ | MEDELLÍN--COLOMBIA\ | E-ISSN\ 2027-5846}
  \fancyfoot[R]{\fontsize{8pt}{10pt}\selectfont\color{usbmedblue}\thepage}
  \renewcommand{\footrulewidth}{0.1pt}
  \renewcommand{\footrule}{%
    \color{usbmedblue}\hrule width\headwidth height\footrulewidth
  }

  % Aplicar estilo fancy
  \pagestyle{fancy}
}

% =============================================================================================%
%==============================================================================================%
% \renewcommand{\thesection}{\Roman{subsection}}
\renewcommand{\thesection}{\Alph{subsection}}

% Redefinir \section para usar tcolorbox
\renewcommand{\subsection}[1]{%
  \refstepcounter{subsection}%
  \begin{tcolorbox}[
    colframe=white,
    colback=white,
    boxrule=0.2pt,
    arc=4pt,
    width=\linewidth, 
    enhanced,
    sharp corners,
    before skip=10pt,
    after skip=10pt,
    top=1pt,
    bottom=1pt,
    left=4pt,
    right=4pt
  ]
  \centering
  % \textcolor{usbmedblue}{\Large\bfseries \Roman{subsection}.\ #1}
  \textcolor{usbmedblue}{\Large\bfseries \Alph{subsection}.\ #1}
  \end{tcolorbox}
}


\newcommand{\customsection}[1]{%
\setcounter{subsection}{0} % Reinicia subsecciones
  \begin{tcolorbox}[
    colframe=usbmedgray,
    colback=white,
    boxrule=0.2pt,
    arc=4pt,
    width=\linewidth,
    enhanced,
    sharp corners,
    before skip=10pt,
    after skip=10pt,
    top=1pt,
    bottom=1pt,
    left=4pt,
    right=4pt
  ]
  \centering
  \textcolor{usbmedblue}{\Large\bfseries #1}
  \end{tcolorbox}
}


% Bibliografía: por defecto se usará estilo IEEE en el .tex (\bibliographystyle{IEEEtran})
% Usuario puede cambiar si lo desea.

\newcommand{\customsection}[1]{%
\setcounter{subsection}{0} % Reinicia subsecciones
  \begin{tcolorbox}[    
    colframe=white,         % Marco azul
    colback=white,          % Fondo blanco
    boxrule=1pt,
    arc=4pt,
    width=\linewidth,
    enhanced,
    sharp corners,
    before skip=10pt,
    after skip=10pt,
    top=2pt,
    bottom=2pt,
    left=6pt,
    right=6pt
  ]
  \centering
  \textcolor{usbmedblue}{\Large\bfseries #1}
  \end{tcolorbox}
}

% Paquetes opcionales adicionales (comentados)
% \RequirePackage{csquotes}
% \RequirePackage{minted} % si se quiere resaltado de código (requiere -shell-escape)

% Fin del archivo de clase
\endinput


% Los artículos no tienen antecedentes, se debe fucionar introducción con antecedentes.
% Los artículos no tiene objetivos, ni buyer persona, producto. Toda esa información se suma a la introducción.

% Estrucura que se recomienda trabajar

% Titulo
% Autores
% Resumen
% Abstract
% Introducción
% Metodología
% Materiales y métodos
% Resultados
% Discusión
% Conclusiones
% Referencias bibliográficas