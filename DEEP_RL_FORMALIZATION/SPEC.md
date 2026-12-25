# FF4 SPECIFICATION (FINAL)

File: `/home/user/claude-ccyclei-2/DEEP_RL_FORMALIZATION/SPEC.md`.

This is the binding drafting specification of **Formal File IV** (FF4), the formalization of the proposal
[FP] (`FINAL_PROPOSAL__PRIME_FILE_ (2).pdf`) in higher deep-learning (DL) theory, higher
reinforcement-learning (RL) theory and their mixes (deep RL, Bayesian deep RL, meta-RL, model-based and
multi-agent deep RL). It is self-contained: section writers, referees and the assembler need only this file,
the preamble, the bibliography and the source digests named below.

Where this specification and the sections differ, the sections are authoritative: they record the
corrections made in writing, in refereeing and in the final audits of coverage, of the OAGSI plan and of
notation. The items corrected below were found false or stale in those audits.

Sources used, and the only ones: [FP]; the first formal file [FF]
(`FINAL_PROPOSAL__MATHEMATICAL_FORMALIZATION.pdf`, sources in `MATHEMATICAL_FORMALIZATION/`); the digests
`source/FP_digest.md` (passages A1.01-A32.47, mathematics B-1 to B-31, OAGSI plan C.1-C.13, components D,
typography E), `source/FF_digest.md`, `source/FF_catalogue.md` (FF's printed numbers), and the literature survey
`source/DLRL_landscape.md` (items A-F, systems S, warnings G.1-G.20, references H); and the published
literature. No other formal file was consulted and none is mentioned (rule H1).

Results of [FF] are cited by their **printed** numbers (for example `\cite[Theorem~11.27]{FF}`), checked
against `FF_catalogue.md`. Literature items are referred to as "landscape B.27" and so on. FP passages are
referred to by page and by digest identifier, for example "A7.24". Status marks: **[P]** proved in full in FF4;
**[P\*]** proved in full from a cited lemma that is named; **[C]** cited with its exact source ("We do not
reproduce the proof."); **[S]** proof sketch, clearly labelled, plus a citation for the full proof; **[D]**
definition; **[R]** remark. "(number to check)" or "(r)" marks a theorem number or constant of an external
source that the writer verifies or drops (landscape G.2, G.4). Items marked **‡** were specified in the
notation of Table 2.5 and are written by the writer in the notation of Part 2 (rule H22).

---------------------------------------------------------------------------------------------------

## PART 0. WHAT IS PRODUCED

### 0.1 The product

FF4 is one LaTeX document of about 350 pages: A4, 12pt, `book` class, pdfLaTeX, Computer Modern, in the style
of [FP] (Part 1). Its source files are:
- `DEEP_RL_FORMALIZATION/preamble.tex`, the existing preamble, which reproduces FP's style; it is not edited
  by writers (the global macros of Part 2.4 are added once by the coordinator);
- `DEEP_RL_FORMALIZATION/sections/s00_front.tex` and the fourteen section files `s01_found.tex` to
  `s14_cover.tex` (Part 0.4);
- `DEEP_RL_FORMALIZATION/refs.bib`, produced from `source/bib_plan.bib` after verification (Part 7), and
  optional per-section files `bib/sNN_tag.bib` for verified additions.

It is assembled by `DEEP_RL_FORMALIZATION/assemble.sh` (pdflatex, biber, two further pdflatex runs).

| Part | Pages |
|---|---|
| Front matter (`s00_front.tex`) | about 5 |
| Body, 14 sections | 315 (Part 5; binding within plus or minus 10%) |
| Bibliography | about 30 (the 448 core entries in FF4's layout, measured; at most 470 printed entries, about 31 pages; Part 7.3) |
| **Total** | **about 350** (at most 351 at the cap of Part 7.3) |

As in [FP] and [FF] there is no title page, no table of contents, no `\chapter` and no appendix.

### 0.2 Page 1: the front matter `s00_front.tex` (verbatim skeleton)

The title block follows FP_digest E.3 and was tested with FF4's preamble. The title breaks into two centred
bold lines, as FP's long titles on pp. 21, 23, 25 and 26 do. The `\\\relax` before the bracket is mandatory:
without it the `[` would be read as the optional argument of `\\`.

```latex
\begin{center}
\textbf{DEEP-LEARNING AND REINFORCEMENT-LEARNING}\\ \textbf{FOUNDATIONS FOR OMNI-INTELLIGENCE}\\\relax
[ALI NAJIB] FORMAL FILE IV: CREATION: CONSTRUCTION-CYCLE 2
\end{center}
\noindent\textbf{Formal File IV, Research Formalization. (Formalized)}

\textit{<ABSTRACT, one italic paragraph, see below>}

\InPara{Principle of formalization.} <text, see below>

\Para{Plan of the paper.} <one sentence per section, see below>

\Para{Standing convention on the node count and on the dimension.} <text, see below>
```

The status line is the counterpart of FP's "(Formalize later)" and of FF's "Formal File, Research
Formalization. (Formalized)". There is nothing above the title block. The abstract is an ordinary italic
paragraph, not an `abstract` environment. The body begins with an indented paragraph whose first words are a
bold run-in (`\InPara`), as on FP's p. 1.

**Abstract (proposed text; the front writer may shorten clauses but keeps one clause per section and the
final sentence verbatim).**

> *Formal File IV re-reads the proposal [FP], in the order of its blocks and of the sections of the first
> formal file [FF], in the theory of deep learning, of reinforcement learning and of their combination.
> Section 1 fixes networks as computation graphs, back-propagation, uniform deviations, learners, protocols
> and decision processes over data-node systems. Section 2 realizes the blueprint of [FP] by networks and
> agents: closed loops, representations, generative networks, the inspection of generators and mirages.
> Section 3 treats the cross-observing encoders: universality, the calculus of ReLU networks, depth
> separation on the obs-CNN tree, convolution and attention. Section 4 treats training and generalization:
> gradient methods, the lazy and mean-field regimes, capacity, stability, PAC-Bayes and information bounds,
> and learning on many nodes. Section 5 treats the walker as a deep reinforcement learner: Bellman theory on
> Polish spaces, linear programming, constraints, entropy regularization, fitted and approximate dynamic
> programming, value equivalence and planning with learned models, and offline pessimism. Section 6 treats
> policy optimization and exploration: policy gradients, natural gradients, temporal differences, bandits over
> lenses, lower bounds, posterior sampling and the information ratio. Section 7 treats the dynamics of the
> observer by residual networks, neural differential equations, recurrent networks and filters. Section 8
> treats the DL-StarSystem of order $n$ by message passing, attention and consensus. Section 9 treats the
> count of data-nodes: set networks, exchangeability, graphons, mean fields, federated and robust learning.
> Section 10 treats high-dimensional node data: Barron classes, random features, proportional asymptotics
> and linear bandits. Section 11 treats the continuum by neural operators and infinite-width limits. Section 12
> treats calibration, construction and the configuror, with the masked-placement form of the
> "one-to-one translatable" claim of [FP] and the Preliminary Algorithms in deep form. Section 13 formulates
> omni-observant artificial general superintelligence for deep agents and proves partial results along the
> routes of Hutter's universal artificial intelligence, posterior sampling, information-directed, meta-learned
> and model-based agents, decision-estimation and teams, with matching lower bounds in the node count and the
> dimension. Section 14 places learning machines beside the curriculum of Millennium Prize Problems of [FP]
> and extends its plan of script-coverage by a block of deep-learning and reinforcement-learning scripts.
> No claim is made on the open problems listed in [FP] (six Millennium Prize Problems and the Collatz
> conjecture), nor on the general problem of omni-observant artificial general superintelligence; they remain
> open, and they enter this file only through their precise statements, through partial results proved in
> full, and through the established mathematics that surrounds them.*

(In LaTeX, write `\FP{}` and `\FF{}` for [FP] and [FF].)

**Principle of formalization (proposed text).** Every passage of \FP{} with content in deep learning or
reinforcement learning is assigned a formal object. The assignment is recorded in
Table~\ref{tab:found:dictionary} and, passage by passage, in the coverage table
Table~\ref{tab:cover:map}. Every statement of a theorem-like environment is either proved in full in this
file or attributed by a precise citation: author, work, and the number of the theorem when it has been
checked. Results of \FF{} are cited by their printed numbers and are not proved again. Where \FP{} is imprecise
or incorrect, the formal version is stated and the discrepancy is recorded in a remark headed "Correction to
\cite[p.~k]{FP}", "Precision of \cite[p.~k]{FP}" or "Reading of \cite[p.~k]{FP}". The corrections already made
in \FF{} are cited, not repeated.

**Plan of the paper (proposed text; one sentence per section).**
- Section~\ref{sec:found} sets out networks, learning and decision processes over data-node systems.
- Section~\ref{sec:arch} realizes the architecture of \FP{} by networks and agents.
- Section~\ref{sec:cross} treats the cross-observing encoders and their approximation theory.
- Section~\ref{sec:learn} treats training dynamics and generalization.
- Section~\ref{sec:walk} treats the walker as a deep reinforcement learner.
- Section~\ref{sec:polexp} treats policy optimization and exploration.
- Section~\ref{sec:flow} treats the dynamics of the observer in continuous depth and continuous time.
- Section~\ref{sec:graph} treats learning on the DL-StarSystem of order $n$.
- Section~\ref{sec:sets} treats the count of data-nodes.
- Section~\ref{sec:dims} treats the dimension of node data.
- Section~\ref{sec:oper} treats the continuum.
- Section~\ref{sec:conf} treats the configuror and construction by deep reinforcement learning.
- Section~\ref{sec:omni} treats omni-observant artificial general superintelligence.
- Section~\ref{sec:cover} treats the curriculum of Millennium Prize Problems and the plan of script-coverage.

**Standing convention (proposed text).** The letter $n$ denotes the number of data-nodes and $d_v$ the
dimension of the data at node $v$. The letters $N$, $N_v$ denote sample sizes and $\Fdim$ a feature dimension.
The letters $\Depth$, $\Width$, $\Params$ denote the depth, the width and the number of parameters of a network,
$\Hor$ a horizon and $\Epi$ a number of episodes. Unless the contrary is stated, no result requires $n$ or $d_v$
to be small, fixed or known in advance. Results are either uniform in $n$ and $d_v$, or carry their dependence
on $n$, $d_v$ and $\Params$ explicitly. The regimes of random, growing, infinite and continuum counts and of
infinite dimension are admitted wherever they make sense (\cite[Definition~1.16]{FF};
Definition~\ref{def:found:regimes}).

### 0.3 The user's requirements as mandatory rules

- **U1 (Subject).** FF4 describes and implements [FP], in great detail, in higher deep-learning theory, higher
  reinforcement-learning theory, and mixes of the two (deep RL, Bayesian deep RL, meta-RL and in-context RL,
  model-based deep RL, multi-agent deep RL). Sections 4 and 6 carry the general theory; every other section
  carries the theory of a block of [FP].
- **U2 (Extent).** FF4 is very elaborate and has about 350 pages in total (Part 0.1). Section budgets are
  binding within plus or minus 10%.
- **U3 (Count of data-nodes).** Every section accounts for variation over the count of data-nodes: a fixed,
  random, growing, infinite or continuum count (Part 3). Sections 8 and 9 are devoted to it.
- **U4 (High dimension).** Every section accounts for high-dimensional data at any node: dimension growing
  with the sample size, dimension much larger than the sample size, and infinite dimension (Part 3). Sections
  10 and 11 are devoted to it.
- **U5 (Use of FP's mathematics).** FF4 uses the mathematics already described in [FP]: the obs-CNN tree;
  the $C_i\times C_o\times K\times K$ layers; the loss-configuration rewards $\hat r_i,\tilde r_i$; the matrix
  exponentials of Items One-Four; the DL-StarSystem of order $n$ with its $n(n-1)$ arcs; the Hodge
  decomposition quoted in [FP]; the three Preliminary Algorithms; the P versus NP definitions; the script
  chain. FF4 builds on the formalization of these objects in [FF], cited by number.
- **U6 (OAGSI plan).** FF4 considers the plan laid out in [FP] for the last problem, OAGSI (pp. 1-2, 14-20,
  26-28). Hutter's universal artificial intelligence ("Artificial General Super Intelligence I", script
  $S_0$ of FP's chain) is the spine (Route A); nine further routes are developed or recorded (Part 6). No route
  is claimed to solve OAGSI.
- **U7 (Style).** The style, and in particular the font, exactly mimics [FP]: Computer Modern 12pt under
  pdfLaTeX, FP's page geometry, header and footer rules, run-in headings, algorithm boxes, captions and
  bibliography (Part 1). The preamble guarantees this when the rules of Part 1 are obeyed.
- **U8 (Formality).** The formality is that of a highly formal paper in mathematics: definitions before use;
  complete hypotheses; every theorem-like statement either proved in full or precisely attributed; no
  informal claims inside theorem environments.
- **U9 (Sources).** Start from [FP] and consult [FF]. The other formal files of the cycle are neither
  consulted nor mentioned.
- **U10 (Delivery).** The output is uploaded to the GitHub repository Claude-CCycleI-2 and to the
  conversation, by later stages of the workflow, not by section writers.

### 0.4 Architecture: blocks of [FP], sections of [FF], sections of FF4

The order of FF4 follows the order of the blocks of [FP] and of the thirteen sections of [FF]; the two
general-theory sections (4 and 6) are placed directly before the FP blocks that use them first.

| # | Block of [FP] (pages) | Section of [FF] | FF4 file and label | Budget |
|---|---|---|---|---|
| 1 | preliminaries: abstract, method, data, "Substance first" (pp. 1-4) | s01 prelim | `s01_found.tex`, `sec:found` | 20 |
| 2 | reality, observers, lenses, blueprint, DGN, mirages (pp. 1-3, 9, 13-14, 16) | s02 lenses | `s02_arch.tex`, `sec:arch` | 21 |
| 3 | cross-observation, obs-CNN, (un)pooling, CNN-RNN, small and big networks (pp. 3, 5-7, 12) | s03 obscnn | `s03_cross.tex`, `sec:cross` | 18 |
| 4 | training and testing of the components, calibrating learners (pp. 2, 4-6, 13) | s01, s03, s07 (parts) | `s04_learn.tex`, `sec:learn` | 27 |
| 5 | walker, NavigatorDRL, rewards, offline learning (pp. 4-8, 12) | s04 walker | `s05_walk.tex`, `sec:walk` | 30 |
| 6 | PPO, SARSA($\lambda$), DQN, exploring starts, completion of exploration (pp. 4, 6-9, 13, 15) | s04, s10 (parts) | `s06_polexp.tex`, `sec:polexp` | 26 |
| 7 | dynamics of the observer, Items One-Four, time step, DSMV (pp. 1, 8, 10-12) | s05 dynamics | `s07_flow.tex`, `sec:flow` | 18 |
| 8 | DL-StarSystem of order $n$, Figure 1, "heavier computer" (pp. 16-17) | s06 star | `s08_graph.tex`, `sec:graph` | 15 |
| 9 | count of data-nodes: MARL, swarm, coordinator (pp. 13-16) | s07 count | `s09_sets.tex`, `sec:sets` | 22 |
| 10 | high-dimensional data: "very high definition", sharpest level (pp. 1, 12, 16-17) | s08 highdim | `s10_dims.tex`, `sec:dims` | 20 |
| 11 | the continuum $\Df$, Mathematical Machine/Ocular, data types (pp. 16-17, 23-24) | s09 continuum | `s11_oper.tex`, `sec:oper` | 15 |
| 12 | calibration, construction, configuror, Preliminary Algorithms (pp. 1-2, 6-9, 12-13, 19-20) | s10 config | `s12_conf.tex`, `sec:conf` | 20 |
| 13 | OAGSI, last problem, AIXI (pp. 1-2, 14-20, 26-28) | s11 oagsi | `s13_omni.tex`, `sec:omni` | 46 |
| 14 | Millennium Prize Problems, Collatz; plan of script-coverage (pp. 18-28) | s12 millennium, s13 plan | `s14_cover.tex`, `sec:cover` | 17 |
| | **Sum** | | | **315** |

### 0.5 How this specification was obtained (record for referees)

Two complete drafts were judged on eight criteria (coverage of FP and use of its mathematics; depth and
correctness of theorems; genuine DL/RL theory; node count and dimension in every section; the OAGSI plan;
realism of the page budget; consistency with [FF]; compliance with the source rule). The FP-order draft is the
base: its architecture, notation (consistent with [FF]), contracts, Part 1 rules and OAGSI section are kept.
From the theory-first draft the following were grafted, relabelled and converted to the base notation: the
passage-by-passage assignment (Table 5.0) and coverage map; the general-theory blocks of Sections 4 and 6;
Bellman theory on Polish spaces, the linear program, constrained, entropy-regularized and semi-Markov
decisions and the reversal example of Section 5; approximate policy iteration, the divergence example, the
history simulation lemma and model-based planning bounds; masked placement, weight-space symmetry and the
tensor game of Section 12; the exact Bayes mixture as a recurrent network, the amortized decomposition,
almost-everywhere omni-observance, metric-entropy budgets, the rate theorem with its computable finite
instance, linear-Gaussian worlds in every dimension, the Gaussian lower bound in $n\cdot d$ and the price
proposition of Section 13; the parameter-count axis of Part 3; verified bibliography entries. New in this
specification: the information-directed corollary `cor:omni:ids`, the decision-estimation proposition
`prop:omni:dects`, the self-improvement route, the corrected constant of `thm:omni:tsrate`, the closing order
of rule H3, and the route-by-route OAGSI plan of Part 6.

---------------------------------------------------------------------------------------------------

## PART 1. HARD RULES FOR EVERY SECTION FILE

These rules adapt Part 1 of FF's SPEC. A file that violates any of them is returned to its writer.

### Files and structure

**H1 (Files).** A writer writes only its own file, `DEEP_RL_FORMALIZATION/sections/sNN_tag.tex`. If
it needs references that are not in `refs.bib`, it also writes `DEEP_RL_FORMALIZATION/bib/sNN_tag.bib`.
It modifies nothing else:
- not `preamble.tex`;
- not `refs.bib`;
- not other sections;
- not the build scripts.

Writers consult only [FP], [FF], the digests in `source/` and the published literature. No other formal
file of the cycle is opened, cited or mentioned, in the text, in comments or in file names.

**H2 (Section heading).** The file begins with exactly one heading of the form
`\PartTitle{UPPER-CASE TITLE}{UPPER-CASE BRACKET SUBTITLE}\label{sec:tag}`, using the title, subtitle
and tag of Part 5. A `$n$` in a title is written `\texorpdfstring{$n$}{n}`. The commands
`\chapter`, `\section`, `\subsection`, `\paragraph`, `\maketitle`, `\tableofcontents`, `\newpage` and
`\clearpage` are forbidden. Numbered paragraphs are written
`\Para{\thesection.k. Title in sentence case.}` with k = 1, 2, .... Unnumbered run-in headings are
written `\Para{Title.}`, and run-ins inside a paragraph `\InPara{...}`.

**H3 (Opening and closing).**
- The first paragraph after the heading is `\Para{Correspondence with \FP.}` (FF's form). It names:
  - the passages of [FP] that the section formalizes, quoted as in H8 with pages;
  - the sections and results of [FF] that it builds on, by printed number;
  - what is new in FF4.
- The section ends with two paragraphs, in this order (the last paragraph of every section is the
  regime paragraph, as in [FF]):
  - `\Para{Contribution to the OAGSI plan.}` This paragraph names the route or routes of Part 6 that
    the section serves, and the registry labels it supplies to Section~\ref{sec:omni}.
  - `\Para{Variation over the count of data-nodes and high dimensionality.}` For each main result
    this paragraph states the regimes of Part 3 that it covers and its explicit dependence on $n$,
    $d_v$, $N_v$, $\Fdim$, $\Width$, $\Depth$ and $\Params$, with the items (i)-(vi) of Part 3.2. It contains
    no new unproved claim.

### Theorem-like environments and labels

**H4 (Environments).** Use only the environments of the preamble:
- `theorem`, `proposition`, `lemma`, `corollary`, `conjecture`, `problem`, `question*`;
- `definition`, `assumption`, `construction`, `example`, `remark`, `notation`;
- `proof`, from amsthm.

Equations use `equation`, `align`, `gather` and `multline` (and their starred forms), with `\[...\]`
for unnumbered displays. Never use `$$...$$` or `eqnarray`.

**H5 (Labels).** Labels carry the section tag:
- `def:tag:name`, `thm:tag:name`, `prop:tag:name`, `lem:tag:name`, `cor:tag:name`;
- `rem:tag:name`, `ex:tag:name`, `ass:tag:name`, `con:tag:name`, `prob:tag:name`, `conj:tag:name`;
- `eq:tag:name`, `fig:tag:name`, `tab:tag:name`, `alg:tag:name`.

Within its own file a writer may reference any of its labels. It may reference another section only
through `sec:` labels and through the **registry labels of Part 4**. Registry labels must be created
with exactly the names of Part 4.

**H6 (Proofs and honesty).**
- Every statement in a theorem-like environment must be **true as stated**, with all hypotheses
  written out.
- Each statement is either:
  - proved in full in the file (a `proof` environment containing a complete argument); or
  - attributed by a precise citation in the optional argument or the first line, for example
    `\begin{theorem}[Russo and Van Roy {\cite{RussoVanRoy2018}}]`, followed by
    "We do not reproduce the proof."
- A proof that is only outlined is headed `\begin{proof}[Proof sketch]`. The result is then marked as
  cited in its heading, and the sketch must not be presented as a proof.
- Theorem numbers of the literature are given only when they have been checked (landscape G.4).
  Otherwise write "see \cite[Section~k]{X}" or "see \cite{X}".
- Constants marked "(r)" in the landscape are not quoted. Write "an absolute constant $c$" instead
  (landscape G.2).
- Analogies (for example mass gap versus spectral gap, Yang-Mills versus message passing) are stated
  in remarks headed as analogies, never as results.
- Reported empirical performance is quoted as reported and never derived (landscape G.20).
- Scaling laws are empirical (G.6).
- NTK and mean-field results carry their regime hypotheses each time (G.7).
- The deadly triad is not a theorem (G.8).
- PPO has no general monotone-improvement theorem (G.11).
- The convergence of Monte Carlo with exploring starts depends on the variant: it is proved for some
  variants, a counterexample exists for another, and the general question is described as open in
  [SuttonBarto2018, Section 5.3]; FF4 records it in the remark `rem:polexp:mces`, not as a Problem (G.12).
- SARSA(0) and V(0) with linear features converge to a bounded region [Gordon2000]; for SARSA($\lambda$),
  $\lambda>0$, and for SARSA with neural approximation FF4 cites no convergence theorem (G.13).
- The information-bottleneck account of deep learning is contested (G.10).

**H7 (Open problems).** Never claim, suggest or imply that an open problem is solved, or that a
result of FF4 bears on its solution. This covers:
- the six Millennium Prize Problems listed in [FP];
- the Collatz conjecture;
- the general OAGSI problem;
- [FF] Problems 11.48, 11.53, 11.54, 11.55.

A result may be presented as a refinement, reduction or partial answer, with the precise scope
stated. FP's query "Build the mathematics at a level that transcends those of the solutions to the
millenium-problems" (p. 26) is recorded and never claimed fulfilled.

### Citation and quotation

**H8 (Citing [FP]).** [FP] is cited as `\cite[p.~k]{FP}` (pages 1-32 of the PDF). Its words are
quoted in `\emph{``...''}` immediately followed by the citation with the page, for example
`\emph{``one-to-one translatable''} \cite[p.~1]{FP}`. Quotations are verbatim; FP's spellings
"millenium", "Hutters" and "simulatio" are kept inside quotation marks. In running text, `\FP{}`
names the document.

**H9 (Citing [FF]).** [FF] is cited by its printed numbers, taken from
`source/FF_catalogue.md`:
- `\cite[Theorem~11.27]{FF}`;
- `\cite[Definition~1.16]{FF}`;
- `\cite[Remark~4.20]{FF}`;
- `\cite[Theorems~3.29 and~3.31]{FF}`.

FF's results are not reproved. When FF4 needs a variant, it states the variant, proves the
difference, and says "cf. \cite[Proposition~4.50]{FF}". FF's own corrections (Remarks 4.20, 5.9,
5.11, 5.13, 5.15, 5.19, 5.37, 9.12, 12.8, 12.18, 12.27, 12.34, 12.51, 12.53) and precisions (Remarks
10.11, 10.21, 10.27) are cited, not redone.

**H10 (Corrections).** A new discrepancy with [FP] is recorded in a remark:
- `\begin{remark}[Correction to {\cite[p.~k]{FP}}]` when FP's statement is false;
- `[Precision of {\cite[p.~k]{FP}}]` when it is true only under hypotheses that FP does not state;
- `[Reading of {\cite[p.~k]{FP}}]` when it is ambiguous or refers to something that does not exist.

Each remark quotes FP, states the formal fact, and points to the result that proves it. The new
remarks of FF4 are listed in Part 5. No others are introduced without a proof.

**H11 (Citations of the literature).** Cite only keys present in `refs.bib`, or in the writer's own
`bib/sNN_tag.bib` with complete and correct data (Part 7). Never invent bibliographic data. A
reference marked "to verify" in Part 7 may be cited only after the bibliography stage has confirmed
it. Otherwise the writer drops the citation and, if necessary, the result.

### Packages, macros and figures

**H12 (Packages and macros).** No `\usepackage`, no `\documentclass` and no changes to page layout,
fonts, `\baselineskip`, `\parskip` or `\linespread`. The available packages are those of
`preamble.tex`:
- amsmath, amssymb, amsthm, mathtools;
- xcolor, graphicx, array;
- tikz with the libraries arrows.meta, positioning, calc, shapes.geometric and decorations.markings,
  and tikz-cd;
- caption, algorithm2e (options ruled, noline, with `\DontPrintSemicolon`);
- needspace, fancyhdr;
- biblatex (biber), hyperref.

Global macros are those of the preamble and of Part 2. Local macros may be defined with
`\newcommand` at the top of the section file. Their names must begin with the tag, for example
`\walkFQI` or `\omniIR`. Never use `\renewcommand` on any existing command, and never use `\def`.

**H13 (Figures).** Figures use only TikZ or tikz-cd, drawn with 0.4pt lines in Computer Modern
labels. They are placed in a `figure` float with the caption **below** the drawing (FP's Figure 1,
p. 16). Captions are complete sentences and figures are numbered consecutively; the preamble numbers
them 1, 2, ... throughout. No external image files. FP's p. 2 blueprint may be reproduced as an
unnumbered tikz-cd display.

### Algorithms and tables

**H14 (Algorithms; FP p. 6 and digest E.6).** Each algorithm is set as follows.
- It is introduced by a `\Para{<Name of the algorithm>.}` heading of the same name, followed by one
  or two sentences.
- It is then set as in [FF]: `\begin{algorithm}[htbp]\caption{<Name>.}\label{alg:tag:name}`; an
  algorithm of at most 8 lines may instead be set in the text flow with
  `\Needspace{<lines+4>\baselineskip}\begin{algorithm}[H]`. The preamble sets `ruled`, `noline` and
  `\DontPrintSemicolon`.
- Body lines are one assignment or instruction per line in FP's form
  `$(s',a',r')\leftarrow{}$Environment Learning: \dots\;`. The algorithm2e constructs `\For`,
  `\While`, `\Repeat`, `\If` may be used. Every line ends with `\;` (not printed). There are no line numbers.
- The **last line ends with** `$\square$`.
- Algorithms are numbered consecutively through the paper by the preamble ("Algorithm 1:" in bold,
  title in roman).
- Each algorithm is followed by a proposition or corollary stating its guarantee, or by a remark
  saying that no guarantee is known and citing the relevant warning of the landscape.
- An algorithm has at most 18 lines.

**H15 (Tables; [FP] has none, FF's s01 is the model).** Tables are set as follows.
- `\begin{table}[!t]\small\setlength{\tabcolsep}{2.5pt}\caption{...}\label{tab:tag:name}` with the
  caption **above**.
- Then `\begin{center}\begin{tabular}{...}` with `>{\raggedright\arraybackslash}p{..cm}` columns.
- Rules are `\hline` above and below the bold column heads and at the end; no vertical rules.
- Column widths sum to at most 14.6 cm.
- A continued table is a new float with `\caption*{Table~\ref{tab:tag:name} (continued).}`.
- No `longtable` and no `booktabs`.

### Prose, build and page count

**H16 (Prose).** Write in the first person plural ("we"), in the register of a mathematics journal:
- defined terms in `\emph`;
- no colloquialisms;
- no bullet lists in running text, except `enumerate` with (a), (b), ... or (i), (ii), ... inside
  definitions and theorems;
- no emojis;
- no exclamation marks;
- no rhetorical questions, except quotations of [FP].

British or American spelling, consistently within a file (FF uses American: "formalization",
"behavior" in mathematics, "behaviour policy" allowed).

**H17 (Overfull boxes).** No overfull box exceeds 5pt. Long formulas are broken with
`multline`/`split` or rewritten.

**H18 (Build check).** Before returning, run
`cd /home/user/claude-ccyclei-2/DEEP_RL_FORMALIZATION && ./build_section.sh sNN_tag`. The report must
show:
- no LaTeX errors;
- no undefined citations;
- undefined references only to labels of other sections that are registry labels or `sec:` labels;
- no "Float too large";
- no overfull box above 5pt;
- no biber errors.

**H19 (Page budget).** The budget of a section is the number of pages of its standalone build
`_test_sNN_tag.pdf` **minus the pages of its printed bibliography**. It must lie within plus or minus
10% of the budget of Part 5.

**H20 (Notation).** Use the notation of Part 2. In particular:
- $n$ is always the count of data-nodes, never the depth of a network. FP's "$n$ (Iteration count
  application convolutional layers)" (p. 12, A12.16) is written $\mathsf L$.
- `\Q` is the field of rationals, never a Q-function. A Q-function is a plain $Q$.
- The kernel size of a convolution is $K$, the number of episodes is $\mathsf K$, and the number of
  iterations of an iterative algorithm is $\mathsf J$.
- A horizon is $\Hor$. The image height and width $H,W$ of [FF, Definition 3.3] appear only in
  Section 3.
- Weight matrices carry a layer index, $W_j$. In Sections 2 and 13, where FF's world state $W$
  appears, and in Section 9, where $W$ is a graphon, weight matrices are written $M_j$. Widths are
  $\Width_j$, never $W_j$.

**H21 (FF4-specific honesty rules).** In addition to H6 and H7:
- A *route* of Section 13 is a family of agents with the results proved or cited for it, never a
  claim that the route solves the OAGSI problem.
- Every rate is stated with all its hypotheses (static or history-dependent worlds, finite or
  countable lens sets, Bayesian or frequentist regret, prior entropy finite or not).
- A neural-network instance of a theorem proved for abstract function classes is stated as a
  corollary whose additional hypotheses (completeness, realizability, concentrability, NTK or
  mean-field regime) are listed; when such a hypothesis is not known to hold for the networks of
  [FP], a remark says so.
- Results on named systems (Part S of `DLRL_landscape.md`) are cited for what they did ("[X]
  reports ..."), never as theorems (landscape G.20).

**H22 (Notation of grafted items).** Content items or blocks marked ‡ in Part 5 were specified in the
notation of Table 2.5 (left column). The writer writes them in the notation of Part 2 (right column of Table
2.5): for example "$\Depth$ hidden layers", "$\NNc(\Depth,\Width,B)$", "$f_\theta$", "$\Bell^\pi$", "$\Occ^\pi_\varrho$".
Where an item writes $\sigma$ for a noise level next to an activation, the noise level is written $\varsigma$.
Regimes written N1-N5 in an older notation are the regimes (R1)-(R5).

**H23 (Passages of [FP]).** Every passage of Table 5.0 assigned to a section is quoted (H8) by its **first
owner** in the order of the table and referred to by the others ("quoted in Section~\ref{sec:...}"); the
exceptions are listed in Part 5.0. The `[FP] passages` field of each contract lists the passages that the
section must quote; a referee checks the quotations against `FP_digest.md`.

**H24 (Coordination of overlapping items).** When two items of a contract, or of two contracts, state the same
result, the item named in the "Coordination" remark of the contract is the one written in full; the other
refers to it. Results moved between sections keep the label given in Part 4 and are written only by the owner.

---

## PART 2. SHARED NOTATION AND GLOBAL MACROS

### 2.1 Notation inherited from [FF] (not redefined in FF4)

FF4 uses the notation of [FF] wherever [FF] has one, and cites the defining statement by number.

| Object | Notation | Defined in |
|---|---|---|
| Markov kernels, composition (first $L$, then $K$), $\mu K$ | $K\circ L$, $\mu K$ | \cite[Definition~1.6]{FF} |
| Law of an agent-environment interaction (Ionescu-Tulcea) | $\Prob^\pi$ | \cite[Corollary~1.11]{FF} |
| Data-node system, count, data spaces, dimensions, joint law, index sets, interlinks | $\mathfrak N$, $V$, $n=\abs V\in\N_0\cup\{\infty\}$, $\Xc_v$, $d_v\in\N\cup\{\infty\}$, $P_V$, $I_v$, $E$, $K_{uv}$ | \cite[Definition~1.16]{FF} |
| Regimes of count and dimension | (R1)-(R5), (D1)-(D3) | \cite[Definition~1.16]{FF}; Part 3 |
| Divergences, mutual information, entropy (natural logarithms, nats) | $\KL$, $\TV$, $I$, $H$ | \cite[Definition~1.24]{FF} |
| Reality, world state, target encounter | $W$, $W_t$, $\Df$ | \cite[Definition~2.1]{FF} |
| Lens (Markov kernel from world states to observations), lens family | $\ell$, $\ell_\lambda$, $\Ob$, $\Lambda$ | \cite[Definition~2.2]{FF} |
| Blackwell order, garbling | $\ell\succeq\ell'$ | \cite[Definition~2.5]{FF} |
| Deep generative network (DGN), simulated mirage | | \cite[Definitions~2.38, 2.47]{FF} |
| Convolutional layer of dimension $C_i\times C_o\times K\times K$, obs-CNN tree, loss tensor | | \cite[Definitions~3.3, 3.10, 3.20]{FF} |
| MDP $(\Sp,\Ac,P,\bar r,\gamma)$, expected reward $r$, kernel $P(\dd s'\mid s,a)$ | | \cite[Definition~4.1]{FF} |
| Policies, controlled process | $\pi$ | \cite[Definition~4.2]{FF} |
| Walker model, loss-configuration rewards $\hat r_i=L_{s_i}-L_{s_{i-1}}$, $\tilde r_i=-\hat r_i$, potential-based reward $F^\gamma_\Phi$ | | \cite[Definitions~4.6, 4.9]{FF} |
| POMDP, belief filter | | \cite[Definition~4.30, Proposition~4.31]{FF} |
| DL-StarSystem of order $n$, complete symmetric digraph | $\vec K_n$ | \cite[Definitions~6.1, 6.2]{FF} |
| Graphons, cut distance | $W$, $\delta_\square$ | \cite[Definition~7.26]{FF} |
| $\Df$ as a continuum; Kolmogorov $\varepsilon$-entropy | | \cite[Definitions~9.1, 9.2]{FF} |
| Portal; BSS machine (Mathematical Machine) | | \cite[Definitions~9.20, 9.41]{FF} |
| Configured learning problem, configuror, construction MDP | | \cite[Definitions~10.1, 10.12, 10.17]{FF} |
| Histories, chronological semimeasures, values, discount tail $\Gamma_t=\sum_{k\ge t}\gamma_k$ | $h_{<t}$, $\nu$, $V^\pi_\nu$, $\Gamma_t$ | \cite[Definition~11.1]{FF} |
| Bayes mixture, prior, posterior, universal prior, AIXI | $\xi$, $w$, $w_t$ | \cite[Definition~11.2]{FF} |
| OAGSI interaction model: node sets $V_t$, lens sets $\Lambda^{(v)}$, $\Lambda_t$, activation times $\tau_\lambda$, actions $a=(\lambda,m)$, static environments | | \cite[Definition~11.10]{FF} |
| Information gain, omni-observance, asymptotic omniscience, asymptotic optimality in mean, OAGSI policy | $\IG_t$ | \cite[Definition~11.14]{FF} |
| Teams of observers | $\mathcal I$ | \cite[Definition~11.42]{FF} |
| Script-coverage plan; FF's chain $S_0,\dots,S_{27}$ | $((\mathsf S_k),\mathsf C)$ | \cite[Definitions~13.1, 13.3]{FF} |

### 2.2 New notation of FF4

- **Networks.** An *architecture* is a finite directed acyclic graph with input and output vertices
  (Definition~\ref{def:found:network}); its *depth* is $\Depth$, its *width* $\Width$, its number of
  parameters $\Params$; the parameter vector is $\theta\in\R^{\Params}$, the *realization map* is
  $\theta\mapsto f_\theta$; the activation is $\sigma$, and the rectifier is written
  $\ReLU(t)=\max\{t,0\}$ (never $\rho$, which is reserved, see 2.3). Layered networks are
  $f_\theta(x)=W_{\Depth}\,\sigma(W_{\Depth-1}\cdots\sigma(W_1x+b_1)\cdots)+b_{\Depth}$, with $M_j$ in
  place of $W_j$ in Sections 2 and 13 (H20).
- **Losses and risks.** A pointwise loss is $L\colon\Yc\times\Yc\to[0,B]$ (the letter of [FP] and of
  \cite[Definitions~3.20, 4.9]{FF}); $\ell$ stays reserved for lens kernels as in
  \cite[Definition~2.2]{FF}. Risk $\Risk(f)=\E L(f(X),Y)$, empirical risk $\ERisk_N(f)$, Rademacher
  complexity $\Rad_N(\mathcal G)$, VC and pseudo-dimension $\VCdim$, $\Pdim$, covering numbers
  $\mathcal N(\varepsilon,\mathcal F,\norm{\cdot})$; a Gaussian law is written $\mathrm N(m,\Sigma)$, as in [FF],
  which leaves $\mathcal N$ free for covering numbers and networks.
- **Attention.** $\Attn(Q,K,V)=\softmax(QK^\top/\sqrt{\Fdim})V$ appears only in Sections 3, 8, 13,
  with the matrices written $M_Q,M_K,M_V$ in Section 13.
- **Kernels.** The neural tangent kernel is $\NTK$; reproducing kernels are written $k(x,x')$ (Sections
  8, 9); the Barron space is $\Bsp$ with norm $\norm{\cdot}_{\Bsp}$.
- **Decision processes.** Bellman operators $\Bell^\pi$ and $\Bell^*$; value functions $V^\pi$, $V^*$,
  $Q^\pi$, $Q^*$, advantage $A^\pi$; a value function always carries a superscript, so that the node set
  $V$ of \cite[Definition~1.16]{FF} is never confused with it. Initial-state law $\varrho$;
  normalized discounted occupation measure $\Occ^\pi_\varrho=(1-\gamma)\sum_{t\ge0}\gamma^t\Prob^\pi_\varrho(s_t\in\cdot,a_t\in\cdot)$;
  behaviour (data) distribution of offline methods $\beta$; concentrability coefficient $\Conc$.
  Horizon $\Hor$ (never $H$, which is an entropy), episodes $\Epi$, interaction steps $T$ (with
  $T=\Epi\Hor$ in episodic problems). Feature maps $\phi\colon\Sp\times\Ac\to\R^{\Fdim}$.
- **Regret and complexity.** $\Reg_T$ is the regret after $T$ steps; for Bayesian regret the
  expectation is under the Bayesian law $\Prob^\pi_\xi$ of \cite[Definition~11.10(g)]{FF}. The
  information ratio is $\IR_t$ (written $\Gamma_t$ in \cite{RussoVanRoy2016}; the letter $\Gamma_t$ is
  FF's discount tail). The decision-estimation coefficient is $\DEC_\gamma(\Mc)$, the eluder and
  Bellman-eluder dimensions are $\dimE$, $\dimBE$. Hellinger distance $\Hel$ (with
  $\Hel^2(p,q)=\frac12\int(\sqrt{p}-\sqrt{q})^2$), maximum mean discrepancy $\MMD$.
- **Gram matrices.** In Section 10, $G_t=c_0I_{\Fdim}+\sum_{s\le t}\phi_s\phi_s^\top$ with $c_0>0$
  (neither $V_t$, the node set, nor $\Lambda_t$, the lens set).

### 2.3 Reserved letters (one meaning per file; the table resolves the clashes of the literature)

| Letter | Meaning in FF4 | Not used for |
|---|---|---|
| $n$ | count of data-nodes | depth, sample size (except when quoting a source, with a remark) |
| $d_v$, $\Fdim$ | node dimension, feature dimension | occupation measures (these are $\Occ$) |
| $N$, $N_v$ | sample sizes | |
| $\Depth,\Width,\Params$ | depth, width, parameter count | |
| $K$ | kernel size (Section 3); Markov kernels $K_{uv}$ (Sections 1, 8, as in [FF]); the number of elements of a finite set of configurations (Section 12) or of lenses (Section 13), declared at first use | number of episodes ($\Epi$) |
| $\mathsf J$ | number of iterations of an iterative algorithm (SGD, fitted Q-iteration); NPG and bandit horizons are $T$ | number of episodes ($\Epi$) |
| $H$ | entropy | horizon ($\Hor$), Hilbert space ($\Hc$), Hellinger ($\Hel$) |
| $\Gamma_t$ | discount tail of [FF] | information ratio ($\IR_t$) |
| $\gamma$; $\gamma_v$ | discount factor; aspect ratio $\lim d_v/N_v$ of (D2), always with a node subscript | |
| $\eta$ | threshold on information gains (as in [FF]); step size elsewhere | both in one file without a remark |
| $\rho$ | the reward function of static environments: lens bandits (Section 6) and static OAGSI environments (\cite[Theorem~11.31]{FF}, Section 13); the continuous-time discount rate $\rho>0$, discount $e^{-\rho\Delta t}$ (Sections 5 and 7, where no static reward occurs); the outer network of a sum decomposition $\rho\circ\sum\phi$ (Section 9, as in [Zaheer2017], declared at first use) | rectifier ($\ReLU$), initial law ($\varrho$), spectral radius ($\mathrm{spr}$) |
| $\kappa$ | greedy factor of \cite[Theorem~11.35 and Proposition~11.50]{FF} (Section 13), as in [FF]; elsewhere a local constant declared at first use (kernel bound in Section 2, contraction modulus in Section 6, integral kernel $\kappa_\theta$ in Section 11) | law of a random count ($\pi_{\mathsf n}$) |
| $\pi_{\mathsf n}$ | law of a random count (R3): $n\sim\pi_{\mathsf n}$ on $\N$, as $\mathsf n\sim\pi_{\mathsf n}$ in \cite[Theorem~11.27]{FF} | |
| $\mu$ | true environment (Section 13); a generic measure elsewhere | data distribution of offline RL ($\beta$) |
| $\lambda$ | lens (index of a lens kernel) | regularization parameters ($c_0$, $\tau$) |
| $W$ | world state (Sections 2, 13), graphon (Section 9) | weight matrices in Sections 2, 9, 13 ($M_j$); widths ($\Width_l$) |
| $L$; $\ell$ | loss; lens kernel. $L$ with a qualifier ("$L$-smooth", "$L$-Lipschitz") or a subscript ($L_P$, $L_{\KL}$, $L_g$) is a constant, never in the same display as a loss | log-likelihood vectors (written $g$) |
| $\Q$ | field of rationals | Q-functions ($Q$) |
| $\sigma$; $\varsigma$ | activation; noise standard deviation (when both occur, H22) | |
| $p$ | a probability or a density | number of parameters ($\Params$) |

### 2.4 Global macros to be added to `preamble.tex` (by the coordinator, once, before the writers start)

Writers do not define these; they use them. None clashes with the macros of the present preamble (checked
against its definitions `\N \Z \Q \R \C \Prob \E \Var \Cov \Law \Df \Dd \Sp \Ac \Ob \Xc \Yc \Zc \Mc \Hc \Fc \Gc \Bor \Pc \KL \TV \IG \tr \rank \diag \supp \Sym \Lip \argmax \argmin \dd \ind \abs \norm \ip \CrossDL \WalkerDRL \FP \FF` and the heading
commands) or with LaTeX and amsmath. The coordinator appends these 33 lines to `preamble.tex` once, before
the writers start; writers never edit the preamble. Not to be defined (older names, replaced): `\Rlz` (use
$f_\theta$), `\Bop` (use `\Bell`), `\Att` (use `\Attn`), `\Kntk` (use `\NTK`), `\Ncov` (use
$\mathcal N(\varepsilon,\mathcal F,\norm\cdot)$).

```latex
\newcommand{\Hor}{\mathsf{H}}          % horizon
\newcommand{\Epi}{\mathsf{K}}          % number of episodes
\newcommand{\Depth}{\mathsf{L}}        % depth of a network
\newcommand{\Width}{\mathsf{W}}        % width of a network
\newcommand{\Params}{\mathsf{P}}       % number of parameters
\newcommand{\Fdim}{\mathsf{d}}         % feature dimension
\newcommand{\ReLU}{\operatorname{ReLU}}
\newcommand{\softmax}{\operatorname{softmax}}
\newcommand{\Attn}{\operatorname{Attn}}
\newcommand{\Risk}{\mathrm{R}}         % risk
\newcommand{\ERisk}{\widehat{\mathrm{R}}} % empirical risk
\newcommand{\Rad}{\mathfrak{R}}        % Rademacher complexity
\newcommand{\VCdim}{\operatorname{VCdim}}
\newcommand{\Pdim}{\operatorname{Pdim}}
\newcommand{\Bell}{\mathcal{T}}        % Bellman operators \Bell^\pi, \Bell^*
\newcommand{\Occ}{\mathfrak{d}}        % occupation measure
\newcommand{\Reg}{\operatorname{Reg}}  % regret
\newcommand{\IR}{\Psi}                 % information ratio
\newcommand{\DEC}{\operatorname{dec}}  % decision-estimation coefficient
\newcommand{\dimE}{\dim_{\mathrm{E}}}
\newcommand{\dimBE}{\dim_{\mathrm{BE}}}
\newcommand{\Conc}{C_{\mathrm{conc}}}
\newcommand{\NTK}{K_{\mathrm{ntk}}}
\newcommand{\Bsp}{\mathcal{B}}         % Barron space
\newcommand{\Hel}{d_{\mathrm{H}}}      % Hellinger distance
\newcommand{\MMD}{\operatorname{MMD}}
\newcommand{\BReg}{\operatorname{BReg}}  % Bayesian regret
\newcommand{\sgn}{\operatorname{sgn}}
\newcommand{\Unif}{\operatorname{Unif}}
\newcommand{\Bern}{\operatorname{Bern}}
\newcommand{\Wass}{\mathcal{W}}          % Wasserstein distance \Wass_p (not \mathsf{W}, which is \Width)
\newcommand{\indep}{\perp\!\!\!\perp}     % (conditional) independence
\newcommand{\NNc}{\mathrm{NN}}           % network class \NNc(\Depth,\Width,B)
```

Local macros of a section carry the tag as prefix (H12), for example `\walkFQI`, `\omniTS`,
`\setsPool`, and are defined at the top of the section file with `\providecommand`.

### 2.5 Conversion table for items marked ‡ (rule H22)

| Older notation in a ‡ item | Write instead (Part 2) |
|---|---|
| $\ell$ (a loss) | $L$ |
| $L$ (depth), $W$ (width), $p$ (number of parameters) | $\Depth$, $\Width$, $\Params$ |
| $W_l$ (width of layer $l$) | $\Width_l$; weight matrices stay $W_l$ ($M_l$ in Sections 2, 9 and 13) |
| $\Rlz(\theta)$ (realization) | $f_\theta$ |
| $\Bop$, $\Bop^\pi$, $\Bop_\tau$ (Bellman operators) | $\Bell$, $\Bell^\pi$, $\Bell_\tau$ |
| $d^\pi_\rho$ (occupation measure), $\rho$ (initial law) | $\Occ^\pi_\varrho$, $\varrho$ |
| $H$ (horizon), $J$ (number of episodes) | $\Hor$, $\Epi$ |
| $\Kntk$, $\Att$, $\Ncov$ | $\NTK$, $\Attn$, $\mathcal N(\varepsilon,\mathcal F,\norm\cdot)$ |
| N1-N5 (node-count regimes) | (R1)-(R5) |
| $\mathrm{BReg}$ | $\BReg$ |
| $\Gamma_t$, $\bar\Gamma$ (information ratio) | $\IR_t$, $\bar\IR$ |
| $\varsigma$ (noise level) | kept |

The build of Part 5 already applied the unambiguous conversions (macros, occupation measures, initial laws,
regimes, the phrases "depth $L$", "width $W$", "$L$ hidden layers"); the writer applies the remaining ones.

---

## PART 3. REGIMES OF THE NODE COUNT AND OF THE DIMENSION

### 3.1 The regimes (FF's (R1)-(R5) and (D1)-(D3), made operational for learning)

Definition~\ref{def:found:regimes} (Section 1) restates the regimes of \cite[Definition~1.16]{FF} with
the sample sizes and network sizes of FF4 attached. It does not change them.

| Regime | Meaning in FF4 | Typical FF4 statement form |
|---|---|---|
| (R1) fixed $n$ | a fixed finite node set | bound with explicit polynomial (or exponential) dependence on $n$ |
| (R2) uniform family | a family $(\mathfrak N_n)_{n\in\N}$, constants independent of $n$ | "for all $n$, with constants not depending on $n$" |
| (R3) random count | $n\sim\pi_{\mathsf n}$ on $\N$, node data given $n$ | bound averaged over $\pi_{\mathsf n}$, or uniform over $n$ with a $\ln(1/\pi_{\mathsf n}(n))$ term |
| (R4) growing | $V_1\subseteq V_2\subseteq\cdots$, $n_t=\abs{V_t}$ | anytime bound valid simultaneously for all $t$ |
| (R5)(a) $n=\infty$ | countable $V$ | summable weights over nodes, or a statement about every finite subset |
| (R5)(b) $n\to\infty$ | limits of $n$-node objects | rate of convergence to a limit object (empirical measure, graphon, mean field) |
| (R5)(c) continuum | label space $(U,\varpi)$ | integral form of the network or of the dynamics |
| (D1) fixed $d_v$ | $\Xc_v\subseteq\R^{d_v}$ | explicit dependence on $d_v$ (polynomial, or the curse $N^{-1/d_v}$) |
| (D2) proportional or large | $d_v/N_v\to\gamma_v\in[0,\infty]$; this contains $d_v=o(N_v)$ ($\gamma_v=0$), $d_v\asymp N_v$, and $d_v\gg N_v$ ($\gamma_v=\infty$) | bound in an effective dimension: sparsity $s\ln d_v$, effective rank $r(\Sigma)$, intrinsic dimension $d^*$, Barron or path norm, or an exact limit in $\gamma_v$ |
| (D2) refinements | (D2a) $\gamma_v\in(0,\infty)$ proportional; (D2b) $\gamma_v=\infty$; (D2s) structure: $P_v$ on a $k$-dimensional subspace or manifold, compositional targets, bounded Barron or path norm | limits of risks and spectra (Section 10); sparsity, low effective rank or failure statements; rates in $k$ or dimension-free norms |
| (D3) $d_v=\infty$ | separable Hilbert space or function space | dimension-free bound (norms, RKHS, metric entropy), or an impossibility |

### 3.2 What every section must establish

Every section ends with the paragraph "Variation over the count of data-nodes and high
dimensionality" (H3), which must contain:
- (i) one result stated in (R1) with the dependence on $n$ explicit;
- (ii) its form in (R2) or (R3);
- (iii) its form in (R4) or (R5), or a precise statement that it fails there (counterexample, lower
  bound) or that the question is open;
- (iv) the dependence on $d_v$ in (D1);
- (v) a (D2) statement in terms of an effective dimension;
- (vi) a (D3) statement or a reduction to (D2).

Item (iii) or (vi) may be a remark when the section's subject has no such regime; it must then say
why. The required results that Part 5 names for each section are listed in its "Node count and
dimension" item. Table 3.3 records which items are theorems (T), propositions or corollaries (P),
cited results (C) or remarks (R).

### 3.3 Coverage of the regimes by section (the contract of Part 5 in one table)

T = theorem, P = proposition or corollary proved in FF4, C = cited result (of [FF] or of the literature), R =
remark (with the reason why the regime has no content, H3). Labels are those of Part 4. The table is
generated from the "Node count and dimension" items of Part 5 and changes only with them; where the two
differ, the item of Part 5 is authoritative.

| Section | R1 | R2/R3 | R4/R5 | D1 | D2 | D3 |
|---|---|---|---|---|---|---|
| 1 found | P (`cor:found:nodes`, $\ln(2n/\delta)$) | P (`cor:found:nodes`: constants free of $n$ for node-independent Rademacher bounds; weights $c_v=1/(v(v+1))$ for (R3)) | P (`cor:found:nodes` with the weights $c_v$ on an enumeration of a countable $V$: (R4), (R5)(a)) | C (VC bound in $\Params$, `prop:found:netrad`) | C (norm bounds, $d_v$ only through $B_x$, `prop:found:netrad`) | C (\cite[Theorem~3.29]{FF}, dimension-free readouts) |
| 2 arch | P (`prop:arch:shared`, $1/\sqrt{nN}$) | P (`prop:arch:shared` conditionally on a random $n$) | C (growing node sets \cite[Corollary~2.57]{FF}; random node sets \cite[Definition~2.58, Proposition~2.59]{FF}) | R (the first layer of an encoder of node $v$ has $d_v\Width$ weights) | R (InfoNCE saturation at $\ln K$, `prop:arch:infonce`) | C (Gaussian lenses, \cite[Theorem~2.23]{FF}; kernel features) |
| 3 cross | T (`thm:cross:treeapprox`, polynomial in $n=k^m$); P (`prop:cross:sharedtree`) | P (conditionally on a random number of leaves) | R (a growing tree changes its depth; `thm:cross:depthsep`) | T (`thm:cross:treeapprox`: leaf term $\varepsilon_0^{-d_v/s}$, optimal up to logarithms in depth $O(\ln(1/\varepsilon_0))$); C (lower bound in any depth, [Yarotsky2017]) | C (intrinsic dimension) | R (dimension-free readouts, \cite[Theorem~3.29]{FF}) |
| 4 learn | T (`thm:learn:multinode`), P (`prop:learn:pooling`, `cor:learn:parallel`) | P (uniform in $n$; conditional on $n$ and averaged over $\pi_{\mathsf n}$) | T (`thm:learn:mf`: mean-field limit in the number of learners and neurons, (R5)(b)) | T (`thm:learn:covering`, in $\Params$ and $\ln B$, not in $d_v$) | P (`prop:learn:lazy`, $\Params\gg N$); T (proportional case, `thm:dims:ols`) | T (`thm:learn:sgd` in a separable Hilbert space); C (\cite[Theorem~3.29]{FF}) |
| 5 walk | P (`prop:walk:concnodes`); C (\cite[Proposition~4.49]{FF}) | R (classes shared over nodes; a random count changes $\Conc$) | P (`cor:walk:offlinenodes`(a),(b)) | P (`cor:walk:fqinet`, through $\Params$ and $\ln\kappa_L$, $X\le\sqrt d$) | C (linear and low-rank MDPs) | T (`thm:walk:compact`, Polish state spaces); C (lower bounds without structure) |
| 6 polexp | P (`prop:polexp:product`, `prop:polexp:semibandit`) | T (`thm:polexp:npg`: $\ln\abs\Ac=\sum_v\ln\abs{\Ac_v}$); T (node arrivals as new arms, `thm:polexp:ucb`) | T (anytime bounds of `thm:polexp:ucb`, (R4)); T (countable lens sets through `thm:polexp:inforatio`, bounded by $H(w)$, (R5)) | T (`thm:polexp:generative`, $\abs\Sp\abs\Ac$) | P (`prop:polexp:gaussvar`, action dimension $d_a$); C (linear dimension $\Fdim$) | T (`thm:polexp:td`, features in any Hilbert space) |
| 7 flow | C (Kronecker sums, \cite[Proposition~5.30]{FF}; cutoff, \cite[Theorem~5.31]{FF}) | R (`prop:flow:collapse` does not involve $n$) | C (mean field, \cite[Theorem~7.34]{FF}, (R5)(b); continuum of nodes, \cite[Proposition~5.28]{FF}, (R5)(c)) | P (`prop:flow:collapse`, `prop:flow:resnetode`, dimension-free) | P (the same); C (deep BSDE and full-history recursive schemes; physics-informed networks) | P (`prop:flow:collapse`, `prop:flow:resnetode` in Banach spaces) |
| 8 graph | T (`thm:graph:hedge`, polynomial in $n$) | R (parameters shared over $n$ define uniform families) | R (a growing node set changes the path set: a sleeping-experts problem, cited) | P (`prop:graph:jl`) | C (\cite[Corollary~6.35]{FF}) | R (kernel messages) |
| 9 sets | T (`thm:sets:transfer`) | P (`prop:sets:randomcount`) | P (`prop:sets:randomcount`, (R4)); C (growing DL-StarSystem, \cite[Construction~7.23, Proposition~7.24]{FF}); T (`thm:sets:meanfield`, (R5)(b)); P (`prop:sets:graphon`, graphon limits) | C (\cite[Proposition~7.7]{FF}: latent dimension of order $nd$) | C (the curse for $W_1$, \cite[Proposition~7.11]{FF}) | C (kernel mean embeddings, \cite[Theorem~7.12]{FF}) |
| 10 dims | P (`cor:dims:nodes`) | R (shared parameters) | R (a growing number of node parameters is the infinite-dimensional case) | P (`prop:dims:lipbandit`) | P (`prop:dims:ridge`, $d_{\mathrm{eff}}$; sparsity $s\ln d$); T (`thm:dims:ols`, (D2a)); P (`cor:dims:bbp`, (D2a)) | T (`thm:dims:barron`, dimension-free); P (`prop:dims:ridge` in Hilbert space); C (kernelized bandits) |
| 11 oper | P (`prop:oper:discinv`, $n=h^{-m}$ grid nodes) | R (the bound of `prop:oper:discinv` depends only on the mesh) | P (grid refinement, (R4), `prop:oper:discinv`; `prop:oper:montecarlo`, (R5)(c)) | C (\cite[Theorem~8.39]{FF}) | C (metric entropy, \cite[Theorem~9.7, Proposition~9.8]{FF}) | T (`thm:oper:encdec`); P (`prop:oper:d3lower`, `prop:oper:singular`, `prop:oper:nngp`, `prop:oper:tweedie`) |
| 12 conf | P (`prop:conf:groupings`) | R (configurations shared over nodes) | R (the search space $K^g$ depends on the number $g$ of groups, not on $n$) | P (`prop:conf:random`; `prop:dims:lipbandit`) | P (`prop:conf:random`: only the relevant coordinates enter) | R (configuration spaces of functions need Sections 10-11) |
| 13 omni | P (`cor:omni:nodes`); T (`thm:omni:gaussnd`, lower bound) | T (`thm:omni:budgetparam`, node-shared parameters); P (zeta prior, `cor:omni:nodes`) | T (`thm:omni:threshold`, history-dependent countable lens sets, (R4)); P (`cor:omni:team`, (R5)(a)/(b)); T (`thm:omni:doob`), P (`prop:omni:norate`), (R5)(c) | P (`prop:omni:budgetlower`, linear in $\sum_vd_v$) | T (`thm:omni:budgetparam`, parameter count; `thm:omni:linear`, $\Fdim$) | P (`prop:omni:norate`, `prop:omni:lingauss`); FF Problem 11.54 open |
| 14 cover | R (a curriculum is a data-node system; `prop:cover:levin` per problem) | R (`prop:cover:nobound` for every enumeration of problems) | R (the same, for growing sets of problems) | P (from `prop:cover:levin`: $4\cdot2^dt$ steps, and $4t_p/\pi(p)$ with a learned prior) | R (no statement; the regimes are tabulated) | R (no statement) |

### 3.4 Parameter count, a third axis

Results on networks state whether they hold for $\Params\ll N$ (classical), $\Params\asymp N$ or $\Params\gg N$
(over-parametrized). Sections 4, 10 and 13 state this axis for every main result; the NTK and mean-field
results carry their regime hypotheses each time (landscape G.7).

---

## PART 4. REGISTRY OF LABELS

Labels carry the tag of their owner section (rule H5). The owner defines each label below with exactly this
name and meaning; any other section may reference it (with `\ref`) and must not redefine it. A section may
define further labels for internal use; it then adds them to its own table here at the review stage. Labels of
[FF] are never referenced with `\ref`; results of [FF] are cited as `\cite[Theorem~11.19]{FF}` (rule H9). Section
labels: `sec:found`, `sec:arch`, `sec:cross`, `sec:learn`, `sec:walk`, `sec:polexp`, `sec:flow`, `sec:graph`, `sec:sets`, `sec:dims`, `sec:oper`, `sec:conf`, `sec:omni`, `sec:cover`. "Item" refers to the numbered content items of the
contract in Part 5; a meaning marked "see item" is stated there in full.

### 4.1 Section 1 (`found`, file `s01_found.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:found:network` | definition | 1 | network architecture (finite DAG of elementary maps), realization map $\theta\mapsto f_\theta$, $\Depth,\Width,\Params$ |
| `def:found:regimes` | definition | 2 | regimes (R1)-(R5), (D1)-(D3) of [FF, Def. 1.16] with sample sizes $N_v$ and network sizes attached |
| `tab:found:dictionary` | table | 3 | dictionary: passage of [FP] (page) -> formal object -> FF4 label |
| `prop:found:autodiff` | proposition | 5 | cost of reverse accumulation: at most $2\abs E+\Params$ multiply-adds beyond the forward pass |
| `prop:found:lipschitz` | proposition | 6 | [P] parameter-Lipschitz bound $\delta M^{\Depth-1}(\Depth X+\Depth(\Depth+1)/2)$ |
| `def:found:risk` | definition | 7 | loss $L$, risk, empirical risk, approximate ERM; node risks $\Risk_v$ and pooled risk |
| `thm:found:decomp` | theorem | 8 | approximation-estimation-optimization decomposition of the excess risk |
| `thm:found:uniform` | theorem | 9 | uniform deviation bound $2\E\Rad_N+B\sqrt{\ln(1/\delta)/(2N)}$ |
| `cor:found:nodes` | corollary | 10 | simultaneous uniform deviation over all data-nodes with weights $c_v$ ($n=\infty$ allowed) |
| `prop:found:netrad` | proposition | 11 | cited norm-based and VC bounds for deep networks (Golowich-Rakhlin-Shamir; Bartlett-Foster-Telgarsky; Bartlett-Harvey-Liaw-Mehrabian) |
| `def:found:mdp` | definition | 12 | decision-process notation: $\Bell^\pi,\Bell^*$, $Q^\pi$, $A^\pi$, $\Occ^\pi_\varrho$, protocols (generative model, online episodic, offline with $\beta$), regret $\Reg_T$ |
| `def:found:learner` | definition | 13 | learner = measurable map from data sets and randomization to parameters |
| `def:found:protocols` | definition | 13 | batch, online, generative-model, online RL, offline RL, meta-learning |
| `def:found:agent` | definition | 13 | agent with internal state $(Z,z_0,U,\pi)$ |
| `prop:found:agent` | proposition | 13 | [P] agents with internal state = history-dependent policies |
| `prop:found:pathlaw` | proposition | 13 | [P] TV of path laws ≤ sum of expected per-step TVs |
| `alg:found:loop` | algorithm | 13 | see item |
| `prop:found:qgreedy` | proposition | 14 | $\norm{Q-Q^*}_\infty\le\varepsilon$ implies $\norm{V^*-V^\pi}_\infty\le2\varepsilon/(1-\gamma)$ for greedy $\pi$ |
| `lem:found:likelihood` | lemma | 15 | policy-independence of likelihood ratios of interaction histories; chain rule for their KL divergence |
| `ex:found:pixels` | example | 15 | pixel states of the absolute-minimum walker, $d=HWC=150\,528$, $\abs{\Sp}\le256^d$ |

### 4.2 Section 2 (`arch`, file `s02_arch.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:arch:observer` | definition | 1 | neural observer: lens family, encoder network, head (predictor or policy) |
| `def:arch:blueprint` | definition | 2 | the blueprint of [FP, p. 2] as a module graph with arcs (1)-(9) |
| `fig:arch:blueprint` | figure | 3 | see item |
| `rem:arch:constants` | remark | 3 | see item |
| `cor:arch:closedloop` | corollary | 4 | existence and uniqueness of the law of the blueprint in closed loop (from [FF, Thm. 2.36]) |
| `tab:arch:modules` | table | 5 | modules of [FP] -> mathematical objects -> FF4 sections -> named systems (as reported) |
| `prop:arch:shared` | proposition | 6 | pooled generalization of a readout of features shared by $n$ nodes (Lipschitz loss): $1/\sqrt{nN}$ versus $1/\sqrt N$ |
| `prop:arch:infonce` | proposition | 7 | InfoNCE lower bound on mutual information and its saturation at $\ln K$ |
| `prop:arch:infinite` | proposition | 8 | [P] $I(X;f(X))=\infty$ for non-atomic $f(X)$ |
| `rem:arch:ib` | remark | 8 | see item |
| `prop:arch:gan` | proposition | 9 | optimal discriminator $p/(p+q)$; value $-\ln4+2\,\mathrm{JS}$ |
| `prop:arch:elbo` | proposition | 9 | ELBO identity; gap equals $\KL(q(\cdot\mid x)\Vert p_\theta(\cdot\mid x))$ |
| `prop:arch:dsm` | proposition | 9 | denoising score matching equals explicit score matching up to a constant |
| `prop:arch:flow` | proposition | 10 | see item |
| `ex:arch:lingauss` | example | 10 | see item |
| `prop:arch:jsflat` | proposition | 11 | see item |
| `prop:arch:mirage` | proposition | 12 | value gap of policies trained in a simulated mirage, $2\gamma\varepsilon/(1-\gamma)^2$ |
| `alg:arch:mirage` | algorithm | 12 | train in a learned mirage, deploy in reality |
| `thm:arch:mmdtest` | theorem | 13 | [P] dimension-free MMD inspection of generators |
| `alg:arch:mmdinspect` | algorithm | 13 | see item |
| `ex:arch:settings` | example | 14 | GlobeMap, MolStruct, PcChips as data-node systems with variable $n$ |

### 4.3 Section 3 (`cross`, file `s03_cross.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:cross:encoder` | definition | 1 | node encoder; cross-observing encoder shared by the data-nodes; obs-CNN tree as a network |
| `thm:cross:universal` | theorem | 2 | [P] one-hidden-layer ReLU networks are dense in $C(K)$ |
| `thm:cross:leshno` | theorem | 2 | see item |
| `lem:cross:calculus` | lemma | 2 | [P] identity, composition, parallelization, sums of ReLU networks |
| `lem:cross:max` | lemma | 2 | see item |
| `thm:cross:treeapprox` | theorem | 4 | compositional approximation on the obs-CNN tree with $k^m$ leaves; error $\varepsilon\sum_{j=0}^{m}L^j$ (leaves approximated too) |
| `lem:cross:square` | lemma | 5 | [P] Yarotsky's square and product networks, error $2^{-2m-2}$ |
| `thm:cross:sobolev` | theorem | 5 | see item |
| `prop:cross:smallbig` | proposition | 5 | [P] averages of small networks vs one big network |
| `lem:cross:pieces` | lemma | 6 | a univariate ReLU network of depth $\Depth$ and width $\Width$ has at most $(2\Width)^{\Depth}$ affine pieces |
| `thm:cross:depthsep` | theorem | 6 | depth separation by the iterated tent map: $L^1$ error at least $1/8$ if $(2\Width)^{\Depth}\le2^{m-2}$ |
| `prop:cross:sharedtree` | proposition | 7 | Rademacher bound for linear readouts of a fixed shared tree encoder pooled over $n$ nodes |
| `prop:cross:cnnparams` | proposition | 8 | see item |
| `def:cross:attention` | definition | 9 | (multi-head) attention, transformer block |
| `prop:cross:attnequiv` | proposition | 9 | attention without positional encodings is permutation-equivariant |
| `rem:cross:pooling` | remark | 10 | correction to [FP, p. 7] on (un)pooling: output size $\lfloor(N+2p-K)/s\rfloor+1$ |
| `alg:cross:train` | algorithm | 10 | training the shared cross-observing encoder with a held-out stop |
| `prop:cross:train` | proposition | 10 | guarantee of `alg:cross:train`: held-out selection of the depth |
| `cor:cross:budget` | corollary | 10 | tree networks as environment models: information budget, supplied to route A of Section 13 |

### 4.4 Section 4 (`learn`, file `s04_learn.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `thm:learn:gd` | theorem | 1 | [P] gradient descent: smooth and PL rates |
| `prop:learn:minnorm` | proposition | 1 | see item |
| `thm:learn:sgd` | theorem | 2 | stationarity rate of SGD for $L$-smooth nonconvex objectives |
| `alg:learn:sgd` | algorithm | 2 | mini-batch SGD with random output iterate |
| `cor:learn:parallel` | corollary | 3 | [P] $n$ workers: variance $\varsigma^2/(nN_{\mathrm b})$ |
| `thm:learn:sgdsc` | theorem | 3 | [P] projected SGD, strongly convex: $4G^2/(c_{\mathrm{sc}}^2k)$ |
| `cor:learn:encoder` | corollary | 3 | [P] `alg:cross:train` with `alg:learn:sgd`: stationarity of each trained encoder and held-out selection of the depth |
| `thm:learn:robbins` | theorem | 3 | see item |
| `def:learn:ntk` | definition | 4 | neural tangent kernel and Gram matrix |
| `prop:learn:lazy` | proposition | 4 | [P] linearized dynamics, $e^{-\lambda_0t}$ and $\norm{\theta(t)-\theta_0}\le\norm{u_0-y}/\sqrt{\lambda_0}$ |
| `def:learn:mf` | definition | 5 | two-layer mean-field network and its noisy gradient flow |
| `lem:learn:mfdrift` | lemma | 5 | see item |
| `thm:learn:mf` | theorem | 5 | [P, via FF Thm 7.34] propagation of chaos $C(T)/m$ for neurons |
| `cor:learn:mfoutput` | corollary | 5 | see item |
| `alg:learn:noisygd` | algorithm | 5 | see item |
| `thm:learn:covering` | theorem | 7 | [P] parameter-counting covering bound for $\NNc(\Depth,\Width,B)$ |
| `def:learn:stability` | definition | 8 | see item |
| `thm:learn:stability` | theorem | 8 | [P] SGD stability (convex, smooth, Lipschitz) |
| `thm:learn:infogen` | theorem | 9 | information-theoretic generalization bound $\sqrt{2\sigma^2I(S;\theta)/N}$ |
| `thm:learn:pacbayes` | theorem | 10 | [P] PAC-Bayes bound, $\lambda$-form |
| `alg:learn:certificate` | algorithm | 10 | see item |
| `thm:learn:nfl` | theorem | 12 | [P] no-free-lunch theorem |
| `rem:learn:intuition` | remark | 12 | see item |
| `thm:learn:deeprates` | theorem | 13 | [C] minimax rates of sparse deep ReLU estimators (corrected hypotheses) |
| `thm:learn:multinode` | theorem | 14 | [P] uniform deviation for independent non-identical nodes |
| `prop:learn:pooling` | proposition | 14 | see item |

### 4.5 Section 5 (`walk`, file `s05_walk.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:walk:deepwalker` | definition | 1 | deep walker: walker model of [FF, Def. 4.6] with network Q-functions or policies on lens outputs |
| `thm:walk:compact` | theorem | 2 | [P] Bellman theory for Polish states and compact actions |
| `thm:walk:lp` | theorem | 3 | [P] LP strong duality, occupation measures |
| `alg:walk:lp` | algorithm | 3 | see item |
| `thm:walk:cmdp` | theorem | 4 | [P] constrained MDPs: randomization in at most $K$ states |
| `ex:walk:cmdp` | example | 4 | see item |
| `thm:walk:soft` | theorem | 5 | [P] soft Bellman contraction, softmax policy, $\tau\log\abs\Ac/(1-\gamma)$ |
| `alg:walk:softvi` | algorithm | 5 | see item |
| `thm:walk:smdp` | theorem | 6 | [P] semi-Markov Bellman contraction |
| `prop:walk:discountedloss` | proposition | 7 | [P] discounted loss reduction: Abelian limit $\gamma\uparrow1$ and policy reversal at $\gamma=7/9$ (identity: FF Thm 4.10(d), cited) |
| `prop:walk:truncation` | proposition | 8 | see item |
| `thm:walk:fqi` | theorem | 9 | fitted Q-iteration with a finite complete class: $\frac{2}{(1-\gamma)^2}\big(\sqrt{13\Conc\ln(\abs{\mathcal F}^2/\delta)/N}/(1-\gamma)+\gamma^{\mathsf J}\big)$ |
| `alg:walk:fqi` | algorithm | 9 | the three algorithms of the section |
| `cor:walk:fqinet` | corollary | 10 | fitted Q-iteration with sup-norm covers; network classes |
| `prop:walk:concnodes` | proposition | 11 | concentrability grows at least like $n\abs{\Ac}$ on node walkers |
| `thm:walk:api` | theorem | 12 | [P] approximate policy iteration $2\gamma\varepsilon/(1-\gamma)^2$ |
| `alg:walk:api` | algorithm | 12 | see item |
| `prop:walk:divergence` | proposition | 13 | [P] off-policy linear TD divergence example |
| `prop:walk:distributional` | proposition | 14 | distributional Bellman operator is a $\gamma$-contraction in $\bar W_p$ |
| `prop:walk:overestimation` | proposition | 15 | maximum of unbiased estimates overestimates the maximum |
| `prop:walk:valueeq` | proposition | 16 | value equivalence implies exact policy evaluation |
| `prop:walk:histsim` | proposition | 17 | [P] history simulation lemma |
| `thm:walk:modelplan` | theorem | 17 | [P] planning in a KL-accurate model: $\sqrt{2\varepsilon}/(1-\gamma)^2$ |
| `prop:walk:lcb` | proposition | 18 | pessimistic offline selection needs only coverage of the comparator |
| `alg:walk:lcb` | algorithm | 18 | the three algorithms of the section |

### 4.6 Section 6 (`polexp`, file `s06_polexp.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `prop:polexp:reinforce` | proposition | 2 | [P] score-function estimator, baselines |
| `prop:polexp:gaussvar` | proposition | 2 | [P] Gaussian-policy score variance $d_a/\varsigma^2$ |
| `prop:polexp:gae` | proposition | 3 | [P] generalized advantage estimation is unbiased for $V=V^\pi$ |
| `thm:polexp:npg` | theorem | 4 | natural policy gradient, tabular softmax: $V^*-V^{(T)}\le\ln\abs\Ac/(\eta T)+1/((1-\gamma)^2T)$ |
| `alg:polexp:npg` | algorithm | 4 | the three algorithms of the section |
| `prop:polexp:product` | proposition | 5 | [P] product policies over $n$ nodes: decomposition, optimality of products, spurious local maxima |
| `alg:polexp:ppo` | algorithm | 6 | see item |
| `rem:polexp:ppo` | remark | 7 | precision of [FP, p. 13] on PPO, SARSA(0) and SARSA($\lambda$) |
| `thm:polexp:td` | theorem | 8 | projected Bellman operator is a contraction in $L^2(\varpi)$, $\varpi$ the invariant law of $P_\pi$; TD fixed point within $1/\sqrt{1-\gamma^2}$ of the projection |
| `alg:polexp:td` | algorithm | 8 | see item |
| `rem:polexp:mces` | remark | 9 | status of the convergence of Monte Carlo with exploring starts: settled variants with their hypotheses, a counterexample, no Problem stated |
| `thm:polexp:ucb` | theorem | 12 | [P] UCB gap-dependent regret at horizon $T$ |
| `alg:polexp:ucb` | algorithm | 12 | see item |
| `lem:polexp:changemeasure` | lemma | 13 | [P] change-of-measure inequality |
| `thm:polexp:inforatio` | theorem | 14 | [P] regret ≤ $\sqrt{\bar\IR H(A^*)T}$ |
| `prop:polexp:tsratio` | proposition | 14 | [P] Thompson sampling information ratio ≤ $K/2$ |
| `alg:polexp:ts` | algorithm | 14 | see item |
| `prop:polexp:semibandit` | proposition | 15 | [P] node-decomposed posterior sampling |
| `alg:polexp:nodets` | algorithm | 15 | see item |
| `thm:polexp:generative` | theorem | 16 | [P] plug-in accuracy $\norm{\hat Q^*-Q^*}_\infty\le\frac\gamma{(1-\gamma)^2}\sqrt{\ln(2\abs\Sp\abs\Ac/\delta)/(2N)}$, no $\abs\Sp$ per pair |
| `alg:polexp:plugin` | algorithm | 16 | see item |
| `prop:polexp:commit` | proposition | 19 | [P, via FF Thm 11.35] regret after the completion criterion |

### 4.7 Section 7 (`flow`, file `s07_flow.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `prop:flow:resnetode` | proposition | 2 | residual networks are Euler schemes; error $O(1/m)$ to the flow map |
| `prop:flow:homeo` | proposition | 3 | time-one maps are homeomorphisms; the reflection of $\R$ needs one more dimension |
| `prop:flow:adjoint` | proposition | 4 | adjoint formula for the parameter gradient of a neural ODE |
| `prop:flow:cnf` | proposition | 5 | instantaneous change of variables $\frac{\dd}{\dd t}\ln p_t(x(t))=-\operatorname{div}f$ |
| `prop:flow:collapse` | proposition | 6 | collapse of action gaps: $\abs{Q_{\Delta t}(x,a)-Q_{\Delta t}(x,a')}=O(\Delta t)$, $\sup\abs{Q_{\Delta t}}=O(1)$ |
| `ex:flow:collapse` | example | 6 | perturbations of size $O(\Delta t)$ that cost a fixed fraction of the value |
| `prop:flow:irregular` | proposition | 7 | [P] exact discretization for irregular sampling |
| `def:flow:sync` | definition | 7 | see item |
| `def:flow:rnn` | definition | 11 | see item |
| `def:flow:fading` | definition | 11 | see item |
| `thm:flow:fading` | theorem | 11 | [P] delay-line RNN + ReLU readout approximates fading-memory functionals |
| `prop:flow:finitestate` | proposition | 11 | see item |
| `prop:flow:rtrl` | proposition | 12 | [P] RTRL recursion and costs; truncation error |
| `alg:flow:rtrl` | algorithm | 12 | see item |
| `prop:flow:approxbelief` | proposition | 13 | [P] Lipschitz belief values; approximate-belief greedy bound $2R\varepsilon/(1-\gamma)^2$ |
| `alg:flow:adjoint` | algorithm | 13 | discretize-then-differentiate adjoint for neural ODEs |
| `alg:flow:advantage` | algorithm | 13 | learning $V$ and the scaled advantage $(Q-V)/\Delta t$; target bounded uniformly in $\Delta t$ |

### 4.8 Section 8 (`graph`, file `s08_graph.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:graph:mpnn` | definition | 1 | message-passing network on the DL-StarSystem (complete digraph with interlink features) |
| `prop:graph:wl` | proposition | 2 | [P] message passing ≤ 1-WL; $C_6$ vs $2C_3$ |
| `prop:graph:complete` | proposition | 3 | without interlink features, message passing on $\vec K_n$ computes exactly node-wise functions of own feature and node multiset |
| `cor:graph:transformer` | corollary | 4 | a transformer on node tokens without positional encoding is message passing on $\vec K_n$, permutation-equivariant |
| `thm:graph:hedge` | theorem | 5 | exponential weights over the $T_n=\lfloor e(n-2)!\rfloor$ inquiry paths ($n\ge3$): regret $(n-1)\sqrt{(T/2)\ln T_n}$ |
| `alg:graph:hedge` | algorithm | 5 | the two algorithms of the section |
| `lem:graph:consensus` | lemma | 6 | consensus rate $\lambda^k$ for symmetric doubly stochastic gossip matrices |
| `alg:graph:gossip` | algorithm | 6 | the two algorithms of the section |
| `ex:graph:ring` | example | 7 | see item |
| `prop:graph:hodgereward` | proposition | 8 | an arc reward on $\vec K_n$ is potential-based iff it is antisymmetric and all triangle circulations vanish |
| `prop:graph:jl` | proposition | 9 | random projection of node messages preserving all $n^2$ attention scores |

### 4.9 Section 9 (`sets`, file `s09_sets.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:sets:setnet` | definition | 1 | sum- and mean-pooled set networks; count-consistent families |
| `thm:sets:setsmeasure` | theorem | 2 | [P] universality on $\Pc(K)$, uniformly in the node count |
| `alg:sets:setnet` | algorithm | 2 | see item |
| `thm:sets:transfer` | theorem | 3 | size transfer for mean-pooled networks: $L_\rho R(1+\sqrt{2\ln(1/\delta)})/\sqrt n$ |
| `prop:sets:randomcount` | proposition | 4 | random count (R3) and growing node sets (R4): averaged and anytime versions |
| `prop:sets:exchangeable` | proposition | 5 | [P] exchangeable node families are $G(\vartheta,u_v)$ |
| `prop:sets:graphon` | proposition | 6 | [P] graph network → graphon network at $O(\sqrt{\log(n/\delta)/n})$ |
| `thm:sets:meanfield` | theorem | 7 | $\abs{V^n(\pi)-V^{\mathrm{MF}}(\pi)}\le C\sqrt{\abs\Sp/n}$ for $n$ exchangeable agents |
| `alg:sets:mfc` | algorithm | 7 | variable-count training; mean-field control and deployment |
| `cor:sets:mfopt` | corollary | 7 | mean-field optimal policies are near-optimal among Lipschitz symmetric policies for $N$ agents |
| `thm:sets:shapley` | theorem | 10 | [P] Shapley operator contraction |
| `alg:sets:shapleyvi` | algorithm | 10 | see item |
| `prop:sets:monotone` | proposition | 10 | [P] monotone value factorization cannot represent a $2\times2$ game |
| `prop:sets:median` | proposition | 13 | [P] order-statistic sandwich $x_{(k-f)}\le y_{(k)}\le x_{(k)}$; robustness of coordinate-wise median aggregation with $f<n/2$ faulty nodes; no fixed-weight rule tolerates one |
| `prop:sets:federated` | proposition | 12 | [P] pooling and heterogeneity bias |
| `alg:sets:fedavg` | algorithm | 12 | see item |
| `alg:sets:median` | algorithm | 13 | see item |
| `alg:sets:pool` | algorithm | 14 | variable-count training; mean-field control and deployment |

### 4.10 Section 10 (`dims`, file `s10_dims.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `lem:dims:maurey` | lemma | 1 | Maurey's lemma in Hilbert space |
| `thm:dims:barron` | theorem | 2 | Barron-space approximation by $m$ ReLU units: $\norm{f-f_m}^2_{L^2(\mu)}\le2\norm f^2_{\Bsp}/m$ |
| `prop:dims:randomfeatures` | proposition | 3 | [P] random features $A^2/m$ dimension-free |
| `alg:dims:rf` | algorithm | 3 | see item |
| `prop:dims:ridge` | proposition | 4 | fixed-design ridge regression in terms of the effective dimension $d_{\mathrm{eff}}(c_0)$ |
| `thm:dims:ols` | theorem | 5 | [P] exact OLS risk $\varsigma^2d/(N-d-1)$ under Gaussian design |
| `cor:dims:bbp` | corollary | 6 | [P, via FF Thm 8.19, Prop 8.21] learned rank-one representation identifies a spike iff $\vartheta>\sqrt{\gamma_v}$ |
| `prop:dims:pca` | proposition | 6 | [P] linear autoencoders = PCA |
| `ex:dims:pca` | example | 6 | see item |
| `prop:dims:jlvalue` | proposition | 7 | [P] Lipschitz value functions under random projections |
| `lem:dims:elliptic` | lemma | 10 | elliptical potential lemma |
| `thm:dims:oful` | theorem | 11 | regret of optimism in linear bandits, $2\beta_T\sqrt{2T\Fdim\ln(1+TB^2/(\Fdim c_0))}$ |
| `alg:dims:oful` | algorithm | 11 | the two algorithms of the section |
| `cor:dims:nodes` | corollary | 12 | linear lens selection over $n$ nodes: $\Fdim=\sum_vd_v$ (separate) or $\Fdim=d$ (shared) |
| `prop:dims:lipbandit` | proposition | 13 | discretized UCB for Lipschitz lens parameters in $[0,1]^d$: regret $O(T^{(d+1)/(d+2)}(\ln T)^{1/(d+2)})$ |
| `alg:dims:grid` | algorithm | 13 | the two algorithms of the section |

### 4.11 Section 11 (`oper`, file `s11_oper.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:oper:kernellayer` | definition | 1 | kernel integral layer and neural operator |
| `prop:oper:discinv` | proposition | 2 | discretization invariance of kernel integral layers, error $O(h)$ for Lipschitz integrands |
| `prop:oper:fourierexact` | proposition | 3 | grid computation of a truncated Fourier layer is exact on trigonometric polynomials of degree $\le k_{\max}$ when the grid has more than $2k_{\max}$ points per axis |
| `prop:oper:d3lower` | proposition | 4 | no estimator learns all 1-Lipschitz functionals on the unit ball of an infinite-dimensional Hilbert space uniformly |
| `def:oper:operatornet` | definition | 5 | encoder–network–decoder operator network |
| `thm:oper:encdec` | theorem | 5 | [P] universality between separable Hilbert spaces |
| `alg:oper:encdec` | algorithm | 5 | see item |
| `prop:oper:nngp` | proposition | 6 | Gaussian-process limit of one-hidden-layer networks of infinite width |
| `prop:oper:tweedie` | proposition | 7 | Tweedie's formula $\E[X\mid Y=y]=y+\varsigma^2\nabla\ln p_\varsigma(y)$ |
| `prop:oper:montecarlo` | proposition | 8 | continuum label space: Monte Carlo rate $n^{-1/2}$ versus grid rate $n^{-1/m}$ |
| `prop:oper:singular` | proposition | 10 | [P] singular Gaussian worlds identified by one observation |
| `alg:oper:fourier` | algorithm | 12 | Fourier layer on an arbitrary grid |

### 4.12 Section 12 (`conf`, file `s12_conf.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:conf:assign` | definition | 1 | sequential-assignment MDP (chip placement and encoder construction) |
| `prop:conf:transfer` | proposition | 2 | approximate translation of policies between assignment MDPs (extends [FF, Prop. 10.26]) |
| `prop:conf:symm` | proposition | 3 | permutation and rescaling symmetries of ReLU networks |
| `prop:conf:groupings` | proposition | 4 | configuration of $n$ nodes in $g$ groups: search space $K^g$ |
| `def:conf:masked` | definition | 5 | masked placement problem $\mathfrak D^{\mathrm{mpl}}_{q,m}$ |
| `thm:conf:placement` | theorem | 5 | [P] construction = masked placement up to forced moves |
| `prop:conf:weightsym` | proposition | 5 | [P] permutation symmetry of realizations |
| `alg:conf:construct` | algorithm | 5 | see item |
| `prop:conf:tensorgame` | proposition | 6 | [P] tensor game value = −restricted rank |
| `prop:conf:hypergrad` | proposition | 7 | hypergradient by the implicit function theorem |
| `thm:conf:se` | theorem | 8 | successive elimination over configurations: sample complexity $O(\sum_k\Delta_k^{-2}\ln(K/(\delta\Delta_k)))$ |
| `alg:conf:se` | algorithm | 8 | successive elimination; the three Preliminary Algorithms in deep form |
| `prop:conf:random` | proposition | 9 | random search versus grid search under low effective dimension |
| `cor:conf:prelim` | corollary | 10 | guarantee of the deep first Preliminary Algorithm: $2\gamma\varepsilon_N/(1-\gamma)^2+\ln\abs\Ac/(\eta T)+1/((1-\gamma)^2T)$ |
| `alg:conf:prelimI` | algorithm | 11 | successive elimination; the three Preliminary Algorithms in deep form |
| `alg:conf:prelimII` | algorithm | 11 | successive elimination; the three Preliminary Algorithms in deep form |
| `alg:conf:prelimIII` | algorithm | 11 | successive elimination; the three Preliminary Algorithms in deep form |

### 4.13 Section 13 (`omni`, file `s13_omni.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:omni:deepagent` | definition | 2 | deep agent in the OAGSI interaction model of [FF, Def. 11.10] |
| `def:omni:freq` | definition | 2 | frequentist (estimator-based) omni-observance |
| `def:omni:route` | definition | 2 | a route: a family of agents together with the statements proved or cited for it |
| `def:omni:omnimean` | definition | 3 | omni-observance in mean along a policy |
| `prop:omni:exactrnn` | proposition | 3 | [P] finite Bayes mixtures are multiplicative recurrent networks (log-linear under positivity) |
| `alg:omni:bayesrnn` | algorithm | 3 | see item |
| `thm:omni:budgetparam` | theorem | 4 | information budget of parametric (network) classes: $\frac{\Params}2\ln T+O(\Params)$ |
| `thm:omni:entropy` | theorem | 5 | [P] metric-entropy information budget |
| `thm:omni:doob` | theorem | 6 | [P] omni-observance for $w$-almost every world |
| `thm:omni:threshold` | theorem | 7 | threshold exploration with plug-in exploitation: tail bound for non-observant times; $\E_\mu\Reg_T=O(T^{2/3})$ |
| `prop:omni:budgetlower` | proposition | 7 | lower bound $H(w)/(2\eta)$ for the expected number of informative steps (erasure class) |
| `prop:omni:fano` | proposition | 7 | identification needs at least $((1-\delta)H(w)-\ln2)/C_{\mathrm{cap}}$ steps |
| `cor:omni:team` | corollary | 7 | a team of $k$ observers speeds identification up by at most the factor $k$ |
| `cor:omni:ids` | corollary | 8 | see item |
| `thm:omni:ts` | theorem | 9 | information-ratio bound $\E\Reg_T\le\sqrt{\bar\IR\,T\,H(w)}$ for posterior sampling over lenses |
| `alg:omni:ts` | algorithm | 9 | the four algorithms of the section |
| `cor:omni:nodes` | corollary | 9 | explicit dependence on $n$, $d_v$, the zeta prior |
| `thm:omni:tsrate` | theorem | 10 | [P] $\sqrt T$ Bayesian regret with omni-observance |
| `alg:omni:tsig` | algorithm | 10 | see item |
| `cor:omni:finiteexist` | corollary | 10 | [P] a computable OAGSI agent with an exact recurrent-network belief state, for finite static classes |
| `prop:omni:lingauss` | proposition | 11 | [P] linear-Gaussian worlds: $\E_\theta\KL\le(2k+\norm\theta^2_{\mathrm{CM}})/(2N_\lambda(t))$ in every dimension |
| `thm:omni:amortized` | theorem | 12 | meta-learned (amortized) predictors: budget plus amortization error |
| `alg:omni:meta` | algorithm | 12 | see item |
| `prop:omni:planner` | proposition | 13 | uniform model accuracy implies near-optimality of plug-in planning |
| `thm:omni:linear` | theorem | 14 | frequentist OAGSI with rates in linear static worlds |
| `alg:omni:linear` | algorithm | 14 | the four algorithms of the section |
| `def:omni:dec` | definition | 15 | see item |
| `prop:omni:dects` | proposition | 15 | see item |
| `prob:omni:decomni` | problem | 15 | see item |
| `thm:omni:gaussnd` | theorem | 16 | [P] lower bounds in the node count and the dimension |
| `prop:omni:price` | proposition | 17 | [P] price of omni-observance: divergent regret in some classes |
| `prop:omni:norate` | proposition | 19 | no uniform rate of omni-observance on non-compact infinite-dimensional classes |
| `lem:omni:computable` | lemma | 20 | [P] network policies with computable probability readouts, or with decidable or precision-scheduled greedy readouts, are computable in the sense of [FF, Section 11.10]; exact argmax readouts with undecidable ties are not covered |
| `cor:omni:nodeep` | corollary | 20 | no network policy covered by `lem:omni:computable` is OAGSI for all computable deterministic environments |
| `rem:omni:selfimprove` | remark | 21 | route G: Levin search and self-improvement give speed, not existence; forward pointer to `prop:cover:levin` |
| `rem:omni:quantum` | remark | 21 | route J: the setting of [FF, Pb. 11.55], open; nothing proved |
| `tab:omni:routes` | table | 22 | routes A-J with their theorems, hypotheses and what remains open |
| `prob:omni:oagsi` | problem | 23 | the general OAGSI problem (open) |
| `prob:omni:minimax` | problem | 23 | see item |
| `prob:omni:amortexplore` | problem | 23 | see item |
| `prob:omni:cameronmartin` | problem | 23 | see item |
| `tab:omni:status` | table | 23 | status of FF Probs 11.48, 11.53, 11.54, 11.55 after FF4 (Part 6.6); cited by s00 and `s14_cover` |
| `alg:omni:threshold` | algorithm | 23 | the four algorithms of the section |
| `alg:omni:ensemble` | algorithm | 23 | the four algorithms of the section |

### 4.14 Section 14 (`cover`, file `s14_cover.tex`)

| Label | Kind | Item | Meaning |
|---|---|---|---|
| `def:cover:block` | definition | 1 | a block of scripts with a coverage map |
| `prop:cover:insert` | proposition | 2 | inserting a block after $\mathsf S_k$ is prerequisite-consistent iff $k\ge k_0=\max_\tau\min\{i:\tau\in\mathsf C(\mathsf S_i)\}$ and the block is consistent in itself; form for parts |
| `prop:cover:order` | proposition | 3 | [P, via FF Prop 13.2] the script graph of the chain with the parts $\mathsf B^{(k)}$ is acyclic; topological enumeration keeping the order of [FP, p. 28] |
| `alg:cover:order` | algorithm | 3 | indices $k_0$ of the FF4 components and Kahn's topological enumeration of the extended chain |
| `tab:cover:block` | table | 4 | the texts of the deep-learning and reinforcement-learning block; its parts $\mathsf B^{(k)}$ with the indices of their components and the arcs from the chain |
| `tab:cover:coverage` | table | 5 | the texts of the block against FF4 sections and parts |
| `tab:cover:counts` | table | 5 | the counts of [FP] ($189$ and $219$ scripts), the chain and the size of the block and of its parts |
| `tab:cover:map` | table | 6 | coverage map of [FP] by page ranges → FF4 labels; OPEN passages with the numbers of [FF, Section 12] |
| `tab:cover:scripts` | table | 6 | for every script $\mathsf S_{-2},\dots,\mathsf S_{27}$, the FF4 labels that use its material ("none" where nothing applies) |
| `def:cover:proofmdp` | definition | 7 | proof-search MDP with verifier reward |
| `prop:cover:nobound` | proposition | 8 | no computable bound on proof length; no computable "no proof exists" certificate |
| `prop:cover:levin` | proposition | 9 | Levin search finds a proof within time $4\cdot2^{L(p)}t_p$ |
| `alg:cover:levin` | algorithm | 9 | Levin search over proof-producing programs |
| `tab:cover:problems` | table | 10 | the eight sub-problems of [FP, pp. 18-20] and the Poincaré conjecture: FF numbers, status, what learning machines did; the OPEN passages of pp. 17-26 and A31.32 by page range |

---

## PART 5. THE SECTIONS (CONTRACTS)

### 5.0 Conventions, assignment of the passages of [FP], and the common contract

**Conventions of this part.** Each contract lists, in this order: file, heading and budget; the passages of
[FP] that the section quotes (pages; `A..` and `B-..` refer to `FP_digest.md`) and its row of Table 5.0; the
results of [FF] cited (printed numbers; cited, never proved again); the content, as numbered items in the order
in which they are written; examples; algorithms with their guarantees; corrections and precisions of [FP]; the
node-count and dimension items (Part 3.2); deep-RL mixes; the contribution to the OAGSI plan; the page plan; the
keys of the bibliography (Part 7). Status marks as in the head of this file ([P], [P\*], [C], [S], [D], [R]).
Every [P] statement has been checked by the designer; the writer must still write a complete proof and may
sharpen constants, but must not weaken hypotheses silently. Theorem numbers of external sources marked
"(number to check)" or "(r)" are verified against the source by the writer and dropped (citing the work
without number) if they cannot be verified (landscape G.2, G.4). Items whose title is followed by ‡ use the
older notation of Table 2.5 and are written in the notation of Part 2 (rule H22). Inside an item, a sub-list
"- `label` [P]. ..." gives the statements of that item in order. "Coordination" remarks fix which of two
overlapping statements is written in full (rule H24).

**Passage assignment.** Part (A) of `FP_digest.md` has 723 passages; 504 carry one of the tags DL, RL, DRL,
NODES, DIM, CONF, CONT, OAGSI. Every one of the 504 is assigned in Table 5.0 to at least one section (checked by
script: none unassigned; with two further passages that are also assigned, 506 passages in 677 assignments,
149 of them shared by several sections). The remaining 219 passages are assigned by rule:
NONMATH-only passages are listed, not formalized, in the non-mathematical list of Section 1 (item
"Dictionary and non-mathematical passages"); the MATH-only passages of pp. 10-12 (matrix exponentials, Jordan
blocks, corrected in [FF, Section 5]) are used by Section 7 (linear recurrent dynamics); every passage of
pp. 17-26 that is tagged OPEN and carries none of the eight tags above, with or without MATH or NONMATH (142
passages: Millennium Prize Problems, Collatz; 41 OPEN, 85 MATH+OPEN, 16 NONMATH+OPEN; A18.14 is also in
Table 5.0), and A31.32 ([OPEN], Perelman's paper) are recorded by Section 14 in `tab:cover:problems` and
`tab:cover:map`, by page range, with the numbers of [FF, Section 12] and no claim. With these rules every one of
the 667 passages that carry at least one of the ten tags DL, RL, DRL, NODES, DIM, CONF, CONT, OAGSI, MATH, OPEN
is covered (checked by script: 506 by Table 5.0, 19 MATH passages of pp. 10-12, 141 further OPEN passages of
pp. 17-26 and A31.32); the remaining 56 passages are the NONMATH-only ones. A passage assigned to several sections is quoted by its **first** owner in the
order of the table and referred to by the others (rule H23), with one exception: the passages that `omni`
shares with `cover` (A18.07, A18.17, A18.19, A20.08, A28.11-A28.26) are quoted by Section 14, which reproduces the
Millennium passages and the Momentary Order of Script-Coverage of [FP, p. 28] in full, and are referred to by
Section 13 (A28.12, the line naming $S_0$, is quoted again in Section 13). Ranges `Ap.k-Ap.l` contain all
digest items between the two on that page. The coverage table `tab:cover:map` of Section 14 is generated from
Table 5.0, grouped by page, with the FF4 labels that formalize each group.

**Table 5.0 (assignment of the passages of [FP]; digest IDs `Ap.k` = page p, item k).**

| sec. | passages of [FP] |
|---|---|
| `found` (86) | A1.11–A1.13, A1.17–A1.18, A1.21–A1.22, A1.30, A1.32, A2.02, A2.07–A2.09, A2.19–A2.25, A3.02, A3.04–A3.15, A5.11–A5.13, A5.27–A5.28, A8.03–A8.04, A8.13–A8.14, A9.05–A9.07, A9.09, A9.17–A9.18, A9.23–A9.24, A9.26–A9.27, A12.08, A12.10, A12.12, A13.17, A13.19, A14.01–A14.05, A14.12, A14.14–A14.16, A14.19–A14.20, A14.22, A15.03, A15.05, A15.07, A15.21, A16.04, A16.19, A19.21, A29.03, A29.07, A30.11, A30.20, A30.22, A31.34–A31.35, A32.40, A32.46–A32.47 |
| `arch` (42) | A3.05–A3.12, A4.11–A4.16, A4.23, A4.25–A4.26, A5.01, A5.05–A5.06, A5.15, A5.17–A5.19, A5.25–A5.26, A6.07, A6.10–A6.11, A6.19, A6.22, A7.15–A7.16, A8.08, A8.29, A9.07, A14.11–A14.12, A16.08, A31.26–A31.27, A32.42 |
| `cross` (31) | A1.19, A1.33, A2.01–A2.02, A5.16, A5.20, A7.13–A7.14, A7.21–A7.27, A12.11, A12.15–A12.18, A12.20, A13.01, A13.05, A14.04, A16.01–A16.02, A16.08, A16.13, A30.15, A30.23, A31.31 |
| `learn` (27) | A1.21–A1.22, A2.04, A2.07, A4.10, A4.16–A4.20, A4.22, A4.24, A5.26, A6.16, A12.17–A12.18, A13.06–A13.08, A14.02–A14.03, A14.14, A15.07, A29.01, A29.08, A30.13, A30.16 |
| `walk` (97) | A1.16, A1.23–A1.29, A1.31, A1.34, A2.03, A2.10–A2.11, A2.13–A2.18, A3.19, A4.01, A4.03–A4.04, A4.07–A4.08, A4.21, A5.08–A5.10, A5.14, A5.21–A5.22, A6.02–A6.03, A6.23–A6.24, A7.01–A7.10, A7.12, A8.05–A8.12, A8.15, A8.20, A8.22, A8.24, A8.27, A9.04, A9.08, A9.13, A9.19, A10.03–A10.07, A10.12, A12.06, A12.13, A12.19, A13.09–A13.12, A15.16–A15.18, A15.20, A20.02–A20.04, A29.06–A29.07, A29.09–A29.10, A30.20–A30.21, A31.29–A31.30, A31.36–A31.38, A32.39, A32.46 |
| `polexp` (29) | A2.10, A2.14, A4.05–A4.06, A4.08, A5.13, A6.05–A6.06, A6.09, A6.16–A6.18, A6.20–A6.21, A7.09–A7.11, A8.07, A8.28, A9.10, A13.13–A13.14, A15.08, A15.11, A30.12–A30.13, A30.17, A31.29–A31.30 |
| `flow` (27) | A2.12, A3.23, A7.17, A8.09, A8.16–A8.19, A8.25–A8.26, A10.13, A11.01–A11.03, A11.05, A12.01, A12.12, A13.02, A13.08, A15.16–A15.17, A29.05, A30.18–A30.19, A30.24, A31.35, A32.44 |
| `graph` (15) | A16.01–A16.02, A16.05, A16.09–A16.17, A16.20–A16.22 |
| `sets` (46) | A1.34, A2.01, A2.21, A2.24–A2.25, A3.12–A3.15, A5.02–A5.04, A5.09, A5.22–A5.24, A6.24, A7.03, A8.19, A8.21, A8.23–A8.24, A8.28, A9.05–A9.06, A9.18, A9.29, A13.15–A13.16, A13.18, A14.06–A14.07, A14.09–A14.10, A14.13, A14.17, A15.04, A15.09, A15.16, A19.20, A29.02, A30.15, A30.22–A30.23, A31.31, A32.43 |
| `dims` (34) | A1.25, A1.29, A1.33, A2.11, A2.14, A3.17, A3.19, A3.22, A4.03, A4.15, A4.23, A5.01, A5.10, A5.15–A5.16, A5.18, A5.20–A5.21, A6.24, A7.01, A7.13–A7.14, A7.21–A7.22, A8.05, A8.11, A8.15, A8.25, A9.07, A14.04, A15.18, A16.08, A31.26, A32.47 |
| `oper` (44) | A2.16, A4.11–A4.14, A4.16, A4.24, A5.07, A5.25–A5.26, A8.08, A16.07, A16.25–A16.27, A17.01–A17.06, A17.12, A17.14, A17.16–A17.19, A17.22–A17.25, A17.27–A17.29, A17.31, A18.01–A18.02, A18.05–A18.06, A18.11–A18.12, A19.02–A19.03, A19.12 |
| `conf` (55) | A1.11, A1.14–A1.15, A1.19–A1.20, A2.12, A3.06–A3.08, A3.10–A3.11, A3.16–A3.18, A3.20–A3.22, A4.09, A5.12, A6.04, A6.08, A6.12–A6.15, A7.05, A7.18–A7.20, A7.27, A8.01–A8.02, A8.14, A8.30, A9.01–A9.03, A9.12, A9.15–A9.16, A12.14, A13.03–A13.04, A14.08, A15.06, A15.09–A15.10, A15.22, A20.09–A20.12, A20.14, A20.25, A31.28 |
| `omni` (75) | A1.01, A1.08–A1.09, A2.10, A2.13, A4.08, A5.11, A5.21, A6.01, A7.20, A7.27, A8.02, A8.28, A9.01, A9.06, A9.08, A9.10–A9.11, A9.14, A9.16, A9.20–A9.25, A14.04, A14.11, A15.08, A15.11, A16.04, A16.06, A16.23, A17.07–A17.08, A17.21, A17.26, A17.30, A18.03, A18.07, A18.14, A18.17–A18.19, A19.04, A19.13, A20.04, A20.06, A20.08, A20.13, A20.15, A20.17, A26.13–A26.19, A28.11–A28.26 |
| `cover` (69) | A17.13, A17.15, A17.20, A18.04, A18.07–A18.08, A18.10, A18.13, A18.17, A18.19, A18.21, A18.23, A20.08, A20.19, A20.21, A20.26–A20.27, A21.07, A22.14, A23.11, A24.14, A25.16, A26.12, A27.01–A27.03, A27.05–A27.07, A27.10, A27.12–A27.25, A28.01–A28.07, A28.10–A28.26, A31.33 |
**Common contract of every section.** (a) Opening and closing paragraphs as in rule H3; (b) every [P]
statement proved in full, with all hypotheses; (c) every algorithm followed by its guarantee, or by "no
guarantee is known" with a reference; (d) every correction of [FP] in a remark of rule H10; (e) results in
every regime of Part 3, with the items (i)-(vi) of Part 3.2 in the closing paragraph; (f) at least one example
worked out in full; (g) the paragraph "Contribution to the OAGSI plan" naming the routes of Part 6 served and
the registry labels supplied to Section~\ref{sec:omni}; (h) the page plan of the contract, within plus or minus
10% (rule H19); if a section runs long, trim in this order: examples, remarks, cited-only statements, never the
[P] statements of the contract.

### 5.1 Section 1: `s01_found.tex` (budget 20 pages)

- **Heading.** `\PartTitle{FOUNDATIONS}{NETWORKS, LEARNING, OPTIMIZATION AND DECISION PROCESSES OVER DATA-NODE SYSTEMS}\label{sec:found}`
- **[FP] passages.** pp. 1-4: the programme (A1.08-A1.09), the blueprint and its legend (D.1, D.11), the
  pixel states of the absolute-minimum walker (B-8), the claims B-10(b), (c); p. 26 (A26.16, "See
  file-bibliography for one bibliography."), which licenses the deep-learning and RL literature.
- **Passages of Table 5.0.** Row `found` (86 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definition 1.6, Theorem 1.10, Corollaries 1.11, 1.13, Definition 1.16, Propositions 1.17,
  1.37, 1.38, Definition 1.24, Lemmas 1.27-1.29, 1.35, 1.36, 3.30, Theorem 3.29, Definitions 4.1, 4.2,
  Theorem 4.3, Proposition 4.50, Lemma 10.37, Theorems 10.38, 10.39.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 1.16, 1.27, 1.36, 1.37, 3.29, 3.39, 4.1, 4.50, 10.37, 10.38.
- **Content.**
  1. [D] `def:found:network`. An architecture is a finite directed acyclic graph $(U,E)$ with input vertices
     (in-degree $0$) and output vertices; each other vertex $u$ carries an elementary map
     $g_u\colon\R^{\mathrm{in}(u)}\times\R^{p_u}\to\R$ (affine map followed by an activation; products;
     softmax; maximum; normalization). Parameter vector $\theta\in\R^{\Params}$, $\Params=\sum_up_u$;
     realization $f_\theta$; depth $\Depth$ = number of vertices on a longest input-output path minus one;
     width $\Width$ = maximal number of vertices of equal depth. Layered, convolutional, recurrent
     (unrolled), attention, set and graph networks are instances (forward pointers to Sections 3, 8, 9).
  2. [D] `def:found:regimes`: the regimes (R1)-(R5), (D1)-(D3) of [FF, Def. 1.16] with $N_v$, $\Depth$,
     $\Width$, $\Params$ attached; the statement forms of Part 3.1 of this specification and the parameter-count
     axis of Part 3.4.
  3. Table `tab:found:dictionary` (one to two pages, about 32 rows): every component named in [FP] (Reality,
     $\Df$, oculary/lens, cross-DL $=\CrossDL$, obs-CNN, CombPer, loss tensor, loss-configuration,
     $\WalkerDRL$, NavigatorDRL, Learner-calibration DRL, Scoper of Parametrization DRL, Walker-calibration
     DRL, DGN, simulated mirage, settings GlobeMap/MolStruct/PcChips, First Algorithmic Set-up, the three
     Preliminary Algorithms, AlphaChip-type constructor, DSMV, DL-StarSystem of order $n$, inquiries,
     multiple observers/swarm/coordinator, $\Df$ as a continuum, portal, Mathematical Machine, Mathematical
     Ocular, configuror, OAGSI, script-coverage) with its page in [FP], its object in [FF] (number) and its
     object in FF4 (label).
  4. *Dictionary and non-mathematical passages.* ‡
     - The dictionary is the one Table `tab:found:dictionary` of item 3 (created there, not repeated here); its
       rows (FP term → formal object → section label) include at least: lens/oculary;
       [CrossDL]; obs-CNN; loss tensor/CombPer; [WalkerDRL]; loss-configuration; PPO, SARSA(λ), DQN, MCES;
       Preliminary Algorithms 1–3; calibrators; secondary network; AlphaChip/AlphaZero/AlphaTensor/AlphaDev
       constructors; DSMV; DL-StarSystem; intralink/interlink; swarm/multi-observer; $\Df$ as continuum; portal;
       OAGSI; script coverage.
     - List of NONMATH passages (by digest ID) and FP's application references, described as applications,
       with no claims of performance (G.20): protein structure [C: Jumper2021, Abramson2024af3], variant effects
       [C: Cheng2023alphamissense], protein design [C: Zambaldi2024alphaproteo], weather [C: Lam2023,
       Price2025gencast], smartphone microscopy (FP ref. 47, A32.47) [C: Zhang2024microscopy], deep-sea mining
       [C: Chen2024deepsea]; standard texts for the framework [C: Goodfellow2016, SuttonBarto2018,
       ShalevShwartzBenDavid2014].
  5. [P] `prop:found:autodiff` (reverse accumulation). If every $g_u$ is differentiable at the forward
     values and its partial derivatives there are given, the gradient $\nabla_\theta\,L(f_\theta(x),y)$
     of a scalar loss is computed by the adjoint recursion
     $\bar v_u=\sum_{w:(u,w)\in E}\bar v_w\,\partial g_w/\partial v_u$ in reverse topological order, with
     at most $2\abs E+\Params$ multiplications and additions beyond the forward pass and the evaluation of
     the local partials. Attribution: Linnainmaa's reverse mode as presented in [GriewankWalther2008];
     arithmetic-complexity form [BaurStrassen1983]; back-propagation [Rumelhart1986]; [FF, Prop. 3.39]
     (back-propagation through time) is the unrolled case. Proof by induction over the reverse topological
     order.
  6. *Networks as parametrized maps.* ‡
     - `prop:found:lipschitz` [P]. Hypotheses: $\sigma$ 1-Lipschitz, $\sigma(0)=0$; $\theta,\theta'$ with all
       $\norm{W_l},\norm{W'_l},\norm{b_l},\norm{b'_l}\le B$; $M=\max\{1,B\}$; $\norm x\le X$;
       $\delta=\max_l\max\{\norm{W_l-W'_l},\norm{b_l-b'_l}\}$. Conclusion:
       $\norm{f_{\theta}(x)-f_{\theta'}(x)}\le\delta M^{\Depth-1}\big(\Depth X+\tfrac{\Depth(\Depth+1)}2\big)$, and
       $\norm{f_{\theta}(x)}\le M^{\Depth}(X+\Depth)$. Proof: induction $\norm{h_l}\le M^l(X+l)$,
       $e_l\le\delta M^{l-1}(lX+l(l+1)/2)$ (checked: $e_l\le\delta M^{l-1}(X+l-1)+Me_{l-1}+\delta$).
  7. [D] `def:found:risk`: pointwise loss $L\colon\Yc\times\Yc\to[0,B]$, risk, empirical risk, approximate
     empirical risk minimizer with optimization error $\varepsilon_{\mathrm{opt}}$; node risks $\Risk_v$ and
     pooled risk $\sum_v c_v\Risk_v$.
  8. [P] `thm:found:decomp`: $\Risk(\hat f)-\Risk^*\le\big(\inf_{\mathcal F}\Risk-\Risk^*\big)+2\sup_{f\in\mathcal F}\abs{\Risk(f)-\ERisk_N(f)}+\varepsilon_{\mathrm{opt}}$.
  9. [P] `thm:found:uniform`: for $\mathcal G=\{(x,y)\mapsto L(f(x),y):f\in\mathcal F\}$ with values in
     $[0,B]$ and i.i.d. data, with probability at least $1-\delta$,
     $\sup_{f}(\Risk(f)-\ERisk_N(f))\le2\E\Rad_N(\mathcal G)+B\sqrt{\ln(1/\delta)/(2N)}$, and the two-sided
     bound holds with $\ln(2/\delta)$; with the empirical Rademacher complexity the bound is
     $2\hat\Rad_N(\mathcal G)+3B\sqrt{\ln(2/\delta)/(2N)}$. Proof: [FF, Lemma 1.36] and symmetrization.
  10. [P] `cor:found:nodes`: for a data-node system with i.i.d. samples within each node (no independence
     across nodes required), classes $\mathcal F_v$ and weights $c_v>0$, $\sum_vc_v\le1$: with probability at
     least $1-\delta$, simultaneously for all $v\in V$ (also if $n=\infty$),
     $\sup_{f\in\mathcal F_v}\abs{\Risk_v(f)-\ERisk_{v}(f)}\le2\E\Rad_{N_v}(\mathcal G_v)+B\sqrt{\ln(2/(c_v\delta))/(2N_v)}$;
     for $n<\infty$ and $c_v=1/n$ the logarithm is $\ln(2n/\delta)$. This extends [FF, Prop. 1.37] from
     single functions to classes.
  11. [C] `prop:found:netrad`: (a) [GolowichRakhlinShamir2020, Theorem 1] (number to check): for layered
     networks with $1$-Lipschitz positively homogeneous activation, inputs $\norm x\le B_x$ and
     $\norm{W_j}_F\le M_j$, $\hat\Rad_N\le B_x(\sqrt{2\Depth\ln2}+1)\prod_jM_j/\sqrt N$; (b) the spectral
     norm bound of [BartlettFosterTelgarsky2017]; (c) the VC bound $O(\Params\Depth\ln\Params)$ for
     piecewise-linear networks [Bartlett2019vc]; (d) dimension-free linear readouts [FF, Thm. 3.29], which
     holds for every feature map into a Hilbert space.
  12. [D] `def:found:mdp`: the notation of Part 2 for decision processes ([FF, Defs. 4.1, 4.2]; occupation
      measure [FF, Lemma 10.37]; performance difference [FF, Thm. 10.38]); the four protocols (generative
      model, online episodic with $\Epi$ episodes of horizon $\Hor$, offline with behaviour law $\beta$,
      Bayesian), regret $\Reg_T$, PAC.
  13. *Learners, protocols and agents.* ‡
     - `def:found:learner` (Definition). A learner is a measurable map $\mathsf A:\bigsqcup_{N\ge0}\Zc^N\times[0,1]\to\Theta$
       (data set and independent randomization).
     - `def:found:protocols` (Definition). (i) batch: $S\sim P^{\otimes N}$; (ii) online prediction; (iii)
       generative model: oracle $(s,a)\mapsto s'\sim P(\cdot\mid s,a)$; (iv) online RL: interaction of a policy
       with an environment (law by Ionescu-Tulcea, \cite{IonescuTulcea1949}, as in \FF); (v) offline RL: a
       data set of transitions of a behaviour policy; (vi) meta-learning: tasks $\theta\sim w$, a learner
       maps a task's history to predictions or actions. "On-policy/off-policy" and "online/offline" are
       defined here (used for B-2, B-10(g) in `s06_polexp`).
     - `def:found:agent` (Definition). Agent with internal state: Polish $Z$, $z_0$, measurable update
       $z_t=U(z_{t-1},a_t,e_t)$, action kernel $\pi(\cdot\mid z_{t-1})$. Deep agent: $U$, $\pi$ realizations of
       networks (refined in `def:omni:deepagent`).
     - `prop:found:agent` [P]. Every agent with internal state induces the history-dependent policy
       $\pi_t(\cdot\mid h_{<t})=\pi(\cdot\mid z_{t-1}(h_{<t}))$; conversely every history-dependent policy is
       induced by the agent whose state is the history ($Z=\bigsqcup_t\mathcal H_t$).
     - `prop:found:pathlaw` [P]. Common environment $\mu$, policies $\pi,\pi'$:
       $\TV(\Prob^\pi_\mu|_{\Fc_T},\Prob^{\pi'}_\mu|_{\Fc_T})\le\sum_{t=1}^T\E^\pi_\mu\TV(\pi_t(\cdot\mid h_{<t}),\pi'_t(\cdot\mid h_{<t}))$;
       common policy, environments $\mu,\nu$: the same with the per-step TVs of the percept kernels. Proof:
       $\TV(P\otimes K,Q\otimes K')\le\TV(P,Q)+\int\TV(K(x,\cdot),K'(x,\cdot))P(\dd x)$, induction.
     - Algorithm `alg:found:loop` "Interaction of an agent with a data-node system" (protocol (iv) with node
       sets $V_t$); guarantee: the law is well defined (cite \FF).
  14. [P] `prop:found:qgreedy`: if $\norm{Q-Q^*}_\infty\le\varepsilon$, every greedy policy $\pi$ satisfies
      $\norm{V^*-V^\pi}_\infty\le2\varepsilon/(1-\gamma)$ [SinghYee1994]; this complements the value-function
      version $2\gamma/(1-\gamma)$ of [FF, Prop. 4.50].
  15. [P] `lem:found:likelihood`: for chronological environments $\nu,\nu'$ and every policy $\pi$, the
      ratio $\Prob^\pi_\nu(h_{1:t})/\Prob^\pi_{\nu'}(h_{1:t})$ equals $\nu(e_{1:t}\Vert a_{1:t})/\nu'(e_{1:t}\Vert a_{1:t})$
      and does not depend on $\pi$; consequently
      $\KL(\Prob^\pi_\nu|_{\Fc_t}\Vert\Prob^\pi_{\nu'}|_{\Fc_t})=\sum_{s\le t}\E^\pi_\nu\KL(\nu_s(\cdot\mid h_{<s},a_s)\Vert\nu'_s(\cdot\mid h_{<s},a_s))$
      ([FF, Lemma 1.27]). Used in Sections 5 and 13.
- **Examples.** `ex:found:pixels`: FP's pixel state space of the walker with $d=HWC=150\,528$ for
  $224\times224\times3$ images and $\abs{\Sp}\le256^d$ (B-8), which excludes tabular methods; a two-layer
  ReLU network written as an architecture with its $\Params$, $\Depth$, $\Width$.
- **Corrections and precisions.** "Precision of \cite[p.~8]{FP}" (B-8: the kernel is $P(s'\mid s,a)$; the
  correction itself is [FF, Def. 4.1], cited); "Precision of \cite[p.~7]{FP}" (B-10(c): DQN learns
  $Q_\theta$ and acts greedily; $\pi_\theta$ is learned by policy-gradient methods; [FF, Thm. 10.39]).
- **Node count and dimension.** (R1) `cor:found:nodes` with $\ln(2n/\delta)$; (R2) constants free of $n$
  for classes with node-independent Rademacher bounds; (R3), (R4), (R5)(a) the weights $c_v=1/(v(v+1))$ on
  an enumeration of $V$; (D1) VC bound in $\Params$, which grows with $d_v$ through the first layer;
  (D2) norm bounds, in which $d_v$ enters only through $B_x$; (D3) [FF, Thm. 3.29].
- **Deep-RL mixes.** The autodiff of an unrolled agent-environment loop (with differentiable model), the
  stochastic-approximation view shared by SGD, TD and Q-learning (forward pointers to Sections 5 and 6).
- **OAGSI contribution.** `lem:found:likelihood` (policy-independence of likelihood ratios), which every
  merging argument of Section 13 uses; protocols and regret.
- **Page plan.** opening paragraphs 1.5; item 1: 0.5; item 2: 0.5; item 3: 1; item 4: 1.5; item 5: 1; item 6: 1; item 7: 0.5; item 8: 1; item 9: 1; item 10: 1; item 11: 0.5; item 12: 0.5; item 13: 5; item 14: 1; item 15: 1; closing paragraphs 1.5; total 20.
- **Keys (core).** GolowichRakhlinShamir2020 BartlettFosterTelgarsky2017 Bartlett2019vc GhadimiLan2013 RobbinsMonro1951 KushnerYin2003 Borkar2008 SinghYee1994 SuttonBarto2018 Goodfellow2016 Rumelhart1986 BaurStrassen1983 GriewankWalther2008 Damadi2023 Jacot2018 Du2019global AllenZhu2019 Mei2018meanfield ChizatBach2018 Bengio2014 Prince2023 Albrecht2024 GraesserKeng2019 Fan2020 Jumper2021 Cheng2023alphamissense Zambaldi2024alphaproteo Lam2023 Price2025gencast Zhang2024microscopy Chen2024deepsea ShalevShwartzBenDavid2014 IonescuTulcea1949 Abramson2024af3
- **Keys (optional).** BartlettMendelson2002 NeyshaburTomiokaSrebro2015 NeyshaburBhojanapalliSrebro2018 BottouCurtisNocedal2018 BorkarMeyn2000 Puterman1994 BertsekasTsitsiklis1996 Wainwright2019 BoucheronLugosiMassart2013 Ledoux2001 LeCun1998 Cybenko1989 Hornik1991 HornikStinchcombeWhite1989 Leshno1993 Pinkus1999 WolpertMacready1997 Kaelbling1998 KingmaBa2015 Bellman1957 Mnih2015human

### 5.2 Section 2: `s02_arch.tex` (budget 21 pages)

- **Heading.** `\PartTitle{THE ARCHITECTURE OF THE PROPOSAL}{OBSERVERS, LENSES, DEEP GENERATIVE NETWORKS AND MIRAGES AS NETWORKS AND AGENTS}\label{sec:arch}`
- **[FP] passages.** pp. 1-3 (D.1-D.11: blueprint, Reality, (simulated) World, cross-DL, the calibrators,
  Walker DRL, DGN, the four data domains and arrow (9), the legend); p. 9 (A9.08-A9.25, the questions on
  travel, observation and lens choice); pp. 13-16 (D.24, multiple observers; A14.04 "Input sensor
  interpreter other than convolutional neural network"; A14.11 "Results in deep generative network will
  serve as a basis for observing beyond the plain"; A16.04, machine deployment from virtual to real world;
  the simulated mirages, FP_text lines 812-824).
- **Passages of Table 5.0.** Row `arch` (42 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 2.1, 2.2, 2.5, 2.15, 2.18, 2.34, 2.35, 2.38, 2.42, 2.47, 2.54, 2.58,
  Theorems 2.11, 2.13, 2.16, 2.20, 2.23, 2.31, 2.36, 2.40, 2.44, Corollaries 2.12, 2.57, Propositions 2.28,
  2.29, 2.30, 2.46, 2.48, 2.50, 2.59, Lemma 4.28.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 2.2, 2.12, 2.13, 2.18, 2.23, 2.34, 2.36, 2.38, 2.40, 2.47, 2.48, 3.29, 4.28, 7.12, 9.52.
- **Content.**
  1. [D] `def:arch:observer`: a neural observer is a triple (lens family $\ell_\lambda$ of
     [FF, Def. 2.2]; encoder network $E_\theta\colon\Ob\to\R^{\Fdim}$; head, which is a predictor or a
     policy); by [FF, Cor. 2.12] a network applied to an observation is a garbling, so it never sharpens
     the lens.
  2. [D] `def:arch:blueprint`: the module graph of [FP, p. 2]: vertices Reality, cross-DL,
     Learner-calibration DRL, Scoper of Parametrization DRL, (simulated) World, Walker DRL,
     Walker-calibration DRL, DGN; arcs (1)-(9) with FP's labels; each module a Markov kernel or a learner
     (a measurable update map) in the sense of [FF, Defs. 2.34, 2.35]. The two rows are towers of nested
     problems: learning, configuration, search-space design (forward pointer to Section 12).
  3. *The blueprint as learners.* ‡
     - Figure `fig:arch:blueprint` (TikZ): Reality → lenses → [CrossDL] → calibrating learners → [WalkerDRL]
       → generator; each box labelled by its protocol and the section that treats it; FF Thm 2.36 gives the
       closed-loop law.
     - Remark `rem:arch:constants`: physical constants used by FP's examples are known parameters; fixing
       them reduces the class (capacity) and is formalized as conditioning the prior (`s13_omni`).
  4. [P\*] `cor:arch:closedloop` (from [FF, Thm. 2.36]): for every schedule, the blueprint in closed loop
     has a unique law on the path space of all module states.
  5. Table `tab:arch:modules`: module, mathematical object, FF4 section, named systems of [FP, p. 2]
     with what their papers report (AlphaFold [Jumper2021], AlphaFold 3 [Abramson2024af3], AlphaChip
     [Mirhoseini2021; Mirhoseini2020] with the published dispute [Cheng2023macroplacement; Markov2024;
     Goldie2024addendum; Mirhoseini2022correction], GraphCast [Lam2023], GenCast [Price2025gencast],
     AlphaProteo [Zambaldi2024alphaproteo], AlphaStar [Vinyals2019alphastar], AlphaDev
     [Mankowitz2023alphadev], AlphaMissense [Cheng2023alphamissense]); "AlphaGlobe", "AlphaMolstruct" and
     "AlphaProteome" are cited to [FP] only, since no publication under these names was found (landscape
     G.17).
  6. [P] `prop:arch:shared`: $n<\infty$ nodes, $N$ samples per node, all $nN$ samples independent (laws
     $P_v$), one class $\mathcal F$ shared by all nodes, loss in $[0,B]$, pooled risk
     $\bar\Risk=\frac1n\sum_v\Risk_v$: with probability at least $1-\delta$,
     $\sup_{\mathcal F}(\bar\Risk-\hat{\bar\Risk})\le2\E\Rad^{\mathrm{pool}}_{nN}+B\sqrt{\ln(1/\delta)/(2nN)}$, with $\Rad^{\mathrm{pool}}_{nN}$ the
     Rademacher complexity of the loss class over the $nN$ samples; for a loss that is $L_\ell$-Lipschitz in its
     first argument (contraction lemma) and linear readouts with $\norm w\le B_w$ of fixed shared features with
     $\norm{\Phi}\le R$ this is at most $2L_\ell B_wR/\sqrt{nN}+B\sqrt{\ln(1/\delta)/(2nN)}$ ([FF, Thm. 3.29]), against $1/\sqrt N$ per
     node for separate encoders. Remark: the price of sharing is the heterogeneity term
     $\inf_{\mathcal F}\bar\Risk-\frac1n\sum_v\inf_{\mathcal F}\Risk_v\ge0$; it vanishes, that is
     $\inf_{\mathcal F}\bar\Risk=\frac1n\sum_v\inf_{\mathcal F}\Risk_v$, iff some sequence in $\mathcal F$ is minimizing for every
     node at once (if the infimum of $\bar\Risk$ is attained, every minimizer of $\bar\Risk$ minimizes every
     $\Risk_v$; attainment of the node infima alone does not suffice).
  7. Representation. [FF, Def. 2.18, Thm. 2.20, Props. 2.29, 2.30, Thm. 2.31] cited. [P]
     `prop:arch:infonce`: for $K\ge2$, $(X_i,Y_i)_{i\le K}$ i.i.d. $P_{XY}$ and any critic $g$,
     $I(X;Y)\ge I_{\mathrm{NCE}}(g):=\E\big[\frac1K\sum_i\ln\frac{e^{g(X_i,Y_i)}}{\frac1K\sum_je^{g(X_i,Y_j)}}\big]$
     and $I_{\mathrm{NCE}}(g)\le\ln K$ [Oord2018; Poole2019]. Consequence (remark): a contrastive certificate
     never exceeds $\ln K$ nats, while for high-dimensional node data $I(X;Y)$ may grow linearly in $d_v$
     (Gaussian example: $I=\frac{d}2\ln\frac1{1-r^2}$ for $d$ independent coordinate pairs with correlation
     $r$); limitations in general [McAllesterStratos2020] [C].
  8. *Information in representations.* ‡
     - `prop:arch:infinite` [P]. Let $f$ be measurable and $Y=f(X)$ with values in a standard Borel space. (a) If
       $\Law(Y)$ has a non-atomic part of mass $c>0$, then $I(X;Y)=\infty$. (b) If $Y$ is discrete, $I(X;Y)=H(Y)$.
       (c) If $Y\in\R^k$ and $\tilde Y=Y+\varsigma\varepsilon$, $\varepsilon\sim\mathrm N(0,I_k)$ independent, then
       $I(X;\tilde Y)\le\frac k2\ln(1+\E\norm Y^2/(k\varsigma^2))$. Proof of (a): data processing,
       $I(X;Y)\ge I(X;q(Y))=H(q(Y))$ for every finite quantizer $q$; remove the countable atom set $A$ (it has
       measure zero for the non-atomic part); partition its complement into $m$ cells of mass $c/m$ (a non-atomic
       measure on a standard Borel space takes every value in $[0,c]$); $H(q(Y))\ge c\ln(m/c)\to\infty$. (c) is
       FF Prop 9.52 applied to $Y$ as channel input. Extends the last assertion of FF Prop 9.52 from $Y=X$ to every
       representation with a continuous component.
     - Remark `rem:arch:ib` (information bottleneck): the Lagrangian $I(X;Z)-\beta I(Z;\Df)$ is infinite or
       degenerate for deterministic continuous encoders by (a); meaningful only with stochastic encoders; FF
       Prop 2.29 ($\beta\le1$: constant encoders minimize) and Thm 2.20 (minimal sufficiency). The empirical
       "compression phase" claims are contested and are reported, not used [C: Tishby1999, TishbyZaslavsky2015,
       ShwartzZivTishby2017, Saxe2019].
  9. Deep generative networks ([FF, Def. 2.38, Thm. 2.40]). [P] `prop:arch:gan`: for laws with densities
     $p,q$ with respect to a common $\sigma$-finite measure,
     $\sup_D\{\E_p\ln D+\E_q\ln(1-D)\}=-\ln4+2\,\mathrm{JS}(p\Vert q)$, attained at $D^*=p/(p+q)$, and the
     generator objective is minimal iff $q=p$ [Goodfellow2014gan, Prop. 1, Thm. 1]. Wasserstein version by
     Kantorovich-Rubinstein duality [Arjovsky2017; Villani2009] [C]. [P] `prop:arch:elbo`:
     $\ln p_\theta(x)=\E_{q(z\mid x)}[\ln p_\theta(x,z)-\ln q(z\mid x)]+\KL(q(\cdot\mid x)\Vert p_\theta(\cdot\mid x))$
     [KingmaWelling2014]. [P] `prop:arch:dsm`: for $\tilde x=x+\varsigma z$ (noise level $\varsigma>0$), $z\sim\mathcal N(0,I)$, and score
     models $s$ with $\E\norm{s(\tilde X)}^2<\infty$,
     $\E\norm{s(\tilde X)-\nabla_{\tilde x}\ln q_\varsigma(\tilde X\mid X)}^2=\E\norm{s(\tilde X)-\nabla\ln p_\varsigma(\tilde X)}^2+C$
     with $C$ independent of $s$ [Vincent2011; Hyvarinen2005]. Diffusions are in Section 11.
  10. *Variational autoencoders and flows.* ‡
     - `prop:arch:flow` [P]. Discrete change of variables for a $C^1$ diffeomorphism $T$: $p_X(x)=p_Z(T^{-1}x)\abs{\det DT^{-1}(x)}$; for
       a triangular map the determinant is the product of the diagonal derivatives. Continuous-time version
       ($\frac{\dd}{\dd t}\ln p(z_t)=-\mathrm{tr}\,\partial_zf$) cited [C: Chen2018neuralode].
     - Example `ex:arch:lingauss` [P]: $p(z)=\mathrm N(0,I_k)$, $x\mid z\sim\mathrm N(Wz+\mu,\varsigma^2I_d)$: marginal
       $\mathrm N(\mu,WW^\top+\varsigma^2I_d)$, posterior $\mathrm N(M^{-1}W^\top(x-\mu),\varsigma^2M^{-1})$ with $M=W^\top W+\varsigma^2I_k$ (checked); the
       ELBO is tight for the Gaussian encoder with these parameters.
  11. *Adversarial generation.* ‡
     - `prop:arch:jsflat` [P]. $P=\delta_0$, $Q_\vartheta=\delta_\vartheta$ on $\R$: $\mathrm{JS}(P,Q_\vartheta)=\ln2$ for every $\vartheta\neq0$ (no
       gradient), $W_1(P,Q_\vartheta)=\abs\vartheta$. Motivates $W_1$ and MMD objectives (FF Thm 2.40 gives existence of
       optimal generators for MMD, $W_1$, KL). [C: Arjovsky2017]. Mirages: FF Prop 2.48.
  12. [P\*] `prop:arch:mirage` (from [FF, Lemma 4.28, Thm. 2.44]): if a simulated mirage ([FF, Def. 2.47])
     has kernel $\tilde P$ with $\sup_{s,a}\TV(\tilde P(\cdot\mid s,a),P(\cdot\mid s,a))\le\varepsilon$ and
     rewards in $[0,1]$, then $\norm{V^\pi_P-V^\pi_{\tilde P}}_\infty\le\gamma\varepsilon/(1-\gamma)^2$ for all
     $\pi$, and a $\tilde P$-optimal policy is $2\gamma\varepsilon/(1-\gamma)^2$-optimal for $P$; for a mirage
     generated by a learned DGN, $\varepsilon$ is its estimation error in total variation. With
     `alg:arch:mirage` (train in the mirage, deploy) and amplification of feature subsets ([FF, Prop. 2.48])
     as a remark; domain randomization [Tobin2017] [C, as reported].
  13. *Inspection of generators.* ‡
     - `thm:arch:mmdtest` [P, from FF Thm 7.12]. Kernel $k$ on any measurable space (D1–D3) with
       $\sup_xk(x,x)\le\kappa^2$; samples $X_{1:N}\sim P$, $Y_{1:M}\sim Q$ independent; $\widehat{\mathrm{MMD}}=\norm{m_{P_N}-m_{Q_M}}_{\Hc_k}$;
       $c_\delta=\kappa(1+\sqrt{2\ln(2/\delta)})(N^{-1/2}+M^{-1/2})$. The test rejecting when $\widehat{\mathrm{MMD}}>c_\delta$ has level
       $\le\delta$, and power $\ge1-\delta$ whenever $\mathrm{MMD}(P,Q)>2c_\delta$. For $n$ nodes tested simultaneously
       (Bonferroni), replace $\ln(2/\delta)$ by $\ln(2n/\delta)$: the price of the node count is logarithmic. Whether
       $\mathrm{MMD}=0$ implies $P=Q$ (characteristic kernels) is cited [C: Gretton2012, Muandet2017].
     - Algorithm `alg:arch:mmdinspect` "Inspection of a generator at $n$ nodes"; guarantee `thm:arch:mmdtest`.
  14. [R] Lenses with networks: Gaussian linear lenses in any dimension [FF, Thm. 2.23]; Blackwell's
      theorem [FF, Thm. 2.13] read for learned representations.
- **Examples.** `ex:arch:settings`: GlobeMap (nodes = grid cells on the sphere; $d_v$ = variables times
  levels, as reported for GraphCast), MolStruct (nodes = residues or atoms; $n$ varies between molecules),
  PcChips (nodes = macros or cells; $n$ varies between netlists), as data-node systems in the sense of
  [FF, Def. 1.16]; a contrastive pair of lenses with InfoNCE saturation.
- **Algorithms.** `alg:arch:mirage`; guarantee `prop:arch:mirage`.
- **Corrections and precisions.** "Reading of \cite[p.~2]{FP}": the named systems that could not be found;
  the AlphaChip dispute is reported, not decided. "Precision of \cite[p.~14]{FP}": a DGN serves
  "observing beyond the plain" only through a model of the unobserved part, whose error enters as in
  `prop:arch:mirage`.
- **Node count and dimension.** (R1) `prop:arch:shared` ($1/\sqrt{nN}$); (R2)/(R3) the same with $n$
  random, conditioning on $n$; (R4) growing node sets [FF, Cor. 2.57], random node sets [FF, Def. 2.58,
  Prop. 2.59] [C]; (D1) the first layer of an encoder of node $v$ has $d_v\Width$ weights; (D2) InfoNCE
  saturation; (D3) Gaussian lenses [FF, Thm. 2.23] and kernel features.
- **Deep-RL mixes.** Training the walker in a mirage generated by a DGN; value-equivalent models for
  model-based walkers; the closed loop of learner and walker.
- **OAGSI contribution.** The neural observer is the agent of Section 13 (`def:omni:deepagent`); the DGN is
  the environment model of route E.
- **Page plan.** opening paragraphs 1.5; item 1: 0.5; item 2: 0.5; item 3: 1.5; item 4: 1; item 5: 1; item 6: 1; item 7: 1.5; item 8: 1.5; item 9: 4; item 10: 1.5; item 11: 1.5; item 12: 1; item 13: 1.5; item 14: 0; closing paragraphs 1.5; total 21.
- **Keys (core).** Goodfellow2014gan Arjovsky2017 KingmaWelling2014 Vincent2011 Hyvarinen2005 Grimm2020value Jumper2021 Abramson2024af3 Mirhoseini2021 Mirhoseini2020 Mirhoseini2022correction Cheng2023macroplacement Markov2024 Goldie2024addendum Lam2023 Price2025gencast Zambaldi2024alphaproteo Vinyals2019alphastar Mankowitz2023alphadev Cheng2023alphamissense Chen2024deepsea Villani2009 Michelucci2022 Villegas2022phenaki Liu2025lensfree Zhang2024microscopy Laconte2022 Oord2018 Poole2019 McAllesterStratos2020 Tobin2017 Robinson2022 Tishby1999 ShwartzZivTishby2017 Saxe2019 Chen2018neuralode Gretton2012 Muandet2017
- **Keys (optional).** Degrave2022tokamak Bellemare2020balloons Reed2022gato AdA2023 Silver2021reward Vamplew2022 Blackwell1953 CoverThomas2006 TishbyZaslavsky2015

### 5.3 Section 3: `s03_cross.tex` (budget 18 pages)

- **Heading.** `\PartTitle{CROSS-OBSERVATION}{CONVOLUTIONAL, RECURRENT AND ATTENTION ENCODERS AND THEIR GENERALIZATION}\label{sec:cross}`
- **[FP] passages.** p. 3 (cross-observation, A3.14-A3.15), pp. 5-7 (D.13 obs-CNN and its tree, D.14 CombPer
  and loss tensors, B-4, B-7 convolutional layers and (un)pooling), p. 12 (A12.12-A12.16, "$n$ (Iteration
  count application convolutional layers)", Architecture 1), the CNN-RNN encoder "[CrossCNNRNN]" (D.4).
- **Passages of Table 5.0.** Row `cross` (31 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 3.1, 3.3, 3.10, 3.15, 3.20, 3.25, 3.32, 3.35, Propositions 3.4, 3.8, 3.9,
  3.11, 3.17-3.19, 3.21-3.23, 3.33, 3.34, 3.37-3.40, Theorems 3.6, 3.12, 3.13, 3.24, 3.26, 3.29, 3.31,
  Lemma 3.30, Corollary 3.28, Remarks 3.5, 3.7, 3.14, Proposition 5.22.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 3.3, 3.9, 3.10, 3.11, 3.29.
- **Content.**
  1. [D] `def:cross:encoder`: node encoder $E_v$; the cross-observing encoder shared by the data-nodes with
     node embeddings; the obs-CNN tree of [FF, Def. 3.10] as an architecture in the sense of
     `def:found:network`, with $(k^{m+1}-1)/(k-1)$ vertices and $k^m$ leaves ([FF, Prop. 3.11]).
  2. *Universality and the calculus of ReLU networks.* ‡
     - `thm:cross:universal` [P]. $K\subset\R^d$ compact, $f\in C(K)$, $\varepsilon>0$: there is a one-hidden-layer
       ReLU network $g$ with $\sup_K\abs{f-g}<\varepsilon$. Proof: Stone–Weierstrass for
       $\operatorname{span}\{e^{w\cdot x}\}$; each $t\mapsto e^t$ on $w\cdot K$ is uniformly approximated by its
       piecewise-linear interpolant $g(a)+s_1\sigma(t-a)+\sum_i(s_{i+1}-s_i)\sigma(t-t_i)$.
     - `thm:cross:leshno` [C: Leshno1993] (r for the number): for locally bounded $\sigma$ whose discontinuity
       set has closure of measure zero, one-hidden-layer networks are dense in $C(K)$ for all compact $K$ iff
       $\sigma$ is not a.e. a polynomial; [C: Cybenko1989, HornikStinchcombeWhite1989, Hornik1991, Pinkus1999].
     - `lem:cross:calculus` [P]. (a) $x=\sigma(x)-\sigma(-x)$; (b) composition: depth $L_1+L_2-1$; (c)
       parallelization (equal depth; unequal depth by identity padding of width $2d$); (d) linear combinations.
     - `lem:cross:max` [P]. $\max\{a,b\}=\sigma(a-b)+\sigma(b)-\sigma(-b)$; the maximum of $m$ numbers by depth
       $\lceil\log_2m\rceil+1$. CPWL representation [C: Arora2016relu] (depth of order $\log_2(d+1)$; the writer
       states it without the exact depth convention unless checked).
  3. [C] Universality: convolutional networks [Zhou2020cnn], equivariant networks [Yarotsky2022]; ReLU
     approximation rates [Yarotsky2017, Theorem 1] (number to check): for $f$ in the unit ball of
     $W^{s,\infty}([0,1]^k)$ there is a ReLU network of depth $\le c(\ln(1/\varepsilon)+1)$ with at most
     $c\varepsilon^{-k/s}(\ln(1/\varepsilon)+1)$ weights and sup-error $\varepsilon$, $c=c(k,s)$; lower bounds:
     $c\,\varepsilon^{-k/(2s)}$ weights in any depth and $c\,\varepsilon^{-k/s}\ln^{-2p-1}(1/\varepsilon)$ at depth
     $\le c\ln^p(1/\varepsilon)$ [Yarotsky2017, Section 4] (number to check), $c\,\varepsilon^{-k/s}$ parameters under
     continuous parameter selection [DeVoreHowardMicchelli1989].
  4. [P\*] `thm:cross:treeapprox` (compositional approximation on the obs-CNN tree; from item 2): let
     $f=$ tree composition with leaves $g_v\colon[0,1]^{d_v}\to[0,1]$ ($v$ ranging over the $n=k^m$ leaves)
     and inner functions $h\colon[0,1]^k\to[0,1]$ that are $L$-Lipschitz for $\norm\cdot_\infty$. If every
     leaf and inner function is approximated in sup-norm within $\varepsilon$ by a ReLU network whose output
     is clipped to $[0,1]$ (clipping $t\mapsto\ReLU(t)-\ReLU(t-1)$ does not increase the error), the tree of
     approximants has sup-error at most $\varepsilon\sum_{j=0}^{m}L^j$. For constituents in the unit balls of
     $W^{s,\infty}$ ($L\le k$): total number of weights
     $O\big(\sum_v\varepsilon_0^{-d_v/s}\ln\tfrac1{\varepsilon_0}+\tfrac{n-1}{k-1}\varepsilon_0^{-k/s}\ln\tfrac1{\varepsilon_0}\big)$ with
     $\varepsilon_0=\varepsilon/\sum_{j\le m}k^j\asymp\varepsilon/n$, polynomial in $n$. Comparison (cited, not
     proved): for the unit ball of $W^{s,\infty}([0,1]^D)$, $D=\sum_vd_v$, ReLU networks of depth at most
     $c\ln(1/\varepsilon)$ need at least $c\,\varepsilon^{-D/s}\ln^{-3}(1/\varepsilon)$ weights, and networks of any
     depth need at least $c\,\varepsilon^{-D/(2s)}$ weights, $c=c(D,s)>0$ [Yarotsky2017, Section 4] (number to
     check); both are exponential in $D\ge n$, whereas the tree bound is polynomial in $n$. The order
     $\varepsilon^{-D/(2s)}$ is attained by very deep networks for $s=1$ [Yarotsky2018] (r), and the order
     $\varepsilon^{-D/s}$ is necessary for every method with continuous parameter selection
     [DeVoreHowardMicchelli1989]; the writer must not claim $\varepsilon^{-D/s}$ for networks of unrestricted
     depth. Attribution
     of the idea [MhaskarPoggio2016; Poggio2017]; structured regression [SchmidtHieber2020;
     KohlerLanger2021] with the correction [SchmidtHieberVu2024] (landscape G.1).
  5. *Depth.* ‡
     - `lem:cross:square` [P] (Yarotsky). $g(x)=2\sigma(x)-4\sigma(x-\tfrac12)$ on $[0,1]$, $g_s=g^{\circ s}$,
       $f_m(x)=x-\sum_{s=1}^m2^{-2s}g_s(x)$ is the linear interpolant of $x^2$ on $2^{-m}\Z\cap[0,1]$ and
       $\sup_{[0,1]}\abs{f_m(x)-x^2}\le2^{-2m-2}$; $f_m$ has $m$ hidden layers of width at most 4.
       Products: $xy=2(\tfrac{x+y}2)^2-\tfrac{x^2}2-\tfrac{y^2}2$, error $\le3\cdot2^{-2m-2}$ on $[0,1]^2$.
     - `thm:cross:sobolev` [C: Yarotsky2017] (r): unit ball of $W^{s,\infty}([0,1]^d)$ approximated within
       $\varepsilon$ by ReLU networks of depth $\le c(\ln(1/\varepsilon)+1)$ with $\le c\,\varepsilon^{-d/s}(\ln(1/\varepsilon)+1)$
       weights, $c=c(d,s)$; lower bound for continuous parameter selection [C: DeVoreHowardMicchelli1989];
       [C: Yarotsky2018, PetersenVoigtlaender2018, DeVoreHaninPetrova2021].
     - `prop:cross:smallbig` [P] (formalizes [FP, p. 12], "small networks" $\lambda_n$ against a "big network").
       (a) A sum of $k$ one-hidden-layer networks of width $\Width$ is one network of width $k\Width$; (b) an average of
       $k$ networks of depth $\Depth$ and width $\Width$ is a network of depth $\Depth$ and width $k\Width$ (block-diagonal
       weights); (c) strictness: for $d=1$, $\Width=1$, $k=2$, $\Depth\ge3$, a network of width $1$ and depth $\Depth$ is monotone
       and has at most $\Depth+1$ affine pieces (each layer adds at most one breakpoint), so a sum of two has at most
       $2\Depth+1<2^{\Depth}$ pieces and cannot equal on $[0,1]$ the $\Depth$-fold tent map $T^{\circ\Depth}$ of `thm:cross:depthsep`
       (item 6; depth $\Depth$, width $2$, $2^{\Depth}$ affine pieces); (d) for
       i.i.d. trained networks $f_1,\dots,f_k$ in $L^2(P)$: $\E\norm{\bar f-f^*}^2=\norm{\E f-f^*}^2+\tfrac1k\E\norm{f-\E f}^2$.
       Remark: ensembles reduce variance only; depth changes the class.
  6. [P] `lem:cross:pieces`: a univariate ReLU network with $\Depth$ hidden layers of width at most $\Width$
     is affine on at most $(2\Width)^{\Depth}$ intervals. [P] `thm:cross:depthsep`: the tent map
     $T(x)=2\ReLU(x)-4\ReLU(x-\frac12)$ on $[0,1]$ satisfies: $T^{\circ m}$ is computed by a ReLU network of
     depth $m$ and width $2$ and has $2^{m-1}$ tents; every univariate ReLU network $g$ with
     $(2\Width)^{\Depth}\le2^{m-2}$ satisfies $\int_0^1\abs{T^{\circ m}-g}\ge\frac18$. (Proof: an affine function
     has $L^1$ error at least $\delta/2$ on a tent of half-width $\delta=2^{-m}$; each breakpoint of $g$ spoils
     at most one tent; so the error is at least $(2^{m-1}-(p-1))2^{-m-1}$ for $p$ pieces.) Attribution of the
     argument [Telgarsky2016]; multivariate separations [EldanShamir2016] [C]. Reading: the depth of the
     obs-CNN tree ($m=\log_kn$) is not removable.
  7. [P] `prop:cross:sharedtree`: for an obs-CNN tree encoder shared by $n$ nodes and fixed, that is,
     chosen independently of the sample (for instance trained on separate data), and linear readouts
     ($\norm w\le B_w$, features $\norm\Phi\le R$), the pooled Rademacher complexity of the readout class over
     the $nN$ node samples is at most $B_wR/\sqrt{nN}$, independently of $k,m,C$ and of $\dim\Hc\le\infty$ (from
     [FF, Thm. 3.29] and `prop:arch:shared`). An encoder trained on the same samples adds the complexity of
     the encoder class (`thm:learn:covering`).
  8. *Convolutional and equivariant networks.* ‡
     - Recall FF Def 3.3, Prop 3.4, Thm 3.6, Prop 3.9 (do not reprove). Correction to [FP, p. 7] on (un)pooling:
       one paragraph citing \cite[Definition~3.3, Propositions~3.4 and~3.9]{FF} (output size
       $\lfloor(N+2p-K)/s\rfloor+1$; down-sampling needs a stride).
     - `prop:cross:cnnparams` [P]. The number of parameters of a convolutional network is independent of the
       input size; a dense first layer has $\ge HWC$ parameters per unit.
     - [C: Zhou2020cnn] universality of deep CNNs; [C: CohenWelling2016, KondorTrivedi2018] group convolution;
       [C: Maron2019invariant, Maron2019universality, Yarotsky2022] invariant/equivariant universality;
       [C: He2016resnet, Krizhevsky2017, LeCun1998, Dosovitskiy2021vit] architectures (described).
  9. [D] `def:cross:attention`; [P] `prop:cross:attnequiv`: for a permutation matrix $\Pi$,
     $\Attn(\Pi X)=\Pi\,\Attn(X)$ when no positional encoding is used (softmax acts row-wise); [C]
     universality of transformers with positional encodings [Yun2020] and Turing completeness under
     arbitrary precision and hard attention [PerezMarinkovicBarcelo2019; PerezBarceloMarinkovic2021];
     vision transformers [Dosovitskiy2021vit] as reported.
  10. [R] `rem:cross:pooling`, "Correction to \cite[p.~7]{FP}" (B-7): the output length of a convolution
     with input length $N$, padding $p$, stride $s$ and kernel size $K$ is $\lfloor(N+2p-K)/s\rfloor+1$, so
     down-sampling needs $s\ge2$, a parameter besides $K$ and $C_o$; up-sampling needs a transposed
     convolution or a fixed interpolation; maximum pooling is not linear, hence not a convolution; average
     pooling is a fixed strided depth-wise convolution; the polyphase form is [FF, Prop. 3.9].
- **Examples.** The tent-map network for $m=3$; an obs-CNN tree with $k=2$, $m=3$ and its parameter count
  $C_iC_oK^2+C_o$ per layer ([FF, Prop. 3.4]); a two-node shared encoder.
- **Algorithms.** `alg:cross:train`: train a shared encoder on the first $N_1$ samples by any training method
  (Section 4 gives `alg:learn:sgd`), select the depth $m$ by held-out risk on the last $N_2$; guarantee:
  [FF, Prop. 3.40] (held-out selection), which holds whatever the training method. The combination with the
  stationarity guarantee of SGD is `cor:learn:encoder` of Section 4 (forward pointer).
- **Corrections and precisions.** `rem:cross:pooling`; "Precision of \cite[p.~12]{FP}": FP's $n$ (iteration
  count of convolutional layers) is the depth $\Depth$ here (H20).
- **Node count and dimension.** (R1) `thm:cross:treeapprox` (polynomial in $n=k^m$) and
  `prop:cross:sharedtree`; (R2)/(R3) trees with a random number of leaves: the bound holds conditionally on
  $n$; (R4)/(R5) [R] a growing tree changes its depth, and depth separation (`thm:cross:depthsep`) shows
  that a fixed-depth encoder cannot follow; (D1) the leaf term $\varepsilon_0^{-d_v/s}$: up to logarithmic factors it cannot be
  improved by networks of depth $O(\ln(1/\varepsilon_0))$, and in any depth at least $c\,\varepsilon_0^{-d_v/(2s)}$
  weights are needed (item 3; [Yarotsky2017, Section 4] (number to check)), so it is exponential in $d_v$
  without further structure; (D2) [C] intrinsic dimension [NakadaImaizumi2020; Chen2022manifolds]; (D3) [R] dimension-free
  readouts [FF, Thm. 3.29].
- **Deep-RL mixes.** The cross-observing encoder as the representation of the walker (Section 5); the
  information-theoretic bound applied to policies trained on node data.
- **OAGSI contribution.** Encoders of unbounded node count with explicit polynomial complexity, used for
  the environment models of route A (`thm:omni:budgetparam`, whose parameter count $\Params$ comes from
  `thm:cross:treeapprox`).
- **Page plan.** opening paragraphs 1.5; item 1: 0.5; item 2: 4.5; item 3: 0; item 4: 1; item 5: 2.5; item 6: 2; item 7: 1; item 8: 1.5; item 9: 1.5; item 10: 0.5; closing paragraphs 1.5; total 18.
- **Keys (core).** Zhou2020cnn Yarotsky2017 Yarotsky2022 Telgarsky2016 EldanShamir2016 MhaskarPoggio2016 SchmidtHieber2020 SchmidtHieberVu2024 KohlerLanger2021 DeVoreHowardMicchelli1989 XuRaginsky2017 Raginsky2016 McAllester1999pacbayes DziugaiteRoy2017 BousquetElisseeff2002 HardtRechtSinger2016 Yun2020 PerezMarinkovicBarcelo2019 PerezBarceloMarinkovic2021 SiegelmannSontag1995 HochreiterSchmidhuber1997 BengioSimardFrasconi1994 Williams1989learning Irie2024rtrl Javed2023 BirdPolivoda2021 Dosovitskiy2021vit NakadaImaizumi2020 Chen2022manifolds Hahsler2011 ShalevShwartzBenDavid2014 Leshno1993 Cybenko1989 HornikStinchcombeWhite1989 Pinkus1999 Arora2016relu Yarotsky2018 DeVoreHaninPetrova2021 CohenWelling2016 Maron2019invariant Maron2019universality He2016resnet LeCun1998
- **Keys (optional).** PetersenVoigtlaender2020 McAllester1999averaging Vaswani2017 Bronstein2021 Mallat2012 Jaegle2021perceiver BauerKohler2019 Hornik1991 PetersenVoigtlaender2018 Krizhevsky2017 KondorTrivedi2018 Poggio2017

### 5.4 Section 4: `s04_learn.tex` (budget 27 pages)

- **Heading.** `\PartTitle{TRAINING AND GENERALIZATION}{GRADIENT METHODS, LAZY AND MEAN-FIELD REGIMES, CAPACITY, STABILITY AND INFORMATION}\label{sec:learn}`
- **[FP] passages.** Table 5.0, row `learn` (27). Quoted here as first owner: p. 2 (A2.04, A2.07: the calibrating learners and
  "intuition" of the tuner), p. 4 (A4.10, A4.16-A4.20, A4.22, A4.24: training and testing of the
  components), p. 5 (A5.26), p. 6 (A6.16), p. 13 (A13.06-A13.07), FP references A29.01, A29.08, A30.13,
  A30.16. Referred to (quoted by an earlier section): A1.21-A1.22, A12.17-A12.18, A13.08, A14.02-A14.03,
  A14.14, A15.07.
- **Passages of Table 5.0.** Row `learn` (27 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Lemmas 1.35, 1.36 and Proposition 1.37 (Hoeffding, McDiarmid, node-wise deviations); Lemma 3.30
  (symmetrization and contraction); Theorems 3.24, 3.29, 3.31 (capacity of readouts and of convolutional
  classes); Proposition 3.39; Theorem 2.31; Proposition 2.29; Assumption 7.32, Proposition 7.33, Theorem 7.34,
  Corollary 7.35, Proposition 7.36 (particles, McKean-Vlasov limit, propagation of chaos, Fokker-Planck);
  Theorem 8.39 (Stone's lower bound); Definition 10.12 (tower of calibrations); Remark 10.21; Proposition 10.45.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 2.29, 3.29, 7.34, 7.36, 8.39, 10.21.
- **Content.**
  1. *Deterministic gradient methods.* ‡
     - `thm:learn:gd` [P]. $F$ $L$-smooth, $F^*=\inf F>-\infty$, $\theta_{k+1}=\theta_k-\tfrac1L\nabla F(\theta_k)$, $\mathsf J$ iterations:
       $\min_{k<\mathsf J}\norm{\nabla F(\theta_k)}^2\le2L(F(\theta_0)-F^*)/\mathsf J$; under the PL inequality
       $\tfrac12\norm{\nabla F}^2\ge c_{\mathrm{PL}}(F-F^*)$ with $c_{\mathrm{PL}}>0$: $F(\theta_k)-F^*\le(1-c_{\mathrm{PL}}/L)^k(F(\theta_0)-F^*)$. [Polyak1963, KarimiNutiniSchmidt2016].
     - `prop:learn:minnorm` [P]. Least squares $\tfrac12\norm{X\theta-y}^2$, gradient descent from $\theta_0=0$ with step
       $\eta<2/\lambda_{\max}(X^\top X)$ converges to the minimum-norm solution $X^+y$.
     - [C: Soudry2018 ([M], no paper number)] implicit bias to the max-margin direction for logistic loss on
       separable data; [C: LyuLi2020, JiTelgarsky2020].
  2. [P] `thm:learn:sgd` and `alg:learn:sgd`: for $F$ $L$-smooth, bounded below by $F_*$, unbiased
      stochastic gradients with variance at most $\varsigma^2$ (gradient noise, Part 2.3), step $\eta\le1/L$:
      $\frac1{\mathsf J}\sum_{k<\mathsf J}\E\norm{\nabla F(\theta_k)}^2\le\frac{2(F(\theta_0)-F_*)}{\eta\mathsf J}+L\eta\varsigma^2$
      (here $\mathsf J$ is the number of iterations, Part 2.3); with
      $\eta=\min\{1/L,\sqrt{2\Delta/(\mathsf JL\varsigma^2)}\}$, $\Delta=F(\theta_0)-F_*$, the bound is at most
      $2\sqrt{2L\Delta\varsigma^2/\mathsf J}+4L\Delta/\mathsf J$; the algorithm outputs $\theta_R$ with $R$ uniform
      on $\{0,\dots,\mathsf J-1\}$. Attribution [GhadimiLan2013]; Robbins-Monro conditions and the ODE
      method [RobbinsMonro1951; KushnerYin2003; Borkar2008] [C].
  3. *Stochastic gradients.* ‡
     - `cor:learn:parallel` [P]. $n$ workers with independent mini-batches of size $N_{\mathrm b}$, averaged: $\varsigma^2$
       replaced by $\varsigma^2/(nN_{\mathrm b})$; with $\eta=\min\{1/L,\sqrt{2(F_0-F^*)nN_{\mathrm b}/(L\mathsf J\varsigma^2)}\}$ the bound is
       $O(\sqrt{L(F_0-F^*)\varsigma^2/(nN_{\mathrm b}\mathsf J)}+L(F_0-F^*)/\mathsf J)$ after $\mathsf J$ iterations (linear speed-up in $n$).
     - `thm:learn:sgdsc` [P]. Projection onto closed convex $\Theta$, $F$ $c_{\mathrm{sc}}$-strongly convex on $\Theta$ ($c_{\mathrm{sc}}>0$),
       $\E\norm{g}^2\le G^2$, $\eta_k=1/(c_{\mathrm{sc}}k)$: $\E\norm{\theta_k-\theta^*}^2\le4G^2/(c_{\mathrm{sc}}^2k)$ for all $k\ge1$ (base case
       via $\norm{\theta-\theta^*}\le G/c_{\mathrm{sc}}$). [RakhlinShamirSridharan2011].
     - `thm:learn:robbins` [P]. $L$-smooth $F\ge F^*$, unbiased gradients with variance $\le\varsigma^2$,
       $\sum\alpha_k=\infty$, $\sum\alpha_k^2<\infty$: $F(\theta_k)$ converges a.s., $\sum_k\alpha_k\norm{\nabla F(\theta_k)}^2<\infty$
       a.s., hence $\liminf_k\norm{\nabla F(\theta_k)}=0$ a.s. Proof by [RobbinsSiegmund1971] (proved in full or
       cited: the writer proves the supermartingale lemma in the form used). [C: RobbinsMonro1951,
       KushnerYin2003, Borkar2008 (ODE method, cf. Ch. 2), BorkarMeyn2000, BottouCurtisNocedal2018, KingmaBa2015].
     - Algorithm `alg:learn:sgd` "Synchronous mini-batch SGD over $n$ data-nodes"; guarantees above.
     - `cor:learn:encoder` [P] (application to the encoder of Section 3). `alg:cross:train` run with `alg:learn:sgd`
       for each candidate depth $m\le M$: (a) the trained encoder of depth $m$ satisfies the stationarity bound of
       `thm:learn:sgd` for the empirical risk on the first $N_1$ samples (hypotheses of `thm:learn:sgd`: $L$-smooth
       empirical risk bounded below, unbiased stochastic gradients with variance at most $\varsigma^2$, step $\eta\le1/L$);
       (b) the depth selected on the last $N_2$ samples satisfies the held-out guarantee of [FF, Prop. 3.40]
       (hypotheses there: the last $N_2$ samples independent copies, independent of the first $N_1$). Both
       hypotheses are stated; stationarity, not global optimality, is claimed (item 6).
  4. *The lazy regime.* ‡
     - `def:learn:ntk`. $\NTK_\theta(x,x')=\ip{\nabla_\theta f(x;\theta)}{\nabla_\theta f(x';\theta)}$, Gram $K_\theta(X,X)$; under
       gradient flow on $\tfrac12\norm{u-y}^2$, $\dot u=-K_\theta(X,X)(u-y)$.
     - `prop:learn:lazy` [P]. Linearized model $u=u_0+J(\theta-\theta_0)$, $K_0=JJ^\top\succ0$, $\lambda_0=\lambda_{\min}(K_0)$:
       $u(t)-y=e^{-tK_0}(u_0-y)$, $\norm{u(t)-y}\le e^{-\lambda_0t}\norm{u_0-y}$, $\norm{\theta(t)-\theta_0}\le\norm{u_0-y}/\sqrt{\lambda_0}$.
     - [C: Du2019provably] two-layer ReLU, width polynomial in $N$, $1/\lambda_0$, $1/\delta$ (exponents (r), G.7),
       linear convergence to zero training loss w.p. $\ge1-\delta$; [C: Jacot2018, Lee2019wide, Arora2019exact,
       AllenZhu2019, Du2019global, ChizatOyallonBach2019 (laziness is a scaling effect)]. Remark (G.7): the
       width, scaling and initialization hypotheses are stated each time.
  5. *The mean-field regime.* ‡
     - `def:learn:mf`. $f_m(x;\Theta)=\tfrac1m\sum_{i=1}^m\tau(x;\theta_i)$ with bounded $\tau$ having bounded first and
       second $\theta$-derivatives (e.g. $\tau(x;(a,w,c))=\varphi_1(a)\varphi_2(w\cdot x+c)$, $\varphi_j$ bounded with bounded
       derivatives up to order 2, $\norm x\le X$); risk $\tfrac12\E(Y-f_m(X;\Theta))^2$ with $\abs Y\le Y_{\max}$; noisy
       gradient flow $\dd\theta_i=-m\nabla_{\theta_i}\Risk(\Theta)\,\dd t+\varsigma\,\dd B^i$, i.i.d. $\theta_i(0)\sim\mu_0$ (ReLU is
       excluded here: not smooth; the noise level is $\varsigma$, Part 2.3, also where [FF] writes $\sigma$).
     - `lem:learn:mfdrift` [P]. This is FF (7.10) with $b(\vartheta,\vartheta')=\E[Y\nabla_\vartheta\tau(X;\vartheta)]-\E[\tau(X;\vartheta')\nabla_\vartheta\tau(X;\vartheta)]$
       (the sum in FF (7.10) includes $j=i$, as here), and $b$ is bounded and Lipschitz with explicit constants
       in $\norm\tau_\infty$, $\norm{\nabla\tau}_\infty$, $\norm{\nabla^2\tau}_\infty$, $Y_{\max}$.
     - `thm:learn:mf` [P, via \cite[Theorem~7.34]{FF}]. $\sup_{t\le T}\E\abs{\theta^{i,m}_t-\bar\theta^i_t}^2\le C(T)/m$,
       $C(T)=4\norm b_\infty^2Te^{(4L_b+1)T}$.
     - `cor:learn:mfoutput` [P]. $\sup_x\E\abs{f_m(x;\Theta_t)-\int\tau(x;\vartheta)\mu_t(\dd\vartheta)}^2\le2(\Lip_\vartheta(\tau)^2C(T)+\norm\tau_\infty^2)/m$,
       $\mu_t=\Law(\bar\theta_t)$ solving the Fokker–Planck equation of FF Prop 7.36 (Wasserstein gradient flow of
       the risk, entropy-regularized for $\varsigma>0$).
     - [C: Mei2018meanfield, Mei2019meanfield, ChizatBach2018 (global convergence under homogeneity and support
       conditions), RotskoffVandenEijnden2022, SirignanoSpiliopoulos2020lln, SirignanoSpiliopoulos2020clt,
       SirignanoSpiliopoulos2022, McKean1966, Sznitman1991, JabinWang2018, ChaintronDiez2022a, ChaintronDiez2022b,
       LackerLeFlem2023]. Remark: the same theorem with learners on data-nodes as particles (FF Section 7.7).
     - Algorithm `alg:learn:noisygd` (discretized noisy GD); guarantee: `thm:learn:mf` for the flow; the
       discretization error is not claimed (cited only if a source with constants is used).
  6. [R] What optimization guarantees for networks: stationarity, not global optimality; global
      convergence only in the kernel regime [Jacot2018; Du2019global; AllenZhu2019] and the mean-field regime
      [Mei2018meanfield; ChizatBach2018] under their hypotheses (landscape G.6); forward pointers to Sections
      8, 9.
  7. *Uniform deviations.* ‡
     - `thm:learn:covering` [P]. $\Theta=\prod_l\{\norm{W_l}\le B,\norm{b_l}\le B\}$, loss $\Lambda$-Lipschitz in the output and in
       $[0,b]$, $\norm x\le X$, $K_{\Depth}=M^{\Depth-1}(\Depth X+\Depth(\Depth+1)/2)$: w.p. $\ge1-\delta$, for every $\varepsilon>0$ chosen before the
       sample, $\sup_\theta\abs{\Risk(\theta)-\ERisk_N(\theta)}\le2\Lambda K_{\Depth}\varepsilon+b\sqrt{(\Params\ln(1+2B/\varepsilon)+\ln(2/\delta))/(2N)}$.
       (Volumetric covering of norm balls; `prop:found:lipschitz`; Hoeffding and union bound.)
     - [C: Bartlett2019vc] VC and pseudo-dimension of piecewise-linear networks of order $\Params\Depth\log\Params$ (lower and
       upper bounds with absolute constants); [C: BartlettFosterTelgarsky2017, GolowichRakhlinShamir2020,
       NeyshaburTomiokaSrebro2015, NeyshaburBhojanapalliSrebro2018, BartlettMendelson2002].
     - Example: a CNN on $224\times224\times3$ images: the bound depends on $\Params$ and $\ln B$, and on $d=150\,528$ only
       logarithmically: with $\varepsilon$ of order $1/(\Lambda K_{\Depth}\sqrt N)$ the input dimension enters through
       $\ln K_{\Depth}$, since $\norm x\le X\le\sqrt d\max_i\abs{x_i}$.
  8. *Algorithmic stability.* ‡
     `def:learn:stability`; `thm:learn:stability` [P]: convex, $\beta$-smooth,
     $G$-Lipschitz loss, SGD with $\alpha_t\le2/\beta$ for $T$ steps: uniform stability $\le\tfrac{2G^2}N\sum_{t\le T}\alpha_t$, and
     $\abs{\E[\Risk-\ERisk_N]}\le$ the stability; proved in full (the growth-recursion argument), with [C:
       HardtRechtSinger2016, Theorem 2.2 and Section 3] (the number 2.2 is checked in the landscape A.22; the
       numbers of Section 3 are not, and are not printed). [C: BousquetElisseeff2002 ([M], no pages)].
  9. Generalization. [C] [FF, Thm. 3.29] and `prop:found:netrad`. [P] `thm:learn:infogen`: if
     $L(\theta,Z)$ is $\varsigma$-sub-Gaussian under $P_Z$ for every $\theta$, then
     $\abs{\E[\Risk(\theta)-\ERisk_N(\theta)]}\le\sqrt{2\varsigma^2I(S;\theta)/N}$ for any learning rule
     $S\mapsto\theta$ (proof by the Donsker-Varadhan formula) [XuRaginsky2017; Raginsky2016]. [C] PAC-Bayes
     [ShalevShwartzBenDavid2014, Theorem 31.1]: with probability at least $1-\delta$, for all posteriors
     $Q$, $\Risk(Q)\le\ERisk(Q)+\sqrt{(\KL(Q\Vert P)+\ln(N/\delta))/(2(N-1))}$ [McAllester1999pacbayes;
     DziugaiteRoy2017]; stability [BousquetElisseeff2002; HardtRechtSinger2016].
  10. *PAC-Bayes and information.* ‡
     - `thm:learn:pacbayes` [P]. Loss in $[0,1]$, data-independent prior $P$, $\lambda>0$: w.p. $\ge1-\delta$, for all $Q$,
       $\E_Q\Risk\le\E_Q\ERisk_N+\tfrac{\KL(Q\Vert P)+\ln(1/\delta)}\lambda+\tfrac\lambda{8N}$ (Donsker–Varadhan, Hoeffding's lemma,
       Markov). Corollary: the Gibbs posterior $Q\propto e^{-\lambda\ERisk_N}P$ minimizes the right-hand side.
       [C: McAllester1999pacbayes, McAllester1999averaging, DziugaiteRoy2017 (reported non-vacuous bounds)].
     - Remark: relation to the information bottleneck (FF Prop 2.29; G.10) and to the OAGSI budget $I(\theta;h)$.
     - Algorithm `alg:learn:certificate` "PAC-Bayes certificate of a trained network" (Gaussian posterior around
       trained weights, Monte Carlo estimate of $\E_Q\ERisk_N$ with a Hoeffding correction); guarantee
       `thm:learn:pacbayes` with $\delta$ split.
  11. [R] Coordination with item 3 of this list: the [C] PAC-Bayes bound cited there is superseded by
     `thm:learn:pacbayes` (proved in full); the writer states it once, in the block "PAC-Bayes and information".
  12. *No free lunch.* ‡
     - `thm:learn:nfl` [P] [ShalevShwartzBenDavid2014, Theorem 5.1]: binary classification with 0-1 loss on a domain
       $\Xc$, any learner, $N<\abs\Xc/2$: there is $D$ with a zero-risk labelling and
       $\Prob_{S\sim D^N}(\Risk_D(\mathsf A(S))\ge\tfrac18)\ge\tfrac17$.
     - `rem:learn:intuition` (Precision of [FP, p. 2], with FF Rem 10.21): an automatic tuner is a learner with an
       inductive bias; no learner is uniformly best; [C: WolpertMacready1997].
  13. *Rates of deep estimators.* ‡
     `thm:learn:deeprates` [C: SchmidtHieber2020, as corrected in
     SchmidtHieberVu2024; G.1]: sparse ReLU estimators attain the minimax rate for compositional Hölder
     functions up to logarithms, stated under the corrected condition (ii′) with constants depending on the
     implicit constants; [C: KohlerLanger2021, BauerKohler2019, NakadaImaizumi2020]; lower bounds by Stone
     (FF Thm 8.39) and Fano [Tsybakov2009]. Remark on benign overfitting [C: Bartlett2020benign, Belkin2019]
     (proportional case in `thm:dims:ols`).
  14. *Many nodes.* ‡
     - `thm:learn:multinode` [P]. Independent samples $z_{v,i}\sim D_v$, $N=\sum_vN_v$, pooled empirical risk: the
       bound of `thm:found:uniform` holds for the mixture risk $\bar\Risk=\sum_v\tfrac{N_v}N\Risk_v$ (symmetrization and
       McDiarmid for independent non-identical samples).
     - `prop:learn:pooling` [P]. For nonnegative losses $\Risk_v\le\bar\Risk/\pi_v$, $\pi_v=N_v/N$; hence pooled ERM controls
       every node only through its share. [C: MaurerPontilRomeraParedes2016 ([M]: journal, volume 17 and year only)].
     - Random count (R3): the bound holds conditionally on $n$ and in expectation over $n\sim\pi_{\mathsf n}$.
- **Examples.** Gradient descent on a two-layer network with $m=2$ neurons solved in closed form under the PL
  inequality; the minimum-norm interpolant of a $3\times2$ least-squares problem; a PAC-Bayes certificate
  for a linear readout on node data with $n=3$; the no-free-lunch construction on $2N$ points.
- **Algorithms.** `alg:learn:sgd` (guarantee `thm:learn:sgd`), `alg:learn:noisygd` (guarantee `thm:learn:mf` in the
  mean-field regime), `alg:learn:certificate` (guarantee `thm:learn:pacbayes`).
- **Corrections and precisions.** Precision of \cite[p.~2]{FP} (A2.07, "intuition" of the tuner) by `rem:learn:intuition` with
  \cite[Remark~10.21]{FF}: an automatic tuner is a learner with an inductive bias, and `thm:learn:nfl` shows that
  no tuner is uniformly good. Precision of \cite[p.~4]{FP} (A4.16-A4.20, training and testing): the
  generalization statements of this section are the formal content of "testing"; they hold under the
  stated sampling hypotheses only.
- **Node count and dimension.** (R1) `thm:learn:multinode` and `prop:learn:pooling` with explicit $n$; `cor:learn:parallel`
  ($\varsigma^2/(nN_{\mathrm b})$ for $n$ parallel learners); (R2)/(R3) bounds uniform in $n$, and conditional on $n$ and
  averaged over $n\sim\pi_{\mathsf n}$ for a random count; (R5)(b) the mean-field limit `thm:learn:mf` in the number of neurons
  and of learners; (D1) covering bounds in $\Params$ and $\ln B$, not in $d_v$ (`thm:learn:covering`); (D2) the NTK
  regime needs $\Params\gg N$ (`prop:learn:lazy`, with its hypotheses, G.7) and the proportional case is
  `thm:dims:ols`; (D3) Hilbert-space SGD (`thm:learn:sgd` holds verbatim in a separable Hilbert space) and
  dimension-free norm bounds (\cite[Theorem~3.29]{FF}). The parameter-count axis of Part 3.4 is stated for
  every result.
- **Deep-RL mixes.** Neural TD, actor-critic and PPO in the lazy regime [Cai2024neural, Liu2019neuralppo,
  Wang2020neuralpg] (G.7); the regression steps of fitted Q-iteration (`thm:walk:fqi`) use `thm:learn:covering`.
- **OAGSI contribution.** `thm:learn:infogen` and `thm:learn:pacbayes` relate generalization to the information
  $I(\theta;h_{1:T})$ that bounds omni-observance (\cite[Theorem~11.19]{FF}); training of predictive heads on
  log-loss has the Bayes predictor as target (`thm:omni:amortized`). Scaling laws [Kaplan2020, Hoffmann2022]
  are reported empirical fits (G.6), never theorems.
- **Page plan.** opening paragraphs 1.5; item 1: 2.5; item 2: 1.5; item 3: 4; item 4: 1.5; item 5: 4.5; item 6: 0; item 7: 1.5; item 8: 1.5; item 9: 1.5; item 10: 1.5; item 11: 0; item 12: 1.5; item 13: 0.5; item 14: 2; closing paragraphs 1.5; total 27.
- **Keys (core).** Polyak1963 Soudry2018 LyuLi2020 JiTelgarsky2020 GhadimiLan2013 RobbinsMonro1951 KushnerYin2003 Borkar2008 RakhlinShamirSridharan2011 RobbinsSiegmund1971 BorkarMeyn2000 KingmaBa2015 Du2019provably Jacot2018 Lee2019wide AllenZhu2019 Du2019global ChizatOyallonBach2019 Mei2018meanfield ChizatBach2018 RotskoffVandenEijnden2022 SirignanoSpiliopoulos2020lln McKean1966 Sznitman1991 JabinWang2018 ChaintronDiez2022a Bartlett2019vc BartlettFosterTelgarsky2017 GolowichRakhlinShamir2020 BartlettMendelson2002 HardtRechtSinger2016 BousquetElisseeff2002 XuRaginsky2017 Raginsky2016 ShalevShwartzBenDavid2014 McAllester1999pacbayes DziugaiteRoy2017 WolpertMacready1997 SchmidtHieber2020 SchmidtHieberVu2024 KohlerLanger2021 NakadaImaizumi2020 Tsybakov2009 Bartlett2020benign Belkin2019 MaurerPontilRomeraParedes2016 Cai2024neural Liu2019neuralppo Kaplan2020
- **Keys (optional).** BottouCurtisNocedal2018 Arora2019exact Mei2019meanfield SirignanoSpiliopoulos2020clt SirignanoSpiliopoulos2022 ChaintronDiez2022b LackerLeFlem2023 NeyshaburTomiokaSrebro2015 NeyshaburBhojanapalliSrebro2018 McAllester1999averaging BauerKohler2019 Wang2020neuralpg Hoffmann2022 KarimiNutiniSchmidt2016

### 5.5 Section 5: `s05_walk.tex` (budget 30 pages)

- **Heading.** `\PartTitle{THE WALKER}{DEEP REINFORCEMENT LEARNING FOR THE NAVIGATION OF THE OCULARY}\label{sec:walk}`
- **[FP] passages.** pp. 4-8 (D.7 Walker DRL, D.15 loss-configuration rewards, D.17 NavigatorDRL, D.21 the
  absolute-minimum system, B-5, B-8, B-9, B-10), p. 12 (A12.13), p. 13 (B-10(g), on-policy learning by
  PPO; SARSA($\lambda$)).
- **Passages of Table 5.0.** Row `walk` (97 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 4.1, 4.2, 4.6, 4.7, 4.9, 4.14, 4.30, 4.34, 4.39, 4.45, Theorems 4.3, 4.10,
  4.24, 4.42, 4.46, Propositions 4.5, 4.12, 4.13, 4.15, 4.17, 4.18, 4.25, 4.31, 4.32, 4.36, 4.37, 4.40,
  4.41, 4.47, 4.49, 4.50, Lemmas 4.21-4.23, 4.26-4.28, 4.35, 4.48, Corollaries 4.19, 4.29, 4.43, Remark 4.20,
  Theorems 10.38, 10.39, Definitions 10.40, 10.42, Propositions 10.41, 10.43, 10.45.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 4.3, 4.6, 4.8, 4.10, 4.28, 4.30, 4.39, 4.42, 4.49, 4.50, 6.2, 10.38, 10.45.
- **Content.**
  1. [D] `def:walk:deepwalker`: the walker model of [FF, Def. 4.6] whose policy or Q-function is a network
     of the lens output (in $\R^{d}$, e.g. $d=HWC$) or of a history encoding (POMDP, [FF, Def. 4.30,
     Prop. 4.31]).
  2. *Bellman theory for Polish states and compact actions.* ‡
     - `thm:walk:compact` [P]. $\Sp$ Polish, $\Ac$ compact metric, $(s,a)\mapsto P(\cdot\mid s,a)$ weakly continuous, $r$ bounded
       continuous, $\gamma<1$. Then $\Bell$ maps $C_b(\Sp)$ into itself and is a $\gamma$-contraction; its fixed point $V^*$
       is the supremum of $V^\pi$ over all history-dependent randomized policies; a Borel greedy selector
       exists and every greedy stationary policy is optimal. Proof: continuity of $(s,a)\mapsto r+\gamma\int V\,\dd P$
       and of its maximum over the fixed compact $\Ac$; finite-horizon induction and the tail bound
       $\gamma^h\norm r_\infty/(1-\gamma)$; selector [C: BertsekasShreve1978, HernandezLermaLasserre1996] (measurable
       selection, cited without theorem numbers). Extends FF Thm 4.3 (finite $\Ac$) to continuous lenses,
       orientations and zoom levels (A2.11).
     - Remark: unbounded rewards (linear–quadratic control) are outside the theorem; see FF Section 5 and
       [C: Fazel2018lqr] in `s06_polexp`.
  3. *Linear programming and occupation measures.* ‡
     - `thm:walk:lp` [P]. Finite MDP, $\alpha>0$ on $\Sp$. Primal $\min\sum_s\alpha(s)V(s)$ s.t. $V(s)\ge r(s,a)+\gamma\sum_{s'}P(s'\mid s,a)V(s')$
       for all $(s,a)$ has the unique solution $V^*$. Dual: $\max\sum_{s,a}\mu(s,a)r(s,a)$ s.t.
       $\sum_a\mu(s',a)-\gamma\sum_{s,a}P(s'\mid s,a)\mu(s,a)=\alpha(s')$, $\mu\ge0$ (unnormalized occupation measures; FF Thm 4.42
       is the normalized form). Strong duality; complementary slackness ($\mu^*(s,a)>0\Rightarrow a$ greedy for $V^*$); the
       policy $\pi^*(a\mid s)=\mu^*(s,a)/\sum_b\mu^*(s,b)$ is optimal; every policy's occupation measure is dual
       feasible. [C: Manne1960; complexity: PapadimitriouTsitsiklis1987 (P-completeness), Ye2011 (simplex
       method with Dantzig's rule strongly polynomial for fixed $\gamma$), HansenMiltersenZwick2013 (policy iteration
       strongly polynomial for fixed $\gamma$); bounds cited without constants].
     - Algorithm `alg:walk:lp` "Optimal policy from the dual linear programme"; guarantee `thm:walk:lp`.
     - Precision of [FP, p. 10] (A10.03–A10.07, B-11): the "hypersimplex" of durations is the scaled corner
       simplex of FF Def 4.39; FF4 adds: durations are unnormalized occupation measures and the walker's problem
       is the dual LP.
  4. *Constrained MDPs.* ‡
     - `thm:walk:cmdp` [P]. Finite MDP, $K$ cost functions $c_k$ and budgets $b_k$ on the discounted costs. Every policy's
       occupation measure satisfies the flow constraints, so the LP with the $K$ extra rows has the value of the
       constrained problem over all history-dependent policies. If it is feasible, there is an optimal
       stationary policy randomizing in few states: $\sum_{s\in\Sp_+}(\abs{\mathrm{supp}\,\pi^*(\cdot\mid s)}-1)\le K$,
       $\Sp_+=\{s:\sum_a\mu^*(s,a)>0\}$. Proof: an optimal basic feasible solution; its nonzero columns
       (occupation variables and slacks) are linearly independent and live in the rows $\Sp_+$ and the $K$
       constraint rows (an occupied pair cannot send mass to an unoccupied state). Lagrangian strong duality
       via LP duality. [C: Altman1999].
     - Example `ex:walk:cmdp` [P]: one state, two actions, $r=(1,0)$, $c=(1,0)$, budget $\frac1{2(1-\gamma)}$: the optimal
       stationary policy is $\pi(1)=\frac12$; no deterministic stationary policy is optimal.
     - Reading of the reward-specification problem (A5.22) as a constrained problem: losses as constraints
       (formal remark).
  5. *Entropy-regularized MDPs.* ‡
     - `thm:walk:soft` [P]. $\tau>0$: $\Bell_\tau V(s)=\tau\ln\sum_a\exp\{(r(s,a)+\gamma(PV)(s,a))/\tau\}$ is a monotone $\gamma$-contraction;
       Gibbs variational principle $\tau\ln\sum_ae^{x_a/\tau}=\max_{p\in\Delta(\Ac)}\{\ip px+\tau H(p)\}$, maximizer $p\propto e^{x/\tau}$;
       $V^*_\tau$ = optimal entropy-regularized value; $\pi^*_\tau(a\mid s)\propto\exp(Q^*_\tau(s,a)/\tau)$;
       $V^*\le V^*_\tau\le V^*+\tau\ln\abs\Ac/(1-\gamma)$ and $V^{\pi^*_\tau}\ge V^*-\tau\ln\abs\Ac/(1-\gamma)$. [C: Geist2019regularized,
       Haarnoja2018sac].
     - Algorithm `alg:walk:softvi` "Soft value iteration"; guarantee `thm:walk:soft` (geometric convergence).
  6. *Semi-Markov decisions.* ‡
     - `thm:walk:smdp` [P]. Random holding times $\Delta t\ge0$ with a law depending on $(s,a)$, discount $e^{-\rho\Delta t}$
       with a discount rate $\rho>0$ (as in Section 7; $\varrho$ stays the initial law and $\tau$ the temperature),
       $\bar\gamma=\sup_{s,a}\E[e^{-\rho\Delta t}\mid s,a]<1$: the semi-Markov Bellman operator is a $\bar\gamma$-contraction; optimal
       stationary policies exist (finite $\Ac$). The tweakable interval of FP p. 8 (B-9) is treated by `s07_flow`
       (`prop:flow:irregular`, FF Rem 4.8) and not repeated. [C: Puterman1994, cited without chapter].
  7. *Loss-configuration rewards.* ‡
     - `prop:walk:discountedloss` [P]. (a) The identity of FF Thm 4.10(d) is cited, not re-proved:
       $\tilde r=F^\gamma_{-L}+r_L$, $r_L=-(1-\gamma)L(s')$, and $V^\pi_{\tilde r}(s)=L(s)-(1-\gamma)\E\sum_{t\ge0}\gamma^tL(s_{t+1})$. (b) (Abelian
       limit) For a finite MDP and a stationary $\pi$, $(1-\gamma)\E\sum_t\gamma^tL(s_{t+1})\to\lim_T\frac1T\sum_{t\le T}\E L(s_t)$ as
       $\gamma\uparrow1$ (Abelian theorem; the Ces\`aro limit exists for finite chains); if the walker is absorbed a.s.
       in absorbing states, the limit is the expected terminal loss. (c) (Reversal) $s_0$ with $L=1$; action A leads to $y$ ($L=0.9$) and
       then to the absorbing $z$ ($L=0$); action B leads to the absorbing $w$ ($L=0.2$). Discounted cumulative
       losses: A gives $0.9$, B gives $0.2/(1-\gamma)$; A is preferred iff $\gamma>7/9$: for $\gamma<7/9$ the
       $\tilde r$-optimal walker ends at terminal loss $0.2$ instead of $0$. Shaping invariance FF Thm 4.10(b)
       [C: Ng1999].
     - Correction to [FP, p. 7] (A7.05 "For positive r, seek optimal loss-configuration") in the form of (c):
       positive per-step loss reductions do not determine the terminal loss reached unless $\gamma\to1$.
  8. *Partial observation and complexity.* ‡
     - POMDPs: FF Def 4.30, Prop 4.31, 4.32 recalled; `prop:walk:truncation` [P]: horizon-$h$ truncation of the
       belief MDP changes values by at most $\gamma^hR/(1-\gamma)$. "Framework POMDP possible" (A12.13) is FF
       Def 4.30 (cited).
     - Complexity (cited, no proofs): finite-horizon POMDP planning is PSPACE-complete and finite MDP
       planning is P-complete [C: PapadimitriouTsitsiklis1987]; undecidability of related infinite-horizon
       problems [C: MadaniHanksCondon2003]; decentralized POMDPs are NEXP-complete [C: Bernstein2002complexity];
       monographs [C: Kaelbling1998, Krishnamurthy2016].
     - Dimension: dynamic programming over a discretized $d$-dimensional state space needs a number of
       states exponential in $d$ (formal remark with the count $(1/h)^d$); the cited complexity results [C:
       ChowTsitsiklis1989 (exponent not quoted), Rust1997 (randomization for a restricted class)] are stated
       with their hypotheses only.
  9. [P] `thm:walk:fqi` with `alg:walk:fqi`. Hypotheses: $\Ac$ finite; rewards in $[0,1]$; a finite class
     $\mathcal F$ of functions $\Sp\times\Ac\to[0,1/(1-\gamma)]$ with $\Bell^*\mathcal F\subseteq\mathcal F$
     (completeness); data $(s_i,a_i,r_i,s'_i)_{i\le N}$ i.i.d., $(s_i,a_i)\sim\beta$,
     $(r_i,s'_i)\sim P(\cdot\mid s_i,a_i)$; concentrability
     $\Conc:=\sup_\nu\norm{\dd\nu/\dd\beta}_\infty<\infty$, the supremum over all laws of $(s_t,a_t)$,
     $t\ge0$, under non-stationary policies started at $\varrho$. Fitted Q-iteration
     $f_{k+1}\in\argmin_{g\in\mathcal F}\sum_i(g(s_i,a_i)-r_i-\gamma\max_{a'}f_k(s'_i,a'))^2$, $\mathsf J$
     iterations, $\pi_{\mathsf J}$ greedy for $f_{\mathsf J}$. Conclusion: with probability at least $1-\delta$,
     $V^*(\varrho)-V^{\pi_{\mathsf J}}(\varrho)\le\frac{2}{(1-\gamma)^2}\Big(\frac1{1-\gamma}\sqrt{\frac{13\,\Conc\ln(\abs{\mathcal F}^2/\delta)}N}+\gamma^{\mathsf J}\Big)$.
     Proof plan (all steps in full): (i) least squares with a realizable regression function in a finite class
     of $[0,b]$-valued functions: $\norm{\hat g-g^*}^2_{L^2}\le13b^2\ln(\abs{\mathcal G}/\delta)/N$ (Bernstein's
     inequality and the variance bound $\operatorname{Var}\le4b^2\,\E$ for the excess loss), applied to all
     $\abs{\mathcal F}$ targets $r+\gamma\max f(s',\cdot)$, $f\in\mathcal F$, whose regression functions
     $\Bell^*f$ lie in $\mathcal F$; (ii) the one-step inequality
     $\norm{Q^*-f_{k+1}}_{2,\nu}\le\gamma\norm{Q^*-f_k}_{2,\nu'}+\sqrt{\Conc}\,\varepsilon$ with $\nu'$ again
     admissible; (iii) the performance-difference bound
     $V^*(\varrho)-V^{\pi_f}(\varrho)\le\frac{2}{1-\gamma}\sup_\nu\norm{Q^*-f}_{1,\nu}$ from
     [FF, Thm. 10.38]. Attribution: [Chen2019information; MunosSzepesvari2008; Antos2008;
     Ernst2005].
  10. [P] `cor:walk:fqinet`: the same with $\ln\abs{\mathcal F}$ replaced by $\ln\mathcal N(\varepsilon_0,\mathcal F,\norm\cdot_\infty)$
     and an additive term $c\,\varepsilon_0/(1-\gamma)$ inside the square root (absolute constant $c$
     computed in the proof); for clipped ReLU networks with $\Params$ weights bounded by $1$, $\Depth$ layers
     and widths $p_l$, $\ln\mathcal N\le(\Params+1)\ln(2\varepsilon_0^{-1}(\Depth+1)\mathsf V^2)$,
     $\mathsf V=\prod_l(p_l+1)$ [SchmidtHieber2020, Lemma 5] (number to check). [R] Completeness is not
     known to hold for network classes; without it, realizability and concentrability do not suffice
     [Foster2022offline]; linear realizability lower bound [Wang2021lowerbound]; approximate completeness
     [MunosSzepesvari2008; Chen2019information].
  11. [P] `prop:walk:concnodes`: in a walker whose states are the $n$ nodes, with a rest move and every node
     reachable deterministically from $\operatorname{supp}\varrho$ (e.g. the DL-StarSystem, [FF, Def. 6.2]),
     $\Conc\ge n\abs\Ac$ for every behaviour law $\beta$; hence the bound of `thm:walk:fqi` grows at least like
     $\sqrt{n\abs\Ac}$. Compare the model-based bound polynomial in $n$ of [FF, Prop. 4.49].
  12. *Approximate dynamic programming.* ‡
     - `thm:walk:api` [P]. Policy iteration with evaluation errors $\norm{\hat V_k-V^{\pi_k}}_\infty\le\varepsilon$ and $\pi_{k+1}$ greedy for
       $\hat V_k$: $\norm{V^*-V^{\pi_{k+1}}}_\infty\le\gamma\norm{V^*-V^{\pi_k}}_\infty+\frac{2\gamma\varepsilon}{1-\gamma}$, hence $\limsup_k\norm{V^*-V^{\pi_k}}_\infty\le\frac{2\gamma\varepsilon}{(1-\gamma)^2}$.
       Proof: approximate improvement $V^{\pi_{k+1}}\ge V^{\pi_k}-2\gamma\varepsilon/(1-\gamma)$ and the three-term decomposition of
       $V^*-V^{\pi_{k+1}}$. [C: BertsekasTsitsiklis1996]. Value iteration analogue: FF Prop 4.50 (cited).
     - Algorithm `alg:walk:api`; guarantee `thm:walk:api`.
     - Fitted $Q$-iteration with regression in a network class: error propagation with concentrability
       coefficients [C: Munos2003, Munos2005, Munos2007performance, MunosSzepesvari2008, Antos2008;
       Ernst2005, Riedmiller2005, OrmoneitSen2002]; regression error from
       `thm:learn:covering`; deep $Q$-networks [C: Mnih2015human, Hessel2018rainbow, Fan2020 (FP ref. 10; theory under
       its hypotheses)]; offline coverage FF Prop 10.45.
  13. *Instability and bias.* ‡
     - `prop:walk:divergence` [P]. Two states with features $1$ and $2$ (values $\theta$, $2\theta$), the only sampled transition
       from the first to the second with reward $0$: off-policy linear TD gives $\theta_{k+1}=(1+\alpha(2\gamma-1))\theta_k$, divergent
       for $\gamma>1/2$ and every $\alpha>0$. The expected TD matrix under a non-stationary sampling law need not be
       negative definite (contrast `thm:polexp:td`(d)). [C: Baird1995, Sutton2009fast, vanHasselt2018triad,
       Zhang2021targetnetwork]; "deadly triad" is a name, not a theorem (G.8).
  14. [P] `prop:walk:distributional`: the distributional Bellman operator of a fixed policy is a
     $\gamma$-contraction in the supremum-Wasserstein metric $\bar W_p$, $p\in[1,\infty]$ (proof by couplings)
     [Bellemare2017distributional]; the optimality version is not a contraction [C, same source];
     categorical and quantile projections [Rowland2018categorical;
     BellemareDabneyRowland2023] [C].
  15. [P] `prop:walk:overestimation`: for independent unbiased estimates $\hat X_a$ of $m_a$,
     $\E\max_a\hat X_a\ge\max_am_a$, while the double estimator satisfies $\E\hat X^{(2)}_{\hat a}\le\max_am_a$
     with $\hat a\in\argmax\hat X^{(1)}$ [vanHasselt2010; vanHasselt2016double].
  16. [P] `prop:walk:valueeq`: if $\Bell^\pi_{\tilde P}v=\Bell^\pi_Pv$ for all $v$ in a set containing
     $V^\pi_P$, then $V^\pi_{\tilde P}=V^\pi_P$; if this holds for all $\pi\in\Pi$ with the set containing all
     $V^\pi_P$, $\pi\in\Pi$, then planning in $\tilde P$ over $\Pi$ is exact [Grimm2020value]; an example of
     a value-equivalent model that differs from $P$.
  17. *Models and planning.* ‡
     - `prop:walk:histsim` [P]. For history-dependent environments $\mu,\hat\mu$, a policy $\pi$ and rewards in $[0,1]$:
       $\abs{V^\pi_\mu-V^\pi_{\hat\mu}}\le\frac1{1-\gamma}\sum_t\gamma^t\E^\pi_\mu\TV(\mu(\cdot\mid h_{<t},a_t),\hat\mu(\cdot\mid h_{<t},a_t))$ (from `prop:found:pathlaw`).
     - `thm:walk:modelplan` [P]. Finite MDP, rewards in $[0,1]$. (a) If $\sup_{s,a}\KL(P(\cdot\mid s,a)\Vert\hat P(\cdot\mid s,a))\le\varepsilon$, the
       optimal policy $\hat\pi$ of $\hat P$ satisfies $V^*-V^{\hat\pi}\le\frac{\gamma\sqrt{2\varepsilon}}{(1-\gamma)^2}$ (Pinsker and FF Lem 4.28 twice). (b)
       On-distribution version: with $\varepsilon_\pi=\E_{(s,a)\sim \Occ^{\pi}_\varrho}\KL(P\Vert\hat P)$, $\abs{V^\pi_P(\varrho)-V^\pi_{\hat P}(\varrho)}\le\frac\gamma{(1-\gamma)^2}\sqrt{\varepsilon_\pi/2}$ (Jensen),
       so maximum-likelihood models control the planning loss on the distributions of $\pi^*$ and $\hat\pi$ only
       (concentrability). Learned world models [C: Hafner2025dreamerv3, Schrittwieser2020 (FP ref. 38)].
     - Search: sparse sampling [C: Kearns2002sparse], UCT [C: KocsisSzepesvari2006, SilverVeness2010],
       MCTS as regularized policy optimization [C: Grill2020mcts]; self-play systems [C: Silver2016alphago,
       Silver2017zero, Silver2018alphazero, Silver2017chessshogi (FP ref. 39), Vinyals2019alphastar (FP ref. 43)] —
       reported performance, not guarantees (G.20).
  18. [P] `prop:walk:lcb` with `alg:walk:lcb` (offline, one step, conditional on the visited pairs): finite
     $\Sp,\Ac$, rewards in $[0,1]$, counts $N(s,a)$; with
     $b(s,a)=\sqrt{\ln(2\abs\Sp\abs\Ac/\delta)/(2N(s,a))}$ ($b=\infty$ if $N(s,a)=0$) and
     $\hat\pi(s)\in\argmax_a(\hat r(s,a)-b(s,a))$: with probability at least $1-\delta$, for every comparator
     $\tilde\pi$,
     $\E_{s\sim\varrho}[r(s,\tilde\pi(s))-r(s,\hat\pi(s))]\le2\E_{s\sim\varrho}\min\{1,b(s,\tilde\pi(s))\}$;
     only the comparator's pairs need coverage. This complements [FF, Prop. 10.45] (coverage is necessary).
     [C] the MDP version [Jin2025pessimism]; off-policy evaluation [Precup2000].
  19. *High-dimensional observations.* ‡
     Pixel states ($d=HWC$, B-8): encoders of `s03_cross` composed
     with value heads; linear MDPs in a feature dimension $d$ (the regret bounds [Jin2023linear; Zhou2021mixture] cited
     in Section 6 under online exploration with function approximation); representation learning
     for control as reported (no theorem claimed).
- **Examples.** A three-node walker with explicit FQI iterates; FP's loss-configuration rewards
  ([FF, Def. 4.9]) under FQI (potential-based, hence the same greedy policies, [FF, Thm. 4.10]); Baird's
  counterexample stated.
- **Algorithms.** `alg:walk:fqi` (guarantee `thm:walk:fqi`), `alg:walk:api` (guarantee `thm:walk:api`),
  `alg:walk:lcb` (guarantee `prop:walk:lcb`); natural policy gradient: see Section 6, `alg:polexp:npg` (a pointer;
  the algorithm box is written there).
- **Corrections and precisions.** Policy-gradient and SARSA precisions: see Section 6, `rem:polexp:ppo` and
  `rem:polexp:mces` (pointers; the remarks are written there); the corrections of [FF, Rem. 4.20] (circularity is not
  a certificate of completed exploration) and of [FF, Def. 4.1] ($P(s'\mid s,a)$) are cited, not repeated.
- **Node count and dimension.** (R1) `prop:walk:concnodes` and [FF, Prop. 4.49]; (R2) classes shared over
  nodes; (R3) all statements conditionally on $n$; (R4)/(R5) [P] `cor:walk:offlinenodes`(a),(b); (D1)
  `cor:walk:fqinet` (the dimension enters through $\Params$ and logarithmically through $\kappa_L$); (D2) [C] linear MDPs [Jin2023linear] and
  low-rank MDPs [Agarwal2020flambe]; (D3) `thm:walk:compact` (Polish state spaces, compact action sets) and [C]
  lower bounds without structure [Weisz2021; Du2020representation].
- **Deep-RL mixes.** The section is the deep-RL core of FF4.
- **OAGSI contribution.** `prop:walk:lcb` and `thm:walk:fqi` are the frequentist counterparts of the
  Bayesian exploitation step of route B; `prop:walk:concnodes` explains why omni-observance (coverage of
  all lenses) is needed for offline guarantees.
- **Page plan.** opening paragraphs 1.5; item 1: 0.5; item 2: 1.5; item 3: 1.5; item 4: 1.5; item 5: 1.5; item 6: 1.5; item 7: 1.5; item 8: 1.5; item 9: 2.5; item 10: 1; item 11: 1; item 12: 2; item 13: 1.5; item 14: 1.5; item 15: 1; item 16: 1; item 17: 3; item 18: 1.5; item 19: 0 (one paragraph in the closing paragraphs); closing paragraphs 1.5; total 30.
- **Keys (core).** Chen2019information MunosSzepesvari2008 Antos2008 Ernst2005 SchmidtHieber2020 Foster2022offline Wang2021lowerbound Fazel2018lqr Baird1995 Zhang2021targetnetwork vanHasselt2018triad Bellemare2017distributional Rowland2018categorical BellemareDabneyRowland2023 vanHasselt2010 vanHasselt2016double Jin2025pessimism Precup2000 Mnih2015human Fan2020 Jin2023linear Agarwal2020flambe Weisz2021 Du2020representation SansMuntadas2016 SansMuntadas2019 BertsekasShreve1978 HernandezLermaLasserre1996 Manne1960 PapadimitriouTsitsiklis1987 Ye2011 HansenMiltersenZwick2013 Altman1999 Geist2019regularized Haarnoja2018sac Puterman1994 Ng1999 MadaniHanksCondon2003 Bernstein2002complexity Kaelbling1998 Krishnamurthy2016 ChowTsitsiklis1989 Rust1997 BertsekasTsitsiklis1996 Munos2007performance Grimm2020value Schrittwieser2020 Kearns2002sparse KocsisSzepesvari2006 Grill2020mcts Silver2018alphazero Silver2017chessshogi Vinyals2019alphastar Hafner2025dreamerv3
- **Keys (optional).** AgarwalKakadeYang2020 Kakade2001 KakadeLangford2002 Schulman2015trpo Schulman2017 Schulman2016gae Silver2014dpg Williams1992 Sutton2000 KondaTsitsiklis2003 GreensmithBartlettBaxter2004 Bhatnagar2009 Sutton1988 Liu2019neuralppo Wang2020neuralpg Singh2000 SinghSutton1996 RummeryNiranjan1994 Li2024qlearning EvenDarMansour2001 Dann2017 Cai2024neural Dabney2018quantile KallusUehara2020 Munos2003 Munos2005 Riedmiller2005 OrmoneitSen2002 Hessel2018rainbow Sutton2009fast Silver2016alphago Silver2017zero SilverVeness2010

### 5.6 Section 6: `s06_polexp.tex` (budget 26 pages)

- **Heading.** `\PartTitle{POLICY OPTIMIZATION AND EXPLORATION}{POLICY GRADIENTS, NATURAL GRADIENTS, TEMPORAL DIFFERENCES, BANDITS OVER LENSES AND POSTERIOR SAMPLING}\label{sec:polexp}`
- **[FP] passages.** Table 5.0, row `polexp` (29). Quoted here as first owner: p. 4 (A4.05 "Training may be performed by
  PPO or SARSA(λ) both being online reinforcement learning algorithms"; A4.06 offline training "will take
  much time before convergence"), p. 6 (the lines of the Preliminary Algorithms "Environment Learning:
  Exploring Starts (e.g.)" and "Navigation Learning: PPO (e.g.)", A6.05-A6.06, A6.09, A6.17-A6.18,
  A6.20-A6.21), p. 7 (A7.09 "to be learned by, e.g., DQN"; A7.11 "Indication for completion exploration
  phase may lie in a detected circularity in random traversal"), p. 8 (A8.28), p. 9 (A9.10), p. 13
  (A13.13-A13.14, on-policy learning by PPO), p. 15 (A15.08, A15.11), FP references A30.12, A30.17,
  A31.30. Referred to: A2.10, A2.14, A4.08, A5.13, A6.16, A7.10, A8.07, A30.13, A31.29.
- **Passages of Table 5.0.** Row `polexp` (29 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Propositions 4.17, 4.18, Corollary 4.19, Remark 4.20, Theorem 4.24 (circularity versus cover
  time, missing-mass certificate); Lemma 4.28, Corollary 4.29; Proposition 4.47 (movement versus
  observation); Lemma 10.37, Theorems 10.38, 10.39 (performance difference, policy gradient), Definition
  10.40, Proposition 10.41 (Fisher information, natural gradient, compatible approximation), Definition
  10.42, Proposition 10.43 (clipped surrogate), Remark 10.44, Propositions 10.45, 10.46, 10.20, 10.10,
  Definition 10.12; Definition 11.14, Theorems 11.19, 11.22, 11.35, Proposition 11.50.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 4.3, 4.17, 4.24, 4.29, 10.20, 10.38, 10.41, 10.43, 11.10, 11.35.
- **Content.**
  1. *Setting and the Preliminary Algorithms.* ‡
     - Policy classes: tabular softmax $\pi_\theta(a\mid s)\propto e^{\theta_{s,a}}$, network softmax, Gaussian
       $\mathrm N(\mu_\theta(s),\varsigma^2I_{d_a})$ ($\varsigma$ is the exploration noise, Part 2.3). The Preliminary Algorithms of FP p. 6
       (B-6) as two-stage procedures: environment learning (estimate $P$, FF Cor 4.29) then navigation
       learning (policy optimization); "on-policy/online" per `def:found:protocols`.
  2. *Score-function gradients and their variance.* ‡
     - `prop:polexp:reinforce` [P]. Under domination hypotheses, $\nabla_\theta\E_{a\sim\pi_\theta}R(a)=\E[R(a)\nabla_\theta\ln\pi_\theta(a)]$;
       $\E[b\nabla\ln\pi_\theta]=0$ for every action-independent $b$; with $g=\nabla\ln\pi_\theta(a)$, the constant
       $b^*=\E[\norm g^2R]/\E[\norm g^2]$ minimizes $\E\norm{(R-b)g}^2$ (hence the trace of the covariance of the estimator). Episodic form via FF
       Thm 10.39. [C: Williams1992, GreensmithBartlettBaxter2004; learned control variates Grathwohl2018].
     - `prop:polexp:gaussvar` [P]. For $\pi=\mathrm N(m,\varsigma^2I_{d_a})$ with mean $m\in\R^{d_a}$: $\E\norm{\nabla_m\ln\pi(a)}^2=d_a/\varsigma^2$; for rewards in
       $[0,R_{\max}]$ the single-step estimator has $\E\norm{\hat g}^2\le R_{\max}^2d_a/\varsigma^2$, with equality order for constant
       reward $c$ ($c^2d_a/\varsigma^2$ while the gradient is $0$); the baseline $b=c$ removes it. High action dimension
       (D2) and small exploration noise inflate the variance linearly in $d_a$ and in $\varsigma^{-2}$. [C:
       Silver2014dpg (deterministic limit)].
  3. *Advantage estimation.* ‡
     - `prop:polexp:gae` [P]. $\hat A_t=\sum_{l\ge0}(\gamma\lambda)^l\delta_{t+l}$, $\delta_t=r_t+\gamma V(s_{t+1})-V(s_t)$. (a) If $V=V^\pi$,
       $\E[\hat A_t\mid s_t,a_t]=A^\pi(s_t,a_t)$ for every $\lambda\in[0,1]$. (b) For general $V$, $e=V-V^\pi$:
       $\E[\hat A_t\mid s_t,a_t]=A^\pi(s_t,a_t)-e(s_t)+\beta_t$, $\abs{\beta_t}\le\gamma(1-\lambda)\norm e_\infty/(1-\gamma\lambda)$; for $\lambda=1$ the bias $-e(s_t)$ is a
       baseline and the policy gradient stays unbiased. [C: Schulman2016gae].
  4. [P] `thm:polexp:npg` with `alg:polexp:npg`: tabular softmax policies, exact advantages, uniform initial
     policy, update $\pi^{(t+1)}(a\mid s)\propto\pi^{(t)}(a\mid s)\exp(\eta A^{(t)}(s,a)/(1-\gamma))$, any
     $\eta>0$ and any $\varrho$: $V^{(T)}(\varrho)\ge V^*(\varrho)-\frac{\ln\abs\Ac}{\eta T}-\frac{1}{(1-\gamma)^2T}$
     [Agarwal2021pg, Theorem 16] (number to check). Proof in full: mirror-descent telescoping with
     $\KL(\pi^*_s\Vert\pi^{(t)}_s)$, the improvement lemma
     $V^{(t+1)}(\varrho)-V^{(t)}(\varrho)\ge\frac{1-\gamma}{\eta}\E_{s\sim\varrho}\ln Z_t(s)\ge0$ for every initial law $\varrho$, and [FF, Thm. 10.38].
     [C] Linear convergence with entropy regularization [Cen2022npg]; $O(1/t)$ for softmax policy gradient
     [Mei2020softmax]; exponential lower bound for softmax policy gradient [Li2023softmax]; approximate NPG
     with function approximation [Agarwal2021pg]; gradient domination for LQR [Fazel2018lqr] (Section 7);
     [FF, Props. 10.41, 10.43] (natural gradient, what clipping guarantees).
  5. *Natural policy gradient.* ‡
     - `prop:polexp:product` [P]. Joint actions $a=(a_v)_{v\le n}$ of $n$ nodes, common reward. (a) For product policies
       $\pi=\prod_v\pi_{\theta_v}$, $\nabla_{\theta_v}\ln\pi(a\mid s)=\nabla_{\theta_v}\ln\pi_{\theta_v}(a_v\mid s)$: decentralized actors with a
       centralized critic. (b) For the centralized joint softmax, $\ln\abs\Ac=\sum_v\ln\abs{\Ac_v}$: the iteration bound of
       `thm:polexp:npg` grows linearly in $n$ while the parameter count $\abs\Sp\prod_v\abs{\Ac_v}$ grows exponentially.
       (c) With full state observation, a deterministic optimal joint policy exists and is a product of
       per-node deterministic policies (FF Thm 4.3): restricting to products loses no optimality. (d) But
       product parametrizations create spurious local maxima: for the identical-interest game with payoff
       $\left(\begin{smallmatrix}2&0\\0&1\end{smallmatrix}\right)$, $J(p,q)=2pq+(1-p)(1-q)$, the region $\{p,q<1/3\}$ is invariant under the
       softmax gradient flow, which converges there to the strict local maximum $J=1<2$. Partial observation:
       [C: Bernstein2002complexity].
  6. *Trust regions and PPO.* ‡
     - The trust-region bound is FF Prop 10.43(b) (cited, not re-proved) [C: Schulman2015trpo, Schulman2017].
     - Algorithm `alg:polexp:ppo` "Clipped surrogate optimization"; followed by "No guarantee is known" and the
       citations above (rule H14(c)).
  7. [R] `rem:polexp:ppo`, "Precision of \cite[p.~13]{FP}" (B-10(g)): on-policy learning is a design choice;
      PPO has no general monotone-improvement theorem ([FF, Prop. 10.43] states what clipping guarantees;
      two-timescale convergence under assumptions [Holzleitner2020]; landscape G.11); SARSA(0) and V(0) with
      linear features converge to a bounded region, within which the weights may oscillate, and cannot
      diverge [Gordon2000]; variants of $Q$-learning with linear function approximation converge with
      probability one under conditions on the behaviour policy [Melo2008]; for SARSA($\lambda$), $\lambda>0$,
      and for neural SARSA no convergence theorem is claimed (G.13); Monte Carlo with exploring starts: see
      `rem:polexp:mces`.
  8. *Actor–critic and temporal differences.* ‡
     - `thm:polexp:td` [P, analytic part]. Finite ergodic chain under $\pi$, invariant law $\varpi$ of $P_\pi$, $D=\mathrm{diag}(\varpi)>0$, features $\Phi$ of
       full column rank, $\Pi$ the $D$-orthogonal projection. (a) $\norm{P_\pi V}_D\le\norm V_D$. (b) $\Bell^{(\lambda)}$ is a contraction
       in $\norm\cdot_D$ with modulus $\kappa=\gamma(1-\lambda)/(1-\gamma\lambda)$. (c) $\Pi\Bell^{(\lambda)}$ has a unique fixed point $\Phi\theta^*$ and
       $\norm{\Phi\theta^*-V^\pi}_D\le\norm{\Pi V^\pi-V^\pi}_D/\sqrt{1-\kappa^2}\le\frac{1-\gamma\lambda}{1-\gamma}\norm{\Pi V^\pi-V^\pi}_D$. (d) The mean update matrix $A$
       satisfies $x^\top Ax\le(\kappa-1)\norm{\Phi x}_D^2<0$. Almost-sure convergence of TD($\lambda$) [C: TsitsiklisVanRoy1997];
       finite-time bounds [C: BhandariRussoSingal2021]; [C: Sutton1988, SinghSutton1996; emphatic TD
       SuttonMahmoodWhite2016, cited with its hypotheses].
     - Algorithm `alg:polexp:td` "TD($\lambda$) with linear features"; guarantee `thm:polexp:td` and the citation.
     - Actor–critic: two time scales [C: Borkar1997, Borkar2008, KondaTsitsiklis2003, Bhatnagar2009];
       compatible features FF Prop 10.41(a).
     - SARSA: convergence of tabular SARSA(0) under GLIE [C: Singh2000]; with linear features, see
       `rem:polexp:ppo` [Gordon2000]; for SARSA($\lambda$), $\lambda>0$, with function approximation and for
       neural SARSA no convergence theorem is claimed (G.13) [C: RummeryNiranjan1994 (origin, [M])]. Linear–quadratic
       control: global convergence of policy gradient [C: Fazel2018lqr].
  9. *Monte Carlo exploring starts.* ‡
     - [R] `rem:polexp:mces` (status of the question; a remark, not a Problem). Algorithm (MCES): in a finite
       episodic MDP, each episode starts at a pair $(s,a)$ drawn from a law with full support and then follows
       the current greedy policy; return averages $\hat Q$; greedy improvement with a fixed tie-breaking order.
       What is known, each case with its hypotheses: [SuttonBarto2018, Section 5.3] describes the convergence
       of MCES as open; [BertsekasTsitsiklis1996] give a counterexample showing that a variant need not
       converge (as reported in [Wang2020mces]; the writer reads the example and states the variant it
       concerns); [Tsitsiklis2002]: convergence when the $Q$-estimates of all state-action pairs are updated at
       the same rate and the discount factor is $<1$; [Wang2020mces]: almost sure convergence of the original
       MCES of Sutton and Barto for optimal-policy-feed-forward MDPs (no state is revisited within an episode
       under an optimal policy); [Liu2021mces]: the undiscounted (stochastic-shortest-path) case, under the
       hypotheses stated there, which the writer reads and states. A Problem environment may be used only for
       a version that the writer has confirmed to be covered by none of these results; otherwise no open
       question is stated beyond "the general case is described as open in [SuttonBarto2018]". FP's
       "Environment Learning: Exploring Starts" (A6.05, A6.09, A6.17, A6.20) rests on this question when used
       for control.
  10. [R] Coordination: `rem:polexp:ppo` is the single remark on PPO and SARSA, and `rem:polexp:mces` the
     single remark on Monte Carlo with exploring starts; the citations on these topics in the blocks on trust
     regions and temporal differences are collected there. Also
     cited in the block on temporal differences: neural TD in the kernel regime [Cai2024neural] and target
     networks [Zhang2021targetnetwork], with their regime hypotheses (G.7).
  11. *Lenses as arms.* ‡
     A static world with $K$ lenses and rewards $\rho(\lambda,o)\in[0,1]$ is a
     $K$-armed bandit whose arms are lenses (FF Def 11.10 with one state); regret $\mathrm{Reg}(T)$, Bayesian regret
     $\mathrm{BReg}(T)$, pseudo-regret; FP's exploration statements (A2.10, A4.08) placed in this frame. Correction
     of A7.11 (B-10(d)): FF Prop 4.17–Cor 4.19 (cited) and the valid certificate FF Thm 4.24.
  12. *Optimism.* ‡
     - `thm:polexp:ucb` [P]. Horizon $T$ (Part 2.3: $n$ is the node count); $N_i(t)$ is the number of pulls of arm
       $i$ up to time $t$. UCB1 with index $\hat\mu_i+\sqrt{2\ln t/N_i(t-1)}$, rewards in $[0,1]$:
       $\E N_i(T)\le\frac{8\ln T}{\Delta_i^2}+1+\frac{\pi^2}3$ for every suboptimal arm, hence
       $\E\mathrm{Reg}(T)\le\sum_{i:\Delta_i>0}\frac{8\ln T}{\Delta_i}+(1+\frac{\pi^2}3)\sum_j\Delta_j$. Proof: Hoeffding and the
       standard decomposition. [C: Auer2002finite (Theorem 1); LaiRobbins1985 (asymptotic lower bound);
       adversarial bandits Auer2002nonstochastic].
     - Algorithm `alg:polexp:ucb`; guarantee `thm:polexp:ucb`. Worked example: $K=2$, $\Delta=0.1$, $T=10^4$.
  13. *Lower bounds.* ‡
     - `lem:polexp:changemeasure` [P]. For bandit instances $\nu,\nu'$ and any policy:
       $\KL(\Prob_\nu\Vert\Prob_{\nu'})=\sum_i\E_\nu[N_i(T)]\KL(\nu_i\Vert\nu'_i)$ for the laws of the first $T$ rounds (divergence
       decomposition), and for every event $E$,
       $\Prob_\nu(E)+\Prob_{\nu'}(E^c)\ge\frac12e^{-\KL(\Prob_\nu\Vert\Prob_{\nu'})}$ [C: Bretagnolle1979].
     - Minimax lower bound $\frac1{27}\sqrt{(K-1)T}$ for $T\ge K-1$, Gaussian bandits [C: LattimoreSzepesvari2020, Theorem 15.2],
       derived in a sketch from the lemma [S].
  14. *Posterior sampling and the information ratio.* ‡
     - `thm:polexp:inforatio` [P]. If the information ratio satisfies $\IR_t=\Delta_t^2/I_t\le\bar\IR$ a.s. (written $\Gamma_t$ in
       [RussoVanRoy2016]; Table 2.5), with $\Delta_t$ the conditional expected regret and $I_t=I_t(A^*;(A_t,Y_t))$, then
       $\mathrm{BReg}(T)\le\sqrt{\bar\IR\,T\,I(A^*;H_T)}\le\sqrt{\bar\IR H(A^*)T}$
       (Cauchy–Schwarz and the chain rule). [C: RussoVanRoy2016 ([M] for the number)].
     - `prop:polexp:tsratio` [P]. Thompson sampling with rewards a $[0,1]$-valued function of the observation:
       $\IR_t\le K/2$ (Pinsker: $I(A^*;Y_a)\ge\sum_{a^*}\Prob(A^*=a^*)\,2(\E[R_a\mid A^*=a^*]-\E R_a)^2$, and Cauchy–Schwarz); hence
       $\mathrm{BReg}(T)\le\sqrt{\frac12KT\ln K}$. [C: Thompson1933, AgrawalGoyal2012, AgrawalGoyal2017 (frequentist bounds),
       Kaufmann2012ts, RussoVanRoy2014; information-directed sampling RussoVanRoy2018].
     - Algorithm `alg:polexp:ts`; guarantee `prop:polexp:tsratio`.
  15. *Many nodes.* ‡
     - `prop:polexp:semibandit` [P]. $n$ nodes with independent priors, one lens $\lambda_v\in\Lambda^{(v)}$ per node per step,
       additive reward $\sum_v\rho_v$ with $\rho_v\in[0,c_v]$, $\sum_vc_v\le1$, observed per node (semi-bandit feedback). The
       posterior factorizes, joint Thompson sampling is per-node Thompson sampling, and
       $\mathrm{BReg}(T)\le\sum_vc_v\sqrt{\frac12K_vT\ln K_v}\le\sqrt{\frac12\bar KT\ln\bar K}$, $\bar K=\max_vK_v$ (per-node information ratio
       $\le c_v^2K_v/2$), against $\sqrt{\frac12\abs\Ac T\ln\abs\Ac}$ for the product arm set $\abs\Ac=\prod_vK_v$ treated as one bandit.
       Random count $n\sim\pi_{\mathsf n}$ (R3): the bound holds conditionally on $n$. Growing node sets (R4): node $v$ present
       from time $\tau_v$ contributes $c_v\sqrt{\frac12K_v(T-\tau_v)_+\ln K_v}$; no knowledge of future nodes is used.
     - Algorithm `alg:polexp:nodets` "Per-node posterior sampling"; guarantee `prop:polexp:semibandit`.
  16. *Planning from a generative model.* ‡
     - `thm:polexp:generative` [P]. Finite MDP, $N$ samples of $s'\sim P(\cdot\mid s,a)$ for every pair, empirical $\hat P$, $\hat Q^*$ its
       optimal $Q$-function. (a) $\gamma(I-\gamma\hat P^{\pi^*})^{-1}(P-\hat P)V^*\ge Q^*-\hat Q^*\ge\gamma(I-\gamma\hat P^{\hat\pi^*})^{-1}(P-\hat P)V^*$ entrywise,
       where $\hat P^\pi$ is the state–action kernel of $\hat P$ followed by $\pi$. (b) Since $V^*$ is fixed, Hoeffding and a union
       bound give, with probability $\ge1-\delta$, $\norm{\hat Q^*-Q^*}_\infty\le\frac\gamma{(1-\gamma)^2}\sqrt{\ln(2\abs\Sp\abs\Ac/\delta)/(2N)}$ — no
       factor $\abs\Sp$ per pair, unlike FF Cor 4.29. (c) The greedy policy of $\hat Q^*$ is
       $\frac{2\gamma}{(1-\gamma)^3}\sqrt{\ln(2\abs\Sp\abs\Ac/\delta)/(2N)}$-optimal (greedy with respect to an $\varepsilon$-accurate $Q$ loses at most
       $2\varepsilon/(1-\gamma)$). Minimax-optimal dependence $(1-\gamma)^{-3}$ for the total sample size [C: Azar2013minimax,
       AgarwalKakadeYang2020, Li2024breaking (logarithmic factors not quoted)]; $Q$-learning [C: Li2024qlearning,
       EvenDarMansour2001].
     - Algorithm `alg:polexp:plugin` "Plug-in planning"; guarantee `thm:polexp:generative`.
  17. *Online exploration in MDPs and with function approximation.* ‡
     Cited, with hypotheses:
     PAC-MDP [C: KearnsSingh2002, BrafmanTennenholtz2001, LattimoreHutter2014, Dann2017]; regret [C: Jaksch2010
     (upper bound with diameter, lower bound of order $\sqrt{D\abs\Sp\abs\Ac T}$), Azar2017regret, Jin2018qlearning,
     Domingues2021 (lower bounds), Osband2013psrl (posterior sampling)]; linear and low-rank structure [C:
     Jin2023linear, Zhou2021mixture, He2023linear]; general function classes [C: RussoVanRoy2013 (eluder
     dimension), Jiang2017bellman, Jin2021bellmaneluder, Foster2021dec, FosterGolowichHan2023]; lower bounds
     for linear realizability [C: Weisz2021, Du2020representation, Wang2021lowerbound]. Metric lens sets:
     [C: KleinbergSlivkinsUpfal2019]; adaptive versus grid search FF Prop 10.20. Best-arm identification [C:
     Kaufmann2016 ([M]: journal, volume 17 and year only)]; Bayesian discounted index [C: Gittins1979].
  18. [C] Exploration: lower bound $\Omega(\sqrt{D\abs\Sp\abs\Ac T})$ and UCRL2 [Jaksch2010]; Q-learning with
      UCB [Jin2018qlearning]; minimax episodic regret [Azar2017regret]; lower bounds [Domingues2021];
      generative model [Azar2013minimax; Li2024breaking]; R-max, E$^3$ [BrafmanTennenholtz2001;
      KearnsSingh2002]; asymptotic convergence of Q-learning [WatkinsDayan1992; JaakkolaJordanSingh1994;
      Tsitsiklis1994]; deep Q-networks [Mnih2015human; Fan2020] as reported.
  19. *Completion of exploration.* ‡
     - `prop:polexp:commit` [P, via FF Thm 11.35]. Static world, completion time $\tau$ with $\sup_\lambda\mathrm{IG}_\tau(\lambda)\le\eta$: the
       lens that is greedy for $\xi_\tau$ has per-step regret $\le\sqrt{2\eta/w_\tau(\mu)}$ thereafter. Since $1/w_t(\mu)$ is a nonnegative
       $\Prob_\mu$-supermartingale with mean $\le1/w(\mu)$, Ville's maximal inequality (proved by optional stopping) gives
       $\Prob_\mu(\inf_tw_t(\mu)\le\delta w(\mu))\le\delta$, hence per-step regret $\le\sqrt{2\eta/(\delta w(\mu))}$ with probability
       $\ge1-\delta$. This is the valid form of FP's "completion" criterion (A7.11, A8.28).
- **Examples.** Natural policy gradient on a two-state, two-action MDP with the iterates computed; the
  identical-interest $2\times2$ game of `prop:polexp:product`(d) with its invariant region; Baird's
  counterexample is in Section 5 (`prop:walk:divergence`); UCB and Thompson sampling on three lenses with
  Bernoulli rewards; the circularity criterion of \cite[p.~7]{FP} against the cover time (cited from
  \cite[Theorem~4.24]{FF}).
- **Algorithms.** `alg:polexp:npg` (guarantee `thm:polexp:npg`), `alg:polexp:ppo` (no guarantee is known;
  `rem:polexp:ppo`), `alg:polexp:td` (guarantee `thm:polexp:td`), `alg:polexp:ucb` (guarantee
  `thm:polexp:ucb`), `alg:polexp:ts` (guarantee `thm:polexp:inforatio` with `prop:polexp:tsratio`),
  `alg:polexp:nodets` (guarantee `prop:polexp:semibandit`), `alg:polexp:plugin` (guarantee
  `thm:polexp:generative`).
- **Corrections and precisions.** Precision of \cite[p.~4]{FP} (A4.05; B-2): PPO and SARSA($\lambda$) are both on-policy and
  online, which is correct; on-policy/off-policy and online/offline are distinguished by
  `def:found:protocols`. Precision of \cite[p.~7]{FP} (A7.09; B-10(c)): DQN learns $Q_\theta$ and acts greedily; a
  parametrized $\pi_\theta$ is learned by policy gradients. Correction to \cite[p.~13]{FP} (A13.14; B-10(g)):
  immediate exploration does not dictate on-policy learning; off-policy methods explore online with a
  behaviour policy. Precision of \cite[p.~4]{FP} (A4.06): offline learning fails without coverage,
  whatever the time (\cite[Proposition~10.45]{FF}). Correction to \cite[p.~7]{FP} (A7.11; B-10(d)): a detected
  circularity is not a certificate of completed exploration (\cite[Remark~4.20]{FF}, cited, not redone).
  Precision of \cite[p.~15]{FP} (A15.08; B-31(f)): the movement-observation trade-off is
  \cite[Proposition~4.47]{FF}; in the bandit frame it is a constrained problem (`thm:walk:cmdp`).
- **Node count and dimension.** (R1) `prop:polexp:product` and `prop:polexp:semibandit` with explicit $n$; (R2) $\ln\abs\Ac=\sum_v\ln\abs{\Ac_v}$
  in `thm:polexp:npg`; (R3)/(R4) node arrivals as new arms with the anytime bounds of `thm:polexp:ucb`; (R5)
  countable lens sets through the information-ratio bound, which depends on $H(w)$ and not on the number of
  lenses when $\bar\IR$ is bounded (linear lenses); (D1) $\abs\Sp\abs\Ac$ in `thm:polexp:generative`; (D2) the
  Gaussian-policy variance in the action dimension $d_a$ (`prop:polexp:gaussvar`) and linear dimension $\Fdim$
  in the cited bounds; (D3) TD with features of a state in any Hilbert space (`thm:polexp:td` has no
  $\abs\Sp$ in its constants).
- **Deep-RL mixes.** Neural actor-critic and PPO as reported; soft actor-critic through `thm:walk:soft`; posterior
  sampling with neural posteriors (ensembles, randomized prior functions [Osband2018prior, Osband2016rlsvi,
  Osband2019deep]); exploration bonuses as reported (G.20).
- **OAGSI contribution.** Lens-selection policies are policies over $\Lambda$; `thm:polexp:npg` with $\ln\abs\Lambda$ is the rate of the
  exploitation part of a lens-selection agent with a known model. `thm:polexp:inforatio` and
  `prop:polexp:tsratio` are the engines of `thm:omni:ts`, `thm:omni:tsrate` and `cor:omni:ids` (Routes B and
  C); `prop:polexp:commit` turns the information-gain threshold of \cite[Proposition~11.50]{FF} into a regret
  guarantee; `lem:polexp:changemeasure` and `thm:polexp:minimax` give frequentist lower bounds of order
  $\sqrt{(K-1)T}$ for Gaussian lenses; whether the Bayesian bounds of Routes B and C are of minimax order is
  `prob:omni:minimax`.
- **Page plan.** opening paragraphs 1.5; item 1: 0; item 2: 2.5; item 3: 1.5; item 4: 1.5; item 5: 1.5; item 6: 0.5; item 7: 0.5; item 8: 2.5; item 9: 0.5; item 10: 0; item 11: 0; item 12: 1.5; item 13: 1.5; item 14: 3; item 15: 1.5; item 16: 2; item 17: 1; item 18: 0.5; item 19: 1; closing paragraphs 1.5; total 26.
- **Keys (core).** Williams1992 GreensmithBartlettBaxter2004 Grathwohl2018 Silver2014dpg Schulman2016gae Agarwal2021pg Cen2022npg Mei2020softmax Li2023softmax Fazel2018lqr Bernstein2002complexity Schulman2015trpo Schulman2017 Holzleitner2020 Gordon2000 Melo2008 Tsitsiklis2002 Wang2020mces Liu2021mces TsitsiklisVanRoy1997 BhandariRussoSingal2021 Sutton1988 SuttonMahmoodWhite2016 Borkar1997 Borkar2008 KondaTsitsiklis2003 Singh2000 RummeryNiranjan1994 SuttonBarto2018 Cai2024neural Zhang2021targetnetwork Auer2002finite LaiRobbins1985 Auer2002nonstochastic Bretagnolle1979 LattimoreSzepesvari2020 RussoVanRoy2016 Thompson1933 AgrawalGoyal2017 RussoVanRoy2014 RussoVanRoy2018 Azar2013minimax Li2024breaking Li2024qlearning EvenDarMansour2001 KearnsSingh2002 BrafmanTennenholtz2001 Jaksch2010 Azar2017regret Jin2018qlearning Domingues2021 Osband2013psrl Jin2023linear Zhou2021mixture RussoVanRoy2013 Jiang2017bellman Jin2021bellmaneluder Foster2021dec FosterGolowichHan2023 Weisz2021 Du2020representation Wang2021lowerbound KleinbergSlivkinsUpfal2019 Kaufmann2016 Gittins1979 WatkinsDayan1992 JaakkolaJordanSingh1994 Tsitsiklis1994 Mnih2015human Fan2020 Osband2016rlsvi Osband2019deep BertsekasTsitsiklis1996
- **Keys (optional).** SinghSutton1996 Bhatnagar2009 AgrawalGoyal2012 Kaufmann2012ts AgarwalKakadeYang2020 LattimoreHutter2014 Dann2017 He2023linear Osband2018prior

### 5.7 Section 7: `s07_flow.tex` (budget 18 pages)

- **Heading.** `\PartTitle{DYNAMICS OF THE OBSERVER}{RESIDUAL NETWORKS, NEURAL DIFFERENTIAL EQUATIONS AND CONTINUOUS-TIME CONTROL}\label{sec:flow}`
- **[FP] passages.** p. 1 (D.20, the DSMV and its state, B-1); p. 8 (B-9, the time interval "4 seconds to 4
  days"); pp. 10-12 (B-11 to B-19: Items One-Four, Jordan blocks and their exponentials); [FP, refs. 24, 30,
  35-37] (linear continuous-time recurrent networks, flow control by deep RL, physics-guided networks,
  vision-restricted path planning).
- **Passages of Table 5.0.** Row `flow` (27 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 5.1, 5.20, 5.24, 5.32, 5.38, 5.41, 5.43, Theorems 5.4, 5.25, 5.31, 5.33, 5.35,
  5.42, 5.45-5.47, Propositions 5.8, 5.10, 5.12, 5.14, 5.17, 5.18, 5.21, 5.22, 5.26, 5.28-5.30, 5.34, 5.44,
  Assumption 5.40, Remarks 4.8, 5.9, 5.11, 5.13, 5.15, 5.19, 5.37, Theorem 7.34.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 1.16, 3.35, 3.37, 3.38, 3.39, 4.8, 4.31, 5.4, 5.20, 5.33, 5.42.
- **Content.**
  1. [D] Neural ODE $\dot x=f_\theta(x,t)$ on $[0,1]$; residual network $x_{k+1}=x_k+hf_\theta(x_k,kh)$,
     $h=1/m$ [He2016resnet; E2017; Chen2018neuralode].
  2. [P] `prop:flow:resnetode`: if $f$ is $L$-Lipschitz in $x$, $L_t$-Lipschitz in $t$ and bounded by $M$,
     then $\norm{x_m-\varphi_1(x_0)}\le\frac h2(L_t+LM)\frac{e^L-1}L$; consequences for the convergence of
     outputs and of Lipschitz training losses as $m\to\infty$. Existence and uniqueness of the flow
     [FF, Thm. 5.33] cited.
  3. [P] `prop:flow:homeo`: the time-one map of a globally Lipschitz field is a homeomorphism of $\R^d$; in
     $d=1$ it is increasing, so no neural ODE on $\R$ maps $-1\mapsto1$ and $1\mapsto-1$; the reflection is the
     restriction to $\R\times\{0\}$ of the time-one map of $\dot z=\pi Jz$ on $\R^2$, $J$ the rotation
     generator (augmentation) [Dupont2019].
  4. [P] `prop:flow:adjoint`: for $f$ of class $C^1$ in $(x,\theta)$ with bounded derivatives and $\Phi$ of
     class $C^1$, $\frac{\dd}{\dd\theta}\Phi(x(1))=\int_0^1a(t)^\top\partial_\theta f(x(t),\theta,t)\,\dd t$ with
     $\dot a=-(\partial_xf)^\top a$, $a(1)=\nabla\Phi(x(1))$ [Chen2018neuralode; Sontag1998control].
  5. [P] `prop:flow:cnf`: for $f$ of class $C^1$ with bounded derivative and a $C^1$ initial density,
     $\frac{\dd}{\dd t}\ln p_t(x(t))=-\operatorname{div}_xf(x(t),t)$ along trajectories
     [Chen2018neuralode; Grathwohl2018].
  6. [P] `prop:flow:collapse` (FF4's reading of B-9 for deep Q-learning). Hypotheses: $\Xc$ a Banach space
     (any dimension), $\Ac$ arbitrary, $f\colon\Xc\times\Ac\to\Xc$ with $\norm{f(x,a)-f(y,a)}\le L_f\norm{x-y}$
     and $\norm f\le F_{\max}$, reward $r$ with $\abs r\le R_{\max}$ and $\abs{r(x,a)-r(y,a)}\le L_r\norm{x-y}$,
     time step $\Delta t>0$, discrete dynamics $x_{k+1}=x_k+\Delta t\,f(x_k,a_k)$, reward $r\Delta t$ per step,
     discount $\gamma_{\Delta t}=e^{-\rho\Delta t}$ with $\rho>L_f$. Conclusions: (a) $V_{\Delta t}$ is
     Lipschitz with constant $L_V\le L_r(1+(\rho-L_f)\Delta t)/(\rho-L_f)$; (b) for all $x,a,a'$,
     $\abs{Q_{\Delta t}(x,a)-Q_{\Delta t}(x,a')}\le\Delta t\,(2R_{\max}+2F_{\max}L_V)$, whereas
     $\sup\abs{Q_{\Delta t}}\le R_{\max}\Delta t/(1-e^{-\rho\Delta t})\to R_{\max}/\rho$; (c) by
     `prop:found:qgreedy`, accuracy $\varepsilon\le\eta(1-e^{-\rho\Delta t})/2$ of an approximate Q-function
     suffices for value loss $\eta$, an accuracy proportional to $\Delta t$. [P] `ex:flow:collapse`:
     $\Xc=\R$, $\Ac=\{-1,1\}$, $f(x,a)=a$, $r(x,a)=-\min\{\abs x,1\}$; the perturbation
     $\hat Q(x,a)=Q_{\Delta t}(x,-a)$ has $\norm{\hat Q-Q_{\Delta t}}_\infty=O(\Delta t)$, and its greedy policy
     started at $0$ has value $-(1-e^{-\rho})/\rho^2+O(\Delta t)$ against $O(\Delta t)$ for the optimal one.
     Reading: for FP's ratio $86\,400$ between the largest and the smallest interval (B-9), the admissible
     approximation error of a Q-network shrinks by the same factor; FF's remark on $\gamma_{\Delta t}$
     ([FF, Rem. 4.8]) is cited. Attribution: advantage updating [Baird1994]; [Tallec2019];
     continuous-time RL [Doya2000; Munos2006; Wang2020exploratory] [C].
  7. *Continuous time, synchronization and irregular sampling.* ‡
     - `prop:flow:irregular` [P]. For $\dot z=Az+Bu$ with $u$ constant on $[t_k,t_{k+1})$ and $A$ invertible:
       $z(t_{k+1})=e^{A\Delta_k}z(t_k)+A^{-1}(e^{A\Delta_k}-I)Bu_k$; the discount over an interval is
       $\gamma_\Delta=e^{-\rho\Delta}$. Precision of [FP, p. 8] ("4 seconds to 4 days", ratio $86\,400$; B-9, FF Rem 4.8).
     - Synchronization of indices ([FP, p. 8], A8.16–A8.26): a multi-rate record is a marked point process of
       (node, time, value); Definition `def:flow:sync` of a synchronized record as FF Def 1.16(iv); a known
       delay is a shift of the time index (formal remark).
  8. [C] The limit $\Delta t\to0$: $V_{\Delta t}\to V$, the viscosity solution of the Hamilton-Jacobi-Bellman
     equation [FF, Thms. 5.42, 5.45] ([CrandallLions1983; FlemingSoner2006; BarlesSouganidis1991]).
  9. [C] Policy gradient for the linear-quadratic regulator converges globally [Fazel2018lqr]; Items One-Four
     of [FP] as linear recurrent networks [FF, Def. 5.20, Props. 5.21, 5.22]; approximation and optimization
     of linear continuous-time recurrent networks in terms of the memory of the target [Li2022approximation]
     (FP ref. 24); physics-guided networks [Robinson2022], flow control by deep RL [Novati2020thesis],
     vision-restricted path planning [SansMuntadas2016; SansMuntadas2019], the DSMV [Chen2024deepsea], and
     the tokamak controller [Degrave2022tokamak], as reported.
  10. Recurrent encoders: [FF, Def. 3.35, Props. 3.37-3.39, 5.22] cited; [C] Turing completeness of rational
     recurrent networks [SiegelmannSontag1995]; long-term dependencies [BengioSimardFrasconi1994;
     HochreiterSchmidhuber1997]; real-time recurrent learning [Williams1989learning; Irie2024rtrl;
     Javed2023]; back-propagation through time [BirdPolivoda2021].
  11. *Recurrent networks and causal operators.* ‡
     - `def:flow:rnn` (Definition). $z_t=F_\theta(z_{t-1},x_t)$, $y_t=G_\theta(z_t)$; linear RNN $z_t=Az_{t-1}+Bx_t$.
     - `def:flow:fading` (Definition). $U\subset\R^q$ compact; $U^{\Z_{\le0}}$ with
       $d_w(x,x')=\sup_kw_k\abs{x_{-k}-x'_{-k}}$, $w_0=1$, $w_k\downarrow0$ (compact metric, product topology);
       a fading-memory functional is a $d_w$-continuous $\Phi$; causal time-invariant operators.
     - `thm:flow:fading` [P]. For every fading-memory $\Phi$ and $\varepsilon>0$ there are $h\in\N$ and a ReLU network
       $\mathcal N:U^{h+1}\to\R$ such that $\sup_x\abs{\Phi(x)-\mathcal N(x_0,\dots,x_{-h})}<\varepsilon$; hence the
       delay-line linear RNN $z_t=(x_t,\dots,x_{t-h})$ with readout $\mathcal N$ approximates the induced
       operator uniformly. Proof: uniform continuity, $w_{h+1}\operatorname{diam}U<\eta$, padding with a fixed
       $u^*$, `thm:cross:universal`. [C: BoydChua1985, GrigoryevaOrtega2018]; FF Prop 3.38.
     - `prop:flow:finitestate` [P]. An RNN whose state set is finite (finite precision) is a finite automaton; it
       cannot recognize $\{0^k1^k:k\ge1\}$ (pumping argument). [C: SiegelmannSontag1994, SiegelmannSontag1995]
       (rational weights, unbounded precision: Turing complete); [C: PerezMarinkovicBarcelo2019,
       PerezBarceloMarinkovic2021] (transformers, arbitrary precision).
     - Linear recurrences and the matrices of [FP, pp. 10–12]: $z_t=A^tz_0$, Jordan blocks, $e^{tA}$ (FF Thm 5.4,
       Prop 5.17, FF Section 5's corrections cited): memory decays like $\mathrm{spr}(A)^t$ (spectral radius, written $\mathrm{spr}$ because $\rho$ is the discount rate of this section) up to the polynomial factor
       of the largest Jordan block (statement with proof from the Jordan form, [P]); [C: Li2022approximation]
       (FP ref. 24: approximation by linear continuous-time RNNs and the "curse of memory").
       [C: BengioSimardFrasconi1994, HochreiterSchmidhuber1997].
  12. *Learning recurrent models online.* ‡
     - `prop:flow:rtrl` [P]. With $J_t=\partial z_t/\partial\theta$: $J_t=\partial_zF\,J_{t-1}+\partial_\theta F$ gives the exact
       gradient of the loss at time $t$ online; for a dense RNN with $q$ units, $p\asymp q^2$, the cost is $O(q^4)$
       per step and memory $O(q^3)$, against $O(q^2)$ per step and $O(Tq)$ memory for BPTT over $T$ steps
       (FF Prop 3.39); if $\norm{\partial_zF}\le\vartheta<1$ and $\norm{\partial_\theta F}\le G$, truncating the sensitivity
       after $k$ steps changes $J_t$ by at most $G\vartheta^k/(1-\vartheta)$. [C: Williams1989learning (FP ref. 44; FF's key),
       Irie2024rtrl (FP ref. 18), Javed2023 (FP ref. 19, [M])].
     - Algorithm `alg:flow:rtrl`; guarantee `prop:flow:rtrl`.
  13. *Memory for partial observation.* ‡
     - `prop:flow:approxbelief` [P]. Finite POMDP, $\abs r\le R$: $V^*$ and $Q^*(\cdot,a)$ are $(R/(1-\gamma))$-Lipschitz on
       beliefs in $\norm\cdot_1$; if a policy acts greedily w.r.t. $Q^*(\hat b_t,\cdot)$ with $\norm{\hat b_t-b_t}_1\le\varepsilon$
       for all $t$, its value is within $2R\varepsilon/(1-\gamma)^2$ of $V^*$. (Values of policies are linear in $b$;
       oscillation bound; performance difference in the belief MDP of FF Prop 4.31.)
     - Remark: the hypothesis "for all $t$" is explicit; error accumulation of approximate filters is not claimed
       to be controlled. FF Prop 3.37. [C: Kaelbling1998, Krishnamurthy2016].
- **Examples.** The Euler error for $f(x)=-x$ computed exactly; the rotation that reflects $\R$; the
  numbers of B-9 ($4\,\mathrm d=345\,600\,\mathrm s$, $\gamma_{\Delta t}=e^{-\rho\Delta t}$) inserted into
  `prop:flow:collapse`.
- **Algorithms.** `alg:flow:adjoint` (discretize, then differentiate): guarantee, the output is the exact
  gradient of the discretized loss (`prop:found:autodiff`). `alg:flow:advantage` (learn $V$ and the scaled
  advantage $(Q-V)/\Delta t$): guarantee, by `prop:flow:collapse`(b) the target is bounded uniformly in
  $\Delta t$ by $2R_{\max}+2F_{\max}L_V$, and the greedy policy is unchanged by the scaling.
- **Corrections and precisions.** The corrections of [FF, Rems. 5.9, 5.11, 5.13, 5.15, 5.19, 5.37] on Items
  One-Four are cited, not repeated. "Precision of \cite[p.~8]{FP}" (B-9): the interval is a modelling choice
  whose effect on learning is `prop:flow:collapse`.
- **Node count and dimension.** (R1) [C] Kronecker sums for $n$ independent nodes [FF, Prop. 5.30] and the
  cutoff in the number of data-nodes [FF, Thm. 5.31]; (R2) [R] uniformity of `prop:flow:collapse` in $n$
  (the bound does not involve $n$); (R5)(b) [C] $n$ coupled neural ODEs with mean-field interaction converge
  at rate $1/n$ in mean square [FF, Thm. 7.34] (forward pointer to Section 9); (R5)(c) [C] the continuum of
  nodes [FF, Prop. 5.28]; (D1)-(D3) [P] `prop:flow:collapse` and `prop:flow:resnetode` hold in Banach
  spaces, dimension-free; (D2) [C] deep BSDE and full-history recursive schemes that overcome the curse for
  certain PDEs [Han2018; Hutzenthaler2020; Grohs2023]; physics-informed networks [Raissi2019].
- **Deep-RL mixes.** `prop:flow:collapse` and `alg:flow:advantage`; neural ODE world models for the walker.
- **OAGSI contribution.** The time scale of observation enters the information budget per unit time:
  observing at step $\Delta t$ with a lens of capacity $C_{\mathrm{cap}}$ per observation gives at most
  $C_{\mathrm{cap}}/\Delta t$ nats per unit time (used in `prop:omni:fano`).
- **Page plan.** opening paragraphs 1.5; item 1: 0; item 2: 1; item 3: 1; item 4: 1; item 5: 1; item 6: 1.5; item 7: 1; item 8: 0.5; item 9: 0.5; item 10: 0.5; item 11: 3.5; item 12: 2; item 13: 1.5; closing paragraphs 1.5; total 18.
- **Keys (core).** He2016resnet E2017 Chen2018neuralode Dupont2019 Grathwohl2018 Sontag1998control Baird1994 Tallec2019 Doya2000 Wang2020exploratory CrandallLions1983 FlemingSoner2006 BarlesSouganidis1991 Fazel2018lqr Li2022approximation Robinson2022 Novati2020thesis SansMuntadas2016 SansMuntadas2019 Chen2024deepsea Degrave2022tokamak Han2018 Hutzenthaler2020 Grohs2023 Raissi2019 SiegelmannSontag1995 BengioSimardFrasconi1994 HochreiterSchmidhuber1997 Williams1989learning Irie2024rtrl Javed2023 BirdPolivoda2021 BoydChua1985 GrigoryevaOrtega2018 SiegelmannSontag1994 PerezMarinkovicBarcelo2019 PerezBarceloMarinkovic2021 Kaelbling1998 Krishnamurthy2016
- **Keys (optional).** HirschSmaleDevaney2013 Moler2003exponential Trefethen2005pseudospectra Munos2006

### 5.8 Section 8: `s08_graph.tex` (budget 15 pages)

- **Heading.** `\PartTitle{THE DL-STARSYSTEM OF ORDER $\boldsymbol n$}{MESSAGE PASSING, ATTENTION, INQUIRY AND CONSENSUS ON THE COMPLETE DIGRAPH}\label{sec:graph}`
- **[FP] passages.** p. 16 (D.25, the DL-StarSystem of order $n$ and Starlink, B-20, A16.01-A16.22; in
  particular A16.12, the example of the four inquiries towards $D_5$ with access to $D_1$ and $D_2$, which are
  the simple paths into $D_5$ from $D_1$ or $D_2$ inside $\{D_1,D_2,D_5\}$, and A16.06 "Having access to all
  that surely knows currently, infer the rest as good as possible."); p. 9 (A9.21 "Everything connected with
  everything is an idea not void").
- **Passages of Table 5.0.** Row `graph` (15 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 6.1, 6.2, 6.7, 6.17, 6.24, 6.29, 6.36, 6.44, Propositions 6.5, 6.6, 6.8, 6.9,
  6.11, 6.15, 6.16, 6.18, 6.19, 6.23, 6.27, 6.30, 6.38, 6.43, 6.46, 6.47, Theorems 6.25, 6.34, 6.37, 6.40,
  6.45, Lemmas 6.21, 6.41, Corollaries 6.31, 6.35, 6.42, Theorem 8.8, Definition 4.9.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 1.16, 4.9, 6.7, 6.15, 6.40, 6.44, 8.8.
- **Content.**
  1. [D] `def:graph:mpnn`: $h^{(l+1)}_v=\psi_l\big(h^{(l)}_v,\sum_{u\ne v}\phi_l(h^{(l)}_v,h^{(l)}_u,e_{uv})\big)$
     on the DL-StarSystem, with interlink features $e_{uv}$ derived from the kernels $K_{uv}$ of
     [FF, Def. 1.16] [Gilmer2017; Scarselli2009gnn; KipfWelling2016gcn].
  2. *Networks on sets, measures and graphs.* ‡
     - `prop:graph:wl` [P]. Message passing $h^{(l+1)}_v=U_l(h^{(l)}_v,\{\!\{h^{(l)}_u:u\in N(v)\}\!\})$ with a
       multiset readout cannot separate graphs with equal 1-WL colour histograms; $C_6$ and $C_3\sqcup C_3$
       (triangle counts 0 and 2) are not separated. [C: Xu2019powerful, Morris2019] (the converse with
       injective aggregators); [C: CaiFurerImmerman1992]; [C: Gilmer2017, KipfWelling2016gcn, Scarselli2009gnn].
     - Example: the brain graph of [FP, p. 2] (A2.01) and BrainGNN [Li2021braingnn]; topological deep learning
       [Hajij2023, Papamarkou2024tdl] described.
  3. [P] `prop:graph:complete`: without interlink features, on $\vec K_n$: (a) every output of a
     message-passing network at $v$ is a function of $x_v$ and of the multiset $\{\!\{x_u:u\in V\}\!\}$;
     (b) colour refinement (1-WL) stabilizes after one round with the partition by initial features;
     (c) [C] conversely, for countable feature spaces every such function has the form
     $\phi\big((1+\epsilon)f(x_v)+\sum_uf(x_u)\big)$ for an injective encoding $f$ and suitable $\epsilon$ [Xu2019powerful]
     (statement numbers to check) and [Zaheer2017], so it is realized by a sum-aggregation network up to
     approximation (multilayer perceptrons approximating $f$ and $\phi$), not exactly by a two-layer network. Reading: the
     complete digraph adds nothing to set networks unless the interlinks carry information.
  4. [P] `cor:graph:transformer`: a transformer on the $n$ node tokens without positional encoding is a
     message-passing network on $\vec K_n$ with attention weights, hence permutation-equivariant
     (`prop:cross:attnequiv`).
  5. [P] `thm:graph:hedge` with `alg:graph:hedge`: inquiry from $u$ to $v$ along simple paths; in round $t$
     the learner chooses a path, an adversary assigns arc losses in $[0,1]$, the path loss is the sum (at most
     $n-1$), full information. For $n\ge3$ ($T_2=1$), exponential weights over the $T_n=\sum_{j=0}^{n-2}\frac{(n-2)!}{j!}=\lfloor e(n-2)!\rfloor$ paths
     ([FF, Prop. 6.15]) with $\eta=\sqrt{8\ln T_n/(T(n-1)^2)}$ have regret at most
     $(n-1)\sqrt{(T/2)\ln T_n}$, and $\ln T_n\le1+(n-2)\ln(n-2)$ for $n\ge3$, so the regret is
     $O(n^{3/2}\sqrt{T\ln n})$ although $T_n$ grows faster than exponentially. Proof in full (Hoeffding's lemma)
     [FreundSchapire1997; CesaBianchiLugosi2006]. [R] computation: follow-the-perturbed-leader with a
     shortest-path oracle [KalaiVempala2005]; bandit and semi-bandit feedback
     [Auer2002nonstochastic; AudibertBubeckLugosi2014] [C].
  6. [P] `lem:graph:consensus` with `alg:graph:gossip`: for a symmetric doubly stochastic $M$ with
     $\lambda=\max\{\abs{\lambda_2},\abs{\lambda_n}\}<1$, $\norm{M^kx-\bar x\mathbf1}_2\le\lambda^k\norm{x-\bar x\mathbf1}_2$;
     on $\vec K_n$ with $M=\frac1n\mathbf1\mathbf1^\top$, consensus in one round. [C] gossip [Boyd2006gossip],
     distributed subgradient methods [NedicOzdaglar2009], decentralized SGD [Koloskova2020].
  7. *Consensus and decentralized optimization.* ‡
     - Example `ex:graph:ring` [P] (instances of `lem:graph:consensus`): complete graph $M=J/n$ ($\lambda=0$, one step);
       ring with weights $1/3$ ($\lambda=(1+2\cos(2\pi/n))/3$ for $n\ge4$, $1-\lambda=\frac43\sin^2(\pi/n)$): $\Theta(n^2\ln(1/\epsilon))$ rounds.
     - Decentralized SGD and gradient tracking cited [C: Boyd2006gossip, NedicOzdaglar2009, Lian2017,
       Koloskova2020]; spectral synchronization of interlinks FF Thm 6.40 (cited).
  8. [P] `prop:graph:hodgereward`: an antisymmetric arc function $r$ on $K_n$, $n\ge3$, is potential-based,
     $r(u,v)=\Phi(v)-\Phi(u)$, iff $r(u,v)+r(v,w)+r(w,u)=0$ for all distinct $u,v,w$; the return of a closed
     walk equals the circulation of the curl component; FP's loss-configuration rewards ([FF, Def. 4.9]) are
     potential-based, so circular inquiries have return zero. The harmonic part vanishes since the clique
     complex of $K_n$ is a simplex ([FF, Def. 6.44, Thm. 6.45]); [Jiang2011; Lim2020] [C];
     shaping [Ng1999]; topological deep learning [Hajij2023; Papamarkou2024tdl] as reported.
  9. [P\*] `prop:graph:jl` (from [FF, Thm. 8.8]): for $n$ query and $n$ key vectors of norm at most $1$ in
     $\R^d$, a Gaussian projection $F$ to $\R^k$ with $k$ as in [FF, Thm. 8.8] for the $2n+1$ points
     $\{q_u\}\cup\{k_v\}\cup\{0\}$ and distortion $\varepsilon/3$ preserves all $n^2$ attention scores within $\varepsilon$ with
     probability at least $1-\delta$, by polarization, $\ip qk=\frac12(\norm q^2+\norm k^2-\norm{q-k}^2)$, and
     $\norm q^2+\norm k^2+\norm{q-k}^2\le6$; $k$ depends on $n$ logarithmically and not on $d$
     [JohnsonLindenstrauss1984; DasguptaGupta2003].
  10. [C] Inquiry ([FF, Def. 6.7, Props. 6.8, 6.9, 6.23, Thms. 6.25, 6.34, Cor. 6.35]); synchronization
     ([FF, Thm. 6.40, Prop. 6.43]; [Singer2011; BandeiraSingerSpielman2013]); expressivity of graph networks
     [Morris2019; CaiFurerImmerman1992; Maron2019invariant]; BrainGNN
     [Li2021braingnn] as reported.
- **Examples.** FP's example (A16.12): inside $\{D_1,D_2,D_5\}$ each source has $T_3=\lfloor e\cdot1!\rfloor=2$
  simple paths into $D_5$, which gives FP's four inquiries; in the full $\vec K_5$ of [FP, Figure 1] each
  source has $T_5=\lfloor e\cdot3!\rfloor=16$ simple paths into $D_5$; Hedge weights over these paths after two
  rounds; a curl reward on a triangle.
- **Algorithms.** `alg:graph:hedge` (guarantee `thm:graph:hedge`), `alg:graph:gossip` (guarantee
  `lem:graph:consensus`).
- **Corrections and precisions.** The count of inquiries and the line digraph are [FF, Props. 6.15, 6.18],
  cited; "Reading of \cite[p.~9]{FP}": "everything connected with everything" is the complete digraph,
  whose message passing reduces to set functions (`prop:graph:complete`).
- **Node count and dimension.** (R1) `thm:graph:hedge` (polynomial in $n$); (R2) networks with parameters
  shared over $n$ define uniform families; (R4)/(R5) [R] a growing node set changes the path set; regret
  against the best path of the current set is a sleeping-experts problem, whose regret bounds under
  adversarial availability are cited [C: KleinbergNiculescuMizilSharma2010]; their specialization to path sets
  is not worked out here; (D1) `prop:graph:jl`; (D2) [C] [FF, Cor. 6.35]; (D3) [R] kernel messages.
- **Deep-RL mixes.** Networked multi-agent RL on the DL-StarSystem: networked actor-critic
  [Zhang2018networked], QD-learning [Kar2013qd], decentralized TD [Doan2021], exponential decay of
  correlations and local policies [Qu2020] [C].
- **OAGSI contribution.** Inquiry-path selection is lens selection with combinatorial structure (routes C
  and F); `lem:graph:consensus` is the communication step of teams (`cor:omni:team`).
- **Page plan.** opening paragraphs 1.5; item 1: 0.5; item 2: 1.5; item 3: 1.5; item 4: 1.5; item 5: 1.5; item 6: 2; item 7: 0.5; item 8: 1.5; item 9: 1.5; item 10: 0; closing paragraphs 1.5; total 15.
- **Keys (core).** Gilmer2017 KipfWelling2016gcn Xu2019powerful Zaheer2017 FreundSchapire1997 CesaBianchiLugosi2006 KalaiVempala2005 Auer2002nonstochastic AudibertBubeckLugosi2014 Boyd2006gossip NedicOzdaglar2009 Koloskova2020 Jiang2011 Ng1999 Hajij2023 Papamarkou2024tdl JohnsonLindenstrauss1984 DasguptaGupta2003 Singer2011 Morris2019 CaiFurerImmerman1992 Maron2019invariant Li2021braingnn Zhang2018networked Kar2013qd Doan2021 Qu2020
- **Keys (optional).** Lee2019set Bronstein2021 EdelsbrunnerHarer2010 Maron2019universality LarsenNelson2017 Lian2017 BandeiraSingerSpielman2013 Lim2020 Scarselli2009gnn KleinbergNiculescuMizilSharma2010

### 5.9 Section 9: `s09_sets.tex` (budget 22 pages)

- **Heading.** `\PartTitle{THE COUNT OF DATA-NODES}{SET NETWORKS, GRAPHON LIMITS, DISTRIBUTED LEARNING AND MANY-AGENT REINFORCEMENT LEARNING}\label{sec:sets}`
- **[FP] passages.** pp. 13-16 (D.24: "Multiple observers, multi-agent RL over setting of deployment and
  simulated mirages for amplification of subsets of setting features"; swarms; the central coordinator);
  p. 20 (A20.06 "There, however, is no bound to the extent of data-collection, and so is the extent of scale
  boundless.").
- **Passages of Table 5.0.** Row `sets` (46 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 7.1, 7.4, 7.14, 7.20, 7.26, Theorems 7.3, 7.5, 7.6, 7.9, 7.12, 7.15, 7.17,
  7.22, 7.29, 7.34, Propositions 7.7, 7.11, 7.16, 7.18, 7.19, 7.21, 7.27, 7.30, 7.31, 7.33, 7.36, 7.39,
  Lemmas 7.8, 7.28, Assumption 7.32, Construction 7.23, Proposition 7.24, Corollary 7.35, Proposition 1.38,
  Remark 11.47.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 1.38, 4.3, 7.1, 7.2, 7.3, 7.5, 7.6, 7.9, 7.18, 7.26, 7.34, 7.39, 11.47.
- **Content.**
  1. [D] `def:sets:setnet`: $\rho(\sum_v\phi(x_v))$ and $\rho(\frac1n\sum_v\phi(x_v))$; count-consistent
     families ([FF, Def. 7.1]); sum decompositions and their latent dimension ([FF, Thms. 7.5, 7.6,
     Prop. 7.7]; [Zaheer2017; Wagstaff2019]); equivariant layers ([FF, Thm. 7.9]; [Maron2019invariant]);
     attention-based set networks [Lee2019set]; probabilistic symmetries [BloemReddyTeh2020] [C].
  2. *Networks on sets, measures and graphs.* ‡
     - `thm:sets:setsmeasure` [P]. $K\subset\R^q$ compact, $F:\Pc(K)\to\R$ weakly continuous, $\varepsilon>0$:
       there are $D\in\N$ and ReLU networks $\phi:\R^q\to\R^D$, $\rho:\R^D\to\R$ with
       $\sup_{\mu\in\Pc(K)}\abs{F(\mu)-\rho(\int\phi\,\dd\mu)}<\varepsilon$; in particular, uniformly in $n$ and in
       $x_1,\dots,x_n\in K$, $\abs{F(\tfrac1n\sum_v\delta_{x_v})-\rho(\tfrac1n\sum_v\phi(x_v))}<\varepsilon$. Proof:
       Stone–Weierstrass on the compact metrizable $\Pc(K)$ for polynomials in $\int\psi_i\,\dd\mu$, then
       `thm:cross:universal` for the $\psi_i$ and the polynomial.
     - Remark: mean vs sum aggregation; functions depending on $n$ use $(\mu_n,1/n)$; FF Thm 7.6 and Prop 7.7
       (sum decompositions of fixed $n_{\max}$, latent dimension); [C: Zaheer2017, Wagstaff2019, Lee2019set,
       BloemReddyTeh2020].
     - Algorithm `alg:sets:setnet` "Mean-aggregation network for a variable count of data-nodes";
       guarantee `thm:sets:setsmeasure`.
  3. [P] `thm:sets:transfer`: $\phi\colon\Xc\to\Hc$ ($\Hc$ a separable Hilbert space of any dimension) with
     $\norm{\phi}\le R$, $\rho\colon\Hc\to\R^k$ $L_\rho$-Lipschitz, node data i.i.d.: with probability at least
     $1-\delta$, $\norm{\rho(m_n)-\rho(m)}\le L_\rho R(1+\sqrt{2\ln(1/\delta)})/\sqrt n$, where $m_n$ is the
     empirical and $m$ the population mean embedding ([FF, Prop. 1.38]); $\E\norm{\rho(m_n)-\rho(m)}\le L_\rho R/\sqrt n$;
     hence $\abs{\E\rho(m_n)-\E\rho(m_{n'})}\le L_\rho R(n^{-1/2}+n'^{-1/2})$: a network trained at count $n$
     transfers to $n'$. For policies $\pi(\cdot\mid x_{1:n})=h(\rho(m_n))$ with $h$ Lipschitz into
     $(\Pc(\Ac),\TV)$ the action laws transfer at the same rate. Exchangeable nodes: conditionally on the
     directing measure ([FF, Thm. 7.3]; [Diaconis1980finite; deFinetti1937; HewittSavage1955]).
  4. [P] `prop:sets:randomcount`: (R3) for $n\sim\pi_{\mathsf n}$ independent of the node data,
     $\E\norm{\rho(m_n)-\rho(m)}\le L_\rho R\,\E[n^{-1/2}]$, and $\E[n^{-1/2}]=\zeta(s+\frac12)/\zeta(s)$ for the
     zeta law ([FF, Prop. 7.18]); (R4) for nodes arriving one at a time, with probability at least
     $1-\delta$, simultaneously for all $n\ge1$,
     $\norm{m_n-m}\le R(1+\sqrt{2\ln(n(n+1)/\delta)})/\sqrt n$; (R3) uniform deviations over classes with
     training sets of random size, with the weights $c_n=\pi_{\mathsf n}(n)$ of `cor:found:nodes`.
  5. *Exchangeable families of nodes.* ‡
     - `prop:sets:exchangeable` [P]. (a) An infinite exchangeable family $(X_v)_{v\in\N}$ in a Polish space is equal
       in law to $(G(\vartheta,U_v))_v$ with $\vartheta,U_1,U_2,\dots$ i.i.d. uniform on $[0,1]$ and $G$ Borel (FF Thm 7.2 and the
       randomization lemma [C: Kallenberg2002], cited without number). (b) For $n$ exchangeable nodes the law of $k$ of them is
       within $\TV\le k(k-1)/(2n)$ of $(G_n(\vartheta,U_v))_{v\le k}$ for a Borel $G_n$ (FF Thm 7.3). (c) For $\Xc=\R^d$ there
       are ReLU networks $G_m$ with $(G_m(\vartheta,U_v))_{v\le k}\to(G(\vartheta,U_v))_{v\le k}$ in law for every $k$ (Lusin's
       theorem and `thm:cross:universal`): one generator with a global latent $\vartheta$ and node latents $U_v$
       serves every node count.
  6. *Graph networks at large node counts.* ‡
     - `prop:sets:graphon` [P]. Graphon $W$ (Part 2.3), latent $U_1,\dots,U_n$ i.i.d. uniform, edges $A_{ij}\sim\mathrm{Bern}(W(U_i,U_j))$
       independent given $U$. For bounded $h$: with probability $\ge1-\delta$,
       $\max_i\abs{\frac1n\sum_{j\neq i}A_{ij}h(U_j)-\int_0^1W(U_i,y)h(y)\dd y}\le\norm h_\infty\big(\sqrt{2\ln(2n/\delta)/(n-1)}+1/n\big)$ (Hoeffding
       conditionally on $U_i$, union bound). Layer recursion for $x^{(l+1)}_i=\varphi(M_0x^{(l)}_i+\frac1n\sum_jA_{ij}M_1x^{(l)}_j)$ (weight matrices
       $M_0,M_1$, rule H20) with a $1$-Lipschitz activation $\varphi$, $x^{(0)}_i=f^{(0)}(U_i)$, against the graphon network
       $f^{(l+1)}(u)=\varphi(M_0f^{(l)}(u)+\int W(u,y)M_1f^{(l)}(y)\dd y)$: after $\Depth$ layers of width at most $\Width$,
       $\max_i\norm{x^{(\Depth)}_i-f^{(\Depth)}(U_i)}=O(\sqrt{\ln(n\Depth\Width/\delta)/n})$ with explicit constants in $\norm{M_0},\norm{M_1}$
       (of order $(\norm{M_0}+\norm{M_1})^{\Depth}$), the union bound over nodes, coordinates and layers, and $\sup\norm{f^{(l)}}$.
       Transferability across node counts.
       [C: Ruiz2020graphon, Ruiz2021graphon, Keriven2020; FF Def 7.26, Thm 7.29, Prop 7.30, Prop 7.31; Lovasz2012,
       LovaszSzegedy2006, Borgs2008convergent]. Topological and brain-graph networks as reported [C: Hajij2023,
       Papamarkou2024tdl, Li2021braingnn (FP refs.)].
  7. [P] `thm:sets:meanfield` with `alg:sets:mfc`. Hypotheses: finite $\Sp,\Ac$; $n$ agents (the data-nodes; $N$ stays a sample size) with states
     $s^i_t$, empirical measure $\mu^n_t$; actions $a^i_t\sim\pi(\cdot\mid s^i_t,\mu^n_t)$ and transitions
     $s^i_{t+1}\sim P(\cdot\mid s^i_t,a^i_t,\mu^n_t)$, conditionally independent; rewards $r(s,a,\mu)\in[0,R_{\max}]$;
     $\ell^1$-Lipschitz constants $L_P,L_r,L_\pi$ in $\mu$; i.i.d. initial states with law $\mu_0$; horizon
     $\Hor$. With the mean-field flow $\mu_{t+1}=\Phi_\pi(\mu_t)$, $L_\Phi=1+L_\pi+L_P$ and
     $L_R=R_{\max}(1+L_\pi)+L_r$:
     $\abs{V^n(\pi)-V^{\mathrm{MF}}(\pi)}\le L_R\sqrt{\abs\Sp/n}\sum_{t<\Hor}\sum_{j\le t}L_\Phi^j$; discounted
     version $L_R\sqrt{\abs\Sp/n}/((1-\gamma)(1-\gamma L_\Phi))$ if $\gamma L_\Phi<1$. Proof in full (the
     conditional mean of $\mu^n_{t+1}$ is $\Phi_\pi(\mu^n_t)$; $\E\norm{\mu^n_{t+1}-\Phi_\pi(\mu^n_t)}_1\le\sqrt{\abs\Sp/n}$
     by Cauchy-Schwarz). [P] `cor:sets:mfopt`: over any class of policies with Lipschitz constant at most
     $L_\pi$, a maximizer of $V^{\mathrm{MF}}$ is $2C\sqrt{\abs\Sp/n}$-optimal for $V^n$ within the class, with
     $C=L_R\sum_{t<\Hor}\sum_{j\le t}L_\Phi^j$ the constant of the theorem.
     Attribution and general results [Gu2021meanfield; Carmona2018probabilistic];
     propagation of chaos ([FF, Thm. 7.34]; [Sznitman1991; McKean1966; JabinWang2018; Lacker2023]) [C].
  8. [C] Mean-field games [Lasry2007mean; Huang2006large;
     Yang2018meanfield]; graphon games and graphon mean-field systems [PariseOzdaglar2023; Carmona2022graphon];
     graph limits ([FF, Def. 7.26, Lemma 7.28, Thm. 7.29, Prop. 7.30]; [LovaszSzegedy2006; Lovasz2012;
     Borgs2008convergent]) and transferability of graph networks [Ruiz2020graphon;
     Keriven2020].
  9. [C] Stochastic games: value iteration [Shapley1953stochastic], equilibria [Fink1964equilibrium],
     minimax-Q [Littman1994; LittmanSzepesvari1996], Nash-Q under its hypotheses [HuWellman2003]; large
     systems as reported [Vinyals2019alphastar]; textbook
     [Albrecht2024].
  10. *Games among nodes.* ‡
     - `thm:sets:shapley` [P]. Finite discounted zero-sum stochastic game: the Shapley operator
       $(\mathcal SV)(s)=\mathrm{val}[r(s,\cdot,\cdot)+\gamma P(\cdot\mid s,\cdot,\cdot)V]$ is a $\gamma$-contraction ($\mathrm{val}$ is $1$-Lipschitz in the sup norm);
       its fixed point is the value against all history-dependent strategies, attained by the stationary
       strategies of the matrix games at the fixed point (each player's best response is an MDP, FF Thm 4.3).
       [C: Shapley1953stochastic, Littman1994, LittmanSzepesvari1996, HuWellman2003 ([M])]. General-sum
       stationary equilibria exist [C: Fink1964equilibrium]; computing Nash equilibria is PPAD-complete already
       for two players [C: Daskalakis2009, ChenDengTeng2009].
     - Algorithm `alg:sets:shapleyvi` "Shapley value iteration"; guarantee `thm:sets:shapley`.
     - `prop:sets:monotone` [P]. A joint action-value matrix $M$ on $\Ac_1\times\Ac_2$ (finite) is representable as
       $f(u_1(a_1),u_2(a_2))$ with $f$ nondecreasing in each argument iff the rows of $M$ are totally preordered
       pointwise and so are its columns. The coordination game $\left(\begin{smallmatrix}1&0\\0&1\end{smallmatrix}\right)$ is not representable; its greedy
       joint actions are nevertheless consistent with $u_1=u_2=(1,0)$, $f(x,y)=x+y$. [C: Sunehag2018, Rashid2018,
       Son2019].
     - Networked and multi-agent RL cited with hypotheses [C: Zhang2018networked, Kar2013qd, Doan2021, Qu2020,
       Albrecht2024 (FP ref.)]; StarCraft II as reported [C: Vinyals2019alphastar].
  11. Distributed and federated learning. [C] local SGD and FedAvg [Li2020fedavg; McMahan2017],
     drift correction [Karimireddy2020], survey [Kairouz2021], federated Q-learning [Woo2023]. Robust
     aggregation is treated in item 13. [R] Coordination (rule H24): `prop:sets:median` is stated and proved
     once, in item 13; this item only points to it, and the citations [Yin2018byzantine; Blanchard2017;
     Lamport1982] are given there.
  12. *Federated learning and heterogeneity.* ‡
     - `prop:sets:federated` [P]. (a) Pooling: node means $\theta_v$, $N_v$ samples each with noise variance
       $\varsigma^2$; the pooled mean has mean squared error $(\bar\theta-\theta_v)^2+\varsigma^2/\sum_uN_u$ for node $v$, against
       $\varsigma^2/N_v$ locally: pooling helps iff heterogeneity is below the variance gain. (b) Local steps: quadratic
       node risks $\frac12(\theta-\theta^*_v)^\top H_v(\theta-\theta^*_v)$, $H_v\succ0$, weights $q_v$, $E$ local gradient steps of size
       $\eta<2/\max_v\lambda_{\max}(H_v)$ per round, then averaging: the round map is affine with linear part of norm
       $\le\max_v\norm{I-\eta H_v}^E<1$ and converges to $\theta_\infty=(\sum_vq_vM_v)^{-1}\sum_vq_vM_v\theta^*_v$, $M_v=I-(I-\eta H_v)^E$, whereas
       the global minimizer is $\bar\theta=(\sum_vq_vH_v)^{-1}\sum_vq_vH_v\theta^*_v$; they coincide for $E=1$ and differ in general for
       $E>1$. Example: $d=1$, $H=(1,h)$, $\theta^*=(0,1)$, $q=(\frac12,\frac12)$: $\bar\theta=h/(1+h)$ while $\theta_\infty\to\frac12$ as $E\to\infty$.
       [C: McMahan2017, Li2020fedavg, Stich2019, Karimireddy2020, Woo2023, Kairouz2021].
     - Algorithm `alg:sets:fedavg`; guarantee `prop:sets:federated`(b).
  13. *Byzantine nodes.* ‡
     - `prop:sets:median` [P]. $n$ nodes, of which at most $f<n/2$ are arbitrary (Byzantine) and the others,
       $h\ge n-f$ of them, are honest. (a0) Scalars: let $x_{(1)}\le\dots\le x_{(h)}$ be the honest values and
       $y_{(1)}\le\dots\le y_{(n)}$ all $n$ values. Then $x_{(k-f)}\le y_{(k)}\le x_{(k)}$ for $f<k\le n-f$ (at least
       $k$ values are $\le x_{(k)}$; at most $(k-f-1)+f=k-1$ values are $<x_{(k-f)}$), hence every median of
       $y_1,\dots,y_n$ lies in $[x_{(\lceil n/2\rceil-f)},x_{(\lfloor n/2\rfloor+1)}]$, both indices lying in
       $\{1,\dots,h\}$ because $f<n/2$; in particular the median lies in the range of the honest values. (The
       $(\lfloor n/2\rfloor+f+1)$-th honest order statistic need not exist: $n=5$, $f=2$, $h=3$.) (a) Every
       coordinate of the coordinate-wise median lies in the interval spanned by the honest values in that
       coordinate (by (a0)); hence
       $\norm{\mathrm{med}-\bar g_{\mathrm H}}_2\le\norm{(\max_{i\in\mathrm H}\abs{g_{i,k}-\bar g_{\mathrm H,k}})_k}_2$. (b) No aggregation rule
       $\sum_ic_ig_i$ with fixed weights, $\sum_ic_i=1$, $c_n\neq0$, tolerates one Byzantine node: the output can be made
       arbitrary. Statistical rates for median-based SGD [C: Yin2018byzantine, Chen2017byzantine, Blanchard2017];
       Byzantine agreement needs $n\ge3f+1$ [C: Lamport1982] (a different problem, stated as such).
     - Algorithm `alg:sets:median`; guarantee `prop:sets:median`.
  14. [R] Swarms under common feedback ([FF, Prop. 7.39]) and the pooled budget of a swarm ([FF, Rem. 11.47]).
- **Examples.** A mean-pooled network evaluated at $n=10$ and $n=1000$; the zeta count with $s=3$; a two-state
  mean-field control problem with explicit flow.
- **Algorithms.** `alg:sets:pool` (variable-count training with count-stratified mini-batches): guarantee,
  `prop:sets:randomcount` with `thm:learn:sgd`. `alg:sets:mfc` (optimize the mean-field flow, deploy to $n$
  agents): guarantee, `cor:sets:mfopt`.
- **Corrections and precisions.** "Precision of \cite[p.~13]{FP}": "multi-agent RL" with exchangeable
  agents is a mean-field problem whose finite-$n$ error is `thm:sets:meanfield`; with a central coordinator it
  is single-agent RL on the product space ([FF, Def. 11.42]).
- **Node count and dimension.** (R1) `thm:sets:transfer`; (R2)/(R3) `prop:sets:randomcount`; (R4)
  `prop:sets:randomcount` and the growing DL-StarSystem of [FF, Constr. 7.23, Prop. 7.24]; (R5)(b) `thm:sets:meanfield`, graphon limits; (R5)(c) forward pointer to
  `prop:oper:montecarlo`; (D1) [C] the latent dimension of continuous sum decompositions grows like $nd$
  ([FF, Prop. 7.7]); (D2) [C] the curse for $W_1$ ([FF, Prop. 7.11]; [FournierGuillin2015]); (D3) [C] kernel
  mean embeddings, dimension-free ([FF, Thm. 7.12]; [Gretton2012; Muandet2017]).
- **Deep-RL mixes.** Mean-field control, many-agent games, federated and decentralized RL.
- **OAGSI contribution.** Variable and unbounded counts of observers and of nodes with explicit rates;
  swarms with pooled budgets.
- **Page plan.** opening paragraphs 1.5; item 1: 0.5; item 2: 1.5; item 3: 1; item 4: 1; item 5: 1.5; item 6: 2; item 7: 3; item 8: 0; item 9: 0; item 10: 4; item 11: 0.5; item 12: 1.5; item 13: 2.5; item 14: 0; closing paragraphs 1.5; total 22.
- **Keys (core).** Zaheer2017 Wagstaff2019 Maron2019invariant BloemReddyTeh2020 Diaconis1980finite deFinetti1937 HewittSavage1955 Gu2021meanfield Carmona2018probabilistic Sznitman1991 McKean1966 JabinWang2018 Lasry2007mean Huang2006large Yang2018meanfield Carmona2022graphon LovaszSzegedy2006 Lovasz2012 Ruiz2020graphon Keriven2020 Shapley1953stochastic Fink1964equilibrium Littman1994 HuWellman2003 Vinyals2019alphastar Albrecht2024 Li2020fedavg McMahan2017 Karimireddy2020 Kairouz2021 Woo2023 Yin2018byzantine Blanchard2017 Lamport1982 FournierGuillin2015 Gretton2012 Muandet2017 Hoi2021 Kallenberg2002 Hajij2023 Papamarkou2024tdl Li2021braingnn Daskalakis2009 ChenDengTeng2009 Sunehag2018 Rashid2018 Zhang2018networked Kar2013qd Doan2021 Qu2020
- **Keys (optional).** Aldous1981 Hoover1979 Kallenberg2005 ChaintronDiez2022b LackerLeFlem2023 CainesHuang2021 Guo2023meanfield KerivenPeyre2019 Diaconis2008graph Espeholt2018impala Horgan2018apex Carmona2023meanfield ChaintronDiez2022a Jaderberg2019ftw Perolat2022deepnash Lee2019set Ruiz2021graphon Borgs2008convergent Son2019 Stich2019 Chen2017byzantine PariseOzdaglar2023 LittmanSzepesvari1996 Lacker2023

### 5.10 Section 10: `s10_dims.tex` (budget 20 pages)

- **Heading.** `\PartTitle{HIGH-DIMENSIONAL NODE DATA}{BARRON CLASSES, EFFECTIVE DIMENSION, RANDOM FEATURES AND LINEAR BANDITS}\label{sec:dims}`
- **[FP] passages.** p. 1 (sharpest level and largest scale, A1.08); p. 8 (B-8, pixel states of dimension
  $HWC$); p. 12 (Architecture 1 and 2, hyperparameters); pp. 16-17 (the observer of infinite capacity,
  A17.21); p. 20 (A20.06).
- **Passages of Table 5.0.** Row `dims` (34 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 8.1, 8.10, 8.23, 8.29, 8.43, 8.47, Theorems 8.8, 8.12, 8.16, 8.19, 8.27, 8.33,
  8.36, 8.39, 8.42, Corollaries 8.5, 8.9, 8.14, 8.17, 8.26, 8.37, Lemmas 8.15, 8.20, 8.25, 8.38, Propositions
  8.6, 8.21, 8.32, 8.40, 8.41, 8.44, 8.45, 8.50, Assumption 8.22, Theorem 9.7.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 8.8, 8.12, 8.18, 8.19, 8.23, 8.39, 8.40.
- **Content.**
  1. [P] `lem:dims:maurey`: in a Hilbert space, if $f\in\operatorname{conv}(\mathcal G)$ and
     $\sup_{g\in\mathcal G}\norm g\le b$, then for every $k$ there are $g_1,\dots,g_k\in\mathcal G$ with
     $\norm{f-\frac1k\sum_ig_i}^2\le(b^2-\norm f^2)/k$; for $f$ in the closed convex hull, $\norm{f-f_k}\le b/\sqrt k+\varepsilon$
     for every $\varepsilon>0$.
  2. [P] `thm:dims:barron`: for a probability $\mu$ on $\{\norm x_\infty\le1\}\subseteq\R^d$ and
     $\norm f_{\Bsp}=\inf\{\E_\pi\abs a(\norm w_1+\abs c):f=\E_\pi a\ReLU(w\cdot x+c)\ \mu\text{-a.e.}\}$, every
     $f$ with $0<\norm f_{\Bsp}<\infty$ and every $m\ge1$ admit a network with $m$ ReLU units such that
     $\norm{f-f_m}^2_{L^2(\mu)}\le2\norm f^2_{\Bsp}/m$, independently of $d$ (proof by `lem:dims:maurey` after
     normalization by positive homogeneity). [C] Barron's theorem $(2rC_f)^2/m$ for sigmoids
     [Barron1993, Theorem 1]; Fourier conditions for ReLU [KlusowskiBarron2018]; Barron spaces
     [E2022barron]; convex neural networks [Bach2017]; sharp rates [SiegelXu2024]; estimation in Barron balls
     [E2022barron] (statement to check); the class is far smaller than Lipschitz classes, for which the curse is
     unavoidable ([FF, Thm. 8.39]; [Stone1982]).
  3. *Random features.* ‡
     - `prop:dims:randomfeatures` [P]. $f(x)=\E_{\omega\sim\rho}[\alpha(\omega)\phi(x;\omega)]$ with $\abs\alpha\le A$, $\abs\phi\le1$; $\omega_1,\dots,\omega_m$ i.i.d. $\rho$;
       $f_m=\frac1m\sum_j\alpha(\omega_j)\phi(\cdot;\omega_j)$. For every law $P$ on any measurable space: $\E\norm{f_m-f}^2_{L^2(P)}\le A^2/m$; hence the
       least-squares fit in $\mathrm{span}\{\phi(\cdot;\omega_j)\}$ has approximation error $\le A^2/m$ in expectation — dimension-free. Kernel
       $k(x,x')=\E_\omega\phi(x;\omega)\phi(x';\omega)$ (formal remark). [C: RahimiRecht2007, RahimiRecht2008, RudiRosasco2017, Bach2017;
       limitations in high dimension Ghorbani2021, MeiMontanari2022].
     - Algorithm `alg:dims:rf` "Random-feature regression"; guarantee `prop:dims:randomfeatures` (approximation)
       with `thm:found:uniform` (estimation).
  4. [P] `prop:dims:ridge`: fixed design $Y=X\theta^*+\xi$, $\E\xi=0$, $\operatorname{Cov}\xi=\varsigma^2I$ (noise level $\varsigma$),
     $\hat\Sigma=X^\top X/N$, ridge parameter $c_0>0$ (as in the Gram matrices $G_t=c_0I+\dots$ of this section; $\lambda$ is a lens),
     $\hat\theta_{c_0}=(\hat\Sigma+c_0I)^{-1}X^\top Y/N$:
     $\E\frac1N\norm{X(\hat\theta_{c_0}-\theta^*)}^2=c_0^2\theta^{*\top}(\hat\Sigma+c_0I)^{-2}\hat\Sigma\theta^*+\frac{\varsigma^2}N\tr(\hat\Sigma^2(\hat\Sigma+c_0I)^{-2})\le\frac{c_0}4\norm{\theta^*}^2+\frac{\varsigma^2d_{\mathrm{eff}}(c_0)}N$,
     $d_{\mathrm{eff}}(c_0)=\tr(\hat\Sigma(\hat\Sigma+c_0I)^{-1})\le\min\{\rank\hat\Sigma,\tr\hat\Sigma/c_0\}$;
     with $\norm{x_i}\le B$ and $c_0=2\varsigma B/(\norm{\theta^*}\sqrt N)$ the bound is $\varsigma B\norm{\theta^*}/\sqrt N$,
     also in a separable Hilbert space ($d=\infty$). [C] random design, benign overfitting and double descent
     [Bartlett2020benign; Hastie2022; Belkin2019]; implicit bias [Soudry2018; LyuLi2020];
     random features [RahimiRecht2007; RahimiRecht2008; RudiRosasco2017]; linearized regimes
     [Ghorbani2021; MeiMontanari2022; Jacot2018; Lee2019wide]; mean field
     [SirignanoSpiliopoulos2020lln; RotskoffVandenEijnden2022].
  5. *Exact risk of least squares in high dimension.* ‡
     - `thm:dims:ols` [P]. $x\sim\mathrm N(0,\Sigma)$ in $\R^d$, $\Sigma\succ0$, $y=x^\top\beta+\epsilon$, $\epsilon\sim\mathrm N(0,\varsigma^2)$; $N>d+1$ i.i.d. samples; OLS $\hat\beta$.
       Then $\E[(x^\top(\hat\beta-\beta))^2]=\varsigma^2d/(N-d-1)$ for a fresh $x$. Proof: whitening; $\E(Z^\top Z)^{-1}=I_d/(N-d-1)$ for $Z$ with i.i.d.
       $\mathrm N(0,1)$ entries, via orthogonal invariance and the Schur complement
       $((Z^\top Z)^{-1})_{11}=1/\norm{(I-P_{-1})z_1}^2$ with $\norm{(I-P_{-1})z_1}^2\sim\chi^2_{N-d+1}$ and $\E[1/\chi^2_k]=1/(k-2)$. Proportional limit (D2a)
       at a node $v$ ($d=d_v$, $N=N_v$): $d_v/N_v\to\gamma_v\in(0,1)$ gives excess risk $\to\varsigma^2\gamma_v/(1-\gamma_v)$, which blows up as
       $\gamma_v\uparrow1$. Beyond interpolation
       ($d>N$, minimum-norm solution) and double descent: cited [C: Hastie2022, Belkin2019, Bartlett2020benign].
     - Spectra: FF Thm 8.18, Thm 8.19, Prop 8.21 (cited); the spiked model is `cor:dims:bbp` (item 6 below).
  6. *Linear autoencoders and PCA.* ‡
     - `prop:dims:pca` [P]. $X$ in $\R^d$ (or in a separable Hilbert space, D3) with $\E X=0$ and covariance
       $\Sigma$ (trace class in D3), eigenvalues $\lambda_1\ge\lambda_2\ge\dots$, eigenvectors $u_i$. For every linear
       autoencoder $M=BA$ of rank $\le k$: $\E\norm{X-MX}^2=\norm{(I-M)\Sigma^{1/2}}_{\mathrm{HS}}^2\ge\sum_{i>k}\lambda_i$, with
       equality for $M=U_kU_k^\top$. If $\Sigma$ is injective and $\lambda_k>\lambda_{k+1}$, $M=U_kU_k^\top$ is the unique
       minimizer; the factors are unique only up to $(A,B)\mapsto(GA,BG^{-1})$, $G\in\mathrm{GL}_k$. Proof: Weyl's
       inequality $s_{i+k}(S)\le s_i(S-R)$ for $\mathrm{rank}\,R\le k$, applied to $S=\Sigma^{1/2}$, $R=M\Sigma^{1/2}$; uniqueness
       from uniqueness of the best rank-$k$ approximation when $s_k>s_{k+1}$. [C: EckartYoung1936;
       BaldiHornik1989 (every local minimum of the linear autoencoder loss is global, distinct eigenvalues)].
     - `cor:dims:bbp` [P, via FF Thm 8.19, Prop 8.21]. The empirical-risk minimizer of the rank-one linear
       autoencoder is the projector on the top sample eigenvector $\hat u$; for the spiked model
       $\Sigma=I+\vartheta uu^\top$ (spike strength $\vartheta>0$, unit vector $u$) at a node $v$ with $d_v/N_v\to\gamma_v\in(0,\infty)$ (D2a):
       $\ip{\hat u}u^2\to\frac{1-\gamma_v/\vartheta^2}{1+\gamma_v/\vartheta}$ a.s. if $\vartheta>\sqrt{\gamma_v}$ and $\to0$ if $\vartheta\le\sqrt{\gamma_v}$. A learned linear representation identifies the feature
       only above the threshold. In D3 the population statement is FF Thm 8.12.
     - Example `ex:dims:pca`: $d=2$, $\Sigma=\mathrm{diag}(3,1)$, $k=1$: loss $1$ at $M=e_1e_1^\top$, loss $3$ at $e_2e_2^\top$.
  7. *Random projections of states and value functions.* ‡
     - `prop:dims:jlvalue` [P, via FF Thm 8.8]. $n$ states $x_1,\dots,x_n$ in a Hilbert space (any $d\le\infty$), $V$ $L$-Lipschitz on them,
       $F$ a linear map into $\R^k$ distorting squared distances by factors in $[1-\varepsilon,1+\varepsilon]$ ($k=\lceil4c_\varepsilon^{-1}\ln n\rceil$ suffices, FF
       Cor 8.9). Then there is $\tilde V\colon\R^k\to\R$ with $\tilde V(Fx_i)=V(x_i)$ and Lipschitz constant $L/\sqrt{1-\varepsilon}$ (McShane
       extension, proved); greedy action choices on the $n$ states are preserved exactly. Necessity of $\ln n$: FF
       Cor 8.9(b).
  8. *Low intrinsic dimension.* ‡
     FF Prop 8.40 recalled; manifold estimation and adaptive
     rates cited [C: Fefferman2016, Chen2022manifolds, Kpotufe2011].
  9. [C] Sparsity and compressed sensing ([FF, Def. 8.23, Cor. 8.26, Thm. 8.27]; [Tibshirani1996;
     BickelRitovTsybakov2009; CandesTao2005; Donoho2006]); intrinsic dimension ([FF, Prop. 8.40]; [Kpotufe2011; NakadaImaizumi2020;
     Chen2022manifolds; Fefferman2016]); spikes and the BBP threshold ([FF, Thm. 8.19, Prop. 8.21];
     [BBP2005; MarchenkoPastur1967; BaiSilverstein2010]); kernelized bandits
     [Srinivas2012]; complexity of high-dimensional dynamic programming [ChowTsitsiklis1989; Rust1997;
     NovakWozniakowski2008] with the caveat that Rust's result is narrow [Bray2022] (landscape G.3).
  10. [P] `lem:dims:elliptic`: for $\norm{\phi_t}\le B$ and $G_t=c_0I+\sum_{s\le t}\phi_s\phi_s^\top$,
     $\sum_{t\le T}\min\{1,\norm{\phi_t}^2_{G_{t-1}^{-1}}\}\le2\Fdim\ln(1+TB^2/(\Fdim c_0))$.
  11. [P\*] `thm:dims:oful` with `alg:dims:oful` (from the confidence ellipsoid [AbbasiYadkori2011,
     Theorem 2], number to check): linear rewards $\langle\theta^*,x\rangle\in[-1,1]$ with $\norm{\theta^*}\le S$,
     $\norm x\le B$, conditionally $R$-sub-Gaussian noise; with
     $\beta_T=\max\{1,R\sqrt{2\ln(1/\delta)+\Fdim\ln(1+TB^2/(\Fdim c_0))}+\sqrt{c_0}S\}$, with probability at
     least $1-\delta$, $\Reg_T\le2\beta_T\sqrt{2T\Fdim\ln(1+TB^2/(\Fdim c_0))}$, independently of the number of
     actions (lenses), which may be infinite. [C] linear MDPs [Jin2023linear], linear mixture MDPs
     [Zhou2021mixture], lower bounds and the exponential lower bound
     under linear realizability of $Q^*$ alone [Weisz2021; Wang2021lowerbound; Du2020representation].
  12. [P] `cor:dims:nodes`: lens selection over $n$ nodes with node-wise linear models: with separate
     parameters $\Fdim=\sum_vd_v$; with a shared parameter $\Fdim=d$ (the bound of `thm:dims:oful` then does
     not depend on $n$).
  13. [P\*] `prop:dims:lipbandit` with `alg:dims:grid` (from UCB's distribution-free bound
     [LattimoreSzepesvari2020, Theorem 7.2], number to check): mean reward $L$-Lipschitz on $[0,1]^d$
     ($\norm\cdot_\infty$), rewards in $[0,1]$; UCB on a grid of mesh $\varepsilon=(\ln T/T)^{1/(d+2)}$ has
     regret $O\big((L+2^{d/2})\,T^{(d+1)/(d+2)}(\ln T)^{1/(d+2)}\big)$ with explicit constants; [C] the order
     $T^{(d+1)/(d+2)}$ cannot be improved in general [KleinbergSlivkinsUpfal2019; Bubeck2011xarmed]. Reading:
     continuous lens parameters of high dimension carry the curse (D1).
- **Examples.** A Gaussian bump in $\R^d$ with Barron norm independent of $d$ (to compute, or cite
  [Barron1993] for the Gaussian); ridge in $\ell^2$ with polynomially decaying spectrum ($d_{\mathrm{eff}}(c_0)\asymp c_0^{-1/\alpha}$);
  OFUL over lenses on the sphere.
- **Algorithms.** `alg:dims:oful` (guarantee `thm:dims:oful`), `alg:dims:grid` (guarantee
  `prop:dims:lipbandit`).
- **Corrections and precisions.** "Precision of \cite[p.~17]{FP}": the "observer of infinite capacity"
  ([FF, Prop. 8.45]) learns at dimension-free rates only under norm or entropy constraints
  (`thm:dims:barron`, `prop:dims:ridge`), not under smoothness alone (`prop:dims:lipbandit`, [FF, Thm. 8.39]).
- **Node count and dimension.** (R1) `cor:dims:nodes`; (R2) shared parameters; (R4)/(R5) [R] a growing
  number of node parameters is the infinite-dimensional case of item 3; (D1) `prop:dims:lipbandit`; (D2)
  `prop:dims:ridge` ($d_{\mathrm{eff}}$), sparsity ($s\ln d$), and the proportional limits (D2a) `thm:dims:ols` and
  `cor:dims:bbp`; (D3) `thm:dims:barron`, `prop:dims:ridge` in
  Hilbert space, kernelized bandits [Srinivas2012].
- **Deep-RL mixes.** Linear MDPs with learned features [Agarwal2020flambe]; neural features in the kernel
  regime; OFUL for lens selection by the walker.
- **OAGSI contribution.** Frequentist omni-observance in linear models (route F, `thm:omni:linear` uses
  `lem:dims:elliptic` and the confidence ellipsoid); the dimension enters through $\Fdim$, not through the
  number of lenses.
- **Page plan.** opening paragraphs 1.5; item 1: 1; item 2: 1.5; item 3: 1.5; item 4: 1.5; item 5: 1.5; item 6: 4; item 7: 1; item 8: 0; item 9: 0; item 10: 1; item 11: 1.5; item 12: 1; item 13: 1.5; closing paragraphs 1.5; total 20.
- **Keys (core).** Barron1993 KlusowskiBarron2018 E2022barron Bach2017 SiegelXu2024 Stone1982 Bartlett2020benign Hastie2022 Belkin2019 Soudry2018 LyuLi2020 RahimiRecht2007 Ghorbani2021 Jacot2018 Lee2019wide SirignanoSpiliopoulos2020lln RotskoffVandenEijnden2022 AbbasiYadkori2011 Jin2023linear Zhou2021mixture Weisz2021 Wang2021lowerbound Du2020representation LattimoreSzepesvari2020 KleinbergSlivkinsUpfal2019 Bubeck2011xarmed Tibshirani1996 BickelRitovTsybakov2009 Donoho2006 NakadaImaizumi2020 Chen2022manifolds Fefferman2016 BBP2005 MarchenkoPastur1967 BaiSilverstein2010 Srinivas2012 ChowTsitsiklis1989 Rust1997 NovakWozniakowski2008 Agarwal2020flambe Bray2022 EckartYoung1936 BaldiHornik1989
- **Keys (optional).** Du2019provably ChizatOyallonBach2019 SirignanoSpiliopoulos2022 Auer2002finite BickelLi2007 CandesTao2006 YinBaiKrishnaiah1988 KoltchinskiiLounici2017 Tropp2012 Vershynin2018 Tsybakov2009 SirignanoSpiliopoulos2020clt Candes2008 Baraniuk2008 Amelunxen2014 He2023linear JiTelgarsky2020 Arora2019exact Mei2019meanfield CandesRombergTao2006 BaiYin1993 RahimiRecht2008 MeiMontanari2022 CandesTao2005 RudiRosasco2017 Kpotufe2011

### 5.11 Section 11: `s11_oper.tex` (budget 15 pages)

- **Heading.** `\PartTitle{THE CONTINUUM}{NEURAL OPERATORS, INFINITE-WIDTH LIMITS, DIFFUSIONS AND CONTINUUM MACHINES}\label{sec:oper}`
- **[FP] passages.** pp. 16-19 (D.26 "$\Df$ as a continuum", D.27 portal, Mathematical Machine and
  Mathematical Ocular; A16.25 "Continuum supremacy (analogous to 'Quantum Supremacy'). Continuum computing.";
  A17.04-A17.07 the portal "to transition from one to the other"; A17.13-A17.14; A17.21 "Assume first
  observal with infinite capacity and deduce therefrom."; A17.26-A17.31 "Define Mathematical Machine in
  mathematical terms, and deduce all further.", "Continuum Learning: Learning over the continuum";
  A18.03-A18.06); p. 17 (B-21, continuity); pp. 16-18 (B-22, continuum notions requested by FP); FP ref. 1
  (quantum back-propagation).
- **Passages of Table 5.0.** Row `oper` (44 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 9.1, 9.2, 9.13, 9.17, 9.20, 9.22, 9.41, 9.42, 9.53, Theorems 9.7, 9.15, 9.18,
  9.21, 9.25, 9.43, 9.57, Propositions 9.4, 9.5, 9.8, 9.9, 9.14, 9.23, 9.47, 9.52, 9.55, Corollaries 9.16,
  9.56, Remarks 9.10, 9.12, 9.24, 9.58, Proposition 1.38, Proposition 5.29, Theorem 8.39, Remark 11.41,
  Problem 11.55.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 1.38, 8.39, 8.41, 9.7, 9.10, 9.20, 9.21, 9.41, 9.53, 9.55, 9.57, 11.41.
- **Content.**
  1. [D] `def:oper:kernellayer`: on $D=[0,1]^m$ (or a closed manifold, [FF, Thm. 9.57]) a kernel integral
     layer $(\mathcal K u)(x)=\int_D\kappa_\theta(x,y)u(y)\,\dd y$ and a neural-operator layer
     $u\mapsto\sigma(Wu+\mathcal Ku+b)$; Fourier layers $\mathcal F^{-1}(R_\theta\cdot\mathcal Fu)$ keeping the
     modes $\abs k\le k_{\max}$; the discretization on the grid of mesh $h$ with cell midpoints $y_c$ is a
     portal in the sense of [FF, Def. 9.20] [Kovachki2023; Li2021fno; Lu2021deeponet].
  2. [P] `prop:oper:discinv` (discretization invariance). (a) If $y\mapsto\kappa(x,y)u(y)$ is
     $L_F$-Lipschitz for $\norm\cdot_\infty$ for every $x$, the discretized layer
     $(\mathcal K_hu)(x)=h^m\sum_c\kappa(x,y_c)u(y_c)$ satisfies $\sup_x\abs{\mathcal K_hu(x)-\mathcal Ku(x)}\le L_Fh/2$,
     and two grids differ by at most $L_F(h+h')/2$. (b) For $J$ layers with $L_\sigma$-Lipschitz $\sigma$,
     kernels bounded by $K_\infty$ and $L_\kappa$-Lipschitz in each variable, and bounded Lipschitz inputs,
     the outputs at meshes $h,h'$ differ uniformly by at most $C_J(h+h')$ with $C_J$ explicit (induction on the
     layers; the writer computes $C_J$). (c) In contrast, a discrete convolution with fixed coefficients
     $(c_j)_{\abs j\le r}$ applied to the samples at mesh $h$ of a continuous $u$ converges pointwise to
     $(\sum_jc_j)\,u(x)$ as $h\to0$: the operator it represents depends on the resolution (example: the
     unscaled second difference $(1,-2,1)$ tends to $0$, the scaled one $h^{-2}(1,-2,1)$ to $u''$ for
     $u\in C^2$).
  3. [P] `prop:oper:fourierexact`: on the torus $\mathbb T^m$, for a trigonometric polynomial $u$ of degree at
     most $k_{\max}$ in each variable and $M\ge2k_{\max}+1$ equispaced points per axis, the discrete Fourier
     transform has no aliasing on these modes, so the discretized linear part of a Fourier layer returns the
     exact samples of the continuum output; after the pointwise nonlinearity the output is no longer
     band-limited and an aliasing error appears (remark); relation with the sampling theorem
     [FF, Thm. 9.21].
  4. [P] `prop:oper:d3lower` (no uniform rate in infinite dimension). For every $N$ and every estimator from
     $N$ noise-free samples $Y_i=f(X_i)$ there are a law $P_X$ on the unit sphere of $\ell^2$ and a
     $1$-Lipschitz $f\colon\ell^2\to[0,1]$ with $\E\norm{\hat f-f}_{L^1(P_X)}\ge\sqrt2/8$. Proof: $P_X$ uniform on
     $\{e_1,\dots,e_{2N}\}$, $f_s=\sum_js_j(\frac{\sqrt2}2-\norm{x-e_j})_+$ with $s$ uniform on $\{0,1\}^{2N}$;
     the bumps have disjoint supports and $f_s$ is $1$-Lipschitz (for $x,y$ in different bumps
     $\norm{x-y}\ge f_s(x)+f_s(y)$); at least $N$ atoms are unseen, at each the conditional expected error is at
     least $\sqrt2/4$. For finite $d$ and noise-free samples the order is $N^{-1/d}$: for $P_X$ uniform on $[0,1]^d$,
     the same argument with $2N$ cells of side $(2N)^{-1/d}$ gives $\E\norm{\hat f-f}_{L^1(P_X)}\ge(2N)^{-1/d}/(8(d+1))$, and
     nearest-neighbour interpolation attains the order $N^{-1/d}$ (both bounds proved after the proposition). The rate $N^{-1/(2+d)}$ of
     [FF, Thm. 8.39] belongs to the different setting of noisy regression and is cited for that setting
     only; rates return under entropy restrictions ([FF, Thm. 9.7, Prop. 9.8, Rem. 9.58]; [Yang1999information]).
  5. *Operator learning between Hilbert spaces.* ‡
     - `def:oper:operatornet` (Definition). An operator network $\mathcal N=D\circ\mathsf N\circ E$: a bounded linear encoder $E\colon\Hc_{\mathrm{in}}\to\R^k$,
       a ReLU network $\mathsf N\colon\R^k\to\R^{k'}$, a linear decoder $D(c)=\sum_{j\le k'}c_j\tau_j$ with $\tau_j\in\Hc_{\mathrm{out}}$.
     - `thm:oper:encdec` [P]. $\Hc_{\mathrm{in}},\Hc_{\mathrm{out}}$ separable Hilbert spaces, $K\subseteq\Hc_{\mathrm{in}}$ compact, $G\colon K\to\Hc_{\mathrm{out}}$ continuous.
       For every $\epsilon>0$ there is an operator network with $\sup_{x\in K}\norm{G(x)-\mathcal N(x)}\le\epsilon$. Proof (elementary): orthogonal
       projections $P_k\to I$ uniformly on $K$ (Dini); a $\delta$-net $x_1,\dots,x_M$ of $K$ and the partition of unity
       $\phi_j=\psi_j/\sum_i\psi_i$, $\psi_j(x)=(2\delta-\norm{x-x_j})_+$, continuous on the $\delta$-neighbourhood of $K$; $G_\delta=\sum_j\phi_jG(x_j)$
       satisfies $\norm{G_\delta(P_kx)-G(x)}\le\omega_G(5\delta/2)$ when $\sup_K\norm{x-P_kx}\le\delta/2$; decoder $\tau_j=G(x_j)$; the map
       $c\mapsto(\phi_j(\sum_ic_ie_i))_j$ on the compact $E(K)\subseteq\R^k$ is approximated by a ReLU network (`thm:cross:universal`).
       Rates are not claimed. [C: ChenChen1995, Lu2021deeponet, Lanthaler2022, Kovachki2021fno, Li2021fno,
       Kovachki2023 ([M])]. High-dimensional PDEs by deep networks cited with hypotheses [C: Hutzenthaler2020,
       Grohs2023, Han2018, E2017].
     - Algorithm `alg:oper:encdec` "Encode–approximate–decode"; guarantee: existence by `thm:oper:encdec`;
       "no guarantee is known" for training.
  6. [P] `prop:oper:nngp`: $f(x)=m^{-1/2}\sum_{i\le m}a_i\sigma(w_i\cdot x+b_i)$ with i.i.d. $(a_i,w_i,b_i)$,
     $a_i$ independent of $(w_i,b_i)$, $\E a_i=0$, $\E a_i^2=\sigma_a^2$ and $\E\sigma(w\cdot x+b)^2<\infty$
     for every $x$: for all $x_1,\dots,x_k$ the vector $(f(x_j))_j$ converges in law, as $m\to\infty$, to
     $\mathcal N(0,K)$ with $K_{jl}=\sigma_a^2\E[\sigma(w\cdot x_j+b)\sigma(w\cdot x_l+b)]$ (multivariate central
     limit theorem). [C] deep networks [Neal1996; Lee2018nngp; Matthews2018gaussian]; the neural tangent kernel
     [Jacot2018]; Gaussian-process priors give the kernelized bandits of [Srinivas2012] and the posterior
     sampling of route B.
  7. [P] `prop:oper:tweedie`: for any law $P$ of $X$ on $\R^d$ (no moment condition), $Y=X+\varsigma Z$ (noise level
     $\varsigma>0$; $\sigma$ is the activation of item 6), $Z\sim\mathcal N(0,I)$ independent, the density $p_\varsigma$ of $Y$ is smooth
     and positive and $\E[X\mid Y=y]=y+\varsigma^2\nabla\ln p_\varsigma(y)$ (differentiation under the integral, dominated since
     $\sup_x\abs{y-x}\varphi_\varsigma(y-x)<\infty$, $\varphi_\varsigma$ the $\mathcal N(0,\varsigma^2I)$ density) [Efron2011tweedie]. With `prop:arch:dsm`: a denoising
     score-matching minimizer is a posterior-mean denoiser. [C] score-based diffusions and the reverse-time
     equation [Anderson1982; Song2021sde; HoJainAbbeel2020]; sampling guarantees under an $L^2$ score-error
     hypothesis [Chen2023sampling], nearly linear in $d$ [Benton2024].
  8. [P] `prop:oper:montecarlo`: (a) for $g\colon[0,1]^m\to\Hc$ measurable with $\norm g\le R$ and
     $Y_1,\dots,Y_n$ i.i.d. uniform, $\E\norm{\frac1n\sum_ig(Y_i)-\int g}^2\le R^2/n$ ([FF, Prop. 1.38]),
     whatever $m$ and $\dim\Hc$; (b) every deterministic (possibly adaptive) quadrature with $n$ evaluations has
     worst-case error at least $c\,L_gn^{-1/m}$ over $L_g$-Lipschitz functions (for $\norm\cdot_\infty$) with an
     explicit absolute $c>0$ (the function $L_g\operatorname{dist}_\infty(\cdot,\text{nodes})$ and the zero
     function give the same evaluations), while the midpoint grid attains $L_gn^{-1/m}/2$ for $n=k^m$
     [NovakWozniakowski2008]. Reading: averaging over a continuum of data-nodes by random nodes is
     dimension-free, by grids it carries the curse of the index dimension $m$.
  9. [C] Neural operators: universality [ChenChen1995; Lu2021deeponet; Kovachki2021fno; Kovachki2023], error
     estimates [Lanthaler2022]; physics-informed networks [Raissi2019]; deep BSDE and full-history recursive
     multilevel Picard methods [Han2018; Hutzenthaler2020; Grohs2023], with their hypotheses.
  10. *Infinite-dimensional worlds.* ‡
     - `prop:oper:singular` [P, via FF Prop 8.41, Thm 8.42]. A countable class of pairwise mutually singular laws
       $\{\mu_i\}$ on a standard Borel space with prior $w$: there are disjoint Borel sets $A_i$ with $\mu_i(A_i)=1$; the posterior
       after one observation $X\sim\mu_i$ is $\delta_i$ almost surely, and $I(i;X)=H(w)$. Gaussian instance: for $Q$ injective and trace class on an
       infinite-dimensional $\Hc$ and distinct $c,c'>0$, $\mathrm N(0,cQ)\perp\mathrm N(0,c'Q)$ (FF Prop 8.41(b)); also mean shifts outside the
       Cameron–Martin space (FF Prop 8.41(a)). In D3, noiseless infinite-dimensional observation can identify a
       world at once; with noise and finite power it cannot (FF Prop 9.55, Cor 9.56): the formal content of FP's
       "∞-information density" (A16.27, A17.12) is the dichotomy of FF Rem 9.10, Prop 8.44 and this proposition.
     - The CONT passages of FP pp. 16–19 are listed with their formal counterparts in FF Section 9 (Defs 9.1,
       9.2, 9.20, 9.41, 9.53) in a table; FF4 adds operator networks (`thm:oper:encdec`) as the deep-learning
       reading of "algorithms of the continuum" (A17.31) — a definition, not a solution of a problem.
  11. [C] Machines over the continuum: BSS machines and the Mathematical Machine ([FF, Def. 9.41, Thm. 9.43,
     Prop. 9.47]; [BSS1989; BCSS1998]); recurrent networks with real weights compute in polynomial time
     exactly $\mathrm P/\mathrm{poly}$ [SiegelmannSontag1994], with rational weights they are Turing universal
     [SiegelmannSontag1995]; the Mathematical Ocular has finite information per observation
     ([FF, Def. 9.53, Props. 9.52, 9.55, Cor. 9.56]), and learning over the continuum is limited by metric
     entropy ([FF, Thm. 9.57, Rem. 9.58]).
  12. [R] Quantum: quantum back-propagation as reported [Abbas2023]; quantum data-nodes and quantum OAGSI
      ([FF, Rem. 11.41, Pb. 11.55]; open).
- **Examples.** The kernel $(1,-2,1)$ at meshes $h$ and $h/2$; a Fourier layer on $\mathbb T^1$ with
  $k_{\max}=2$ and $M=5$; the bump construction for $N=2$; the NNGP kernel of ReLU (arc-cosine kernel, cited).
- **Algorithms.** `alg:oper:fourier` (train a Fourier neural operator at resolution $M_1$, evaluate at
  $M_2\ge M_1$): guarantee, the linear parts are exact at every $M\ge2k_{\max}+1$ (`prop:oper:fourierexact`) and
  the whole network changes by $O(h_1+h_2)$ between resolutions under the hypotheses of
  `prop:oper:discinv`(b).
- **Corrections and precisions.** The quantifier correction [FF, Rem. 9.12] is cited. "Precision of
  \cite[p.~16]{FP}": "continuum supremacy" holds for machines with exact real constants ([FF, Prop. 9.47]),
  not for any physically realizable observer, which has finite information per observation
  ([FF, Prop. 9.55]). "Precision of \cite[p.~17]{FP}": the portal is realized in learning by
  discretization-invariant operators (`prop:oper:discinv`) and not by fixed discrete kernels.
- **Node count and dimension.** (R1) discretizing $D$ into $n=h^{-m}$ nodes, `prop:oper:discinv`; (R2)/(R3)
  [R] the bound of `prop:oper:discinv` depends on the mesh $h$ only, so it holds conditionally on a random
  grid; (R4) refinement of the grid is a growing node set with error $O(h)$; (R5)(c) `prop:oper:montecarlo`; (D1)
  [FF, Thm. 8.39]; (D2) metric entropy ([FF, Thm. 9.7, Prop. 9.8]); (D3) `thm:oper:encdec` (separable Hilbert
  spaces), `prop:oper:d3lower`, `prop:oper:singular`, `prop:oper:nngp` (Hilbert-valued limits), `prop:oper:tweedie`
  (no condition on $d$).
- **Deep-RL mixes.** Neural-operator world models for environments governed by partial differential
  equations (flow control as reported [Novati2020thesis]); Gaussian-process priors from wide networks for
  posterior sampling; diffusion models as deep generative networks for mirages (Section 2).
- **OAGSI contribution.** The continuum limit of [FF, Pb. 11.54]: `prop:oper:d3lower` shows that uniform
  rates fail without entropy restrictions, and is the regression analogue of `prop:omni:norate`;
  `prop:oper:montecarlo` gives dimension-free averaging over continua of nodes; the finite information per
  observation of the Mathematical Ocular bounds the information gain per step.
- **Page plan.** opening paragraphs 1.5; item 1: 0.5; item 2: 1; item 3: 1; item 4: 1; item 5: 3.5; item 6: 1.5; item 7: 1.5; item 8: 1; item 9: 0; item 10: 1; item 11: 0; item 12: 0; closing paragraphs 1.5; total 15.
- **Keys (core).** ChenChen1995 Lu2021deeponet Li2021fno Kovachki2023 Lanthaler2022 Raissi2019 Han2018 Hutzenthaler2020 Grohs2023 Neal1996 Matthews2018gaussian Jacot2018 Srinivas2012 Efron2011tweedie Anderson1982 Song2021sde HoJainAbbeel2020 Chen2023sampling Benton2024 NovakWozniakowski2008 BSS1989 BCSS1998 SiegelmannSontag1994 SiegelmannSontag1995 Abbas2023 Yang1999information Novati2020thesis E2017
- **Keys (optional).** Vincent2011 Hyvarinen2005 KolmogorovTikhomirov1959 Shannon1949 Mallat2009 LaxRichtmyer1956 Stone1982 Kovachki2021fno Lee2018nngp

### 5.12 Section 12: `s12_conf.tex` (budget 20 pages)

- **Heading.** `\PartTitle{CALIBRATION, CONSTRUCTION AND THE CONFIGUROR}{BILEVEL LEARNING, ARCHITECTURE SEARCH AND THE PRELIMINARY ALGORITHMS IN DEEP FORM}\label{sec:conf}`
- **[FP] passages.** p. 1 (A1.11, A1.19 "one-to-one translatable"; D.18, D.19, the secondary network on
  primary networks); p. 2 (A2.04 "leaving no room for human intuition in tweaking hyperparameters"; D.5, D.6,
  D.8, the calibrators); p. 4 (A4.08 "a new reinforcement learning algorithm"); p. 6 (D.16, B-6,
  A6.04-A6.22, the three Preliminary Algorithms); p. 7 (A7.19-A7.20 "CNN-Encoder construction by greedy
  feature-identifier selection"; "seek optimal loss-configuration"); p. 9 (A9.16 "How else might an optimal
  lens be chosen?"); pp. 12-13 (D.23, Architectures 1 and 2; A12.14 "Test architectures by deployment, i.e.
  grade constructions by simulation").
- **Passages of Table 5.0.** Row `conf` (55 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 10.1, 10.9, 10.12, 10.15, 10.17, 10.22, 10.24, 10.28, 10.40, 10.42, Example
  10.2, Lemmas 10.3, 10.16, Theorems 10.4, 10.30, 10.32, 10.34, Propositions 10.6, 10.10, 10.13, 10.14, 10.18,
  10.19, 10.20, 10.23, 10.26, 10.33, 10.35, 10.43, 10.45, 10.46, Corollary 10.7, Assumption 10.29, Remarks
  10.5, 10.8, 10.11, 10.21, 10.27, 10.36, 10.44.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 10.1, 10.3, 10.4, 10.9, 10.10, 10.12, 10.13, 10.15, 10.17, 10.19, 10.20, 10.24, 10.25, 10.26, 10.27, 10.30, 10.32.
- **Content.**
  1. [D] `def:conf:assign`: a configured deep-learning problem in the sense of [FF, Def. 10.1] whose
     configurations comprise architecture specifications ([FF, Def. 10.15]), hyperparameters (step size,
     width, depth, discount, loss-configuration), and the assignment of encoders to data-nodes; the
     calibrators of [FP, p. 2] are learners on configurations; the configuror and its tower are
     [FF, Def. 10.12, Props. 10.13, 10.14].
  2. [P] `prop:conf:transfer` (approximate translation). For MDPs $M_1,M_2$ with rewards in $[0,1]$ and
     bijections $\phi\colon\Sp_1\to\Sp_2$, $\psi_s\colon\Ac_1(s)\to\Ac_2(\phi(s))$ with
     $\abs{r_1(s,a)-r_2(\phi(s),\psi_s(a))}\le\varepsilon_r$ and
     $\TV(P_1(\cdot\mid s,a)\circ\phi^{-1},P_2(\cdot\mid\phi(s),\psi_s(a)))\le\varepsilon_P$: for every policy
     $\pi_1$ and its transport $\pi_2$,
     $\abs{V^{\pi_1}_1(s)-V^{\pi_2}_2(\phi(s))}\le\varepsilon_r/(1-\gamma)+\gamma\varepsilon_P/(1-\gamma)^2$, and the
     pull-back of an optimal policy of $M_2$ is $2(\varepsilon_r/(1-\gamma)+\gamma\varepsilon_P/(1-\gamma)^2)$-optimal
     in $M_1$. The exact case is [FF, Prop. 10.26].
  3. [P] `prop:conf:symm`: permutations of hidden units within a layer and, for ReLU, positive rescalings
     $(w_{\mathrm{in}},w_{\mathrm{out}})\mapsto(cw_{\mathrm{in}},w_{\mathrm{out}}/c)$ leave $f_\theta$ unchanged;
     hence every loss of $f_\theta$ is constant on the orbits, a minimizer with a nonzero hidden unit is never
     isolated, and "optimization over all of a neural-network's parameters" identifies functions, not
     parameters (existence of optimal configurations: [FF, Thm. 10.4]).
  4. [P] `prop:conf:groupings`: the assignments of $n$ data-nodes to encoder-sharing groups, with one of $K$
     architectures per group, number $\sum_{g=1}^nS(n,g)K^g$ ($S$ the Stirling numbers of the second kind;
     $K=1$ gives the Bell numbers of [FF, Lemma 10.3]), which grows faster than every exponential in $n$; with
     [FF, Prop. 10.19], exact selection by black-box evaluation is infeasible beyond small $n$.
  5. *Network construction as placement.* ‡
     - FF Section 10 recalled (cited): construction MDP (Def 10.17), its size (Lem 10.16), brute force (Prop 10.19),
       decision trees (Def 10.24, Prop 10.26) and Rem 10.27.
     - `def:conf:masked` (Definition). A masked placement problem $\mathfrak D^{\mathrm{mpl}}=(C,m,\mathsf M,R)$: a finite canvas $C$,
       $m$ macros placed in order; states are sequences $(c_1,\dots,c_j)$ of distinct cells, $j\le m$; the mask
       $\mathsf M(c_1,\dots,c_j)\subseteq C\setminus\{c_1,\dots,c_j\}$ is the action set; a state is terminal if $j=m$ or its mask is
       empty; $R$ is the terminal reward. $\mathfrak D^{\mathrm{mpl}}_{q,m}$ denotes the case $C=[m+1]\times[q+1]$ used in (b). It is a
       deterministic episodic problem with terminal reward in the sense of FF Def 10.24.
     - `thm:conf:placement` [P]. (a) Every deterministic episodic problem with terminal reward whose decision
       tree has depth (horizon) $\le\Hor$ and branching $\le b$ is isomorphic, in the sense of FF Prop 10.26, to a masked placement
       problem on the canvas $[\Hor]\times[b]$ (macro $j$ in row $j$; the mask lists the columns that index the
       children; empty masks at terminal nodes; injections $\iota_s\colon\Ac(s)\to[b]$ fixed). (b) The construction problem
       of FF Def 10.17 / Ex 10.25(i) is isomorphic to $\mathfrak D^{\mathrm{mpl}}_{q,m}$ (columns $1,\dots,q$ for the symbols, column
       $q+1$ for "stop") after contracting the forced moves at depth $m$. (c) Without masks (the idealized
       placement of FF Ex 10.25(ii)) no such isomorphism exists in general (FF Rem 10.27; leaf depths differ). (d)
       Exact optimization of placement objectives is NP-hard already for wirelength on a line [C:
       GareyJohnsonStockmeyer1976 (optimal linear arrangement)], so the policy networks of [C: Mirhoseini2020
       (FP ref.), Mirhoseini2021, Mirhoseini2022correction, Goldie2024addendum] are heuristics; their evaluation
       is disputed [C: Cheng2023macroplacement, Markov2024] and is reported neutrally.
     - Precision of [FP, p. 1] (A1.11, A1.19; B-31(a)): "one-to-one translatable" holds for masked placement
       (`thm:conf:placement`(a),(b)), not for the idealized placement; rewards are not translated.
     - `prop:conf:weightsym` [P]. For a layered ReLU network, permutations of hidden units and positive diagonal
       rescalings $(W_l,b_l,W_{l+1})\mapsto(DW_l,Db_l,W_{l+1}D^{-1})$ leave $f_{\theta}$ unchanged; if the rows of $(W_l,b_l)$ are pairwise
       distinct in every hidden layer, the permutation orbit has exactly $\prod_l\Width_l!$ elements ($\Width_l$ the width of hidden
       layer $l$; $W_l$ is its weight matrix): a constructor
       that outputs weights faces at least this redundancy. [C: Navon2023 (equivariant architectures on weight
       spaces)]. Reading of A1.20 (a network acting on networks).
     - Algorithm `alg:conf:construct` "Construction by masked placement"; guarantee: the terminal state
       encodes a valid specification (`thm:conf:placement`); optimality not guaranteed ((d)); greedy
       alternative with $1-1/e$ certificate FF Thm 10.32 (FP p. 7, "of the greatest simplicity", A7.20).
  6. *Discovery games.* ‡
     - `prop:conf:tensorgame` [P]. TensorGame: state a tensor $T\in\mathbb Z^{n_1\times n_2\times n_3}$, actions $u\otimes v\otimes w$ with entries in a
       finite set $F$, next state $T-u\otimes v\otimes w$, reward $-1$ per move, episode ends at $0$ or after $R_{\max}$ moves with an
       extra reward $-B$, $B\ge1$. If $\mathrm{rank}_F(T_0)\le R_{\max}$, the optimal value is $-\mathrm{rank}_F(T_0)$. Example: the
       $2\times2$ matrix-multiplication tensor with $F=\{-1,0,1\}$ has value $-7$ (Strassen's seven products written out;
       rank $\ge7$ [C: Winograd1971]). [C: Strassen1969, Fawzi2022alphatensor].
     - Systems reported, not used as guarantees: [C: Mankowitz2023alphadev, RomeraParedes2024funsearch,
       Novikov2025alphaevolve, Hubert2026alphaproof, Trinh2024alphageometry, Chervonyi2025ag2, Li2022alphacode]
       (G.18–G.20).
  7. [P] `prop:conf:hypergrad`: if the inner objective $G(\theta,\lambda)$ is $C^2$, $\theta^*(\lambda)$ is a
     critical point with $\nabla^2_\theta G$ invertible there, and the outer objective $F$ is $C^1$, then
     $\lambda\mapsto F(\theta^*(\lambda),\lambda)$ is differentiable near $\lambda$ with derivative
     $\partial_\lambda F-(\partial^2_{\theta\lambda}G)^\top(\nabla^2_\theta G)^{-1}\partial_\theta F$ (implicit
     function theorem) [Franceschi2018]; unrolled differentiation is `prop:found:autodiff` applied to the
     training loop.
  8. [P] `thm:conf:se` with `alg:conf:se` (successive elimination of configurations): $K$ configurations,
     each evaluation an independent $[0,1]$-valued score with mean $\mu_k$ (e.g. the normalized held-out score
     of a network trained with fresh randomness); radius $c_t=\sqrt{\ln(4Kt^2/\delta)/(2t)}$ after $t$ rounds;
     eliminate $k$ when $\max_j\hat\mu_j-c_t>\hat\mu_k+c_t$. With probability at least $1-\delta$ (the
     failure probability is at most $\delta\pi^2/12$), the best configuration is never eliminated and
     configuration $k$ with gap $\Delta_k>0$ is eliminated at the latest at the first round $t$ with
     $t>8\ln(4Kt^2/\delta)/\Delta_k^2$, hence after $O(\Delta_k^{-2}\ln(K/(\delta\Delta_k)))$ rounds [EvenDarMannorMansour2006]; budgeted variants
     [JamiesonTalwalkar2016; Li2018hyperband] [C].
  9. [P] `prop:conf:random`: if a criterion on $[0,1]^D$ depends only on $k<D$ coordinates, a grid with $m$
     points per axis ($N=m^D$ evaluations) projects onto only $m^k=N^{k/D}$ points and misses the box
     $(0,1/(2m))^k$, whereas $N$ independent uniform points miss a set of $k$-dimensional volume $v$ with
     probability $(1-v)^N$, independently of $D$; for the box above this is at most
     $\exp(-2^{-k}N^{1-k/D})$ [BergstraBengio2012]. Complements [FF, Prop. 10.20, Rem. 10.21].
  10. [P] `cor:conf:prelim` (guarantee of the first Preliminary Algorithm in deep form): finite $\Sp,\Ac$, known
     rewards in $[0,1]$, a generative model, $N$ samples per pair: with probability at least $1-\delta$,
     $\max_{s,a}\TV(\hat P,P)\le\varepsilon_N:=\frac12\big(\sqrt{\abs\Sp/N}+\sqrt{2\ln(\abs\Sp\abs\Ac/\delta)/N}\big)$
     (Cauchy-Schwarz and McDiarmid's inequality); $T$ steps of `alg:polexp:npg` on $\hat P$ give $\pi_T$ with
     $V^*(\varrho)-V^{\pi_T}(\varrho)\le\frac{2\gamma\varepsilon_N}{(1-\gamma)^2}+\frac{\ln\abs\Ac}{\eta T}+\frac1{(1-\gamma)^2T}$
     (`prop:arch:mirage`, `thm:polexp:npg`). Sharper sample complexities [Azar2013minimax; Li2024breaking] [C].
  11. The Preliminary Algorithms in deep form: `alg:conf:prelimI` (environment learning by generative-model
     estimation or by the offline step `alg:walk:lcb` instead of exploring starts; navigation learning by
     `alg:polexp:npg` or `alg:walk:fqi` instead of PPO; generation by a DGN, Section 2), guarantee
     `cor:conf:prelim`; `alg:conf:prelimII` (outer successive elimination over loss-configurations scored by an
     external reference criterion, [FF, Def. 10.9]; without it the problem is degenerate,
     [FF, Prop. 10.10]), guarantee `thm:conf:se` with `cor:conf:prelim`; `alg:conf:prelimIII` (the configuror:
     outer learner over hyperparameters, loss-configuration and action space of the navigator), guarantee
     [FF, Props. 10.13, 10.14, 10.46] together with `thm:conf:se` (finite configuration sets),
     `prop:dims:lipbandit` (continuous hyperparameters, with the curse in their number) or
     `prop:conf:hypergrad` (differentiable inner problems).
  12. [C] Architecture search by RL [ZophLe2016nas; Baker2016metaqnn], population-based training
      [Jaderberg2017pbt], Bayesian optimization [Snoek2012]; meta-learning and learning to learn
      [Baxter2000; Maurer2005; Finn2017maml]; empirical scaling laws [Kaplan2020] (empirical,
      not theorems); greedy feature-identifier selection ([FF, Thm. 10.30, Thm. 10.32, Prop. 10.33,
      Thm. 10.34]; [Nemhauser1978; KrauseGuestrin2005; Feige1998]); grading constructions by human
      preference [Christiano2017; Ouyang2022], with the estimation theory under the Bradley-Terry model
      [Zhu2023rlhf; BradleyTerry1952].
  13. *Reports and guarantees.* ‡
     FP's cited systems (AlphaFold, AlphaMissense, AlphaProteo,
     GraphCast, deep-sea mining control, flow control) described as reported, with their references [C:
     Jumper2021, Cheng2023alphamissense, Zambaldi2024alphaproteo, Lam2023, Chen2024deepsea (FP ref. A29.06),
     Novati2020thesis]; "AlphaFold assembled by AlphaChip" (A3.21) is a proposal: stated as a masked placement
     problem whose reward is a structure-prediction score, with no claim of feasibility (G.19).
- **Examples.** A three-layer construction MDP with $q$ choices per layer and its decision tree of size
  $\sum_{j\le m}q^j$ ([FF, Rem. 10.27]); random against grid search for $D=6$, $k=2$; successive elimination
  on four configurations with gaps $0.1,0.2,0.4$.
- **Algorithms.** `alg:conf:se`, `alg:conf:prelimI`, `alg:conf:prelimII`, `alg:conf:prelimIII` with the
  guarantees stated above.
- **Corrections and precisions.** [FF, Rems. 10.11, 10.21, 10.27, 10.44] cited. "Precision of
  \cite[p.~6]{FP}": the three Preliminary Algorithms are schematic (no loops, no termination rule,
  "Generation", $\pi_A$, $\pi_C$ undefined; B-6); the convergence of Monte Carlo with exploring starts depends
  on the variant (`rem:polexp:mces`: described as open in general in [SuttonBarto2018, Sect. 5.3], settled
  under the hypotheses of [Tsitsiklis2002; Wang2020mces; Liu2021mces], a counterexample for a variant);
  PPO has no general convergence theorem ([FF, Prop. 10.43]); the deep forms replace each step by one with a
  guarantee. "Precision of \cite[p.~1]{FP}": `prop:conf:transfer` quantifies "one-to-one translatable".
- **Node count and dimension.** (R1) `prop:conf:groupings`; (R2) configurations shared over nodes; (R3)-(R5)
  [R] the search space $K^g$ of `prop:conf:groupings` depends on the number $g$ of groups, not on $n$, so a
  random or growing node set changes it only through $g$; (D1)
  `prop:conf:random` and `prop:dims:lipbandit` for many hyperparameters; (D2) only the relevant coordinates
  enter random search; (D3) [R] configuration spaces of functions (schedules) require the structure of
  Sections 10-11.
- **Deep-RL mixes.** The configuror as an RL agent over learners; hypergradients through RL training loops;
  architecture search by RL.
- **OAGSI contribution.** Lens selection is configuration selection with an information criterion
  ([FF, Thm. 10.30]); `thm:conf:se` is the finite-class identification step of route F; the tower of
  [FF, Def. 10.12] is where the learner of Section 13 tunes itself.
- **Page plan.** opening paragraphs 1.5; item 1: 0.5; item 2: 1.5; item 3: 1.5; item 4: 1.5; item 5: 4; item 6: 1.5; item 7: 1.5; item 8: 2; item 9: 1.5; item 10: 1.5; item 11: 0; item 12: 0; item 13: 0; closing paragraphs 1.5; total 20.
- **Keys (core).** Franceschi2018 EvenDarMannorMansour2006 Li2018hyperband BergstraBengio2012 Snoek2012 Baxter2000 Finn2017maml ZophLe2016nas Jaderberg2017pbt Kaplan2020 Nemhauser1978 Feige1998 Christiano2017 Ouyang2022 Zhu2023rlhf BradleyTerry1952 Azar2013minimax Li2024breaking SuttonBarto2018 Tsitsiklis2002 Liu2021mces Wang2020mces Mirhoseini2021 Holzleitner2020 Silver2018alphazero GareyJohnsonStockmeyer1976 Mirhoseini2020 Mirhoseini2022correction Goldie2024addendum Cheng2023macroplacement Markov2024 Navon2023 Winograd1971 Strassen1969 Fawzi2022alphatensor Mankowitz2023alphadev RomeraParedes2024funsearch Novikov2025alphaevolve Hubert2026alphaproof Trinh2024alphageometry Jumper2021 Cheng2023alphamissense Zambaldi2024alphaproteo Lam2023 Chen2024deepsea Novati2020thesis Chervonyi2025ag2
- **Keys (optional).** Schulman2017 Hoffmann2022 KrauseGuestrin2005 Li2022alphacode Baker2016metaqnn Maurer2005 JamiesonTalwalkar2016

### 5.13 Section 13: `s13_omni.tex` (budget 46 pages)

- **Heading.** `\PartTitle{OMNI-OBSERVANT ARTIFICIAL GENERAL SUPERINTELLIGENCE}{FROM HUTTER'S AIXI TO DEEP OMNI-OBSERVANT AGENTS}\label{sec:omni}`
- **[FP] passages.** p. 26 (D.28; A26.13-A26.19, the last problem: "Last problem. Project Objective ...",
  A26.16 "See file-bibliography for one bibliography. Utilize all millenium-referentials for further
  bibliographies.", A26.18 "Mind the existence of theories in Artificial Intelligence.", the query "Build the
  mathematics at a level that transcends those of the solutions to the millenium-problems."); p. 28
  (A28.11-A28.26, the chain $S_0$ "Artificial General Super Intelligence I (Marcus Hutters)" to $S_{27}$
  "Omni-Observant Artificial General Super Intelligence I (towards project Objective)"); p. 1 (A1.08, A1.09
  "a grand theorizer, a grand observer"); p. 16 (A16.06); p. 17 (A17.21); p. 20 (A20.06); the passages of
  `FP_digest.md` C.12 (omni-observance) and C.13 (other routes: p. 4 "a new reinforcement learning
  algorithm", p. 7 greedy selection, p. 9 "How else might an optimal lens be chosen?", p. 14 "Input sensor
  interpreter other than convolutional neural network", p. 16 deployment from the virtual to the real world).
- **Passages of Table 5.0.** Row `omni` (75 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 11.1, 11.2, 11.10, 11.14, 11.42, Lemmas 11.3, 11.12, 11.21, 11.29, Propositions
  11.4, 11.13, 11.16, 11.17, 11.24, 11.37, 11.39, 11.40, 11.43, 11.50, Theorems 11.6, 11.19, 11.22, 11.27,
  11.31, 11.33, 11.35, 11.38, Corollaries 11.7, 11.20, 11.23, 11.34, 11.45, Constructions 11.26, 11.30,
  Examples 11.8, 11.25, 11.36, 11.46, 11.51, Remarks 11.5, 11.9, 11.11, 11.15, 11.18, 11.28, 11.32, 11.41,
  11.44, 11.47, 11.49, 11.52, Problems 11.48, 11.53, 11.54, 11.55, Definitions 13.1, 13.3, Remark 13.4.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 3.37, 7.10, 8.41, 9.52, 9.58, 11.5, 11.10, 11.14, 11.18, 11.19, 11.20, 11.22, 11.26, 11.27, 11.31, 11.33, 11.34, 11.35, 11.37, 11.42, 11.45, 11.46, 11.48, 11.50, 11.52, 11.53, 11.54, 11.55.
- **Content.**
  1. Introduction of the section (one page): the quotations of [FP, p. 26]; the definitions of
     [FF, Defs. 11.10, 11.14] restated verbatim in FF4 notation; a table of what [FF] proved (Theorems 11.19,
     11.22, 11.27, 11.31, 11.33, 11.35, Corollaries 11.20, 11.34, Proposition 11.50) and of what it left open
     (Problems 11.48, 11.53-11.55).
  2. [D] `def:omni:deepagent`: a deep omni-observant agent is a tuple (history encoder of variable node count,
     Sections 3 and 9; predictive head $q_\theta(e\mid h,a)$; information-gain estimator; planner; exploration
     rule); it is evaluated against [FF, Def. 11.14] with $q_\theta$ in place of $\xi$ when $q_\theta\ne\xi$.
     [D] `def:omni:freq`: a sequence of predictive kernels $(q_t)$ is *frequentist uniformly omni-observant*
     on a class $\mathcal M$ if $\sup_a\TV(q_t(\cdot\mid h_{<t},a),\mu(\cdot\mid h_{<t},a))\to0$
     $\Prob^\pi_\mu$-a.s. for every $\mu\in\mathcal M$. [D] `def:omni:route`: a route is a triple (class of
     environments, class of agents, statements proved), with its open parts.
  3. *Deep agents.* ‡
     - `def:omni:omnimean` (Definition). $\pi$ is omni-observant in mean on $\Mc$ if $\E^\pi_\mu\TV(\xi_t(\cdot\mid h_{<t},a),\mu(\cdot\mid h_{<t},a))\to0$ for all
       $\mu\in\Mc$ and all $a$; the same with a predictor $q$ in place of $\xi$ ("$q$ is omni-observant along $\pi$"). FF's almost-sure
       notion implies it (bounded convergence).
     - `prop:omni:exactrnn` [P]. (a) Static finite class $\{\nu_1,\dots,\nu_m\}$, finite alphabets: $b_t=\mathrm{diag}(\nu_i(e_t\mid a_t))_ib_{t-1}$,
       $b_0=w$, is a multiplicative (second-order) recurrent network with $m$-dimensional state and one-hot input;
       $w_t=b_t/\mathbf 1^\top b_t$ is the posterior and $\xi_t(e\mid a)=\sum_iw_t(i)\nu_i(e\mid a)$ a readout; equivalently, when
       all $\nu_i(e\mid a)>0$ (otherwise over $[-\infty,\infty)$ with $\ln0=-\infty$ and $e^{-\infty}=0$),
       $u_t=u_{t-1}+g(e_t,a_t)$ with the log-likelihood vector $g_i(e,a)=\ln\nu_i(e\mid a)$ and $w_t=\mathrm{softmax}(u_t+\ln w)$
       (a linear recurrent network with a softmax readout). (b) Finite-state (hidden-Markov) environments: the
       joint belief over (environment, hidden state) is a normalized bilinear recurrence of dimension
       $\sum_i\abs{X_i}$ (FF Prop 3.37). With rational probabilities the multiplicative recurrence
       $b_t=\mathrm{diag}(\nu_i(e_t\mid a_t))_ib_{t-1}$ (and its normalization) is rational and computed exactly; the log form
       involves logarithms, which are not rational, and is computed to any prescribed precision.
     - Algorithm `alg:omni:bayesrnn` "Exact Bayes mixture as a recurrent network"; guarantee `prop:omni:exactrnn`.
  4. Route A (AIXI, deepened). [P] `thm:omni:budgetparam` (parametric information budget). Hypotheses:
     $\Theta=[-B,B]^{\Params}$; chronological environments $\nu_\theta$ with
     $\sup_{h,a}\KL(\nu_\theta(\cdot\mid h,a)\Vert\nu_{\theta'}(\cdot\mid h,a))\le L_{\KL}\norm{\theta-\theta'}_\infty^2$.
     (a) For the uniform prior on an $\varepsilon$-grid $G$ ($\abs G\le(B/\varepsilon+1)^{\Params}$), every
     $\theta\in\Theta$ (also off the grid), every policy and every $T$:
     $\sum_{t\le T}\E^\pi_\theta\KL(\nu_{\theta,t}\Vert\xi_{G,t})=\KL(\Prob^\pi_\theta|_{\Fc_T}\Vert\Prob^\pi_{\xi_G}|_{\Fc_T})\le\Params\ln(B/\varepsilon+1)+TL_{\KL}\varepsilon^2$
     (`lem:found:likelihood` and $\xi_G\ge w(g)\nu_g$ for the grid point $g$ nearest to $\theta$). (b) For every
     prior $\varpi$ on $\Theta$ and every policy, the information budget of the Bayesian agent with prior
     $\varpi$ satisfies $\sum_{t\le T}\E\,\mathrm{IG}_t(a_t)=I(\tilde\nu;h_{1:T})\le\frac{\Params}2\ln T+\Params\ln\big(B\sqrt{2L_{\KL}/\Params}+T^{-1/2}\big)+\frac{\Params}2$
     (the identity is the chain rule of [FF, Thm. 11.19]; the bound is (a) with
     $\varepsilon=\sqrt{\Params/(2L_{\KL}T)}$ and $I\le\E_\varpi\KL(\Prob_{\tilde\nu}\Vert\Prob_{\xi_G})$). (c) Hence at
     $\kappa$-greedy exploration times the expected number, under the Bayesian law $\E_\xi$ (prior and agent
     together), of $t\le T$ with $\sup_a\mathrm{IG}_t(a)>\eta$ is at most $(\frac{\Params}2\ln T+C)/(\kappa\eta)$ (the argument of
     [FF, Cor. 11.20] at horizon $T$); no per-world version with a factor $1/w(\mu)$ is claimed, since $w(\mu)=0$
     for non-atomic priors (Part 6.8, rule 3). (d) The
     prior $\sum_kc_k\,\mathrm{Unif}(G_{2^{-k}})$ with $c_k=1/(k(k+1))$ gives (a)-(c) for all $T$ at once with an
     additional $O(\ln\ln T)$. Examples: Gaussian lenses $\mathrm N(g(\theta,h,a),\varsigma^2I)$ with means that are $L_g$-Lipschitz
     from $(\Theta,\norm\cdot_\infty)$ give $L_{\KL}=L_g^2/(2\varsigma^2)$ (the noise level is $\varsigma$, rule H22);
     neural environment models $g(\theta,h,a)=f_\theta(\phi(h,a))$ with $\norm{\phi(h,a)}\le X$, all widths (input and
     output dimensions included) at most $\Width$, $\sigma$ 1-Lipschitz with $\sigma(0)=0$ and all weights in
     $[-B,B]$ have, by `prop:found:lipschitz` and $\norm A_{\mathrm{op}}\le\sqrt{mk}\max_{ij}\abs{A_{ij}}\le\Width\max_{ij}\abs{A_{ij}}$
     for $A\in\R^{m\times k}$, $L_g\le\Width M^{\Depth-1}\big(\Depth X+\tfrac{\Depth(\Depth+1)}2\big)$ with $M=\max\{1,\Width B\}$
     [P] (checked: operator norms and bias norms are at most $\Width B$, and parameter differences in
     $\norm\cdot_\infty$ bound the operator-norm differences with the factor $\Width$); so the budget is at most
     $\frac{\Params}2\ln T+\Params\ln\big(BL_g/(\varsigma\sqrt{\Params})+T^{-1/2}\big)+\frac{\Params}2$, where the depth enters
     through $\ln L_g\le\ln\Width+(\Depth-1)\ln M+\ln(\Depth X+\Depth(\Depth+1)/2)$. The writer proves this bound in
     full. This replaces the infinite $H(w)$ of continuous
     classes ([FF, Rem. 11.18]) by an upper bound of the order of the redundancy of regular parametric models
     in the i.i.d. case [Clarke1990information; Rissanen1986stochastic]; for singular models such as networks
     (non-identifiable parameters, degenerate Fisher information) the true redundancy can be smaller, so the
     order need not be attained; tightness in the interactive case is left open. [C] MC-AIXI-CTW
     [Veness2011] with the redundancy of context-tree weighting [Willems1995]; computability of AIXI
     [Leike2015computability]; self-optimizing mixtures [Hutter2002]; limits of asymptotic
     optimality [LattimoreHutter2011; Orseau2010; Orseau2013; LeikeHutter2015]; [FF, Rem. 11.5].
  5. *Information budgets for parametric and nonparametric worlds.* ‡
     - `thm:omni:entropy` [P]. Static parametric class $\{\nu_{\theta,\lambda}\}$, $\theta\in\Theta$ (metric), any prior $w$ (non-atomic allowed),
       any policy, $T$ steps. (a) $I(\theta;h_T)\le\inf_{\varepsilon>0}\{\ln N(\Theta,\varepsilon)+T\sup_\lambda\sup_{d(\theta,\theta')\le\varepsilon}\KL(\nu_{\theta,\lambda}\Vert\nu_{\theta',\lambda})\}$ (mixture
       over an $\varepsilon$-net as reference law, the argument of `thm:omni:budgetparam`(a), referred to). (b) If $\Theta$ is the ball of radius $R$ in $\R^{\Params}$ and $\KL(\nu_{\theta,\lambda}\Vert\nu_{\theta',\lambda})\le L\norm{\theta-\theta'}^2$:
       $I(\theta;h_T)\le\frac{\Params}2\ln(1+4R^2LT/\Params)+2\Params$. (c) Hence $\E\#\{t\le T:\mathrm{IG}_t(\lambda_t)>\eta\}\le I(\theta;h_T)/\eta$, logarithmic in $T$; for $n$ nodes
       $\Params=\sum_vd_v$; for a random count $n\sim\pi_{\mathsf n}$, add $H(\pi_{\mathsf n})$ (chain rule). (d) (D3) If $\KL(\nu_{\theta,\lambda}\Vert\nu_{\theta',\lambda})\le L\,d(\theta,\theta')^2$ for all $\lambda$ and $\ln N(\Theta,\varepsilon)\le C\varepsilon^{-1/s}$, then
       $I(\theta;h_T)=O(T^{1/(1+2s)})$, sublinear. (e) Gaussian linear lenses $\mathrm N(A_\lambda\theta,\varsigma^2I_k)$: $L=\max_\lambda\norm{A_\lambda}^2/(2\varsigma^2)$.
       The information gains are defined for general priors as in FF Def 11.14 with integrals. [C:
       Clarke1990information (sharp asymptotics), Rissanen1986stochastic, Yang1999information]. Partial answer to
       FF Prob 11.54 (budgets for non-atomic priors).
  6. *Omni-observance for almost every world.* ‡
     - `thm:omni:doob` [P]. Static class $\{\nu_\theta\}$, $\Theta$ standard Borel, any prior $w$ ($H(w)=\infty$ allowed), countable lens set,
       Polish $\Ob_\lambda$, $\nu_{\theta,\lambda}\ll m_\lambda$ with jointly measurable densities; a policy playing every lens infinitely
       often almost surely. (a) For $w$-a.e. $\theta$, $\Prob_\theta$-a.s., $\TV(\xi_t(\cdot\mid\lambda),\nu_{\theta,\lambda})\to0$ for all $\lambda$. Proof: stack-of-
       observations construction; $\nu_{\theta,\lambda}$ is $\mathcal F_\infty$-measurable (Varadarajan, FF Thm 7.10); convergence of the closed
       $L^1(m_\lambda)$-valued martingale $\E[f_\lambda(\theta,\cdot)\mid\mathcal F_t]$ (proved by approximation with simple functions and Doob's
       maximal inequality). (b) The exceptional set cannot be removed in general: $w=\delta_{\theta_0}$ fails at every
       $\theta\neq\theta_0$ [P]; [C: Doob1949, DiaconisFreedman1986, GhosalVanDerVaart2017]. (c) Every-world statements
       require more (countable classes with $w(\mu)>0$: FF Thm 11.22). (d) Continuum of lenses (R5(c)): $\Lambda$ separable
       metric with $\sup_\theta\TV(\nu_{\theta,a},\nu_{\theta,a'})\le\omega(d(a,a'))$, $\omega(0+)=0$, and a policy playing only lenses of a
       countable dense set $D$, each infinitely often a.s.: merging at every $a\in\Lambda$ (the bound
       $\TV(\xi_t(\cdot\mid a),\nu_{\theta,a})\le2\omega(d(a,a'))+\TV(\xi_t(\cdot\mid a'),\nu_{\theta,a'})$, $a'\in D$), uniformly on compact subsets of
       $\Lambda$. Partial answer to FF Prob 11.54.
  7. Route C (information-directed exploration). [P] `thm:omni:threshold` (rates for the threshold policy of
     [FF, Prop. 11.50]; countable, possibly history-dependent action sets as in [FF, Thm. 11.35]; $H(w)<\infty$;
     $\eta_t\downarrow0$; $\kappa\in(0,1)$, as in [FF, Prop. 11.50]; $\kappa=1$ only when every action set is finite or,
     more generally, every supremum $S_t$ is attained, since otherwise no action with $\mathrm{IG}_t(a)\ge S_t$ need
     exist): (a) [FF] uniform omni-observance $\Prob_\mu$-a.s. for every $\mu$ with
     $w(\mu)>0$ (re-derived from (b)); (b) for $\varepsilon,c>0$ and $m\in\N$, with
     $t_0(x)=\#\{t:\eta_t>x\}$,
     $\Prob_\mu\big(\#\{t:\sup_a\TV^2(\xi_t(\cdot\mid a),\mu_t(\cdot\mid a))>\varepsilon\}>m+t_0(2\varepsilon c)\big)\le\frac c{w(\mu)}+\frac{H(w)}{2\kappa\varepsilon c\,m\,w(\mu)}$
     (proof: $\sup_a\TV^2\le\sup_a\mathrm{IG}_t(a)/(2w_t(\mu))$ [FF, Thm. 11.35]; the maximal inequality for the
     nonnegative $\Prob_\mu$-supermartingale $1/w_t(\mu)$, proved by optional stopping; $\E_\mu X\le\E_\xi X/w(\mu)$
     for nonnegative $X$; $S_t\le H(w_t)<\infty$ a.s.); (c) in static worlds with rewards in $[0,1]$ and the
     posterior-mean $\delta_t$-greedy base policy:
     $\E_\mu\Reg_T\le\frac{H(w)}{\kappa\eta_Tw(\mu)}+\sqrt{\frac2{w(\mu)}}\sum_{t\le T}\sqrt{\eta_t}+\sum_{t\le T}\delta_t$; for
     $\eta_t=t^{-2/3}$, $\delta_t=t^{-1/2}$:
     $\E_\mu\Reg_T\le\big(\frac{H(w)}{\kappa w(\mu)}+\frac32\sqrt{\frac2{w(\mu)}}\big)T^{2/3}+2\sqrt T$. This is asymptotic
     optimality in Cesàro mean; pointwise asymptotic optimality in mean is not claimed ([FF, Rem. 11.52]).
     [P] `prop:omni:budgetlower` (the order $H(w)/\eta$ is attained): $k=\sum_vd_v$ unknown bits, uniform prior
     ($H(w)=k\ln2$), one lens per bit which reveals it with probability $\alpha$ and otherwise outputs an erasure,
     independently over time; for $\eta\in(0,\frac{\ln2}2]$ and $\alpha=2\eta/\ln2$, every policy satisfies, under
     every environment of the class, $\E\#\{t:\sup_a\mathrm{IG}_t(a)>\eta\}\ge k/\alpha=H(w)/(2\eta)$ (unrevealed bits
     have $\mathrm{IG}=\alpha\ln2=2\eta$; at most one bit is revealed per step with probability at most $\alpha$;
     optional stopping). With the upper bound $H(w)/\eta$ of [FF, Cor. 11.20] for $\kappa=1$, the minimax order in
     $H(w)$ and $\eta$ of the expected number of steps before the completion criterion is $H(w)/\eta$ up to the
     factor $2$: this answers the first part of [FF, Pb. 11.53] for this class and shows that the linear
     dependence on $\sum_vd_v$ in [FF, Thm. 11.27] cannot be removed. [P] `prop:omni:fano`: for a uniform prior on
     a finite class and per-observation capacity $C_{\mathrm{cap}}$ (supremum over histories, actions and priors
     of the information of one observation), every estimator after $T$ steps errs with probability at least
     $1-(TC_{\mathrm{cap}}+\ln2)/\ln\abs{\mathcal M}$ (Fano's inequality [CoverThomas2006]); if every two
     environments of the class are $2\tau$-separated by some action at every history, uniform
     $\tau$-omni-observance at time $T$ identifies the environment, hence needs
     $T\ge((1-\delta)\ln\abs{\mathcal M}-\ln2)/C_{\mathrm{cap}}$ to hold with probability $1-\delta$; Gaussian lenses with mean
     signal power at most $E_0$ and noise level $\varsigma$: $C_{\mathrm{cap}}\le E_0/(2\varsigma^2)$ ([FF, Prop. 9.52]). [P] `cor:omni:team`: $k$ observers whose observations
     are conditionally independent given the environment and the actions: $T\ge((1-\delta)\ln\abs{\mathcal M}-\ln2)/(kC_{\mathrm{cap}})$
     rounds; without conditional independence synergy can beat this ([FF, Ex. 11.46]); pooled budget
     [FF, Cor. 11.45]. [C] Information-directed sampling [RussoVanRoy2014; RussoVanRoy2018]; active inference as
     reported [Noel2021] (FP ref. 29); knowledge-seeking
     agents, which learn to predict the consequences of the actions they do not take [Orseau2014; Orseau2013KSA]; curiosity and Bayesian surprise [Schmidhuber2010; Sun2011].
  8. [P] `cor:omni:ids` (information-directed sampling over lenses; Route C). Static world, $K$ lenses,
     rewards $\rho(\lambda,o)\in[0,1]$, prior $w$ with $H(w)<\infty$. For a law $q$ on the lenses let
     $\Delta_t(q)=\E_t[\bar\rho(\lambda^*)]-\sum_\lambda q(\lambda)\E_t[\bar\rho(\lambda)]$ ($\bar\rho$ the mean reward under the
     true world, $\lambda^*$ its optimal lens with ties broken in a fixed order, $\E_t$ the posterior expectation),
     $g_t(q)=\sum_\lambda q(\lambda)\IG_t(\lambda)$ with $\IG_t$ of \cite[Definition~11.14]{FF}, and
     $\Psi_t(q)=\Delta_t(q)^2/g_t(q)$ (convention $0/0=0$, $x/0=\infty$ for $x>0$). (a) $\Psi_t$ is lower semicontinuous
     on the simplex, so a minimizer $q^{\mathrm{IDS}}_t$ exists (proof: $\Delta_t,g_t$ are linear and nonnegative; check
     the three cases $g(q)>0$, $g(q)=0<\Delta(q)$, $g(q)=\Delta(q)=0$). (b) $\Psi_t(q^{\mathrm{TS}}_t)\le K/2$ for the
     Thompson law: $\IG_t(\lambda)\ge I_t(\lambda^*;o_\lambda)$ by data processing ($\lambda^*$ is a function of the world),
     so $g_t(q^{\mathrm{TS}}_t)\ge I_t(\lambda^*;(\lambda_t,o_t))$, and `prop:polexp:tsratio` applies. (c) Every policy with
     $\Psi_t(q_t)\le K/2$ for all $t$, in particular information-directed sampling, satisfies
     $\E_\xi\Reg_T\le\sqrt{(K/2)\,T\,H(w)}$ and $\E_\mu\Reg_T\le\E_\xi\Reg_T/w(\mu)$: Cauchy--Schwarz and
     $\sum_{t\le T}\E_\xi\IG_t(\lambda_t)=I(\tilde\nu;h_{1:T})\le H(w)$ (\cite[Theorem~11.19]{FF}). (d) Such a policy need
     not be omni-observant (two worlds that differ only on a lens of reward $0$ while the optimal lens is
     known: $\Psi_t=0$ is attained without observing that lens); interleaving with threshold exploration
     as in `thm:omni:ts`(b) restores uniform omni-observance at the additional cost $H(w)/(\kappa\eta_T)$.
     [C] Information-directed sampling with the information about $\lambda^*$, and the support of a minimizer
     on at most two actions [RussoVanRoy2018] (number to check).
  9. Route B (posterior sampling). [P] `thm:omni:ts`: (a) in static worlds with $K$ actions and rewards in
     $[0,1]$, Thompson sampling satisfies $\E_\xi\Reg_T\le\sqrt{\bar\IR\,T\,H(A^*)}\le\sqrt{(K/2)\,T\,H(w)}$, where
     the first inequality is `thm:polexp:inforatio` and $\bar\IR\le K/2$ is `prop:polexp:tsratio` (both proved in
     Section 6, after [RussoVanRoy2016], whose numbers are to be checked), with $\bar\IR\le\Fdim/2$ for linear models (cited);
     $\E_\mu\Reg_T\le\E_\xi\Reg_T/w(\mu)$. (b) The interleaved policy `alg:omni:ts` (threshold exploration of
     `thm:omni:threshold`, Thompson sampling at the other times) is uniformly omni-observant $\Prob_\mu$-a.s. for
     every $\mu$ with $w(\mu)>0$ and satisfies $\E_\xi\Reg_T\le\frac{H(w)}{\kappa\eta_T}+\sqrt{\bar\IR\,T\,H(w)}$ (the
     information-ratio argument restricted to the Thompson times, whose information gains are part of the same
     chain rule); for $\eta_t=t^{-1/2}$ this is $(H(w)/\kappa+\sqrt{\bar\IR H(w)})\sqrt T$. [C] Thompson sampling is
     asymptotically optimal in mean in countable classes [Leike2016] ([FF, Pb. 11.48]);
     posterior sampling for MDPs [Osband2013psrl]; randomized value functions [Osband2016rlsvi; Osband2019deep];
     frequentist analyses [AgrawalGoyal2017]; [Thompson1933]. [P]
     `cor:omni:nodes`: with [FF, Thm. 11.27], for $n$ nodes with $k_0$ lenses each and the grid class of
     [FF, Constr. 11.26], $\E_\xi\Reg_T\le\frac{H(w)}{\kappa\eta_T}+\sqrt{\frac{nk_0}2T\big(\sum_vd_v\big)\ln\frac C\varepsilon}$
     with $H(w)\le(\sum_vd_v)\ln(C/\varepsilon)$; for a random count with the zeta prior, $H(w)\le\ln\zeta(s)-s\zeta'(s)/\zeta(s)+d\,\frac{\zeta(s-1)}{\zeta(s)}\ln\frac C\varepsilon$
     ($s>2$, $d_v=d$) and the threshold policy of `thm:omni:threshold`(c), since the action set is then
     countable (the writer checks [FF, Constr. 11.26] for the lens sets of a random count).
  10. *Omni-observance with a rate.* ‡
     - `thm:omni:tsrate` [P]. Static countable class, prior $w$, $K$ lenses, rewards $\rho(\lambda,o)\in[0,1]$. Policy: independent coins
       $C_t\sim\mathrm{Bern}(\varepsilon_t)$, $\varepsilon_t\le\frac12$; if $C_t=0$, Thompson sampling (ties by a fixed order); if $C_t=1$, a lens with
       $\mathrm{IG}_t(\lambda_t)\ge\kappa\sup_\lambda\mathrm{IG}_t(\lambda)-\eta_t$ ($\kappa\in(0,1]$, $\eta_t\to0$). (a)
       $\BReg(T)\le\sqrt{KT\min\{H(w),\ln K\}}+\sum_{t\le T}\varepsilon_t$ (the Thompson step has information ratio $\le K/2$,
       `prop:polexp:tsratio`; $\Delta_t\le\Delta^{\mathrm{TS}}_t+\varepsilon_t$ and $I_t\ge(1-\varepsilon_t)I^{\mathrm{TS}}_t\ge\frac12I^{\mathrm{TS}}_t$, so
       $\sum_t\E\Delta^{\mathrm{TS}}_t\le\sqrt{\frac K2T\sum_t\E I^{\mathrm{TS}}_t}\le\sqrt{KT\,H(A^*)}$, and $H(A^*)\le\min\{H(w),\ln K\}$; Cauchy–Schwarz).
       **Constant.** The smaller constant $\sqrt{\frac12KT\min\{H(w),\ln K\}}$ is not obtained by this argument,
       because the coin steps take part of the information budget away from the Thompson steps; the factor
       $1/(1-\sup_t\varepsilon_t)\le2$ is required and gives the constant above (Part 8.1, risk 3). (b) Per world: $\mathrm{Reg}_\mu(T)\le\mathrm{BReg}(T)/w(\mu)$. (c) If $H(w)<\infty$,
       $\sum_t\varepsilon_t=\infty$ and $\varepsilon_t\to0$, the policy is OAGSI (FF Def 11.14): the exploration times of FF Thm 11.22 are
       infinite by Borel–Cantelli (independent coins), so it is omni-observant and, $\Prob_\mu$-a.s., every $\nu$ with
       $w_\infty(\nu)>0$ agrees with $\mu$ on every lens (FF Thm 11.22(a)); the posterior converges in $\ell^1$ (martingale
       convergence and Scheffé), so $w_t(\Mc_\mu)\to1$ for $\Mc_\mu=\{\nu:\nu_\lambda=\mu_\lambda\ \forall\lambda\}$; the Thompson step then picks
       $\mu$-optimal lenses with probability $\to1$, and $\varepsilon_t\to0$ gives asymptotic optimality in mean (tail averages of a
       null sequence). E.g. $\varepsilon_t=\min\{\frac12,t^{-1/2}\}$ adds $2\sqrt T$. (d) $n$ nodes: $K=\sum_v\abs{\Lambda^{(v)}}$ and $H(w)$ from FF Thm 11.27. Advances FF Prob 11.53
       (an upper bound on the Bayesian regret of an OAGSI policy; the minimax order remains open) and complements FF Thm 11.31 (same conclusion, no rate) and FF
       Rem 11.32.
     - Algorithm `alg:omni:tsig` "Thompson sampling with information-greedy coins"; guarantee `thm:omni:tsrate`.
     - `cor:omni:finiteexist` [P]. Finite static class with rational probabilities on finite alphabets, rational
       prior with full support, finitely many lenses, rational $\varepsilon_t$ with $\sum\varepsilon_t=\infty$, $\varepsilon_t\to0$, $\kappa=\frac12$, $\eta_t=2^{-t}$:
       the policy of `thm:omni:tsrate`, with $\mathrm{IG}_t$ evaluated to precision $2^{-t-3}$ and the first lens in a fixed order
       that passes the test with these margins, is computable (FF's definition; its action probabilities are
       rational and computed exactly). Its belief state is the multiplicative recurrent network of
       `prop:omni:exactrnn`, and its policy head is a computable function of that state (the Thompson part is
       linear in $w_t$; the information-greedy selection is discontinuous in $w_t$ and is therefore not claimed to
       be a ReLU network): a computable OAGSI agent with a recurrent-network belief state and the rate of
       `thm:omni:tsrate`. Consistent with FF Cor 11.34 (the class is finite) and FF Prob 11.48 (open for general classes).
  11. *Linear-Gaussian worlds in every dimension.* ‡
     - `prop:omni:lingauss` [P]. $\theta$ in a separable Hilbert space with prior $\mathrm N(0,\Sigma_0)$ ($\Sigma_0$ trace class), lenses
       $o=A_\lambda\theta+\varsigma\varepsilon$, $A_\lambda$ bounded into $\R^k$, $\varepsilon\sim\mathrm N(0,I_k)$, a lens schedule independent of the observed values with
       $N_\lambda(t)$ plays of $\lambda$ before $t$. For every $\theta$ in the Cameron–Martin space ($\norm\theta_{\mathrm{CM}}=\norm{\Sigma_0^{-1/2}\theta}<\infty$):
       $\E_\theta\KL(\nu_{\theta,\lambda}\Vert\xi_t(\cdot\mid\lambda))\le\frac{2k+\norm\theta_{\mathrm{CM}}^2}{2N_\lambda(t)}$. Proof: Gaussian conditioning (finite-dimensional data;
       valid in Hilbert space), $\KL\le\frac1{2\varsigma^2}[\mathrm{tr}(A_\lambda S_tA_\lambda^\top)+\norm{A_\lambda(\theta-m_t)}^2]$, Woodbury
       $A_\lambda S_tA_\lambda^\top\preceq(\varsigma^2/N_\lambda(t))I_k$, bias $\norm{A_\lambda S_t\Sigma_0^{-1}\theta}^2\le\varsigma^2\norm\theta^2_{\mathrm{CM}}/N_\lambda(t)$, variance
       $\preceq A_\lambda S_tA_\lambda^\top$ (checked). (b) Prior average: $\E_{\theta\sim\mathrm N(0,\Sigma_0)}\E_\theta\KL(\nu_{\theta,\lambda}\Vert\xi_t(\cdot\mid\lambda))\le k/N_\lambda(t)$ (the
       error is the posterior covariance). (c) Remark [P]: the Cameron–Martin space is the set of mean shifts
       equivalent to the prior (FF Prop 8.41(a)) and is prior-null when $\dim\Hc=\infty$ ($\norm\theta_{\mathrm{CM}}^2=\sum_jZ_j^2=\infty$ a.s. for
       i.i.d. standard normal $Z_j$); (a) is an every-world statement on a dense prior-null set, (b) the statement
       in mean for typical worlds, and `thm:omni:doob` the almost-sure one without rate. With finitely many
       lenses and round-robin, (a)–(b) give dimension-free omni-observance in mean at rate $t^{-1/2}$ (Pinsker and
       Jensen) (route C).
  12. *Amortized predictors.* ‡
     - `thm:omni:amortized` [P]. Prior $w$ on a countable $\Mc$, fixed policy $\pi$, horizon $T$, finite alphabets (or densities).
       $\mathcal L(q)=\E^\pi_\xi\sum_{t\le T}-\ln q_t(e_t\mid h_{<t},a_t)$. (a) $\xi$ is the unique minimizer up to $\Prob^\pi_\xi$-null sets. (b)
       $\Delta(q)=\mathcal L(q)-\mathcal L(\xi)=\sum_t\E^\pi_\xi\KL(\xi_t\Vert q_t)=\KL(\Prob^\pi_\xi\Vert\Prob^\pi_q)$. (c) For every $\mu$ with $w(\mu)>0$:
       $\sum_{t\le T}\E^\pi_\mu\KL(\mu_t\Vert q_t)\le\ln\frac1{w(\mu)}+\frac{\Delta(q)+\sqrt{\Delta(q)/2}}{w(\mu)}$ (decomposition $\ln\frac{\dd\Prob_\mu}{\dd\Prob_q}=\ln\frac{\dd\Prob_\mu}{\dd\Prob_\xi}+g$,
       $\Prob_\xi\ge w(\mu)\Prob_\mu$, $\E_\mu g\le\E_\xi g^+/w(\mu)$, $\E_\xi g^-\le\TV(\Prob_\xi,\Prob_q)\le\sqrt{\Delta/2}$). (d) If $\pi_t(a\mid h)\ge c>0$ for
       all $a,h$ and $\sup_T\Delta_T(q)<\infty$, then $\sum_t\E^\pi_\mu\sum_a\KL(\mu_t(\cdot\mid a)\Vert q_t(\cdot\mid a))<\infty$: $q$ is omni-observant along
       $\pi$ for every $\mu$ with $w(\mu)>0$ (almost surely and in mean). Remark: the guarantee holds for the training
       policy only. [C: Ortega2019meta, Mikulik2020, GrauMoya2024, Deletang2024; in-context RL Duan2016rl2,
       Wang2016learningtorl, Laskin2023ad, Lee2023dpt, Lin2024transformers].
     - Algorithm `alg:omni:meta` "Meta-training of a predictive head on sampled worlds"; guarantee
       `thm:omni:amortized` (in terms of the achieved excess loss $\Delta(q)$, which is estimated, not bounded a priori).
  13. Route E (world models and planning). [P] `prop:omni:planner`: rewards in $[0,1]$, discount $\gamma$, values
     normalized as in [FF, Def. 11.1] (the factor $1-\gamma$; Part 8.1, row 13): if
     $\sup_{s,a}\TV(\hat P,P)\le\varepsilon$ and $\abs{\hat r-r}\le\varepsilon_r$, a $\hat P$-optimal policy is
     $2(\varepsilon_r+\gamma\varepsilon/(1-\gamma))$-optimal; for unnormalized values the same statement reads
     $2(\varepsilon_r/(1-\gamma)+\gamma\varepsilon/(1-\gamma)^2)$ (`prop:conf:transfer` with the identity);
     value equivalence suffices (`prop:walk:valueeq`); in static worlds the per-step regret of greedy planning
     with the predictive $\xi_t$ is at most $2\sup_a\TV(\xi_t(\cdot\mid a),\mu(\cdot\mid a))$, so omni-observance
     turns planning in the predictive into asymptotic optimality at the non-exploration times. [C] MuZero
     [Schrittwieser2020], AlphaZero [Silver2017chessshogi; Silver2018alphazero], Dreamer [Hafner2025dreamerv3] as reported; Monte
     Carlo planning [KocsisSzepesvari2006; Kearns2002sparse; Grill2020mcts].
  14. Route F (structural and frequentist). [P\*] `thm:omni:linear` with `alg:omni:linear` (from the confidence
     ellipsoid [AbbasiYadkori2011, Theorem 2] and `lem:dims:elliptic`). Hypotheses: lenses $\lambda\in\Lambda$
     (any cardinality) with features $\norm{x_\lambda}\le B$; observation $o\sim\mathcal N(\langle\theta^*,x_\lambda\rangle,\varsigma^2)$, so that
     the sub-Gaussian constant of the noise in [AbbasiYadkori2011, Theorem 2] (written $R$ there) is $\varsigma$;
     mean rewards $\langle\theta^*,x_\lambda\rangle\in[-1,1]$, $\norm{\theta^*}\le S$; an exploration basis
     $b_1,\dots,b_{\Fdim}\in\Lambda$ with $\sum_ix_{b_i}x_{b_i}^\top\succeq b^2I$. Policy: an independent coin with
     probability $\varepsilon_t=t^{-\alpha}$, $\alpha\in(0,1)$; heads: the next basis lens (cyclically); tails:
     the plug-in greedy lens for the ridge estimate $\hat\theta_t$. Conclusions: (a) with probability at least
     $1-\delta$, for all $t$,
     $\sup_\lambda\TV\big(\mathcal N(\langle\hat\theta_t,x_\lambda\rangle,\varsigma^2),\mathcal N(\langle\theta^*,x_\lambda\rangle,\varsigma^2)\big)\le\frac{\beta_t(\delta)B}{2\varsigma\sqrt{c_0+b^2\lfloor M_t/\Fdim\rfloor}}$,
     $M_t$ the number of exploration rounds, $M_t/\sum_{s\le t}\varepsilon_s\to1$ a.s.; hence frequentist uniform
     omni-observance (`def:omni:freq`) at rate $\tilde O(\Fdim\,t^{-(1-\alpha)/2}B/b)$ ($\tilde O$ hides logarithmic factors and the
     dependence on $S\sqrt{c_0}/\varsigma$); (b)
     $\E\Reg_T=\tilde O(T^{1-\alpha}+\Fdim T^{(1+\alpha)/2}\varsigma B/b)$, which is $\tilde O(\Fdim T^{2/3})$ for $\alpha=1/3$; (c)
     the expected per-step regret tends to $0$, so the policy is asymptotically optimal in mean in the sense of
     [FF, Def. 11.14]: for this class the plug-in agent is a frequentist analogue of OAGSI, with rates. (The
     Gaussian TV bound $\TV\le\abs{\Delta m}/(2\varsigma)$ and the multiplicative Chernoff bound for $M_t$ are proved.)
     [C] eluder dimension [RussoVanRoy2013], Bellman rank and Bellman-eluder dimension [Jiang2017bellman;
     Jin2021bellmaneluder], the decision-estimation coefficient [Foster2021dec].
  15. [D] `def:omni:dec` and [P] `prop:omni:dects` (decision--estimation coefficient; Route F). For a class
     $\mathcal M$ of models with a finite decision set $\Pi$ ($\abs\Pi=K$: lenses, or deterministic policies),
     observations $M(\pi)\in\Pc(\Ob)$ that contain a reward in $[0,1]$ with mean $f^M(\pi)$, optimal decision
     $\pi_M$ (fixed tie-breaking) and a reference model $\bar M$, the offset coefficient is
     $\DEC_\gamma(\mathcal M,\bar M)=\inf_{p\in\Pc(\Pi)}\sup_{M\in\mathcal M}\E_{\pi\sim p}\big[f^M(\pi_M)-f^M(\pi)-\gamma\Hel^2(M(\pi),\bar M(\pi))\big]$,
     $\gamma>0$, with $\Hel^2=\frac12\int(\sqrt p-\sqrt q)^2$ (Part 2) [Foster2021dec] (definition number to check;
     the cited constants are converted to this normalization or not printed). (a) Bayesian bound: for every
     prior $\varrho$ on $\mathcal M$, with $p_\varrho$ the law of $\pi_M$ under $\varrho$ (posterior sampling) and
     $\bar M_\varrho=\E_\varrho M$, $\E_\varrho\E_{p_\varrho}[f^M(\pi_M)-f^M(\pi)]\le\sqrt{2K\,\E_\varrho\E_{p_\varrho}\Hel^2(M(\pi),\bar M_\varrho(\pi))}$, hence
     $\E_\varrho\E_{p_\varrho}[f^M(\pi_M)-f^M(\pi)-\gamma\Hel^2(M(\pi),\bar M_\varrho(\pi))]\le K/(2\gamma)$. Proof: the decomposition of
     Russo and Van Roy; Cauchy--Schwarz; $\abs{\E_Pr-\E_Qr}\le\TV(P,Q)\le\sqrt2\,\Hel(P,Q)$ for $r\in[0,1]$; joint convexity
     of $\Hel^2$; $\max_x(\sqrt{2Kx}-\gamma x)=K/(2\gamma)$. (b) For a finite class and every reference $\bar M$,
     $\DEC_\gamma(\mathcal M,\bar M)\le2K/\gamma$: von Neumann's minimax theorem for the bilinear game on
     $\Pc(\Pi)\times\Pc(\mathcal M)$, and $\E_\varrho\Hel^2(M,\bar M_\varrho)\le4\,\E_\varrho\Hel^2(M,\bar M)$ (triangle inequality for
     $\Hel$ and convexity of $\Hel^2(Q,\cdot)$). (c) [C] Estimation-to-decisions: regret upper bounds of the
     form $T\,\DEC_\gamma+\gamma\cdot(\text{estimation error})$, with estimation error of order $\ln(\abs{\mathcal M}/\delta)$ for
     finite classes, and lower bounds by the coefficient of localized classes [Foster2021dec; FosterGolowichHan2023]
     (statements and numbers to check; constants not printed). With (b) this gives a frequentist regret of
     order $\sqrt{KT\ln(\abs{\mathcal M}/\delta)}$ for lens selection, the frequentist counterpart of the Bayesian
     $\sqrt{KTH(w)/2}$ of `cor:omni:ids` ($H(w)\le\ln\abs{\mathcal M}$). (d) Bellman--eluder and eluder dimensions as
     other complexity measures [C: Jin2021bellmaneluder, RussoVanRoy2013, Jiang2017bellman]. Open (local problem
     `prob:omni:decomni`): a coefficient of this type that characterizes the minimax number of rounds to
     $\tau$-omni-observance, in which the objective is the estimation of every lens law rather than reward.
  16. *Lower bounds in the node count and the dimension.* ‡
     - `thm:omni:gaussnd` [P]. (a) $n$ nodes, $\theta_v\sim\mathrm N(0,\varsigma_0^2I_d)$ independent (prior scale $\varsigma_0$; $\tau$ is the omni-observance level in this section), one node observed per step,
       $o\sim\mathrm N(\theta_v,\varsigma^2I_d)$, any adaptive policy: $I(\theta;h_T)=\E\sum_v\frac d2\ln(1+T_v\varsigma_0^2/\varsigma^2)\le\frac{nd}2\ln(1+\frac{T\varsigma_0^2}{n\varsigma^2})$
       (conjugate updates telescope); by the Gaussian maximum-entropy (Shannon) lower bound, every estimator
       has $\E\norm{\hat\theta-\theta}^2\ge nd\varsigma_0^2e^{-2I/(nd)}\ge\frac{n^2d\varsigma_0^2\varsigma^2}{n\varsigma^2+T\varsigma_0^2}$, with equality for round-robin (when $n$ divides $T$)
       and the posterior mean; per-node error $\varepsilon^2$ needs $T\ge n(d\varsigma^2/\varepsilon^2-\varsigma^2/\varsigma_0^2)$. (b) [stated once, in `prop:omni:fano`; here only the consequence for grid classes] (Fano) For identification of
       one of $M$ worlds under the uniform prior, $\Prob(\text{error})\ge1-(I+\ln2)/\ln M$ with $I\le T\max_\lambda C_\lambda$, $C_\lambda$ the
       capacity of lens $\lambda$ (FF Prop 9.52 for Gaussian lenses); for grid classes with $\ln M\ge nd\ln(c/\varepsilon)$ the
       number of steps is linear in $nd$: the factor $\E[\sum_vd_v]$ in FF Thm 11.27 cannot be improved for
       identification. The minimax order for the completion criterion remains open (FF Prob 11.53). [C:
       CoverThomas2006 (Chapter 10, rate–distortion), Tsybakov2009, Yang1999information].
  17. *The price of omni-observance.* ‡
     - `prop:omni:price` [P]. Two worlds $\theta\in\{0,1\}$ with prior $(\frac12,\frac12)$; lens 1 gives reward $\frac12$ and a constant
       observation; lens 2 gives reward $0$ and $o=\theta\oplus B$, $B\sim\mathrm{Bern}(p)$, $p\in(0,\frac12)$. Every omni-observant policy plays
       lens 2 infinitely often a.s. (otherwise the posterior of the true world stays $w<1$ and the predictive of
       lens 2 is at total variation $(1-w)(1-2p)>0$), so its regret $\frac12\E N_2(T)\to\infty$; the policy "always lens 1" has
       regret $0$ and is not omni-observant; for every $\varepsilon_t\to0$ with $\sum\varepsilon_t=\infty$ the policy playing lens 2 with
       probability $\varepsilon_t$ is OAGSI with regret exactly $\frac12\sum_{t\le T}\varepsilon_t$ (e.g. $O(\ln T)$, or $O(\ln\ln T)$). Omni-observance
       costs divergent but arbitrarily slowly growing regret; distinct from FF Prop 11.37.
  18. Teams and swarms: `cor:omni:team`; mean-field swarms through `thm:sets:meanfield`; [FF, Def. 11.42,
     Prop. 11.43, Cor. 11.45, Ex. 11.46, Rems. 11.44, 11.47]; decentralized control is hard in general
     [Bernstein2002complexity] [C].
  19. The continuum. [P] `prop:omni:norate`: lenses $\lambda_j$, $j\in\N$, with observations
      $\mathcal N(\theta_j,\varsigma^2)$, $\theta$ in the unit ball of $\ell^2$. (a) For every $t$ and every agent,
      $\sup_\theta\E_\theta[\sup_j\TV(q_t(\cdot\mid\lambda_j),\mathcal N(\theta_j,\varsigma^2))]\ge\tau_\varsigma/4$ with
      $\tau_\varsigma=2\Phi(1/(2\varsigma))-1$ (prior: $J$ uniform on $\{1,\dots,2t\}$, sign uniform, $\theta=\pm\frac12e_J$): no
      uniform rate; (b) for every $\theta$ in the ball, a phased round-robin policy over the first
      $k(t)\asymp t^{1/3}$ lenses with empirical means (and mean $0$ elsewhere) is uniformly omni-observant a.s.;
      (c) on the ellipsoid $\sum_jj^{2s}\theta_j^2\le1$ the same policy with $k(t)\asymp(t/\ln t)^{1/(2s+1)}$ attains
      $\sup_j\TV=O((t/\ln t)^{-s/(2s+1)})$ with high probability (constants depending on $\varsigma$). This is a partial
      answer to [FF, Pb. 11.54]: the budget must be measured by an entropy of the class (here of the
      ellipsoid), as [FF, Rem. 9.58] suggests; the general problem remains open.
  20. Impossibility.
      - [P] `lem:omni:computable` (network policies that are computable in the sense of [FF, Section 11.10]:
        an algorithm returns, from $(h_{<t},a,k)$, a rational within $2^{-k}$ of $\pi(a\mid h_{<t})$). Let the
        weights be computable reals, the activations computable functions (ReLU, sigmoid, $\tanh$, $\exp$ and
        their compositions) and the encoding of histories computable. (a) Probability readouts: if the output
        layer gives $\pi(\cdot\mid h_{<t})$ by computable operations (softmax of the logits, or any computable
        map into the simplex of the finite action set), the policy is computable. Proof: computable real
        functions are closed under composition, uniformly in the finitely many weights. (b) Greedy readouts
        $\pi(a\mid h)=\ind\{a=\text{first maximizer of }Q_\theta(h,\cdot)\}$ give a computable policy when the
        comparisons are decidable, e.g. rational weights, piecewise-linear activations with rational
        breakpoints and a rational encoding (all outputs are then rational and computed exactly), and so does
        the precision-schedule readout that, at time $t$, takes the first maximizer of $2^{-t}$-approximations
        of $Q_\theta(h_{<t},\cdot)$ computed by a fixed algorithm. (c) Not covered: the exact greedy readout of
        a network with irrational computable weights or with activations that are not piecewise linear, since
        equality of two computable reals is not decidable, so that a tie $Q_\theta(h,a)=Q_\theta(h,b)$ cannot be
        detected in general and the policy need not be computable.
      - [P] `cor:omni:nodeep` (from `lem:omni:computable` and [FF, Thm. 11.33, Cor. 11.34]): no network
        policy covered by (a) or (b) of the lemma is asymptotically optimal in mean, and none is an OAGSI, on any
        class that contains all computable deterministic environments. [R] Exact greedy readouts with
        undecidable ties (case (c)) and networks with non-computable real weights [SiegelmannSontag1994] are
        not covered; the writer says so explicitly, and no construction of an OAGSI is known for them either.
  21. [R] `rem:omni:selfimprove` (Route G, self-improvement and search over programs). Levin search with a
     learned prior (`prop:cover:levin`) bounds the time to find a verified artifact; Hutter's fastest
     algorithm for well-defined problems, the speed prior and Gödel machines are cited with their stated
     guarantees [C: Hutter2002fastest, Schmidhuber2002speed, Schmidhuber2007godel]; all are relative to proof
     search in a fixed formal system and to a computable verifier, and none escapes
     \cite[Theorem~11.33]{FF}: a self-improving agent that remains computable is still diagonalized
     (`cor:omni:nodeep`). Self-improvement is therefore a route to speed, not to the existence part of
     \cite[Problem~11.48]{FF}. Route G is a forward pointer: `prop:cover:levin` is proved in Section 14.
     [R] `rem:omni:quantum` (Route J, quantum observers): the setting of [FF, Rem. 11.41, Pb. 11.55] in one
     paragraph, with a pointer to the quantum remark of Section 11; nothing is proved and the problem stays
     open.
  22. `tab:omni:routes` (route, class, agent, results in FF4 and in [FF], open part) and the open problems:
      [FF, Pb. 11.48] (existence and computability, open; FF4 adds `cor:omni:nodeep` and the routes),
      [FF, Pb. 11.53] (order of the exploration count: settled up to the factor $2$ for the erasure class by
      `prop:omni:budgetlower`; regret part open), [FF, Pb. 11.54] (continuum: parametric case
      `thm:omni:budgetparam`, non-parametric partial `prop:omni:norate`), [FF, Pb. 11.55] (quantum: open). The
      query of [FP, p. 26] is recorded verbatim and is not claimed to be fulfilled.
  23. *Open problems.* ‡
     - `prob:omni:oagsi` (Problem, open). The general OAGSI problem restated for deep agents: (a) existence of
       OAGSI policies for countable classes with $H(w)<\infty$ and history-dependent worlds (FF Prob 11.48); (b) a
       characterization of the classes admitting a computable OAGSI policy, in particular one realized by a
       deep agent (`def:omni:deepagent`) (necessary: FF Cor 11.34; sufficient: `cor:omni:finiteexist`, FF Thm 11.31
       for static classes); (c) minimax rates in $H(w)$, $n$, $d_v$, $\eta$ (FF Prob 11.53; bounds `thm:omni:tsrate`,
       `thm:omni:gaussnd`); (d) every-world omni-observance for non-atomic priors in infinite dimension (FF Prob 11.54;
       partial: `thm:omni:entropy`, `thm:omni:doob`, `prop:omni:lingauss`); (e) quantum lenses (FF Prob 11.55;
       nothing proved here).
     - Local problems (labels as given; each stated precisely by the writer as a Problem): `prob:omni:minimax`
       (determine the order of $\inf_\pi\sup\{\BReg_\pi(T):H(w)\le H\}$ over OAGSI policies $\pi$ on static classes with $K$
       lenses, as a function of $K$, $H$, $T$; `thm:omni:tsrate` gives $\sqrt{KT\min\{H,\ln K\}}+g(T)$ for every
       unbounded nondecreasing $g$ with $g(0)=0$ and increments at most $\frac12$ tending to $0$, by
       $\varepsilon_t=g(t)-g(t-1)$; lower bounds in terms of $H$ are not established); `prob:omni:amortexplore` (does
       meta-training of a policy head on sampled worlds, with an information-gain bonus, yield a policy that is
       omni-observant in mean on the training class?); `prob:omni:cameronmartin` (omni-observance in mean for
       worlds outside the Cameron–Martin space of a Gaussian prior, with lens schedules that adapt to the data);
       `prob:omni:decomni` (item 15).
     - Table `tab:omni:status` of these problems with what FF4 proves and what remains open (Part 6.6). No
       conjecture is stated: open questions are stated as Problems, as [FF] does.
- **Examples.** The erasure class with $k=3$, $\eta=0.2$; a two-environment class for the threshold policy
  (with [FF, Ex. 11.51]); a linear lens class on the unit sphere of $\R^3$; Gaussian lenses with
  $L_{\KL}=L_g^2/(2\varsigma^2)$.
- **Algorithms.** `alg:omni:threshold` (guarantee `thm:omni:threshold`), `alg:omni:ts` (guarantee
  `thm:omni:ts`(b)), `alg:omni:linear` (guarantee `thm:omni:linear`), `alg:omni:ensemble` (posterior sampling
  by an ensemble of networks: exact Thompson sampling when the ensemble is the class with posterior weights,
  stated as a proposition-level remark; otherwise a heuristic, as reported [Osband2019deep]).
- **Corrections and precisions.** "Precision of \cite[p.~26]{FP}": the last problem is [FF, Pb. 11.48], open.
  "Reading of \cite[p.~28]{FP}": $S_0$ is read as [Hutter2005; Hutter2024] ([FF, Rem. 13.4]). "Reading of
  \cite[p.~1]{FP}": "a grand theorizer, a grand observer" is the conjunction of asymptotic optimality and
  omni-observance in [FF, Def. 11.14].
- **Node count and dimension.** (R1) `cor:omni:nodes` and the lower bound `thm:omni:gaussnd`; (R2) `thm:omni:budgetparam` with node-shared
  parameters ($\Params$ independent of $n$); (R3) zeta prior in `cor:omni:nodes`; (R4) history-dependent
  countable lens sets in `thm:omni:threshold`; (R5)(a)/(b) `cor:omni:team`, swarms; (R5)(c)
  `thm:omni:doob` (lens families indexed by a continuum) and `prop:omni:norate`; (D1) `prop:omni:budgetlower`
  (linear in $\sum_vd_v$); (D2) `thm:omni:budgetparam` (parameter count, not data dimension) and
  `thm:omni:linear` ($\Fdim$); (D3) `prop:omni:norate`, `prop:omni:lingauss` (every dimension); [FF, Pb. 11.54]
  stays open.
- **Deep-RL mixes.** Every route is a mix: deep posterior sampling by ensembles, amortized Bayes by sequence
  models, planning with learned models, linear heads on learned features.
- **OAGSI contribution.** The section is the contribution; Part 6 is its plan.
- **Page plan.** opening paragraphs 1; item 1: 1; item 2: 1.5; item 3: 2; item 4: 2.5; item 5: 1.5; item 6: 1.5; item 7: 6; item 8: 1.5; item 9: 2.5; item 10: 3; item 11: 1.5; item 12: 2.5; item 13: 1.5; item 14: 2.5; item 15: 2.5; item 16: 1.5; item 17: 1.5; item 18: 0.5; item 19: 1.5; item 20: 2; item 21: 1; item 22: 1; item 23: 1.5; closing paragraphs 1; total 46.
- **Keys (core).** Hutter2002 Hutter2005 Hutter2024 Leike2015computability LeikeHutter2015 Leike2016 LattimoreHutter2011 Orseau2010 Orseau2014 Orseau2013 Orseau2013KSA Veness2011 Willems1995 Schmidhuber2010 Sun2011 RussoVanRoy2013 RussoVanRoy2014 RussoVanRoy2016 RussoVanRoy2018 Thompson1933 AgrawalGoyal2017 Osband2013psrl Osband2016rlsvi Osband2019deep Ortega2019meta GrauMoya2024 Lee2023dpt Lin2024transformers Duan2016rl2 Schrittwieser2020 Silver2017chessshogi Silver2018alphazero Hafner2025dreamerv3 Noel2021 KocsisSzepesvari2006 Kearns2002sparse Grill2020mcts Jiang2017bellman Jin2021bellmaneluder Foster2021dec AbbasiYadkori2011 CoverThomas2006 Clarke1990information Rissanen1986stochastic Bernstein2002complexity Albrecht2024 SiegelmannSontag1994 Yang1999information Doob1949 DiaconisFreedman1986 GhosalVanDerVaart2017 FosterGolowichHan2023 Tsybakov2009 Hutter2002fastest Schmidhuber2007godel
- **Keys (optional).** Hutter2000 Hutter2001jcss Hutter2003jmlr Legg2006 LeggHutter2007 Leike2016thesis LattimoreHutter2014 Lattimore2013sample SunehagHutter2015 RingOrseau2011 Everitt2017 AslanidesLeikeHutter2017 Cohen2021bomai Solomonoff1964 Solomonoff1978 Kolmogorov1965 Chaitin1975 Levin1974 LiVitanyi2019 RussoZou2020 LaiRobbins1985 Silver2017zero Silver2016alphago LattimoreSzepesvari2020 BlackwellDubins1962 Kallenberg2002 Turing1936 Rice1953 MadaniHanksCondon2003 PapadimitriouTsitsiklis1987 Kaelbling1998 Silver2021reward Vamplew2022 Reed2022gato AdA2023 Kaufmann2012ts AgrawalGoyal2012 SilverVeness2010 Wang2016learningtorl Deletang2024 Laskin2023ad Schmidhuber2002speed Mikulik2020 Orseau2018lts Osband2018prior

### 5.14 Section 14: `s14_cover.tex` (budget 17 pages)

- **Heading.** `\PartTitle{THE MILLENNIUM PRIZE PROBLEMS AS A CURRICULUM}{LEARNING MACHINES, PROOF SEARCH AND THE LIMITS OF VERIFICATION}\label{sec:cover}`
- **[FP] passages.** p. 18 (C.5, "Either prove or disprove"; the remark on the Riemann hypothesis, not
  endorsed); pp. 18-20 (C.6, the eight sub-problems, "tracking all the intermediary mathematics"); pp. 20-26
  (C.7, the curriculum rule and the six official descriptions; B-23 to B-29); pp. 21-27 (B-30, script counts);
  p. 20 (the route through the Millennium problems, C.13).
  pp. 26-28 (C.9, the Supplementary Referential; C.10, the "Momentary Order of
  Script-Coverage" $S_0,\dots,S_{27}$ and the rule "Extend Script-Coverage by picking from Bibliographies
  Millenium-Referentials."); p. 26 (A26.16 "See file-bibliography for one bibliography.", A26.18 "Mind the
  existence of theories in Artificial Intelligence."); pp. 21-27 (B-30); pp. 29-32 (the file-bibliography,
  which contains [GraesserKeng2019; Goodfellow2016; Prince2023; SuttonBarto2018; Albrecht2024], FP refs. 12,
  11, 34, 40, 2).
- **Passages of Table 5.0.** Row `cover` (69 passages); quoted by their first owner (Part 5.0).
- **[FF] cited.** Definitions 12.2, 12.14, 12.36, 12.56, Problems 12.3-12.6, 12.50, Theorems 12.17, 12.37,
  12.52, Conjectures 12.26, 12.33, 12.57, Propositions 12.39, 12.58, Remarks 10.36, 12.8, 12.18, 12.27, 12.34,
  12.40, 12.51, 12.53, 12.59, 12.61.
  Definitions 13.1, 13.3, 13.6, Propositions 13.2, 13.7, Remarks 13.4, 13.5.
- **[FF] numbers that occur in the content items** (all cited, never reproved): 3.3, 12.40, 12.52, 13.1, 13.2, 13.3, 13.4, 13.5, 13.6.
- **Content.**
  1. [D] `def:cover:block`: a block of scripts $(\mathsf B_1,\dots,\mathsf B_m)$ with a coverage map into the
     components of FF4, and the dependency relation on the components of [FF] and FF4 together.
  2. [P] `prop:cover:insert`: let $((\mathsf S_i)_{i=0}^K,\mathsf C)$ be a script-coverage plan for the components
     $\mathfrak T$ of [FF] with dependency relation $\prec$ ([FF, Def. 13.1]: $\mathsf C(\mathsf S_i)$ is the set of
     components whose definitions or proofs use material of $\mathsf S_i$, and prerequisite-consistency means that
     $\tau\prec\tau'\in\mathsf C(\mathsf S_i)$ implies $\tau\in\bigcup_{i'\le i}\mathsf C(\mathsf S_{i'})$), complete for
     $\mathfrak T_0$ and prerequisite-consistent (for the chain the indices run from $-2$ to $27$). Let a block
     $(\mathsf B_1,\dots,\mathsf B_m)$ cover new components $\mathfrak T'$ ($\mathsf C(\mathsf B_j)\subseteq\mathfrak T'$; the
     coverage of the scripts of the chain is not changed), with a dependency relation $\prec'$ on
     $\mathfrak T\cup\mathfrak T'$ that extends $\prec$, such that no component of $\mathfrak T$ depends on one of
     $\mathfrak T'$ and every $\tau\in\mathfrak T$ on which a component of the block depends is covered by the chain.
     Put $i(\tau)=\min\{i:\tau\in\mathsf C(\mathsf S_i)\}$ (the first script that covers $\tau$) and
     $k_0=\max\{i(\tau):\tau\in\mathfrak T,\ \tau\prec'\tau'\text{ for some }\tau'\in\bigcup_j\mathsf C(\mathsf B_j)\}$ (the
     first covering script of each prerequisite, then the largest of these indices; $k_0=0$ if there is no
     such $\tau$). The plan obtained by inserting the block after $\mathsf S_k$ is complete for
     $\mathfrak T_0\cup\mathfrak T'_0$ if the block covers $\mathfrak T'_0$, and it is prerequisite-consistent iff $k\ge k_0$
     and the block is consistent in itself ($\tau\prec'\tau'\in\mathsf C(\mathsf B_j)$ with $\tau\in\mathfrak T'$ implies
     $\tau\in\bigcup_{j'\le j}\mathsf C(\mathsf B_{j'})$); in particular the insertion after the last script $\mathsf S_K$
     is admissible whenever the block is consistent in itself. Proof: the scripts of the chain keep their
     coverage, the prerequisites of their components (which lie in $\mathfrak T$) and their relative order; since
     the block covers no component of $\mathfrak T$, a prerequisite $\tau\in\mathfrak T$ of a component covered by
     $\mathsf B_j$ is covered at or before $\mathsf B_j$ iff $i(\tau)\le k$, and a prerequisite in $\mathfrak T'$ is covered
     at or before $\mathsf B_j$ iff it is covered by some $\mathsf B_{j'}$ with $j'\le j$. The same proof gives the form
     for parts: the block may be split into parts placed after different scripts of the chain, and a part
     placed after $\mathsf S_k$ is admissible iff $k$ is at least the $k_0$ of that part and every prerequisite in
     $\mathfrak T'$ of a component covered by a script $\mathsf X$ of the part is covered by a script of the block
     that comes no later than $\mathsf X$. By [FF, Prop. 13.2], an order of the block (or of a part) that is
     consistent in itself exists whenever the transitive closure of $\prec'$ on $\mathfrak T'$ is a strict partial
     order.
  3. *The deep-learning and reinforcement-learning block.* ‡
     - `prop:cover:order` [P, via FF Prop 13.2]. Place the parts $\mathsf B^{(k)}$ of item 5 directly after
       $\mathsf S_k$, each in an order consistent in itself. The script graph (an arc $\mathsf X\to\mathsf Y$ when
       $\mathsf Y$ covers a component with a prerequisite whose first covering script is $\mathsf X\ne\mathsf Y$, together
       with the arcs $\mathsf S_i\to\mathsf S_{i+1}$ of the chain) is acyclic; hence a topological enumeration exists,
       and every topological enumeration that keeps the parts at their places restricts to the order of
       [FP, p. 28] on $\mathsf S_0,\dots,\mathsf S_{27}$. Proof: every arc goes forward in the order
       $\mathsf S_{-2},\mathsf S_{-1},\mathsf S_0,\mathsf B^{(0)},\mathsf S_1,\dots,\mathsf S_{27},\mathsf B^{(27)}$ (empty parts
       omitted). Arcs between scripts of the chain go forward because the plan of [FF] is
       prerequisite-consistent (the hypothesis of `prop:cover:insert`, taken from [FF, Def. 13.1, Table 13.1]
       and not re-checked in FF4); an arc into $\mathsf B^{(k)}$ comes from a script $\mathsf S_i$ of the chain with
       $i\le k$ (definition of the indices in item 5), from a part placed earlier, or from an earlier script of
       $\mathsf B^{(k)}$; no arc leaves the block towards the chain, since no component of [FF] depends on one of
       FF4. The arcs from the chain into the block are listed in `tab:cover:block`: from $\mathsf S_{-2}$,
       $\mathsf S_{-1}$ and $\mathsf S_0$ into $\mathsf B^{(0)}$ and into later parts; from the group
       $\mathsf S_1$-$\mathsf S_3$ (linear systems, matrix exponentials and Jordan forms, Picard-Lindelöf,
       Kolmogorov, Fokker-Planck and McKean-Vlasov equations, Hamilton-Jacobi-Bellman equations, Sobolev
       spaces, semigroups) into $\mathsf B^{(3)}$ and into later parts; from each later group of
       [FF, Table 13.1] into the parts placed after it.
     - Algorithm `alg:cover:order` "Indices and topological enumeration" (the indices $k_0$ of item 5 by recursion
       along $\prec'$, then Kahn's method); guarantee `prop:cover:order`.
  4. Table `tab:cover:block`: the block (about 20 texts), each with the FF4 sections it serves and the
     reason it is admissible, and, for each part $\mathsf B^{(k)}$ of item 5, its components with their indices
     and the arcs from the chain into it. The texts: the five deep-learning and RL titles of [FP]'s own file-bibliography (licensed
     by A26.16); standard texts licensed by "Mind the existence of theories in Artificial Intelligence"
     (A26.18): [ShalevShwartzBenDavid2014; BoucheronLugosiMassart2013; Wainwright2019; Vershynin2018;
     Puterman1994; BertsekasTsitsiklis1996; Borkar2008; LattimoreSzepesvari2020; CesaBianchiLugosi2006;
     BellemareDabneyRowland2023; Bronstein2021; Carmona2018probabilistic; LiVitanyi2019]; $\mathsf S_0$ is read as
     [Hutter2005; Hutter2024] ([FF, Rem. 13.4]); the prepended $\mathsf S_{-2}$ [Kallenberg2002; Williams1991;
     CoverThomas2006] and $\mathsf S_{-1}$ [Sipser1997; LiVitanyi2019] of [FF, Rem. 13.5] stay.
  5. The placement, computed from the prerequisites. As in [FF, Prop. 13.2], the block is cut into component
     scripts: $\mathsf c(\tau')$ is the material of the texts of `tab:cover:block` that the FF4 component $\tau'$
     uses, and it covers exactly $\{\tau'\}$. The index of $\tau'$ is
     $k_0(\tau')=\max\big(\{0\}\cup\{i(\tau):\tau\in\mathfrak T,\ \tau\prec'\tau'\}\cup\{k_0(\tau''):\tau''\in\mathfrak T',\ \tau''\prec'\tau'\}\big)$,
     well defined because $\prec'$ is acyclic on $\mathfrak T'$; material of a script of the chain that $\tau'$ uses
     without an [FF] number counts as a dependence on the [FF] component that supplies it in [FF, Table 13.1]
     (for example the global Picard-Lindelöf theorem [FF, Thm. 5.33] for `prop:flow:resnetode`). The first
     covering script $i(\tau)$ of an [FF] component is read from [FF, Table 13.1]: the first row whose
     material the statement or the proof of $\tau$ uses (by [FF, Def. 13.1] a component is covered by every
     script whose material it uses), a row that groups several scripts counting with its last index; since
     the table does not split grouped rows, this value is an upper bound for $i(\tau)$ and therefore
     admissible. The part $\mathsf B^{(k)}$ consists of the scripts $\mathsf c(\tau')$ with $k_0(\tau')=k$, in an order
     that extends $\prec'$ ([FF, Prop. 13.2]), and it is placed directly after $\mathsf S_k$; by `prop:cover:insert`
     (form for parts) and `prop:cover:order` the extended plan is then prerequisite-consistent whenever the
     plan of [FF] is. The whole block after $\mathsf S_{27}$ is always admissible and is the fallback for a
     component whose index cannot be read from [FF, Table 13.1]. Instances: `thm:found:uniform`
     ([FF, Lemma 1.36]: concentration inequalities, row $\mathsf S_{-2}$) and `lem:found:likelihood`
     (chronological environments and the chain rule of relative entropy, rows $\mathsf S_{-2}$ and $\mathsf S_0$) have
     index $0$; `prop:flow:resnetode` ([FF, Thm. 5.33]) and the linear recurrences of Section 7 ([FF, Thms. 5.4, 5.6,
     Props. 5.14, 5.22]: linear evolution, Jordan blocks) depend on [FF] components that use the material of no row
     before $\mathsf S_1$-$\mathsf S_3$, so they have index $3$ and cannot be placed directly after $\mathsf S_0$. The
     extended chain therefore begins $\mathsf S_{-2},\mathsf S_{-1},\mathsf S_0,\mathsf B^{(0)},\mathsf S_1,\mathsf S_2,\mathsf S_3,\mathsf B^{(3)}$,
     and the further nonempty parts are those the computation produces (`alg:cover:order` computes the
     indices and the enumeration). Table `tab:cover:coverage` (texts against FF4 sections and parts) and
     Table `tab:cover:counts` (the counts of [FP]: $54+9+50+38+11+27=189$ scripts in the six reference lists,
     $219$ with the Supplementary Referential; the chain $\mathsf S_0$ to $\mathsf S_{27}$; the size of the block and
     of its parts); the extension rule of [FP, p. 28] and the closure of [FF, Def. 13.6, Prop. 13.7] applied to
     the block.
  6. *Coverage map.* ‡
     - Table `tab:cover:map` (longtable, by page ranges of [FP] 1-32, about three pages): for each range, the
       passage groups of Part 5.0 and the FF4 labels formalizing them (generated from the registry and
       Part 5.0); groups formalized only in [FF] carry the FF number; the OPEN passages of pp. 17-26 and A31.32
       carry the numbers of [FF, Section 12] and a pointer to `tab:cover:problems` (no claim); NONMATH passages
       are marked "not formalized (non-mathematical)".
     - Table `tab:cover:scripts`: for every script of the chain (indices of [FF, Def. 13.3] and
       [FF, Rem. 13.5]), the FF4 components whose statements or proofs use its material, by label, and "none"
       where nothing applies: $\mathsf S_{-2}$ (probability and information) → `thm:found:uniform`,
       `lem:found:likelihood`, `thm:learn:covering`, `thm:learn:infogen`, `thm:dims:barron` (by Maurey's lemma),
       `thm:omni:budgetparam`,
       `thm:omni:entropy`; $\mathsf S_{-1}$ (computability) → `lem:omni:computable`, `cor:omni:nodeep`,
       `prop:cover:nobound`, `prop:cover:levin`; $\mathsf S_0$ (universal AI) → `lem:found:likelihood`,
       `prop:omni:exactrnn`, `thm:omni:budgetparam` and route A of Part 6; $\mathsf S_1$-$\mathsf S_3$ (ODE, PDE,
       functional-analytic PDE) → `prop:flow:resnetode`, `prop:flow:homeo`, `prop:flow:adjoint`, `prop:flow:cnf`,
       the linear recurrences and the Hamilton-Jacobi-Bellman item of Section 7, `thm:learn:mf`,
       `cor:learn:mfoutput`, and in Section 11 `def:oper:operatornet`, `def:oper:kernellayer`, `thm:oper:encdec`;
       $\mathsf S_4$-$\mathsf S_5$ (several complex variables) → none; $\mathsf S_6$-$\mathsf S_7$ (topology) →
       `prop:graph:hodgereward` (the clique complex of [FF, Def. 6.44, Thm. 6.45]); $\mathsf S_8$-$\mathsf S_{10}$
       (manifolds and differential forms) → the low-intrinsic-dimension results of Sections 3 and 10 (cited
       only); $\mathsf S_{11}$-$\mathsf S_{12}$ (Fourier analysis) → `prop:cross:cnnparams`, `rem:cross:pooling`
       ([FF, Def. 3.3, Prop. 3.9]), `prop:oper:fourierexact`, `rem:dims:rfkernel`; $\mathsf S_{13}$-$\mathsf S_{16}$
       (algebra) → `prop:cross:attnequiv`, `def:sets:setnet`, `prop:conf:symm`, `prop:conf:weightsym`,
       `prop:conf:tensorgame`; $\mathsf S_{17}$ (quantum mechanics) → the quantum remark of Section 11 (route J;
       [FF, Rem. 11.41, Pb. 11.55]; no claim); $\mathsf S_{18}$-$\mathsf S_{21}$ (quantum fields, Yang-Mills and gauge
       theory, symmetry) → none; $\mathsf S_{22}$-$\mathsf S_{23}$ (algorithms, bounded arithmetic and complexity)
       → the complexity results cited in Section 5 (POMDP planning, decentralized POMDPs), the
       PPAD-completeness of Nash equilibria cited with `thm:sets:shapley`, `thm:conf:placement` and
       `alg:conf:construct` (chip placement; greedy selection is [FF, Thm. 10.32]) and the hardness results of item 11;
       $\mathsf S_{24}$-$\mathsf S_{25}$ (number theory) → `prop:sets:randomcount` and `cor:omni:nodes` (the zeta law
       of [FF, Prop. 7.18]); $\mathsf S_{26}$ (Millennium Prize Problems) → `tab:cover:problems` (recorded, no
       claim); $\mathsf S_{27}$ (OAGSI I) → Section 13 (through [FF, Defs. 11.10, 11.14]), `prop:polexp:commit`
       ([FF, Thm. 11.35]), the lenses as arms of Section 6 ([FF, Def. 11.10]), the swarm remark of Section 9
       ([FF, Rem. 11.47]) and Part 6. This table records use of material; the placement of item 5 is computed
       from first covering scripts and may put a component that uses the material of a late script into an
       early part.
  7. [D] `def:cover:proofmdp`: the proof-search MDP of a formal system with a sound and decidable proof
     checker: states (goal, proof state), actions tactics, deterministic transitions, reward $1$ exactly when the
     checker accepts a complete proof, horizon $\Hor$. [P] (in the definition's remark) with a sound checker
     every rewarded episode contains a proof, so the reward cannot be obtained without solving the task.
  8. [P] `prop:cover:nobound`: there is no computable $b\colon\N\to\N$ such that every valid first-order formula
     of length $\ell$ (in a fixed complete proof calculus) has a proof of length at most $b(\ell)$; otherwise
     validity would be decidable by enumeration, contrary to the undecidability of first-order validity
     [Turing1936, Section 11]; the same argument applies to every recursively axiomatized theory
     whose set of theorems is undecidable (a hypothesis of the statement, not a result attributed here).
     Incompleteness [Godel1931; Rosser1936] is cited only as context: it concerns true sentences without
     proof, not the length of proofs. Consequence: no curriculum and no learned policy yields a computable
     bound on the length of proof-search episodes that is uniform over theorems.
  9. [P] `prop:cover:levin` with `alg:cover:levin` (Levin search with a learned prior): for a verifier $\mathsf V$
     and a sub-probability $\pi$ on programs (for example $\pi(p)=2^{-\ell(p)}$ on a prefix-free set, by Kraft's
     inequality, or the output of a trained policy network), the procedure that in phase $i=1,2,\dots$ runs
     every program $p$ for $\lfloor2^i\pi(p)\rfloor$ steps (verification included) finds a solution, if program
     $p$ finds one in $t_p$ steps, within fewer than $4t_p/\pi(p)$ steps in total (phase cost at most $2^i$; $p$
     completes in phase $\lceil\log_2(t_p/\pi(p))\rceil$). Attribution: [Levin1973; Hutter2002fastest;
     LiVitanyi2019]; the policy-guided tree version [Orseau2018lts] [C]. Reading: a learned policy improves
     the constant $1/\pi(p)$ and nothing else.
  10. Table `tab:cover:problems`: the eight sub-problems of [FP, pp. 18-20] (Navier-Stokes, Riemann, Yang-Mills,
     P versus NP, Hodge, Birch and Swinnerton-Dyer, Collatz, "$\Df$ as a continuum") and the Poincaré
     conjecture, with the official descriptions [CMI2006; Fefferman2006; Bombieri2006; JaffeWitten2006; Cook2006;
     Deligne2006; Wiles2006; Milnor2006], with their formal statements in [FF] (Problems 12.3-12.6, Definition 12.36, Problem 12.50,
     Definition 12.14 and Theorem 12.17, Conjectures 12.26, 12.33, Theorem 12.52, Definition 12.56 and
     Conjecture 12.57, Section 9 of [FF]), their status (open; the Poincaré conjecture is a theorem, Perelman,
     [FF, Thm. 12.52]), and what learning machines have done on related tasks, as reported: formal
     olympiad-level proofs [Hubert2026alphaproof], geometry [Trinh2024alphageometry; Chervonyi2025ag2],
     program search for constructions [RomeraParedes2024funsearch; Novikov2025alphaevolve], algorithms for
     matrix multiplication and sorting [Fawzi2022alphatensor; Mankowitz2023alphadev], approximately
     self-similar blow-up profiles for the three-dimensional axisymmetric Euler equations, found numerically
     with physics-informed neural networks [Wang2023blowup] (numerical evidence, not a proof, for the
     three-dimensional axisymmetric Euler equations; no claim on the Navier-Stokes problem).
  11. [C] Barriers and hardness relevant to learning machines: relativization [BakerGillSolovay1975], natural
     proofs [RazborovRudich1997]; cryptographic hardness of learning [KearnsValiant1994]; NP-hardness of
     training a three-node network [BlumRivest1992] and $\exists\mathbb R$-completeness of training
     [Abrahamsen2021]; Collatz: almost all orbits attain almost bounded values [Tao2022collatz], generalized
     Collatz problems are undecidable [Conway1972], stopping times [Terras1976stopping], survey [Lagarias1985].
  12. [R] "Mathematics first, machines next" (C.3) as the order of this paper; the corrections of [FF] to the
     transcriptions of the official descriptions are cited (Remarks 12.8, 12.18, 12.27, 12.34, 12.51, 12.53) and
     the remark on the Riemann hypothesis ([FF, Rem. 12.40]) is repeated in one sentence.
  13. [R] The query of [FP, p. 26] is recorded verbatim; the plan covers the mathematics of FF4 and is not a
     claim that the query is fulfilled.
- **Examples.** Levin search for the inversion of a function on $\{0,1\}^8$ with a uniform and with a learned
  prior; the proof-search MDP of a two-line proof; the computation of the index $k_0$ for `thm:found:uniform`
  (index $0$), `lem:found:likelihood` (index $0$) and `prop:flow:resnetode` (index $3$), and the resulting
  beginning $\mathsf S_{-2},\mathsf S_{-1},\mathsf S_0,\mathsf B^{(0)},\mathsf S_1,\mathsf S_2,\mathsf S_3,\mathsf B^{(3)},\dots$ of the extended chain.
- **Algorithms.** `alg:cover:order` (indices $k_0$ and Kahn's topological enumeration of the extended chain;
  guarantee `prop:cover:order`), `alg:cover:levin` (guarantee `prop:cover:levin`).
- **Corrections and precisions.** "Precision of \cite[p.~18]{FP}": "Either prove or disprove" is the statement
  form of each problem; none is solved here, and [FF, Rem. 12.40] is cited for the Riemann hypothesis.
  "Precision of \cite[p.~28]{FP}": the chain contains no script on deep
  learning or reinforcement learning, although [FP] relies on both; the block fills this, within FP's own
  licences.
- **Node count and dimension.** [R] A curriculum is a data-node system whose nodes are problems; their number
  may be finite, random or growing (R1)-(R4); `prop:cover:levin` holds per problem and `prop:cover:nobound` for
  every enumeration of problems. (D1) [P, from `prop:cover:levin`] Inversion of $f$ on $\{0,1\}^d$ (find $x$
  with $f(x)=y$), each candidate checked in $t$ steps: Levin search with the uniform prior $\pi=2^{-d}$ on
  the $2^d$ programs "output $x$, then check $f(x)=y$" stops after fewer than $4\cdot2^dt$ steps, exponential in
  $d$; with a learned prior $\pi$ on programs it stops after fewer than $4t_p/\pi(p)$ steps for every program
  $p$ that finds a preimage in $t_p$ steps, so learning changes the factor $1/\pi(p)$, not the form of the
  bound. (D2), (D3): no statement; the regimes of Part 3 are reproduced by Section 14 as a table (which
  section treats which regime).
- **Deep-RL mixes.** Reinforcement learning on proof-search MDPs with verifier rewards; learned priors for
  Levin search.
- **OAGSI contribution.** A sound checker makes verification a reward channel that cannot be gamed, and
  `prop:cover:nobound` shows that it cannot be made uniform over theorems: an agent can become
  omni-observant on such a channel without becoming omniscient ([FF, Def. 11.14]); the parts of the block
  that serve Section 13 are placed by item 5, where their prerequisites are covered.
- **Page plan.** opening paragraphs 1; item 1: 0.5; item 2: 1.5; item 3: 1.5; item 4: 1; item 5: 2; item 6: 4; item 7: 0.5; item 8: 1; item 9: 1.5; item 10: 1; item 11: 0.5; item 12: 0 and item 13: 0 (two sentences each, written in the closing paragraphs); closing paragraphs 1; total 17.
- **Keys (core).** Hubert2026alphaproof Trinh2024alphageometry Chervonyi2025ag2 RomeraParedes2024funsearch Novikov2025alphaevolve Fawzi2022alphatensor Mankowitz2023alphadev Wang2023blowup Tao2022collatz Conway1972 Terras1976stopping Lagarias1985 BakerGillSolovay1975 RazborovRudich1997 KearnsValiant1994 BlumRivest1992 Abrahamsen2021 Levin1973 Hutter2002fastest Orseau2018lts LiVitanyi2019 Godel1931 Rosser1936 Turing1936 Perelman2002 Perelman2003 CMI2006 Fefferman2006 Bombieri2006 JaffeWitten2006 Cook2006 Deligne2006 Wiles2006 Milnor2006 GraesserKeng2019 Goodfellow2016 Prince2023 SuttonBarto2018 Albrecht2024 ShalevShwartzBenDavid2014 BoucheronLugosiMassart2013 Wainwright2019 Vershynin2018 Puterman1994 BertsekasTsitsiklis1996 Borkar2008 LattimoreSzepesvari2020 CesaBianchiLugosi2006 BellemareDabneyRowland2023 Bronstein2021 Carmona2018probabilistic Hutter2005 Hutter2024 Kallenberg2002 Williams1991 CoverThomas2006 Sipser1997
- **Keys (optional).** Li2022alphacode AroraBarak2009 Krajicek1995 Schmidhuber2007godel

---

## PART 6. THE PLAN FOR OMNI-OBSERVANT ARTIFICIAL GENERAL SUPERINTELLIGENCE (OAGSI)

This part is binding for `s13_omni.tex`, for the OAGSI paragraph of every section (rule H3) and for the front
matter. It fixes the order of the attack, the routes, the statements each route must prove or cite, their
dependencies, and the limits that every writer must state. The statements themselves are those of contract
5.13 and of the contracts named below.

### 6.1 The plan of [FP], quoted and read

[FP] states its programme on p. 1 ("a grand theorizer, a grand observer"), sets the order "mathematics
first, machines next" (pp. 16, 26; FP_digest C.3), lays out the continuum programme "Assume first observal
with infinite capacity and deduce therefrom" (pp. 16-18; C.4), lists eight sub-problems on p. 19
(Navier-Stokes, Riemann, Yang-Mills, P versus NP, Hodge, Birch and Swinnerton-Dyer, Collatz, and "$\Df$ as a
continuum"), gives the curriculum rule on p. 20, formulates the last problem on p. 26 ("Mind the existence of
theories in Artificial Intelligence"; "Query: Build the mathematics at a level that transcends those of the
solutions to the millenium-problems") and fixes on p. 28 the "Momentary Order of Script-Coverage" $S_0,\dots,S_{27}$,
whose first script is "Artificial General Super Intelligence I (Marcus Hutters)", with the extension rule
"Extend Script-Coverage by picking from Bibliographies Millenium-Referentials". [FF, Section 11] formalized the
problem (Definitions 11.1, 11.2, 11.10, 11.14), proved the budget, omni-observance, price and diagonalization
results (Theorems 11.6, 11.19, 11.22, 11.27, 11.31, 11.33, 11.35, 11.38, Corollaries 11.20, 11.34, 11.45,
Propositions 11.37, 11.39, 11.40, 11.43, 11.50) and left four problems open (Problems 11.48, 11.53, 11.54, 11.55).
[FF, Section 13] formalized the chain (Definitions 13.1, 13.3, 13.6, Propositions 13.2, 13.7, Remarks 13.4, 13.5).

FF4 reads the plan as follows. (i) The **spine** is $S_0$: Hutter's universal artificial intelligence, in which
the agent is a Bayes mixture over a class of environments and acts by expectimax (route A). (ii) No DL or RL
script is in FP's chain; DL and RL enter through FP's "See file-bibliography for one bibliography" (p. 26) and
the extension rule, and FF4 inserts a block of DL/RL scripts into the chain in parts $\mathsf B^{(k)}$, each placed
directly after the script $S_k$ computed from the prerequisites of its components (`prop:cover:insert`,
`prop:cover:order`, Section 14, item 5): the extended chain begins $S_{-2},S_{-1},S_0,\mathsf B^{(0)},S_1,S_2,S_3,\mathsf B^{(3)}$, and
the components of Section 7 that use the linear dynamics of [FF, Section 5] cannot come before $\mathsf B^{(3)}$.
(iii) Each further route starts from an existing theory of artificial intelligence, as A26.18 demands, and is
developed in the order of the scripts it needs: routes whose prerequisites lie in $S_0$ and in the early parts
of the block come first. (iv) The
order inside Section 13 is mathematics first (theorems), machines next (algorithm boxes with their
guarantees), as in C.3. (v) The Millennium problems enter as relevance and curriculum only (Section 14); none
is claimed solved, and the query of p. 26 is recorded, never claimed fulfilled.

**Table 6.1 (the spine in script order).** Each route, the scripts of FP's chain or the material of the
inserted block that carry its prerequisites, and the FF4 sections that supply them. The parts of the block
in which this material lies are computed in Section 14 (item 5, `tab:cover:block`), not fixed here.

| Route | Scripts (FF Def. 13.3; block of Section 14) | FF4 sections supplying prerequisites | Main FF4 results |
|---|---|---|---|
| A. universal AI deepened (spine) | $S_0$; $S_{-2}$, $S_{-1}$ of FF Rem. 13.5 | 1, 3, 4, 13 | `thm:omni:budgetparam`, `thm:omni:entropy`, `thm:omni:doob`, `prop:omni:exactrnn`, `cor:omni:finiteexist`, `lem:omni:computable`, `cor:omni:nodeep` |
| C. information-directed exploration | $S_0$; block (bandits, information theory) | 6, 13 | `thm:omni:threshold`, `prop:omni:budgetlower`, `prop:omni:fano`, `cor:omni:team`, `cor:omni:ids` |
| B. Bayesian deep RL, posterior sampling | $S_0$; block (bandits, RL) | 5, 6, 13 | `thm:omni:ts`, `thm:omni:tsrate`, `cor:omni:nodes`, `prop:omni:lingauss`, `alg:omni:ensemble` |
| D. meta-RL, in-context RL with sequence models | $S_0$; block (deep learning, sequence models) | 3, 4, 7, 13 | `prop:omni:exactrnn`, `thm:omni:amortized`, `alg:omni:meta` |
| E. world models, planning, value equivalence | $S_0$; block (RL, planning) | 2, 5, 12, 13 | `prop:walk:valueeq`, `prop:walk:histsim`, `thm:walk:modelplan`, `prop:omni:planner` |
| F. decision-estimation, eluder, linear lenses (frequentist) | block (statistical learning, bandits) | 6, 10, 13 | `prop:omni:dects`, `thm:omni:linear`, `thm:dims:oful` |
| G. self-improvement, search over programs | $S_{-1}$ (computability); $S_{26}$ | none before Section 13 (forward pointer to Section 14) | `rem:omni:selfimprove` (Section 13); `prop:cover:levin`, `prop:cover:nobound` (Section 14) |
| H. teams, swarms, mean fields | block (multi-agent RL, mean-field limits) | 8, 9, 13 | `cor:omni:team`, `thm:sets:meanfield`, `prop:polexp:semibandit` |
| I. continuum and infinite dimension | $S_1$-$S_3$ (analysis, PDE); block (operator learning) | 10, 11, 13 | `thm:omni:entropy`(d), `prop:omni:lingauss`, `prop:omni:norate`, `prop:oper:singular` |
| J. quantum observers | $S_{17}$ (quantum mechanics; context only) | 11, 13 (remarks) | `rem:omni:quantum`; nothing proved, FF Problem 11.55 stays open |

### 6.2 The objects (consistent with [FF, Defs. 11.1, 11.2, 11.10, 11.14])

1. Interaction model ([FF, Def. 11.10]): data-nodes $V$ with count $n=\abs V\in\N_0\cup\{\infty\}$ (fixed, random,
   growing or infinite, [FF, Rem. 11.11]); at each time the agent chooses a lens (an action) $a_t\in\Ac_t$, which
   may depend on the history and is at most countable; it receives an observation $e_t$ (percept, with the
   reward a function of it); environments are chronological semimeasures $\mu(e_{1:t}\Vert a_{1:t})$; a class
   $\mathcal M$ (countable unless stated otherwise) with prior $w$, mixture $\xi=\sum_\nu w(\nu)\nu$, posterior
   $w_t(\nu)=w(\nu)\nu(e_{<t}\Vert a_{<t})/\xi(e_{<t}\Vert a_{<t})$.
2. Information gain $\mathrm{IG}_t(a)=\sum_\nu w_t(\nu)\KL(\nu_t(\cdot\mid h_{<t},a)\Vert\xi_t(\cdot\mid h_{<t},a))$, the
   mutual information between the environment and the next observation under the agent's model
   ([FF, Def. 11.14]); $S_t=\sup_{a\in\Ac_t}\mathrm{IG}_t(a)$.
3. Omni-observance ([FF, Def. 11.14]): for all $\mu\in\mathcal M$ and all $a$,
   $\TV(\xi_t(\cdot\mid h_{<t},a),\mu_t(\cdot\mid h_{<t},a))\to0$ $\Prob^\pi_\mu$-a.s.; uniform omni-observance with
   $\sup_a$ inside. OAGSI: omni-observant and asymptotically optimal in mean, both exactly as in
   [FF, Def. 11.14]; "asymptotically optimal in Cesàro mean" is a weaker property, always named as such.
4. FF4 adds five definitions and nothing else: `def:omni:deepagent` (the deep agent, whose predictive head
   $q_\theta$ replaces $\xi$; when $q_\theta\ne\xi$ every statement says which of the two is meant),
   `def:omni:freq` (frequentist uniform omni-observance of a sequence of predictive kernels, for classes on
   which no prior is used), `def:omni:route` (route = class of environments, class of agents, statements
   proved, open part), `def:omni:omnimean` (omni-observance in mean, implied by FF's almost-sure notion) and
   `def:omni:dec` (the decision-estimation coefficient of route F).
5. Notation fixed for Section 13 (Part 2.3): $\mu$ the true environment, $\nu$ a generic one, $\tilde\nu$ the
   environment drawn from the prior, $\xi$ the mixture, $w,w_t$ prior and posterior, $\eta_t$ the threshold
   sequence, $\kappa\in(0,1]$ the greedy factor ($\kappa\in(0,1)$ for the threshold policy of \cite[Proposition~11.50]{FF}
   on countable action sets), $\varepsilon_t$ exploration coins, $\delta_t$ the slack of
   approximate maximization, $\rho$ the static reward, $\Reg_T$ regret, $\IR$ the information ratio.

### 6.3 Why the spine is Hutter, and where the plan leaves him

1. [FP, p. 28] names $S_0$ "Artificial General Super Intelligence I (Marcus Hutters)"; [FF, Rem. 13.4] reads it
   as [Hutter2005; Hutter2024]. From AIXI FF4 keeps: the Bayes mixture over a class of environments, expectimax
   planning ([FF, Prop. 11.4]), on-policy merging ([FF, Thm. 11.6, Cor. 11.7]) and the chain rule of the
   information budget ([FF, Thm. 11.19]).
2. What fails, and therefore shapes the plan: merging is on-policy only ([FF, Ex. 11.8]), so an agent that
   does not explore does not become omni-observant; AIXI is not computable and computable policies cannot be
   asymptotically optimal on all computable deterministic environments ([FF, Thm. 11.33, Cor. 11.34];
   [Leike2015computability; LattimoreHutter2011]); asymptotic optimality depends on the
   prior [LeikeHutter2015]; the universal prior has infinite entropy, so the budget $H(w)$ is infinite for it
   ([FF, Rem. 11.18]) and the tempered prior is needed ([FF, Prop. 11.17]).
3. Hence the plan: (i) keep the Bayesian skeleton and quantify the budget for classes of neural environment
   models (route A); (ii) obtain omni-observance by information-directed exploration, which FF began
   (route C); (iii) obtain asymptotic optimality by posterior sampling, interleaved with that exploration
   (route B); (iv) replace exact Bayes by learned approximations whose error enters additively (routes D,
   E); (v) where a prior is not wanted, prove frequentist analogues with rates (route F); (vi) teams,
   swarms and the continuum as limits in the count (R5); (vii) state the impossibility for deep agents and
   the open problems. This follows FP's order "mathematics first, machines next" (C.3) and its instruction
   "Mind the existence of theories in Artificial Intelligence." (A26.18): every route starts from an existing
   theory, which is cited.

### 6.4 The routes: statements, status and open parts

Each route below lists: the passages of [FP] it answers (FP_digest C.12, C.13), the class of environments, the
class of agents, the results proved in FF4 [P], those cited [C], and the open part. A route is never a claim
that OAGSI is solved (rule H21). Section 13 presents, in the order of the items of contract 5.13: route A
(items 3-6), route C (items 7-8), route B (items 9-11), route D (item 12), route E (item 13), route F (items
14-15), the lower bounds in the node count and the dimension and the price of omni-observance (items 16-17),
routes H and I (items 18-19), the impossibility (item 20), routes G and J as remarks (item 21), then the
routes table and the open problems (items 22-23); route C precedes route B because the interleaved policy of
`thm:omni:ts`(b) uses the threshold theorem of route C.

**Route A (universal AI deepened; the spine).** FP: pp. 1, 26, 28 (A1.01, A26.13-A26.19, A28.12). Classes:
countable classes of chronological environments; parametric classes $\{\nu_\theta\}$ with
$\sup_{h,a}\KL(\nu_\theta\Vert\nu_{\theta'})\le L_{\KL}\norm{\theta-\theta'}^2_\infty$, among them neural environment models whose
Lipschitz constant in the parameters is bounded by `prop:found:lipschitz` (all weights and biases in $[-B,B]$,
that is, the parameter box $\Theta=[-B,B]^{\Params}$ on which the grid argument of `thm:omni:budgetparam`(a) runs, and all
widths and the input and output dimensions bounded by $\Width$: $L_g\le\Width\,M^{\Depth-1}(\Depth X+\Depth(\Depth+1)/2)$ with
$M=\max\{1,\Width B\}$, as in item 4 of contract 5.13); classes with finite
metric entropy. Agents: Bayes mixtures over grids, dyadic mixtures, the exact Bayes filter realized as a
recurrent network. [P] `thm:omni:budgetparam` (budget $\frac{\Params}2\ln T+O(\Params)$ replacing the infinite $H(w)$ of
continuous classes, \cite[Remark~11.18]{FF}); `thm:omni:entropy` (metric-entropy budget; logarithmic count of
informative steps; sublinear budget $O(T^{1/(1+2s)})$ in (D3)); `thm:omni:doob` (omni-observance for almost
every world under the prior, also for a continuum of lenses); `prop:omni:exactrnn` (exact mixture as a
multiplicative or log-linear recurrent network); `cor:omni:finiteexist` (a computable OAGSI agent with a
recurrent-network belief state and a rate, for finite static classes with rational data); `lem:omni:computable` and `cor:omni:nodeep`
(no network policy with a computable probability readout, or with a decidable or precision-scheduled greedy
readout, is OAGSI on a class containing all computable deterministic environments, from
\cite[Theorem~11.33 and Corollary~11.34]{FF}; exact argmax readouts with undecidable ties are not covered). [C] MC-AIXI-CTW and the redundancy of context-tree weighting
[Veness2011; Willems1995]; computability of AIXI [Leike2015computability]; dependence on the
reference machine [LeikeHutter2015]; self-optimizing mixtures [Hutter2002]; limits of asymptotic optimality
[LattimoreHutter2011]; networks as approximate universal predictors [GrauMoya2024; Deletang2024].
Open: tightness of the parametric budget in the interactive case; the existence part of
\cite[Problem~11.48]{FF} for countable classes of history-dependent environments.

**Route C (information-directed exploration).** FP: pp. 2, 9, 15 (A2.10 "knowing where to look over all things
that may be observed", A9.10, A15.08, A15.11). Classes: countable classes, countable and history-dependent lens
sets. Agents: the threshold policy of \cite[Proposition~11.50]{FF}; information-directed sampling. [P]
`thm:omni:threshold` (high-probability count of non-omni-observant steps; Cesàro regret $O(T^{2/3})$ in static
worlds); `prop:omni:budgetlower` (the order $H(w)/\eta$ of \cite[Corollary~11.20]{FF} is attained up to the factor
2 by an erasure class; the linear dependence on $\sum_vd_v$ in \cite[Theorem~11.27]{FF} cannot be removed);
`prop:omni:fano` (identification needs $T\ge((1-\delta)\ln\abs{\mathcal M}-\ln2)/C_{\mathrm{cap}}$); `cor:omni:team` (teams
of conditionally independent observers divide this by $k$, synergy otherwise, \cite[Example~11.46]{FF});
`cor:omni:ids` (any policy whose information ratio, with $\IG_t$ in the denominator, is at most $K/2$ has
Bayesian regret $\le\sqrt{(K/2)TH(w)}$; it need not be omni-observant; interleaving restores omni-observance);
`prop:polexp:commit`, `lem:polexp:changemeasure` (Section 6). [C] information-directed sampling
[RussoVanRoy2014; RussoVanRoy2018]; knowledge-seeking agents [Orseau2014; Orseau2013KSA]; curiosity and Bayesian
surprise [Schmidhuber2010; Sun2011]; active inference as reported [Noel2021]. Open: the regret part of
\cite[Problem~11.53]{FF}; pointwise asymptotic optimality in mean with a rate (\cite[Remark~11.52]{FF}).

**Route B (Bayesian deep RL and posterior sampling).** FP: pp. 4, 7, 9 (A4.08, A7.10, A9.08). Classes: static
worlds with $K$ lenses; countable classes; linear-Gaussian worlds in every dimension. Agents: Thompson
sampling, interleaved with threshold exploration or with information-greedy coins; ensembles and randomized
prior functions as neural approximations of the posterior. [P] `thm:polexp:inforatio` and
`prop:polexp:tsratio` (Section 6); `thm:omni:ts` (Bayesian regret $\sqrt{\bar\IR TH(A^*)}$; the interleaved policy
is uniformly omni-observant with regret $H(w)/(\kappa\eta_T)+\sqrt{\bar\IR TH(w)}$); `thm:omni:tsrate` (with
information-greedy coins of rate $\varepsilon_t$: $\BReg(T)\le\sqrt{KT\min\{H(w),\ln K\}}+\sum_{t\le T}\varepsilon_t$, and
OAGSI when $\sum\varepsilon_t=\infty$, $\varepsilon_t\to0$; the constant was corrected in this specification);
`cor:omni:nodes` (explicit dependence on $n$, $k_0$ and $\sum_vd_v$; zeta prior for a random count);
`prop:omni:lingauss` (Cameron-Martin form of the posterior error in every dimension; the constants
$(2k+\norm\theta^2_{\mathrm{CM}})/(2N_\lambda)$ and $k/N_\lambda$ were checked). [C] asymptotic optimality of Thompson sampling in general environments [Leike2016]; posterior
sampling for MDPs [Osband2013psrl]; randomized value functions [Osband2016rlsvi; Osband2019deep]; randomized
prior functions [Osband2018prior]; frequentist analyses [AgrawalGoyal2017]; [Thompson1933]. Deep-RL mix: a
neural posterior (ensemble) carries no guarantee unless its approximation error is controlled; FF4 states
this as a hypothesis wherever it is used (`alg:omni:ensemble` is followed by "no guarantee is known"). Open:
information ratios for countable lens sets and history-dependent worlds; approximation error of neural
posteriors along the agent's own history law.

**Route D (meta-RL and in-context RL with sequence models).** FP: pp. 5, 9, 14 (A5.11, A9.20-A9.25, A14.04,
A14.11). Classes: any class with a sampler of the prior (tasks $\theta\sim w$). Agents: sequence models (recurrent
or attention-based) trained by log-loss on histories of the prior; meta-learned policies. [P]
`prop:omni:exactrnn` (the Bayes mixture is a recurrent network); `thm:omni:amortized` (decomposition of the
log-loss of a trained predictor into the Bayes risk and a KL excess; the excess bounds its distance from the
mixture along the training law; the constant $\ln\frac1{w(\mu)}+\frac{\Delta+\sqrt{\Delta/2}}{w(\mu)}$ of part (c) was checked);
`alg:omni:meta`. [C] meta-learning as
amortized Bayesian inference [Ortega2019meta; Mikulik2020]; RL$^2$ and learning to reinforcement learn
[Duan2016rl2; Wang2016learningtorl]; algorithm distillation and decision-pretrained transformers
[Laskin2023ad; Lee2023dpt]; transformers as in-context RL algorithms under stated conditions [Lin2024transformers];
reported adaptation of large agents [AdA2023] (G.20). Precision: an amortized predictor inherits
omni-observance only along the history law on which its KL excess is controlled; the shift between that law
and the law of the acting agent is the open part (local problem `prob:omni:amortexplore`).

**Route E (world models, planning and value equivalence).** FP: pp. 13-16 (mirages, the virtual-to-real
deployment of p. 16; C.13). Classes: MDPs and static worlds with learned models. Agents: planners in a learned
model (search, value iteration, policy optimization). [P] `prop:walk:valueeq` (value-equivalent models give the
same values and greedy policies); `prop:walk:histsim` (history simulation lemma); `thm:walk:modelplan` (planning
loss $\gamma\sqrt{2\varepsilon}/(1-\gamma)^2$ under a uniform KL model error; on-distribution version);
`prop:omni:planner`; `prop:arch:mirage` (mirages as model error). [C] MuZero [Schrittwieser2020] (FP ref. 38);
Dreamer [Hafner2025dreamerv3]; sparse sampling [Kearns2002sparse]; UCT [KocsisSzepesvari2006]; MCTS as
regularized policy optimization [Grill2020mcts]; self-play systems as reported [Silver2018alphazero]. Open: model
error uniform over the future rather than one step; omni-observance of a learned world model.

**Route F (decision-estimation and structural complexity; frequentist).** FP: p. 9 ("How else might an optimal
lens be chosen?", C.13), p. 7 (greedy selection). Classes: finite classes; linear lens classes; classes of
bounded eluder or Bellman-eluder dimension. Agents: posterior sampling as a decision rule; estimation to
decisions; coin exploration on a basis with plug-in greedy choice. [D] `def:omni:dec`; [P] `prop:omni:dects`
(posterior sampling certifies $\DEC_\gamma\le K/(2\gamma)$ in the Bayesian form and $\DEC_\gamma(\mathcal M,\bar M)\le2K/\gamma$ for
finite classes by von Neumann's minimax theorem; frequentist regret of order $\sqrt{KT\ln(\abs{\mathcal M}/\delta)}$ by the
cited estimation-to-decisions theorem); `thm:omni:linear` (frequentist uniform omni-observance with
$\tilde O(\Fdim T^{2/3})$ regret for linear lenses); `lem:dims:elliptic`, `thm:dims:oful` (Section 10). [C]
[Foster2021dec; FosterGolowichHan2023]; [Jiang2017bellman; Jin2021bellmaneluder; RussoVanRoy2013;
AbbasiYadkori2011]. Open: a coefficient of decision-estimation type that characterizes the minimax time to
$\tau$-omni-observance (`prob:omni:decomni`); general function classes with omni-observance.

**Route G (self-improvement and search over programs).** FP: pp. 20, 26 (curriculum; "Mind the existence of
theories in Artificial Intelligence"). Agents: Levin search with a learned prior over proof-producing programs;
self-improving searchers. Section 13 presents the route by the remark `rem:omni:selfimprove`, a forward
pointer; the statements are proved in Section 14: `def:cover:proofmdp`, `prop:cover:nobound` (no computable
bound on proof length), `prop:cover:levin` with `alg:cover:levin`. [C] Hutter's fastest
algorithm for all well-defined problems [Hutter2002fastest]; the speed prior [Schmidhuber2002speed]; Gödel
machines [Schmidhuber2007godel]; Levin tree search [Orseau2018lts]. Status: a route to speed under a computable
verifier; it does not bear on the existence part of \cite[Problem~11.48]{FF}, because a computable
self-improving agent is still diagonalized (`cor:omni:nodeep`).

**Route H (teams, swarms and mean fields).** FP: pp. 13-16 (MARL, swarm, coordinator, multi-observer). [P]
`cor:omni:team`; `thm:sets:meanfield` (Section 9); `prop:polexp:semibandit` (Section 6); [FF] Definition 11.42,
Proposition 11.43, Corollary 11.45, Example 11.46, Remarks 11.44, 11.47, cited. [C] decentralized control is
NEXP-complete [Bernstein2002complexity]; multi-agent RL [Albrecht2024]. Open: decentralized teams with
communication constraints and rates.

**Route I (the continuum and infinite dimension).** FP: pp. 16-18 (continuum programme, "$\Df$ as a
continuum"). [P] `thm:omni:entropy`(d) (budgets in (D3)); `thm:omni:doob` (continuum of lenses);
`prop:omni:lingauss` (Gaussian worlds in Hilbert space); `prop:omni:norate` (no uniform rate on the $\ell^2$ ball;
entropy-dependent rates on ellipsoids); `prop:oper:singular`, `thm:oper:encdec`, `prop:oper:d3lower` (Section 11).
Open: OAGSI with rates for continuum-indexed lens families in general (\cite[Problem~11.54]{FF}).

**Route J (quantum observers).** FP: the quantum references (A30-A32). Nothing is proved; the remark of
Section 11 (item 12 of contract 5.11) and the remark `rem:omni:quantum` of Section 13 record the setting of
\cite[Problem~11.55]{FF}, which stays open.

**Lower bounds and impossibility (all routes).** [P] `prop:omni:budgetlower`, `prop:omni:fano`,
`thm:omni:gaussnd` ($n$ Gaussian nodes of dimension $d$: $\E\norm{\hat\theta-\theta}^2\ge n^2d\varsigma_0^2\varsigma^2/(n\varsigma^2+T\varsigma_0^2)$, attained by
round robin), `prop:omni:price` (the price of omni-observance in the count and the dimension, compared with
\cite[Theorem~11.27]{FF}), `cor:omni:nodeep`, `lem:polexp:changemeasure`.

### 6.5 Dependencies of Section 13 on Sections 1-12 (and one forward pointer to Section 14)

`lem:found:likelihood` (all merging arguments); `prop:found:lipschitz` (neural Lipschitz constants in route A);
`prop:found:pathlaw` (`prop:walk:histsim`); `thm:cross:treeapprox` and `prop:found:netrad` (parameter counts of
neural environment classes); `thm:learn:infogen`, `thm:learn:pacbayes` (information and generalization);
`prop:arch:mirage` and `prop:walk:valueeq` (route E); `thm:walk:fqi`, `prop:walk:lcb` (exploitation without
exploration needs coverage: the frequentist reason for omni-observance); `thm:polexp:inforatio`,
`prop:polexp:tsratio`, `prop:polexp:commit`, `lem:polexp:changemeasure` (routes B, C); `thm:sets:meanfield`
(swarms); `lem:dims:elliptic`, `thm:dims:oful` (route F); `prop:oper:d3lower`, `prop:oper:singular` (continuum);
`prop:flow:collapse` (time scale of observation). `prop:cover:levin` of Section 14 occurs in Section 13 only as
a forward pointer in the remark `rem:omni:selfimprove` (route G); no statement or proof of Section 13 uses it,
and no other later section is used.

### 6.6 What FF4 adds to the open problems of [FF] (Table `tab:omni:status` in `s13_omni.tex`)

| Problem of [FF] | What FF4 proves or cites | What remains open |
|---|---|---|
| 11.48 (existence and computability of OAGSI policies) | `cor:omni:finiteexist` (computable OAGSI agent with a recurrent-network belief state and the rate of `thm:omni:tsrate`, finite static classes); `thm:omni:tsrate`(c) (OAGSI for static countable classes with $H(w)<\infty$, with a rate); `thm:omni:doob` (omni-observance for almost every world); `cor:omni:nodeep` (impossibility for network policies covered by `lem:omni:computable` on classes with all computable deterministic environments); `thm:omni:linear` (frequentist analogue for linear lens classes) | existence for countable classes of history-dependent environments; computability beyond finite classes |
| 11.53 (rates) | `prop:omni:budgetlower` (order $H(w)/\eta$ attained up to the factor 2); `prop:omni:fano`, `thm:omni:gaussnd` (linear in $n\cdot d$); upper bounds `thm:omni:threshold`(c) ($T^{2/3}$, Cesàro), `thm:omni:ts`(b), `thm:omni:tsrate`, `cor:omni:ids` ($\sqrt T$, Bayesian, static, $K$ lenses), `prop:omni:dects` (frequentist, finite classes) | minimax regret of OAGSI policies; pointwise asymptotic optimality with a rate |
| 11.54 (continuum) | `thm:omni:budgetparam` and `thm:omni:entropy` (budgets for non-atomic priors and in (D3)); `prop:omni:lingauss`; `thm:omni:doob` (continuum of lenses); `prop:omni:norate` (no uniform rate) | OAGSI with rates for general continuum-indexed lens families |
| 11.55 (quantum) | nothing beyond a remark | everything |
| the general OAGSI problem of [FP, p. 26] | partial results above, restricted to the stated classes | the problem itself; FF4 makes no claim |

The query of [FP, p. 26], "Build the mathematics at a level that transcends those of the solutions to the
millenium-problems.", is quoted and not claimed to be met; no Millennium problem is claimed solved.

**The no-claim statement** (used verbatim in the closing of Section 13; the last sentence of the abstract,
Part 0.2, says the same): "The general problem of omni-observant artificial general superintelligence, the Millennium Prize
Problems (except the Poincaré conjecture, which is a theorem, \cite[Theorem~12.52]{FF}) and the Collatz
conjecture remain open; this file proves the statements listed in Section~\ref{sec:omni} and in
Table~\ref{tab:omni:status} and makes no claim on the open problems."

### 6.7 How the plan of [FP] is followed (FP_digest C.1-C.13)

- C.1-C.2 (the places of the plan; "a grand theorizer, a grand observer"): Section 13 opens with them and
  reads the programme as \cite[Definition~11.14]{FF}.
- C.3 ("mathematics first, machines next"): every route is first a theorem, then an algorithm box.
- C.4 (the continuum programme): route I and Section 11.
- C.5-C.7 (the Millennium problems as relevance and curriculum): Section 14; nothing is claimed.
- C.8 (the last problem, p. 26): Section 13 and this part.
- C.9-C.10 (Supplementary Referential; the chain $S_0,\dots,S_{27}$ and its extension rule): Section 14 inserts the
  DL/RL block, licensed by A26.16 and A26.18, in parts placed by the computation of its item 5, and keeps
  $S_{27}$ as the objective.
- C.11 (Hutter named once, p. 28): route A, the spine.
- C.12 (omni-observance passages, pp. 1, 2, 5, 8, 9, 14, 15, 16, 17, 20, 26, 28): each is cited at the statement
  that formalizes it (table in `s13_omni.tex`, one row per passage).
- C.13 (other routes in [FP]: p. 4 "a new reinforcement learning algorithm", p. 7 greedy selection, p. 9 "How
  else might an optimal lens be chosen?", p. 14 "Input sensor interpreter other than convolutional neural
  network", p. 16 deployment from the virtual to the real world): routes C and F (lens choice by information
  and by structure), Section 12 (greedy selection with the $1-1/e$ certificate of \cite[Theorem~10.32]{FF},
  `alg:conf:construct`), Section 10 (bandit selection), route E and `prop:arch:mirage` (virtual to
  real), Section 11 (operators as interpreters other than convolutional networks).

### 6.8 Rules for the writer of Section 13

1. Never write that an agent "is OAGSI" unless both halves of \cite[Definition~11.14]{FF} are proved for the
   class at hand; write "omni-observant", "asymptotically optimal in Cesàro mean", "a frequentist analogue" as
   appropriate.
2. Every rate states its hypotheses in the statement: static or not, countable or finite actions, $H(w)<\infty$,
   rewards in $[0,1]$, the choice of $\eta_t$, $\varepsilon_t$, $\delta_t$, $\kappa$ (note that
   \cite[Proposition~11.50]{FF} takes $\kappa\in(0,1)$).
3. Expectations under the prior ($\E_\xi$) and under a fixed environment ($\E_\mu$, with the factor $1/w(\mu)$) are
   never confused; frequentist statements (route F) do not use $w$.
4. Results of [FF] are cited by number and not re-proved, except where a proof is needed for a new constant
   (then "we follow the proof of \cite[...]{FF}").
5. Named systems (MuZero, Dreamer, in-context RL agents) are reported, not used as evidence for theorems.
6. Overlaps are written once (rule H24): `thm:omni:budgetparam`(a) (item 4) is proved directly from
   `lem:found:likelihood` for history-dependent environments with sup-KL; `thm:omni:entropy` (item 5) is stated
   for static classes and refers to that argument for its part (a) (mixture over a net as reference law)
   instead of repeating it; the Fano part of `thm:omni:gaussnd` is `prop:omni:fano`; `def:omni:deepagent` is the
   only definition of a deep agent.
7. The constants of `thm:omni:threshold`(b)-(c), `thm:omni:amortized`(c) and `prop:omni:lingauss` were checked
   when this specification was prepared, and the writer proves them in full; if a constant of any statement
   cannot be confirmed in writing, the statement is given with "an absolute constant $c$" and the proof shows
   the dependence on all parameters.

---

## PART 7. THE BIBLIOGRAPHY

### 7.1 Sources, rules and size

1. The bibliography plan is `DEEP_RL_FORMALIZATION/source/bib_plan.bib`. Every entry is preceded by one
   comment line `% sections: <files>; source: <source>; id: <identifier>` naming the section files that cite
   it (with "(optional)" for a key that occurs only in a line "Keys (optional)"), its source (below) and the
   identifier by which the bibliography step checks it (a DOI, an arXiv identifier, or "none"). The
   bibliography step verifies every entry against Crossref (`https://api.crossref.org`) and OpenAlex
   (`https://api.openalex.org`), queried without any e-mail address or `mailto` parameter and with a generic
   client name, and writes `DEEP_RL_FORMALIZATION/refs.bib` from it. Writers never edit `refs.bib`; a writer
   who needs a key outside the plan asks the coordinator, who verifies it in the same way.
2. Sources, in this order of precedence: (a) **FF**: entries of `MATHEMATICAL_FORMALIZATION/refs.bib`, copied
   verbatim (same key, same fields); (b) **H.2**: the list H.2 of `DLRL_landscape.md` (data confirmed in Crossref
   or OpenAlex when the landscape was written), converted by the templates of 7.2; (c) **H.2 [M]**: entries of
   H.2 marked [M], with every field marked "(r)" omitted (landscape G.15); (d) **new**: entries whose data were
   checked in Crossref or OpenAlex while this specification was prepared (7.5); (e) the entries `FP` and `FF`
   of the present `DEEP_RL_FORMALIZATION/refs.bib`, unchanged.
3. No entry is invented: authors, titles, venues, volumes, numbers, pages and years come from the source or
   from Crossref/OpenAlex; a field that cannot be confirmed is omitted, never guessed. Where the source lists six
   authors and "et al.", the entry has biblatex's `and others`, as [FF] does (`Mirhoseini2020`); the
   bibliography step may complete the list from Crossref or OpenAlex.
4. Format, as in [FF]: no `doi` or `url` field is added (the preamble loads biblatex with its defaults, which
   would print them; [FF]'s entries carry none, except the arXiv `url` of a few FF entries, copied verbatim);
   DOIs are recorded in the comment line only; arXiv preprints carry `eprint` and `archivePrefix = {arXiv}`;
   capitalization of titles as in the source.
5. Keys follow [FF] and H: `FirstauthorYEARword` (with the exceptions already present there, e.g. `BBP2005`,
   `BSS1989`, `E2017`, `CMI2006`, `deFinetti1937`). Citations are written `\cite{Key}`, `\cite[Theorem~2]{Key}`
   for located results whose number has been checked, `\cite[Theorem~11.27]{FF}` for [FF] and
   `\cite[p.~26]{FP}` for [FP] (rule H8, H9).
6. Every entry of the final `refs.bib` is cited at least once; uncited entries of the plan are not printed
   (biblatex prints cited entries only).

### 7.2 Templates

```
@article{Key,       author = {First Last and First Last}, title = {...}, journal = {...},
                    volume = {..}, number = {..}, pages = {a--b}, year = {....}}
@inproceedings{Key, author = {...}, title = {...}, booktitle = {Advances in Neural Information Processing
                    Systems 33 | Proceedings of the International Conference on Machine Learning (ICML 2016) | ...},
                    series = {Proceedings of Machine Learning Research}, volume = {..}, pages = {..}, year = {..}}
@incollection{Key,  author = {...}, title = {...}, booktitle = {...}, series = {..}, publisher = {...},
                    pages = {..}, year = {..}}
@book{Key,          author = {...}, title = {...}, edition = {..}, series = {..}, publisher = {...}, year = {....}}
@phdthesis{Key,     author = {...}, title = {...}, school = {...}, year = {....}}
@techreport{Key,    author = {...}, title = {...}, institution = {...}, year = {....}}
@misc{Key,          author = {...}, title = {...}, year = {....}, eprint = {....}, archivePrefix = {arXiv}}
```

### 7.3 Size and per-section lists

The binding lists are the lines "Keys (core)" of contracts 5.1-5.14. Their union has **446** keys; with `FP`
and `FF` the core bibliography has **448** entries. The lines "Keys (optional)" add **140** further keys, which
the plan also holds (**588** entries in all). Optional keys that a contract names in a [C] list are secondary
references: a writer cites one only when the statement at hand needs it, and the coordinator removes them
first when the cap below is reached. Measured with FF4's preamble (A4, 12pt, FP's text block; a `\nocite` test
compiled by the designer), 518 entries print on 34 pages (about 15 entries per page; [FF]'s 254 entries print
on 15 pages in the same layout), so the 448 core entries print on about **30 pages** and all 588 entries on
about 39. To keep the document at about 350 pages, the printed bibliography is capped at **470 entries (about
31 pages)**: a writer cites at most three works for one statement (the original source and the reference
that contains the stated theorem), and an optional key only when a statement needs it; the coordinator
enforces the cap before the final build. With the front matter (about 5 pages) and the body (315 pages) the
document then has about 350 pages (351 at the cap). Core keys per section (with overlaps):
`s01_found` 34, `s02_arch` 38, `s03_cross` 43, `s04_learn` 49, `s05_walk` 54, `s06_polexp` 73, `s07_flow` 39,
`s08_graph` 27, `s09_sets` 50, `s10_dims` 43, `s11_oper` 28, `s12_conf` 47, `s13_omni` 55 (and 45 optional keys, which include every key cited in Part 6),
`s14_cover` 57.

The references of [FP]'s own file-bibliography that are in scope (landscape H.3) are core keys of the
sections that quote the passages using them. The five references of [FP] outside deep learning and
reinforcement learning (FP refs. 4, 9, 25, 41, 45: astronomy, space research and particle physics) get no
entry; if a section mentions them, it does so through [FP] (`\cite[pp.~29--32]{FP}` with the reference
number).

### 7.4 Deduplication (decisions binding for writers)

One rule decides between two versions of one work (conference and journal versions, a preprint and its
publication, a summary and the full paper): (a) if [FF] or [FP] cites one version, its key is used; (b)
otherwise the version that contains the cited statement in full is used, the journal version when its data
are confirmed, the confirmed version otherwise ([M] marks the unconfirmed fields); (c) the other version is
cited only for content that it alone contains, named at the citation. No FF4 statement cites content of the
dropped versions below, so their entries are not in the plan.

| Key not used | Use instead | Reason |
|---|---|---|
| `Bengio2013tpami` | `Bengio2014` (FF) | same work (journal and arXiv versions); rule (a) |
| `Holzleitner2021lncs` | `Holzleitner2020` (FF) | same work (proceedings and arXiv versions); rule (a) |
| `WilliamsZipser1989` | `Williams1989learning` (FF) | same work, already in [FF]; rule (a) |
| `Jin2020linear` | `Jin2023linear` | conference (COLT 2020) and journal versions of one work; the journal version holds the proofs; rule (b) |
| `KleinbergSlivkinsUpfal2008` | `KleinbergSlivkinsUpfal2019` | conference and journal versions (STOC 2008; Journal of the ACM 2019); rule (b) |
| `Efron2011` | `Efron2011tweedie` | same work, two proposed keys |
| `Orseau2011` | `Orseau2014` | conference (ALT 2011) and journal (Theoretical Computer Science 519, 2014) versions; the journal version, confirmed in Crossref, holds the full statements; rule (b) |
| `BrafmanTennenholtz2002` | `BrafmanTennenholtz2001` | journal version [M] (pages unconfirmed) and confirmed conference version; rule (b) |
| `EvenDarMansour2003` | `EvenDarMansour2001` | journal version [M] (pages unconfirmed) and confirmed conference version; rule (b) |
| `Cai2019neuraltd` | `Cai2024neural` | conference (NeurIPS 2019) and journal (Mathematics of Operations Research 49, 2024) versions; the journal version also contains the Q-learning results; rule (b) |
| `LeikeHutter2018` | `Leike2015computability` (FF) | conference (UAI 2015) and journal (Theoretical Computer Science 716, 2018) versions; FF4 cites only the computability of AIXI, which the conference version contains; rule (a) |
| `Leike2017ijcai` | `Leike2016` (FF) | IJCAI 2017 sister-conference summary of the UAI 2016 paper; rule (a) |
| `Hutter2001ecml` | `Hutter2000` | conference version (ECML 2001) of the technical report, which contains the full theory; rule (b) (optional key) |

Kept as distinct entries: `Mirhoseini2020` (arXiv, "Chip Placement with Deep Reinforcement Learning") and
`Mirhoseini2021` (Nature, "A graph placement methodology for fast chip design"), both in [FF]; and
`Silver2017chessshogi` (the arXiv preprint cited as [FP, ref. 39]) and `Silver2018alphazero` (the Science
paper), whose titles differ; a section cites the preprint only where it refers to [FP, ref. 39]. The plan was
checked for duplicate keys and for duplicate normalized titles (none remain).

### 7.5 Verification status and fields to be checked again

- Entries from [FF] (source FF): printed in [FF]; not changed.
- Entries of H.2 (source H.2): confirmed in Crossref or OpenAlex when the landscape was written; the comment
  line gives the DOI or arXiv identifier from H.2.
- Entries marked [M] (source H.2 [M]): `BousquetElisseeff2002`, `deFinetti1937`, `GraesserKeng2019`, `Hutter2003jmlr`, `HuWellman2003`, `Javed2023`, `Kovachki2023`,
  `Levin1973`, `Prince2023`, `RummeryNiranjan1994`, `RussoVanRoy2016`, `Soudry2018`, `SuttonMahmoodWhite2016`:
  the fields marked (r) are omitted; the bibliography step tries once more to confirm them.
- New entries from the designers' checks (source new): identifiers in the comment lines. Rechecked for this
  specification in Crossref or OpenAlex: `BakerGillSolovay1975` (SIAM J. Comput. 4(4):431-442, 1975:
  confirmed); `BergstraBengio2012` (OpenAlex holds no volume or pages: omitted); `Li2018hyperband` (volume
  18 kept; number and pages omitted, since the records disagree); `Munos2006` (volume 7 kept; pages omitted,
  since the records disagree); `Snoek2012` (pages omitted). `Kaufmann2016` and
  `MaurerPontilRomeraParedes2016` are cited with journal, volume, year (and arXiv identifier) only.
- Titles carrying a mark (r) in an [H] entry (landscape G.15): `Goodfellow2014gan` (proceedings title),
  `Xu2019powerful` (OpenAlex holds a wrong title for its identifier); `Baker2016metaqnn`, `KipfWelling2016gcn`,
  `ZophLe2016nas` are cited as arXiv preprints.

---

## PART 8. RISKS AND THEIR HANDLING

### 8.1 Mathematical risks

| # | Risk | Where | Handling |
|---|---|---|---|
| 1 | A [P] statement whose proof fails in writing | all [P] items | every [P] item was checked at the level of its proof by a designer; the writer writes a complete proof; if it cannot be completed, the statement is weakened (stronger hypotheses, weaker constant) or turned into a cited [C] statement with a precise citation, never kept without proof; the change is reported to the coordinator so that Part 4 and the page plans are updated |
| 2 | A constant in a [P] statement is wrong | in particular the constant $13$ of `thm:walk:fqi`; `thm:omni:threshold`(c); `thm:omni:amortized`(c); `prop:omni:lingauss`; the propagation constants of `prop:oper:discinv`(b); $C$ in `thm:omni:budgetparam`(c); the constant of `prop:oper:montecarlo`(b) | the writer re-derives every constant in the proof and may improve it; a weaker statement is allowed only with a remark in the text explaining the change; if a constant cannot be confirmed it is written "an absolute constant $c$" with the dependence on all parameters shown (Part 6.8, rule 7); the referee recomputes each constant |
| 3 | The constant of the rate theorem | `thm:omni:tsrate` | corrected in this specification: $\BReg(T)\le\sqrt{KT\min\{H(w),\ln K\}}+\sum_{t\le T}\varepsilon_t$ for $\varepsilon_t\le\frac12$ (proof: $\Delta_t\le\Delta^{\mathrm{TS}}_t+\varepsilon_t$, $I_t\ge(1-\varepsilon_t)I^{\mathrm{TS}}_t\ge\frac12I^{\mathrm{TS}}_t$ because the coin is independent of $A^*$ given the history, and $\sum_t\E\Delta^{\mathrm{TS}}_t\le\sqrt{(K/2)T\cdot2H(A^*)}$); a constant $\sqrt{\frac12KT\cdots}$ is not valid; $H(A^*)\le H(w)$ needs a fixed tie order; the exploration times of \cite[Theorem~11.22]{FF} are infinite by the second Borel-Cantelli lemma when $\sum\varepsilon_t=\infty$ and the coins are independent |
| 4 | Traps recorded at the items | `cor:omni:finiteexist` (information gains computed to a precision with margins; the policy head is not claimed to be a ReLU network, since the selection is discontinuous); `prop:omni:lingauss` (lens schedule independent of the observed values; the Cameron-Martin space is prior-null in infinite dimension, hence the prior-average statement); `thm:omni:doob` (dominated lens families with jointly measurable densities, a countable set of played lenses, the stack-of-observations construction for adaptive schedules; the null set cannot be removed); `thm:omni:amortized` (the guarantee holds along the training policy only, on-policy as \cite[Example~11.8]{FF}); `thm:omni:gaussnd` (equality only when $n$ divides $T$; the Fano part uses the uniform prior on $M$ worlds); `thm:omni:entropy` (covering numbers of the parameter set in a metric for which KL is quadratic, not of the function class); `thm:dims:ols` (requires $N\ge d+2$); `prop:sets:federated`(b) (requires $\sum_vq_vM_v$ invertible); `prop:polexp:product`(b) (centralized joint softmax only); `cor:omni:ids` (the information ratio uses $\IG_t$, the information about the environment, in the denominator; omni-observance is not claimed without interleaving) | the referee checks each trap against the proof |
| 5 | A theorem number of an external source is wrong | items marked "(number to check)" or "(r)", e.g. [GolowichRakhlinShamir2020], [Yarotsky2017], [Agarwal2021pg], [AbbasiYadkori2011], [LattimoreSzepesvari2020], [RussoVanRoy2016], [Xu2019powerful], [ShalevShwartzBenDavid2014], [Barron1993], [Goodfellow2014gan] | the writer checks the number in the source; if it cannot be checked, the work is cited without a number (landscape G.4); the referee checks every located citation; the unchecked claim "Lemma 5 of [SchmidtHieber2020]" for parameter-Lipschitz bounds is replaced by `prop:found:lipschitz` |
| 6 | Duplication of [FF] | [FF] already proves approximate value iteration (Prop. 4.50), dimension-free node means (Prop. 1.38), dimension-free linear readouts (Thm. 3.29), the exact "one-to-one" statement (Prop. 10.26), the information budget (Thm. 11.19), omni-observance (Thm. 11.22), OAGSI in static worlds (Thm. 11.31), diagonalization (Thm. 11.33, Cor. 11.34), Thm. 4.10(d), Prop. 10.43(b), Cor. 4.29, Thm. 7.34, Thm. 11.27, Prop. 8.41, Thm. 8.42, Props. 9.52, 9.55 | cited by number, never re-proved; an FF4 result that extends one of them says so in its statement ("extends \cite[Theorem~11.31]{FF} by a rate"); the referee rejects a re-proof |
| 7 | Overlapping statements inside FF4 | `thm:omni:entropy`(a) and `thm:omni:budgetparam`(a)-(b); `prop:omni:fano` and `thm:omni:gaussnd`; `lem:graph:consensus` and `ex:graph:ring`; `thm:learn:sgd` and `cor:learn:parallel`; `prop:walk:valueeq` and `prop:omni:planner` | rule H24 and the "Coordination" remarks of the contracts: written once in full, referred to elsewhere |
| 8 | Hypotheses of neural corollaries silently dropped | `cor:walk:fqinet`, `thm:omni:budgetparam` (neural example), `prop:oper:nngp`, Section 10 regimes, NTK and mean-field statements | every neural statement lists completeness, realizability, concentrability, the kernel or mean-field regime (width, scaling, initialization: landscape G.7) and boundedness of weights, with a remark when the hypothesis is not known to hold for the networks of [FP] (H21) |
| 9 | Exact definitions of [FF] misread | \cite[Definition~11.14]{FF} ("asymptotically optimal in mean"), "static worlds" of \cite[Theorems~11.22 and 11.31]{FF}, \cite[Construction~11.26]{FF} for lens sets of a random count, \cite[Definition~13.1]{FF}, $\kappa\in(0,1)$ in \cite[Proposition~11.50]{FF} | the writer copies the definition from [FF] (`FF_catalogue.md`, `MATHEMATICAL_FORMALIZATION/sections/`) before using it |
| 10 | Cesàro and pointwise asymptotic optimality confused | `thm:omni:threshold`(c), `thm:omni:ts`, `thm:omni:linear`(c) | the threshold policy is stated in Cesàro mean only (\cite[Remark~11.52]{FF}); pointwise asymptotic optimality in mean is claimed only where the expected per-step regret is shown to tend to $0$ |
| 11 | Information-ratio bounds used outside their hypotheses | `thm:omni:ts`, `cor:omni:ids`, `prop:omni:dects` | $\bar\IR\le K/2$ only for finite $K$ and rewards in $[0,1]$; for countable lens sets route B falls back on `thm:omni:threshold`; entropies in nats throughout, as in [FF]; $\TV(P,Q)=\sup_A\abs{P(A)-Q(A)}$ and $\Hel^2(P,Q)=\frac12\int(\sqrt p-\sqrt q)^2$, so that $\TV\le\sqrt2\,\Hel$ |
| 12 | Overclaiming OAGSI or a Millennium problem | Sections 13, 14, abstract, closing paragraphs | Part 6.8 and H21; "solves" and "achieves OAGSI" are forbidden unless both halves of \cite[Definition~11.14]{FF} are proved for the class at hand; the query of [FP, p. 26] is never claimed fulfilled; Problems 11.48, 11.53, 11.54, 11.55 of [FF] stay open; the Poincaré conjecture is recorded as a theorem (\cite[Theorem~12.52]{FF}); no new conjecture is stated |
| 13 | Notation clashes | $K$, $\mathsf K$, $\mathsf J$, $\eta$, $\rho$, $\varrho$, $\kappa$, $W$, $L$, $\ell$, $\sigma$, $\varsigma$ | Part 2.3 and Table 2.5 (rule H22); local meanings declared at first use; one meaning per file; `\Q` never a Q-function; values unnormalized in Sections 5 and 6 and normalized as in \cite[Definition~11.1]{FF} in Section 13 |

### 8.2 Literature risks (landscape Part G)

- G.1: rates for deep ReLU regression are cited with the correction (`SchmidtHieber2020`, `SchmidtHieberVu2024`).
- G.2, G.4: constants and theorem numbers of the literature, rule 5 above.
- G.6: scaling laws (`Kaplan2020`, `Hoffmann2022`) are reported; nothing is derived from them.
- G.7: NTK, lazy and mean-field statements carry their width, scaling and initialization hypotheses
  (Section 4).
- G.8: the "deadly triad" is not a theorem; `prop:walk:divergence` is a counterexample, and remedies are cited
  with their hypotheses.
- G.9: AIXI's optimality is relative to the reference machine (`LeikeHutter2015`); OAGSI over all computable
  environments is impossible for computable policies (\cite[Corollary~11.34]{FF}, `cor:omni:nodeep`).
- G.10: the information-bottleneck account of deep learning is recorded as contested.
- G.11: PPO's clipping has no monotone-improvement theorem; the PPO box says "No guarantee is known" beyond
  \cite[Proposition~10.43(b)]{FF}.
- G.12: the convergence of Monte Carlo Exploring Starts is recorded by variant in `rem:polexp:mces`
  (`SuttonBarto2018` describes the general case as open; `Tsitsiklis2002`, `Wang2020mces`, `Liu2021mces`
  settle cases under their hypotheses; `BertsekasTsitsiklis1996` give a counterexample for a variant); no
  Problem is stated unless a version covered by none of them is confirmed.
- G.13: SARSA(0) and V(0) with linear features converge to a bounded region (`Gordon2000`); for
  SARSA($\lambda$), $\lambda>0$, with function approximation and for neural SARSA no convergence theorem is
  claimed; only the tabular (`Singh2000`) and linear statements are cited.
- G.18: "AlphaGlobe", "AlphaMolstruct", "AlphaProteome" are cited to [FP] only.
- G.19: FP's proposals are formalized as definitions and theorems where a theorem is true (the masked
  placement theorem of Section 12 for the translation between network construction and chip placement); the
  rest is recorded as proposal ("AlphaFold can be AlphaChip-assembled" is not a theorem).
- G.20: reported performance (game ratings, benchmark scores, competition results) is never presented as a
  consequence of a theorem; the AlphaChip dispute is reported with both sides (`Mirhoseini2021`,
  `Goldie2024addendum`).

### 8.3 Production risks

| # | Risk | Handling |
|---|---|---|
| 1 | Page budget overrun (Sections 5, 6 and 13 above all) | budgets $\pm10\%$ (H19); cuts in this order: examples, remarks on related work, cited-only paragraphs, algorithms without a guarantee; theorems with proofs and the regime paragraph are not cut; the bibliography cap is 470 printed entries (Part 7.3) |
| 2 | Page budget underrun (Sections 8, 11) | add the worked examples listed in the contracts and full proofs of lemmas marked as cited (with exact attribution) |
| 3 | Build failures and layout drift | the macros of Part 2.4 are added to `preamble.tex` once by the coordinator; sections use only `\PartTitle`, `\Para`, `\InPara`, amsthm environments, `algorithm2e` boxes and tables within the text width; each section compiles alone with `./build_section.sh sNN_tag`; overfull boxes at most 5pt (H17) |
| 4 | Label drift | labels of other sections only from Part 4; `assemble.sh` reports undefined and multiply defined labels |
| 5 | Coverage drift | after writing, every one of the 667 passages with at least one of the ten tags of Part 5.0 (the 506 of Table 5.0 and the 161 covered by the rules of Part 5.0) is quoted or referred to in its section(s), and the 56 NONMATH-only passages are listed in Section 1; `tab:cover:map` is generated from the final files and the coverage script reports no passage unassigned |
| 6 | Style | guaranteed by `preamble.tex` (Computer Modern 12pt, A4, twoside, FP's margins, header and footer rules, centred bold upper-case part titles with a bracketed upper-case subtitle, bold run-in headings, ruled algorithm2e boxes, numeric citations) when Part 1 is obeyed; a section that loads a package, changes fonts or defines environments is rejected |
| 7 | Sources | only [FP], [FF], the digests of `source/` and the published literature are used; no other formal file of the cycle is opened, cited or mentioned (U9, H1) |
| 8 | Unverified bibliographic fields | Part 7.5; a field that stays unconfirmed is omitted |

---

*End of the specification.*
