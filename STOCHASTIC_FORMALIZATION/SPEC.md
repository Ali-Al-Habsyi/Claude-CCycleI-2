# SPEC — Formal File II: the Proposal "FINAL_PROPOSAL__PRIME_FILE_ (2).pdf" in higher stochastics and statistics, financial mathematics and econometrics

Working directory: `/home/user/claude-ccyclei-2/STOCHASTIC_FORMALIZATION/`

## 0. What is being produced

A single, long, **highly formal mathematics paper** (LaTeX, pdfLaTeX) that "describes and
implements in higher stochastics and statistics, financial mathematics and econometrics, and
only in higher stochastics and statistics, financial mathematics and econometrics" the research
proposal of Ali Najib, referred to as **[FP]** (cite key `FP`; the macro `\FP` prints "[FP]").
The plain-text extraction of [FP] is `source/FP_text.txt` (page numbers of [FP] appear as lone
numbers at page ends). The original PDF is `../FINAL_PROPOSAL__PRIME_FILE_ (2).pdf` (32 pages;
you may look at pages with the Read tool, `pages` parameter).

A companion paper already exists: **Formal File I** (cite key `FF1`, macro `\FFI` prints
"[FF1]"), `../FINAL_PROPOSAL__MATHEMATICAL_FORMALIZATION.pdf`, sources in
`../MATHEMATICAL_FORMALIZATION/sections/`. It formalized [FP] in general higher mathematics
and statistics. You MAY read it for orientation (e.g. which [FP] passages exist, what was
corrected), but the present paper must be **self-contained**, must be **written anew**
(no copying of its text), and must take the **stochastic / statistical / financial /
econometric point of view** throughout. You may cite [FF1] for purely deterministic facts
(e.g. linear algebra of the Fibonacci matrix, analysis of the Navier–Stokes formulation)
in one clause, e.g. "the deterministic computations are carried out in \cite{FF1}"; never
rely on [FF1] for a statement you use in a proof unless you also restate it precisely.

### The user's requirements (all mandatory)
1. Describe and implement every part of [FP] that has mathematical content in **higher
   stochastics and statistics, financial mathematics and econometrics ONLY**. Concretely: every
   numbered result (theorem, proposition, lemma, corollary) must be a result of probability
   theory, stochastic processes/analysis, mathematical statistics, information theory in its
   statistical use, financial mathematics (arbitrage theory, pricing, hedging, portfolio
   theory, risk, insurance mathematics, market microstructure), or econometrics (time series,
   panel data, identification, estimation, inference, structural models) — or an auxiliary
   lemma used in such a result. Deterministic mathematics (linear algebra, ODE, geometry,
   algebra) enters only as a tool inside such results. No software engineering, no hardware,
   no product names except as names of formal objects that are then defined mathematically.
2. Be very elaborate: definitions, theorems, complete proofs, examples, remarks.
3. Account for **variation over the count of data-nodes** (number `n` of data-nodes fixed but
   arbitrary; random; growing in time; `n -> infinity`; a continuum of nodes).
4. Account for **high-dimensionality of the data at any data-node** (`d_v` large, `d_v >> N_v`,
   `d_v = infinity`, i.e. separable Hilbert/Polish-space valued data).
5. **Use the mathematics already in [FP]** (matrix exponentials, Jordan blocks, the Fibonacci
   matrix, the ODE "location equals acceleration", the obs-CNN tree and `CombPer` loss tensors,
   the rewards `r̂_i = L_{s_i} - L_{s_{i-1}}`, `r̃_i = -r̂_i`, the hypersimplex illustration, the
   DL-StarSystem of order n (Figure 1 of [FP]), synchronization in index, "Financial Time
   Series Databases", "databases on elementary trade", Hubble's-law domain constants, the ε-δ
   continuity definition, the Navier–Stokes formulation (0.1)–(0.11), the Turing-machine
   definitions of P and NP, Hodge, the BSD L-series, Perelman's papers, script-counts). Where
   [FP]'s mathematics is incorrect, give the correct statement with proof and add a neutral
   `remark` titled `\begin{remark}[Correction to {\cite[p.~10]{FP}}]`.
6. Formalize the plan to tackle the **last problem: Omni-Observant Artificial General
   Superintelligence (OAGSI)**, *starting from Marcus Hutter's universal AI (AIXI)*
   ("Artificial General Super Intelligence I (Marcus Hutters)" in [FP]'s "Momentary Order of
   Script-Coverage", p. 28) — in stochastic / financial / econometric terms.
7. Style must mimic [FP] exactly (guaranteed by `preamble.tex`: Computer Modern 12pt, A4,
   twoside, same margins, header/footer rules, bold run-in headings, centred bold upper-case
   part titles with a roman bracketed subtitle, algorithm2e `ruled` boxes, biblatex).
8. Formality of a highly formal paper in mathematics.

## 1. Hard rules for every section file

* Write ONLY your file `sections/<name>.tex` (and, if you need new references,
  `bib/<name>.bib`). Never edit `preamble.tex`, `refs.bib`, other sections, or other bib files.
* The file starts with exactly one
  `\PartTitle{UPPER-CASE TITLE}{UPPER-CASE BRACKET SUBTITLE}\label{sec:<tag>}`
  (titles/tags are fixed in Section 4 of this SPEC). Do **not** use `\section`, `\subsection`,
  `\chapter`, `\paragraph`.
* Sub-structure: use `\Para{Bold run-in heading.}` (heading text ends with a period; text follows
  on the same line). For numbered subsection-like blocks write `\Para{\thesection.1. Title.}`,
  `\Para{\thesection.2. Title.}`, ... (never a hard-coded section number).
* Theorem-like environments available (shared counter, numbered within section):
  `theorem, proposition, lemma, corollary, conjecture, problem, definition, assumption,
  construction, example, remark, notation`; unnumbered `question*`. Use `proof` (amsthm);
  if a proof ends with a display, put `\qedhere` inside the display.
* Equations: `equation`, `align`, `gather`, `multline` (numbered (k.m)); use `\eqref`.
* Labels: prefix with the section tag: `def:<tag>:...`, `thm:<tag>:...`, `eq:<tag>:...`,
  `prop:<tag>:...`, `lem:<tag>:...`, `cor:<tag>:...`, `rem:<tag>:...`, `ex:<tag>:...`,
  `fig:<tag>:...`, `tab:<tag>:...`, `alg:<tag>:...`, `ass:<tag>:...`.
  Cross-references to OTHER sections are allowed only to `sec:<tag>` labels and to the
  *registry labels* of Section 3 below (exact spelling). Nothing else across sections.
  If you own a registry label you MUST define it exactly (with the content described).
* Citations: `\cite{key}` / `\cite[Theorem~3.1]{key}` / `\cite[p.~7]{FP}`. `refs.bib` already
  holds about 460 verified entries (grep it: `grep -n -i "author.*karatzas" refs.bib`). Use
  existing keys. If you need a reference that is not there, first `grep -i` all of `refs.bib`
  and `bib/*.bib`; if absent, add a correct biblatex entry to `bib/<name>.bib` with a key of
  the form `FirstauthorYEARword`. NEVER invent or guess bibliographic data; if you are not sure
  that a paper exists with that title/venue/year/pages, do not cite it — state the result as
  "classical" and cite a textbook from refs.bib that you are sure contains it.
  Cite [FP] as `\cite[p.~k]{FP}` (renders "[FP, p. k]").
* Allowed packages: those loaded in `preamble.tex` only (amsmath, amssymb, amsthm, mathtools,
  xcolor, graphicx, array, tikz (+arrows.meta, positioning, calc, shapes.geometric,
  decorations.markings), tikz-cd, caption, algorithm2e[ruled,noline], fancyhdr, biblatex,
  hyperref). No `\usepackage` in section files.
* Global macros (use them): `\N \Z \Q \R \C \Prob \E \Var \Cov \Corr \Law \Df` (𝒟_f, the target
  encounter of [FP]) `\Dd \Sp \Ac \Ob \Xc \Yc \Zc \Mc \Hc \Fc \Gc \Bor \Pc \KL \TV \IG \tr
  \rank \diag \supp \Sym \Lip \argmax \argmin \dd \ind \abs{} \norm{} \ip{}{} \CrossDL
  \WalkerDRL \FP \FFI \Filt \Gfilt \Nor \iid \cadlag \plim \convd \convp \vecop \QV{}`.
  (`\Q` = ℚ is used both for equivalent martingale measures and, in Section 12 only, for the
  rationals; `\Filt`=𝔽 a filtration, `\Gfilt`=𝔾 an enlarged filtration, `\Nor` the normal law
  N, `\convd`/`\convp` convergence in distribution/probability, `\QV{X}` quadratic variation
  [X].) Define additional macros only inside your file with a name prefixed by your tag in
  letters (e.g. `\walkerV`), or better avoid new macros.
* Figures: TikZ inside `figure` with `\caption{...}`. Algorithms:
  `\begin{algorithm}[htbp] \caption{...} ... \end{algorithm}`, lines end with `\;`, the last
  line ends with `$\square$` like [FP].
* Tables: plain `tabular` with `\hline` (no booktabs), in `table` with `\caption`, or in
  `center`. Use `p{...}` columns with `\raggedright\arraybackslash` for text. A table must fit
  on one page (no "Float too large").
* Typography: no overfull boxes > 5pt; break long displays with `multline`/`split`/`aligned`.
* **Honesty and rigor (MOST IMPORTANT):**
  - Every `theorem/proposition/lemma/corollary` must be TRUE as stated, with all hypotheses.
  - Either give a complete proof, or attribute it with a precise citation
    ("Theorem (Blackwell \cite{Blackwell1953})", "\cite[Theorem~5.7]{vanderVaart1998}") and
    write "We do not reproduce the proof." Never present someone else's theorem as new; never
    present a sketch as a proof (use `\begin{proof}[Proof sketch]`).
  - Never claim to solve or to have made progress on an open problem (Millennium Prize
    Problems, P vs NP, Collatz, ...). When [FP] is optimistic (e.g. "This, in fact, is not at
    all difficult", p. 18), state neutrally that the problems remain open and explain precisely
    which *established* stochastic/statistical mathematics from their circle is used.
  - Conjectures (e.g. Montgomery's pair correlation, Keating–Snaith, Poonen–Rains, planted
    clique hardness) are stated as conjectures/hypotheses, and conditional results say so.
  - Analogies (e.g. arbitrage holonomy vs. Wilson loops) are labelled as analogies.
  - Prefer fewer, correct, fully proved results over many shaky ones — but be elaborate.
  - Check every constant, exponent, and limit you write. Compute small cases by hand (or with
    `python3`) when in doubt.
* Prose: formal, "we", complete sentences, no bullet-point prose in the body except for lists
  of hypotheses/parts. Each section begins with `\Para{Correspondence with \FP.}` quoting (in
  italics, `\emph{``...''}`) the passages of [FP] being formalized, with page numbers
  (`\cite[p.~k]{FP}`), and saying which formal objects replace them. Each section ends with
  `\Para{Variation over the count of data-nodes and high dimensionality.}` summarizing how that
  section's results depend on `n` and on `d_v` (explicit rates/constants where possible),
  unless these were treated in dedicated subsections (then summarize briefly anyway).
* Length target: as indicated per section (compiled A4 12pt pages).
* Build check: `./build_section.sh <name>` must report **no LaTeX errors, no undefined
  citations, no "Float too large"**, and undefined references only to labels of other
  sections/registry. Fix overfull boxes > 5pt. Look at a few produced PDF pages
  (`_test_<name>.pdf`) with the Read tool to check figures/tables.

## 2. Shared notation (use consistently)

* Probability space $(\Omega,\Fc,\Prob)$; filtration $\Filt=(\Fc_t)_{t\in\mathbb T}$ with
  $\mathbb T=\N_0$ (discrete time) or $[0,T]$ / $[0,\infty)$ (continuous time, usual
  conditions); stopping times $\tau$; $\Fc_\tau$; conditional expectation $\E[X\mid\Gc]$.
* Polish spaces; Borel σ-algebra $\Bor(\Xc)$; $\Pc(\Xc)$ probability measures (weak topology).
  Markov kernel $K:\Xc\to\Pc(\Yc)$, $K(x,\dd y)$; $\mu K=\int\mu(\dd x)K(x,\cdot)$;
  composition "first $L$ then $K$": $(LK)(x,\dd z)=\int L(x,\dd y)K(y,\dd z)$.
* **Data-node system.** Finite or countable index set $V$ of data-nodes, $n=|V|\in\N\cup\{\infty\}$;
  node $v$ carries a Polish data space $\Xc_v$ (typically $\R^{d_v}$, or a separable Hilbert
  space $\Hc_v$: "$d_v=\infty$"), a data process $X^v=(X^v_t)_{t\in\mathbb T}$ or a sample
  $X^v_1,\dots,X^v_{N_v}$; joint law on $\prod_v\Xc_v$. Interlinks: kernels
  $K_{uv}:\Xc_u\to\Pc(\Xc_v)$. Regimes of the node count: (R1) fixed $n$; (R2) arbitrary $n$,
  bounds explicit/uniform in $n$; (R3) random $n$ (random variable $\mathsf n$, or a point
  process of nodes); (R4) growing $n_t$ (nodes arrive over time); (R5) $n=\infty$ (countable,
  or a continuum of nodes in the sense of a measure space of nodes). Regimes of dimension:
  (D1) fixed $d$; (D2) $d\to\infty$ with $d/N\to\gamma\in(0,\infty]$; (D3) $d=\infty$.
* Sample sizes: $N$ (i.i.d. samples), $T$ (length of a time series), panel: $n$ units
  (= nodes) and $T$ periods. Asymptotics: $o_\Prob$, $O_\Prob$, $\convd$, $\convp$.
* Target encounter $\Df$ ([FP]): a random element of a Polish space $\Yc$; loss $L$.
* Lens (oculary): Markov kernel $\ell:\mathcal W\to\Pc(\Ob)$ from world states to observations,
  equivalently a statistical experiment $(\ell(w,\cdot))_{w\in\mathcal W}$.
* MDP: $(\Sp,\Ac,P,r,\gamma)$, transition kernel $P(\dd s'\mid s,a)$; [FP] writes "p(a|s)" for
  transition probabilities; we write $P(\cdot\mid s,a)$ and $\pi(\dd a\mid s)$ for policies.
* Information: $H$, $\KL(\mu\Vert\nu)$, $\TV(\mu,\nu)=\sup_A|\mu(A)-\nu(A)|$, mutual
  information $I(X;Y)$, natural logarithms ($\log$ = $\ln$) unless stated; $\log_2$ binary.
* Finance: assets $S=(S^0,S^1,\dots,S^m)$, numéraire $S^0>0$, discounted prices
  $\tilde S=S/S^0$; trading strategies $\vartheta$; gains $(\vartheta\cdot\tilde S)_t$;
  equivalent (local) martingale measure $\Q\sim\Prob$; $\E^{\Q}$. When data-nodes are assets or
  markets, $m=n$.
* Econometrics: $Y=\mathbf X\beta+\varepsilon$, $\mathbf X\in\R^{N\times p}$; OLS $\hat\beta$;
  projections $\Pi_{\mathbf X}$, $M_{\mathbf X}=I-\Pi_{\mathbf X}$; VAR(p); lag operator $\mathsf L$.
* Universal AI: actions $\Ac$, percepts $\mathcal E$, history $h_{<t}$, environment $\nu$,
  class $\Mc$, prior $w$, mixture $\xi=\sum_{\nu\in\Mc}w_\nu\nu$, posterior $w_t(\nu)$, true
  environment $\mu$, information gain $\IG_t$, lens set $\Lambda_t$.

## 3. Registry of cross-section labels (owner must define them exactly)

Section labels: `sec:prelim`, `sec:lenses`, `sec:obscnn`, `sec:walker`, `sec:dynamics`,
`sec:star`, `sec:count`, `sec:highdim`, `sec:continuum`, `sec:config`, `sec:oagsi`,
`sec:millennium`, `sec:plan`.

* s01 (prelim): `def:prelim:kernel` (Markov kernel, composition), `def:prelim:filtration`
  (filtration, stopping time, adapted/predictable), `thm:prelim:doob` (Doob's martingale
  convergence theorem), `thm:prelim:levy` (Lévy's upward theorem), `thm:prelim:optional`
  (optional stopping), `lem:prelim:ville` (Ville's maximal inequality for nonnegative
  supermartingales), `thm:prelim:ionescu` (Ionescu-Tulcea), `lem:prelim:pinsker`,
  `lem:prelim:chainrule` (chain rules for KL and mutual information), `lem:prelim:dpi`
  (data-processing inequality), `lem:prelim:azuma` (Azuma–Hoeffding), `lem:prelim:mcdiarmid`,
  `thm:prelim:kraft` (Kraft–McMillan), `def:prelim:nodes` (data-node system, regimes R1–R5,
  D1–D3), `tab:prelim:dictionary` (dictionary [FP] → formal object → section).
* s02 (lenses): `def:lenses:lens`, `def:lenses:blackwell` (Blackwell order / garbling),
  `thm:lenses:garbling` (garbling never lowers Bayes risk / value for any decision maker),
  `def:lenses:deficiency` (Le Cam deficiency), `def:lenses:sufficient` (sufficiency),
  `thm:lenses:kelly` (value of a lens in a horse-race market = mutual information),
  `def:lenses:architecture` (the blueprint of [FP] as a stochastic network of kernels).
* s03 (obscnn): `def:obscnn:tree`, `prop:obscnn:count`, `def:obscnn:ustat` (U-statistic of a
  CombPer loss tensor), `thm:obscnn:kalman` (Kalman filter).
* s04 (walker): `def:walker:mdp`, `thm:walker:shaping`, `def:walker:ddc` (dynamic discrete
  choice model), `thm:walker:identification` (non-identification of payoffs up to potentials),
  `thm:walker:occupation`.
* s05 (dynamics): `thm:dynamics:voc` (variation-of-constants solution of the linear SDE /
  VAR), `thm:dynamics:lyapunov` (stationary covariance), `rem:dynamics:fibcorr` (Correction to
  [FP] on the Fibonacci matrix), `thm:dynamics:embedding` (embedding problem for Markov
  generators), `thm:dynamics:grt` (Granger representation theorem).
* s06 (star): `def:star:system` (DL-StarSystem of order n), `prop:star:paths` (count of
  inquiry paths), `thm:star:noarb` (no-arbitrage ⇔ potential / flat connection),
  `thm:star:hodge` (statistical Hodge decomposition of pairwise data), `prop:star:ls`
  (least-squares estimation of node potentials).
* s07 (count): `thm:count:lundberg`, `thm:count:definetti`, `prop:count:neymanscott`,
  `thm:count:apt`, `thm:count:bh`.
* s08 (highdim): `thm:highdim:mp` (Marchenko–Pastur, cited), `thm:highdim:steinjs`
  (James–Stein), `thm:highdim:lasso`, `thm:highdim:fwl`, `def:highdim:domainconst`.
* s09 (continuum): `thm:continuum:ftap`, `thm:continuum:bs`, `thm:continuum:rv`,
  `thm:continuum:hjm`, `thm:continuum:mlmc`.
* s10 (config): `thm:config:consistency`, `thm:config:twostep`, `thm:config:rm`,
  `alg:config:first`, `alg:config:second`, `alg:config:third`.
* s11 (oagsi): `def:oagsi:env`, `def:oagsi:mixture`, `thm:oagsi:dominance`,
  `thm:oagsi:merging`, `thm:oagsi:budget`, `def:oagsi:omni`, `thm:oagsi:omni`,
  `thm:oagsi:diag`.
* s12 (millennium): `def:millennium:ns`, `eq:millennium:ns1` … `eq:millennium:ns11`,
  `prob:millennium:nsA` … `prob:millennium:nsD`, `def:millennium:np`, `def:millennium:hodge`,
  `def:millennium:bsd`, `def:millennium:zeta`, `prop:millennium:zetaindep`.
* s13 (plan): `def:plan:plan`, `tab:plan:coverage`.

## 4. Sections: titles, tags, files, content requirements

Section numbers are automatic in this order: 1 s01_prelim, 2 s02_lenses, 3 s03_obscnn,
4 s04_walker, 5 s05_dynamics, 6 s06_star, 7 s07_count, 8 s08_highdim, 9 s09_continuum,
10 s10_config, 11 s11_oagsi, 12 s12_millennium, 13 s13_plan. (s00_front is written last by
the coordinator.)

In every section: (i) results must be stochastic/statistical/financial/econometric (see §0.1);
(ii) give complete proofs for everything marked PROVE below, and precise citations for things
marked CITE; (iii) include at least two worked examples with explicit numbers; (iv) treat the
node count and the dimension as required by §0.3–0.4.

### s01_prelim — `\PartTitle{STOCHASTIC PRELIMINARIES}{PROBABILITY, FILTRATIONS, MARTINGALES, INFORMATION AND THE DATA-NODE SYSTEM}\label{sec:prelim}` (20–24 pp.)
* Correspondence: [FP] p. 1 "Project Progress-Essay, Research Proposal. (Formalize later)",
  "Outline of Continuous Pursuit", "a grand theorizer, a grand observer"; p. 1 "Financial Time
  Series Databases (Large Scale Cyberspace)", p. 2 "Applications in financial time-series owe
  their origin in databases on elementary trade"; p. 5 "The device subsequently observes,
  learns, observes, learns, ..., until reached terminal criterion" (a stopping time!); p. 8
  "Deployment of algorithms are dependent on synchronization in index" (index sets, time
  changes); "histories may be used since chronology bears more importance" (filtrations).
  State the principle: every [FP] notion ↦ a stochastic/statistical/financial/econometric object.
* Standing conventions: Polish/standard Borel spaces, $\Pc(\Xc)$, weak topology, regular
  conditional distributions and disintegration (CITE Kallenberg2002), Markov kernels and
  composition (Definition `def:prelim:kernel`), Chapman–Kolmogorov.
* Filtrations and stopping times (Definition `def:prelim:filtration`): adapted, predictable,
  $\Fc_\tau$, hitting times are stopping times (PROVE in discrete time); "until reached
  terminal criterion" = a stopping time; Wald's identity $\E S_\tau=\E\tau\,\E X_1$ (PROVE for
  integrable $\tau$).
* Martingales: definitions (sub/super), Doob decomposition (PROVE), Doob's upcrossing
  inequality and convergence theorem `thm:prelim:doob` (CITE Williams1991), uniform
  integrability, Lévy's upward theorem `thm:prelim:levy` (CITE), optional stopping
  `thm:prelim:optional` (PROVE for bounded stopping times), Doob's maximal inequality and
  **Ville's inequality** `lem:prelim:ville` ($\Prob(\sup_t M_t\ge c)\le M_0/c$ for a nonnegative
  supermartingale with $M_0$ constant; PROVE), the likelihood-ratio martingale
  ($dQ|_{\Fc_t}/dP|_{\Fc_t}$ is a $P$-martingale under local absolute continuity; PROVE).
  Continuous-time conventions (càdlàg, usual conditions) stated with CITE (KaratzasShreve1991,
  RevuzYor1999).
* Ionescu-Tulcea `thm:prelim:ionescu` and Kolmogorov extension (state precisely; CITE),
  giving the law of the observe–learn loop (agent ⇄ environment).
* Information: entropy, KL (via densities), TV, Hellinger, mutual information; Pinsker
  `lem:prelim:pinsker` (PROVE or CITE CoverThomas2006), chain rules `lem:prelim:chainrule`
  (PROVE for KL on standard Borel spaces via disintegration), data processing `lem:prelim:dpi`
  (PROVE), Kraft–McMillan `thm:prelim:kraft` (state; PROVE Kraft for prefix codes; CITE
  McMillan1956).
* Concentration: Hoeffding's lemma, Azuma–Hoeffding for bounded martingale differences
  `lem:prelim:azuma` (PROVE), McDiarmid `lem:prelim:mcdiarmid` (PROVE via Azuma on the Doob
  martingale), Bernstein (state, CITE BoucheronLugosiMassart2013).
* Data-node system `def:prelim:nodes`: nodes as stochastic processes indexed by heterogeneous
  index sets (time × location); synchronization in index as a measurable map into a common
  index set; random node count as a point process / random variable; (R1)–(R5), (D1)–(D3)
  precisely defined; the observed σ-algebra $\Fc_S=\sigma(X^v:v\in S)$ for a set $S$ of
  accessible nodes; monotonicity in $S$; the joint filtration of a growing node set. A
  proposition: for nodes observed on unsynchronized index sets, only the marginal laws are
  identified and the joint law ranges over the full Fréchet class (PROVE: any coupling is
  consistent with the data); with a common index the joint law is identified.
* "Financial time series from elementary trade": formalize a trade database as a marked point
  process of trades (times, prices, volumes); prices observed at random times; define the
  previous-tick sampling as a measurable map. (Details of estimation are in Section
  `sec:continuum`; here only the objects.)
* Dictionary `tab:prelim:dictionary` (≈ 35 rows, `\small`, p-columns, may be split into 2–3
  `table` floats each fitting one page, all parts captioned "Table k (continued)" except the
  first): informal term of [FP] | page | formal object (stochastic / financial / econometric) |
  section(s). Rows at least: Reality; Vision/lens/oculary; lens sharpening; interpretation;
  representation; navigation; inspection; correction; [CrossDL]; [WalkerDRL];
  Learner-calibration DRL; Scoper of Parametrization DRL; Walker-calibration DRL; DGN;
  $\Df$ (encounter); feature-collection/identification; obs-CNN tree; CombPer; reward
  specification and loss-configuration; hypersimplex; exploration completion by circularity;
  financial time-series databases; elementary trade databases; synchronization in index;
  virtuality/reality synchronization; simulated mirages; domain constants (Hubble);
  "fixing constant nature"; DL-StarSystem / Starlink order n; intralink; interlink; links of
  links; Scale One (long-range entanglement); multiple observers/swarm/central coordinator;
  matrix exponentials; $\Df$ as a continuum; statistics of the continuum; portal
  discrete/continuum; Mathematical Machine / continuum computing; Millennium curriculum;
  OAGSI; script-coverage plan. Pointers by `Section~\ref{sec:...}`.
* A short remark listing what is not formalized (hardware, software products, logistics,
  [FP] p. 12 "First Practical Detail", p. 15 "Stages of development" items 1–2, URLs).

### s02_lenses — `\PartTitle{INFORMATION STRUCTURES AND THE VALUE OF OBSERVATION}{LENSES AS STATISTICAL EXPERIMENTS, FILTRATIONS AND SIGNALS}\label{sec:lenses}` (22–26 pp.)
* Correspondence: [FP] pp. 1–5, 8–9, 14 (architecture blueprint and Legend One with the arrow
  types interpretation/representation/navigation/inspection/correction; "Pinpointing the
  problems"; Stage 1/Stage 2 deployment; "Representing any target"; "encodings that may cause
  information loss"; "Feature-collection ... thermolens ... indicator-measurement"; "The sense
  of 'lens' is highly general: ... virtual data-collectors over some virtual DataSpace";
  "RL-lens-sharpener-route"; "lens sharpness is adjusted by a learner"; "Exhibitability One";
  "How else might an optimal lens be chosen?"; "simulated mirages for amplification of subsets
  of setting features" p. 14; "virtuality/reality synchronization for simulation pre-deploy"
  p. 1; "engine simulation before robotics" p. 12; "Observation encoding/decoding is not
  necessary for functionality, but is necessary for generation correctness" p. 14).
* Lens = statistical experiment / Markov kernel (`def:lenses:lens`); signals in economics
  (information structures as σ-algebras or partitions); deterministic lenses; product lenses
  (independent sensors).
* Blackwell order `def:lenses:blackwell` (garbling); `thm:lenses:garbling` (PROVE): for every
  decision problem (Polish action space, bounded measurable utility/loss) the Bayes value of a
  garbled lens is not larger; financial reading: every expected-utility investor weakly prefers
  the sharper signal. Blackwell's theorem (converse, finite parameter set; CITE Blackwell1951,
  Blackwell1953, Torgersen1991). Strict improvement example with numbers.
* Le Cam deficiency `def:lenses:deficiency` (via randomizations/kernels, total variation), Le
  Cam distance; deficiency 0 ⇔ Blackwell (for finite parameter sets, CITE LeCam1964); local
  asymptotic normality (define LAN for a parametric family; PROVE LAN for i.i.d. regular
  exponential family or for $\Nor(\theta,1)$ explicitly); Hájek's convolution theorem and the
  local asymptotic minimax theorem (CITE Hajek1970, vanderVaart1998); Fisher information as the
  local "sharpness" of a lens; sharpening a lens = increasing Fisher information (example:
  averaging $k$ readings multiplies Fisher information by $k$).
* Sufficiency (`def:lenses:sufficient`): Fisher–Neyman factorization (CITE), Rao–Blackwell
  (PROVE), sufficiency ⇔ $I(\Df;E(O))=I(\Df;O)$ when finite (PROVE), minimal sufficiency;
  Stage 1/Stage 2 = two-stage procedure (first a representation, then estimation on it); excess
  Bayes risk of an insufficient representation for squared loss = $\E|\E[\Df|O]-\E[\Df|E(O)]|^2$
  (PROVE).
* **Value of a lens in finance** `thm:lenses:kelly` (PROVE): in a horse-race market with $m$
  outcomes and arbitrary odds $o_i>0$, where the bettor distributes all wealth over the outcomes
  each period (proportional betting), the optimal doubling/growth rate with side information
  $Y$ exceeds that without by exactly $I(X;Y)$: $W^*(X\mid Y)-W^*(X)=I(X;Y)$ (CoverThomas2006
  Ch. 6; PROVE it, including that the log-optimal bet is $b^*(x)=p(x)$, resp. $p(x\mid y)$);
  garbling lowers it (DPI); Barron–Cover bound for general markets (CITE BarronCover1988: increase in
  growth rate ≤ I(X;Y)). Connect to [FP]'s "guarantees monetary flow" (p. 1) neutrally.
* Insider information as initial enlargement of filtration: in discrete time with a finite
  horse-race market, the expected additional log-utility of an agent who knows a random
  variable $G$ in advance equals $I(G;\text{outcomes})$ (PROVE in the discrete setting);
  continuous-time statement (Amendinger–Imkeller–Schweizer, CITE AmendingerImkellerSchweizer1998)
  and Jacod's condition (CITE Jacod1985).
* Rational inattention (CITE Sims2003, MatejkaMcKay2015): choosing a lens with a
  mutual-information cost; PROVE that the optimal conditional choice probabilities have the
  logit (Gibbs) form $P(a|w)=\frac{q(a)e^{u(a,w)/\lambda}}{\sum_b q(b)e^{u(b,w)/\lambda}}$ given
  the unconditional choice law $q$ (Matějka–McKay Theorem 1; prove the stationarity condition
  via Lagrange/Gibbs variational principle). This formalizes "How else might an optimal lens be
  chosen?" and "lens sharpness is adjusted by a learner".
* Misspecification ("mirages"): QMLE converges to the KL projection (pseudo-true parameter;
  CITE White1982; PROVE the identification of the pseudo-true parameter as minimizer of KL and
  the consistency under a compact parameter set & uniform LLN, or cite); simulated mirages =
  mixture models / simulated data; simulation-based estimation: indirect inference and the
  method of simulated moments (CITE GourierouxMonfortRenault1993, McFadden1989) with the
  variance inflation factor $(1+1/S)$ for $S$ simulations per observation (PROVE for the simple
  simulated mean estimator). Sim-to-real gap bound $|\E_Pf-\E_{P'}f|\le\Lip(f)W_1(P,P')$
  (Kantorovich–Rubinstein, CITE Villani2009).
* The architecture `def:lenses:architecture`: a finite directed multigraph of modules (Polish
  spaces) with arrows = Markov kernels typed interpretation/representation/navigation/
  inspection/correction; a TikZ figure reproducing [FP]'s blueprint (boxes "Reality",
  "cross-DL", "Learner-calibration DRL", "Scoper of Parametrization DRL", "(simulated) World",
  "Walker DRL (†)", "Walker-calibration DRL", "DGN", "Cross-DL" and the two big boxes, arrow
  labels (1)–(9), ⇆ via `\leftrightarrows`); closed loops ⇒ law of the closed-loop process via
  Ionescu-Tulcea (`thm:prelim:ionescu`). In stochastic terms the architecture is a dynamic
  Bayesian network / state-space model; state that precisely.
* n and d: product of $n$ lenses; Fisher information adds over independent nodes; Blackwell
  order of product lenses (PROVE: products of sharper lenses are sharper); LAN with $d$
  parameters and $d/N\to\gamma$ breaks down (remark, CITE).

### s03_obscnn — `\PartTitle{CROSS-OBSERVATION AS STATISTICAL FEATURE EXTRACTION}{FILTERS OF STOCHASTIC PROCESSES, SYMMETRIC STATISTICS AND RECURRENT STATE-SPACE MODELS}\label{sec:obscnn}` (20–24 pp.)
* Correspondence: [FP] pp. 5–8, 12–13 ("[CrossDL]_{Df}(D_data) →L′ (L_{(i1..in)})_{CombPer}",
  "(L_ij)_{i,j∈{1..n}}", obs-CNN elaboration D ↦ (D_1..D_k) ↦ (D_11..D_kk) ↦ ... ↦
  CombPer((D_{i1..in})), "D is indexable to an order that is exponential to the amount of
  applications of obs-CNN", layers C_i×C_o×K×K, "Feature-collection with considered history of
  feature observation for capture of feature-movement", "[CrossDL] = [CrossCNNRNN]", h_s state
  history, RNN, "Conv3D Network ... attach Conv3D Network to RNN-Network").
* Linear time-invariant filters of weakly stationary processes (discrete time, $\Z$ and
  $\Z^r$ index): spectral representation (Herglotz/Bochner; CITE BrockwellDavis1991); a
  convolution layer maps a stationary process with spectral density $f$ to one with density
  $|\hat h|^2f$ (PROVE for absolutely summable filters); multichannel version (matrix spectral
  densities); parameter count $C_oC_iK^2(+C_o)$.
* The obs-CNN tree `def:obscnn:tree` as a cascade of filter banks with modulus (scattering
  transform of stationary processes): depth-$m$ index set $[k]^m$, count
  $\sum_{j\le m}k^j=(k^{m+1}-1)/(k-1)$ `prop:obscnn:count` (PROVE); tight-frame energy
  conservation in expectation for stationary inputs (PROVE: $\E|x*h_j|^2$ sums to
  $\E|x|^2$ when $\sum_j|\hat h_j|^2\equiv1$); expected scattering coefficients and their
  estimation from one long path: unbiasedness and variance bound under absolutely summable
  autocovariances / mixing (PROVE an $O(1/T)$ variance bound for the sample mean of a
  stationary sequence with summable autocovariances); CITE Bruna2015intermittent, Mallat2012.
* CombPer (`def:obscnn:ustat`): the symmetric group acting on $[n]^m$; orbits = multisets,
  number $\binom{n+m-1}{m}$ (PROVE); the CombPer loss tensor and its symmetrization;
  **U-statistics**: a symmetric kernel of degree $m$ evaluated over node tuples; Hoeffding
  decomposition, unbiasedness and the variance formula, asymptotic normality as $n\to\infty$
  (PROVE variance formula; CITE Hoeffding1948, Serfling1980 for the CLT); V-statistics;
  permutation invariance ↔ exchangeability; **permutation tests** exact level under
  exchangeability (PROVE). Example with $n=5$ nodes, $m=2$.
* Feature filtration: $\Fc_m=\sigma(\text{features of depth}\le m)$; $\E[\Df\mid\Fc_m]$ is a
  martingale; Lévy upward ⇒ convergence; Bayes risk nonincreasing in depth (PROVE).
* Recurrent encoders as state-space models: linear Gaussian state space
  $Z_{t+1}=AZ_t+\eta_t$, $Y_t=CZ_t+\epsilon_t$; **Kalman filter** `thm:obscnn:kalman` (PROVE:
  the conditional law of $Z_t$ given $Y_{1:t}$ is Gaussian with the Kalman recursions; Riccati
  equation), CITE Kalman1960, DurbinKoopman2012; HMM forward recursion (PROVE as Bayes'
  formula); nonlinear filtering recursion (CITE BainCrisan2009); ARMA processes as linear
  recurrent networks (causality/stationarity iff roots outside the unit circle, CITE
  BrockwellDavis1991); GARCH(1,1) as a recurrent volatility filter: weak stationarity iff
  $\alpha+\beta<1$ with $\Var=\omega/(1-\alpha-\beta)$ (PROVE), strict stationarity condition
  $\E\log(\alpha z^2+\beta)<0$ (CITE Nelson1990, Bollerslev1986, Engle1982).
* Learning with dependent data: β-mixing; blocking technique; generalization bound for ERM on
  a finite class from a β-mixing sequence (PROVE a version via independent blocks and Berbee /
  Eberlein coupling—or CITE Yu1994 for the coupling lemma and prove the rest).
* Multimodal lenses: spectrogram / short-time Fourier analysis of locally stationary
  processes (CITE Dahlhaus1997, Priestley1981) as a lens; sound/IR encodings of [FP] p. 7.
* n and d: CombPer counts are polynomial in n for fixed m; U-statistic variance $O(m^2/n)$;
  the Kalman filter cost $O(d^3)$ per step and its high-dimensional failure modes (remark).

### s04_walker — `\PartTitle{THE WALKER AS AN ECONOMIC AGENT}{CONTROLLED MARKOV PROCESSES, DYNAMIC DISCRETE CHOICE AND STRUCTURAL ESTIMATION}\label{sec:walker}` (22–26 pp.)
* Correspondence: [FP] pp. 1, 4–8, 10, 12–13 ([WalkerDRL]: S pixel-value set, A movement,
  R loss-configuration, p(a|s) "device-dependent, to be computed by explorative simulation
  (e.g. by MC)", on-policy π, PPO/SARSA(λ)/DQN; states $s_i=(D_{m_i})$; rewards
  $\hat r_i=L_{s_i}-L_{s_{i-1}}$, $\tilde r_i=-\hat r_i$, "simplest loss-configuration";
  "actions only allow transition between states that are distanced in index by 1"; "Local
  optimum if any action results in negative reward, after which settle for optimal optimum";
  "Indication for completion exploration phase may lie in a detected circularity in random
  traversal"; "Hypersymplectic illustration One" p. 10; POMDP p. 12; "Deep Sea deployment ...
  reconstructible in traversal over every other platform if given the required sensors" p. 1;
  "Time-interval between movements tweakable, e.g. 4 seconds to 4 days").
* MDP `def:walker:mdp` (Borel), policies, value; Bellman operator; **Blackwell's sufficient
  conditions** (monotonicity + discounting ⇒ contraction; PROVE, CITE Blackwell1965,
  StokeyLucas1989); existence of optimal stationary policies (PROVE finite S,A; CITE Borel).
* Loss-configuration rewards `thm:walker:shaping` (PROVE): (a) finite horizon, $\gamma=1$: the
  return of $\tilde r$ telescopes to $L(s_0)-L(s_T)$; every closed path has zero return; (b)
  potential-based shaping $F=\gamma\Phi(s')-\Phi(s)$ preserves optimal policies and
  $Q^*_{r+F}=Q^*_r-\Phi$ (CITE Ng1999); (c) with zero base reward the discounted value of the
  potential reward is $-\Phi(s)$ for every policy: uninformative; (d) the undiscounted
  difference reward $\tilde r$ under discounting equals a potential reward plus
  $(\gamma-1)$-weighted residual (compute it), so only the discounted average loss matters.
* **Dynamic discrete choice** `def:walker:ddc` (Rust 1987): utility $u(s,a)+\varepsilon(a)$
  with i.i.d. type-I extreme value shocks; social surplus / log-sum-exp; the smoothed Bellman
  operator is a contraction (PROVE); conditional choice probabilities are logit in choice-
  specific values (PROVE via Gumbel max property: max of Gumbels is Gumbel and argmax is
  multinomial logit — PROVE); **Hotz–Miller inversion** (PROVE for logit: value differences =
  log CCP ratios); **identification** `thm:walker:identification` (PROVE): two payoff
  functions that differ by a potential-based term $\gamma\E[\Phi(s')|s,a]-\Phi(s)$ generate the
  same CCPs and transition data; hence payoffs are identified only up to such terms and a
  normalization (CITE Rust1994, MagnacThesmar2002); consequence for [FP]: the loss-
  configuration rewards $\tilde r$ are behaviourally equivalent to (an explicit) other reward —
  state precisely when. Estimation: nested fixed point MLE (consistency & asymptotic normality,
  CITE Rust1987, Rust1994); CCP two-step estimator (CITE HotzMiller1993).
* Estimation of transition kernels from exploration ("computed by explorative simulation (e.g.
  by MC)"): MLE of a finite Markov chain's transition matrix $\hat p_{ij}=N_{ij}/N_i$; PROVE
  it is the MLE; asymptotic normality (CITE Billingsley1961); simulation lemma
  $|V^\pi_P-V^\pi_{\hat P}|\le\frac{\gamma\|r\|_\infty}{(1-\gamma)^2}\max\|P-\hat P\|_1$ (PROVE).
* Exploration completion: "circularity" (first revisit) vs coverage: birthday bound and cover
  times (PROVE: first repetition of i.i.d. uniform draws from M states occurs after
  $O(\sqrt M)$ in expectation; coupon collector $M H_M$); so circularity is not a valid
  completion criterion; replace by the **Good–Turing estimator of the missing mass**
  (PROVE bias bound $0\le\E[N_1/N]-\E[\text{missing mass}]\le1/N$... state exactly the
  classical identity $\E[M_0]=\E[N_1]/N - $ small term, with proof), concentration (McDiarmid),
  CITE Good1953, McAllesterSchapire2000, McAllesterOrtiz2003; Chao1 lower bound for the number
  of states (CITE Chao1984).
* Bandits and experimentation in economics: Gittins index theorem (state; CITE Gittins1979,
  Whittle1980, Weber1992); incomplete learning (Rothschild1974: optimal experimentation may stop
  learning; give the two-armed Bernoulli example qualitatively with CITE); Pandora's box
  reservation values (CITE Weitzman1979). "Local optimum ... settle" ↔ optimal stopping: Snell
  envelope in finite horizon (PROVE backward induction optimality).
* Occupation measures and the hypersimplex `thm:walker:occupation` (PROVE polytope
  characterization of discounted occupation measures; LP formulation, CITE Manne1960,
  Puterman1994); [FP]'s hypersimplex of durations = scaled occupation measures; hypersimplex
  $\Delta(k,m)$ definition (CITE GGMS1987).
* POMDP ↔ Bayesian learning agent: belief MDP (CITE Kaelbling1998), Easley–Kiefer
  (CITE EasleyKiefer1988).
* Platforms ↔ **Lucas critique** (CITE Lucas1976): structural (deep) parameters $(P,u)$ vs.
  reduced-form policy functions; formal statement: a policy estimated on one platform transfers
  to another iff the platforms induce the same sensor-transition kernel (PROVE the "if" by the
  uniqueness of the interaction law); when the environment kernel changes, reduced-form CCPs
  change while structural payoffs stay invariant (example with numbers).
* n and d: state space $\prod_v\Xc_v$ grows exponentially in $n$; sample complexity of
  transition estimation $\propto|\Sp|^2|\Ac|$; CCP estimation in high-dimensional state spaces
  (remark; sieve / Lasso CITE Chernozhukov2018 generally).

### s05_dynamics — `\PartTitle{LINEAR STOCHASTIC DYNAMICS}{VECTOR AUTOREGRESSIONS, COINTEGRATION, MATRIX EXPONENTIALS AND MARKOV GENERATORS}\label{sec:dynamics}` (20–24 pp.)
* Correspondence: [FP] pp. 10–12 ("Example. First (and quick) technicality check": "Sample. Let
  location equal acceleration", One ($x(t)=e^{tA}x_0$, diagonalizable A), Two ($y''-y=0$
  rewritten as first-order system with extended matrices), Three (Jordan block $A^n$), Four
  (Fibonacci matrix, golden ratio, eigenvectors, $x(t)$), "Matrix-exponentials sample
  computations" ($A^k$ formula, nilpotent N, $\tilde A=\lambda I+N$, $e^{t\tilde A}$));
  p. 1 "Path-planning ... pseudospectral control for unknown ocean currents, generalizable to air
  currents"; p. 2 "comparable to temporal basis for time-series"; p. 8 "Time-delay poses no
  obstacle to synchronization over indices that include a time-index".
* Stochastic reading of each [FP] computation: (One) the linear SDE $dX=AX\,dt+\Sigma\,dW$ and its
  **variation-of-constants** solution $X_t=e^{tA}X_0+\int_0^te^{(t-s)A}\Sigma\,dW_s$
  `thm:dynamics:voc` (PROVE via Itô's product rule; CITE KaratzasShreve1991 for Itô), Gaussian
  law, mean $e^{tA}m_0$ and covariance; stationary covariance via the **Lyapunov equation**
  $AV+VA^\top+\Sigma\Sigma^\top=0$ `thm:dynamics:lyapunov` (PROVE existence/uniqueness when all
  eigenvalues have negative real part, $V=\int_0^\infty e^{sA}\Sigma\Sigma^\top e^{sA^\top}ds$);
  (Two) "location equals acceleration" $y''=y$ + noise: the stochastic oscillator / OU in
  position-velocity form; (Three) Jordan blocks: $A^n$ formula (PROVE by induction, correcting
  [FP]'s $(n-1)\lambda^{n-1}$ to $n\lambda^{n-1}$ if needed — verify against [FP] p. 10 and
  [FF1]); VAR(1) $X_t=AX_{t-1}+\varepsilon_t$: stationarity iff spectral radius $<1$ (PROVE
  sufficiency; Wold/MA(∞) representation); Jordan block at eigenvalue 1 of size 2 = I(2)
  behaviour (variance growth $\asymp t^3$; PROVE for the scalar double-sum); impulse responses
  $\Psi_k=A^k$ and hump-shaped transient amplification from non-normality (PROVE for a 2×2
  Jordan block: $\|A^k\|$ grows before decaying when $|\lambda|<1$); (Four) the Fibonacci
  recurrence as the **explosive AR(2)** $Y_t=Y_{t-1}+Y_{t-2}+\varepsilon_t$: companion matrix,
  eigenvalues $\phi$ and $-1/\phi$ (Correction `rem:dynamics:fibcorr`: [FP] states eigenvalues
  $\phi$, $\phi$ and eigenvector $[-\phi\ 1]^\top$ etc. — check the text p. 10 precisely and
  correct every wrong claim neutrally, with proof), least squares in explosive AR(1)
  $Y_t=\rho Y_{t-1}+\varepsilon_t$, $|\rho|>1$: White–Anderson Cauchy limit
  $\frac{\rho^T}{\rho^2-1}(\hat\rho-\rho)\convd$ Cauchy for Gaussian errors, $Y_0=0$ (CITE
  White1958, Anderson1959; PROVE the representation of $\hat\rho-\rho$ and the a.s. convergence
  of $\rho^{-t}Y_t$); unit root: Dickey–Fuller limit $T(\hat\rho-1)\convd\frac{\int W\,dW}{\int W^2}$
  (CITE Phillips1987, DickeyFuller1979; PROVE the consistency at rate $T$ heuristically
  labelled as sketch or prove $\hat\rho\convp1$); stationary case: $\sqrt T(\hat\rho-\rho)\convd
  \Nor(0,1-\rho^2)$ (CITE Hamilton1994 / PROVE via martingale CLT CITE).
* **Cointegration**: definitions; Granger representation theorem `thm:dynamics:grt` (state for
  VAR(1)/VECM $\Delta X_t=\alpha\beta^\top X_{t-1}+\varepsilon_t$; PROVE the I(1)/cointegrated
  representation under the standard rank condition for the VAR(1) case, CITE EngleGranger1987,
  Johansen1991, Johansen1995 for the general case); Johansen's reduced-rank regression and
  trace test (CITE).
* Sampling continuous-time processes (synchronization in a time index): exact discretization of
  the OU process is a VAR(1) with matrix $e^{\Delta A}$ and innovation covariance
  $\int_0^\Delta e^{sA}\Sigma\Sigma^\top e^{sA^\top}ds$ (PROVE); **aliasing / identification**:
  different $A$ with the same $e^{\Delta A}$ (example with complex eigenvalues $\pm i2\pi/\Delta$
  added; PROVE non-identification), CITE Phillips1973, HansenSargent1983.
* **Markov generators and credit migration**: CTMC transition semigroup $P(t)=e^{tQ}$ (PROVE that
  $e^{tQ}$ is stochastic for a generator $Q$); the **embedding problem** `thm:dynamics:embedding`
  (state: a stochastic matrix is embeddable iff it has a generator logarithm; necessary
  conditions $\det P>0$ (PROVE: $\det e^{Q}=e^{\tr Q}>0$), $\prod_ip_{ii}\ge\det P$ (CITE
  Kingman1962); 2×2 characterization: embeddable iff $\det P>0$, i.e. $p_{11}+p_{22}>1$ (PROVE));
  rating migration (CITE JarrowLandoTurnbull1997, IsraelRosenthalWei2001); MLE of a generator
  from continuous observation $\hat q_{ij}=N_{ij}(T)/R_i(T)$ (PROVE via the likelihood);
  discrete observation (CITE BladtSorensen2005).
* Currents ([FP] "unknown ocean currents"): the walker in a current as the SDE $dX=u(X,t)dt+
  \sigma dW$; Fokker–Planck equation for the density (state; CITE Oksendal2003); **Feynman–Kac**
  (state, CITE Kac1949, KaratzasShreve1991); Black–Scholes PDE as backward Kolmogorov equation
  (remark; details in `sec:continuum`); estimation of a constant drift/diffusion from discrete
  observations: $\hat\sigma^2$ from quadratic variation is consistent as mesh→0 while drift is
  not identifiable on a fixed interval (PROVE both for Brownian motion with drift).
* Linear recurrent networks as VARMA models (remark; CITE Lutkepohl2005); GARCH links to s03.
* n and d: a VAR on $n$ nodes with $d$-dimensional data has $n^2d^2$ coefficients; stationarity
  of block-structured VARs (spectral radius of block matrices); estimation error of OLS for
  VAR scales like $\sqrt{n^2d^2/T}$ (state with CITE Lutkepohl2005); high-dimensional VAR via
  Lasso (CITE BasuMichailidis2015) — details in `sec:highdim`.

### s06_star — `\PartTitle{THE DL-STARSYSTEM AS A NETWORK OF MARKETS}{INTERLINKS, ARBITRAGE, GAUGE INVARIANCE AND NETWORK ECONOMETRICS}\label{sec:star}` (22–26 pp.)
* Correspondence: [FP] pp. 5, 16 (Scale One: "data-entanglement with Df occurs near Df",
  "relations that exist over large distances in space, either temporal, physical or virtual";
  Figure 1 "Complete bidirectional graph for a so-called DL-StarSystem of the fifth order,
  vertices represent intralinks, edges represent interlinks", "DL-StarSystems of the n'th
  order"; "Example. Inquiry towards D5, access to D1 and D2: try D1 → D5, D2 → D5, try D1 →
  D2 → D5 and D2 → D1 → D5"; "learning links of links, learning links, notions: order of
  links; links between environments"; "Starlink Order 5"; "Generalization to higher orders
  would but require a heavier computer"; "Microscale → Exascale").
* `def:star:system`: complete symmetric digraph $\vec K_n$; intralinks = node laws / datasets;
  interlinks = Markov kernels $K_{uv}$ (conditional laws) consistent with the joint law;
  Bayesian inversion $K_{vu}$ (PROVE consistency identity). Reproduce Figure 1 (TikZ, $\vec K_5$
  with nodes $D_1,\dots,D_5$).
* Inquiry paths `prop:star:paths` (PROVE: number of directed simple paths from $u$ to $v$ in
  $\vec K_n$ is $\sum_{j=0}^{n-2}\frac{(n-2)!}{(n-2-j)!}=\lfloor e\,(n-2)!\rfloor$ for $n\ge3$;
  check small cases numerically); path inquiry through kernels composes channels: data
  processing along a path (DPI) ⇒ mutual information decays along chains; for a Gaussian
  Markov chain correlations multiply (PROVE); "Scale One" formalized: **long-range dependence**
  (define; fractional Gaussian noise covariance $\frac12(|k+1|^{2H}-2|k|^{2H}+|k-1|^{2H})\sim
  H(2H-1)k^{2H-2}$, PROVE asymptotics; variance of the sample mean $\asymp N^{2H-2}$, PROVE;
  CITE MandelbrotVanNess1968, GrangerJoyeux1980, Hosking1981).
* Interlinks as copulas: Sklar's theorem (CITE Sklar1959, Nelsen2006), Fréchet–Hoeffding bounds
  (PROVE), Gaussian copula; vine decompositions on $\vec K_n$ (remark, CITE Joe2014).
* **Markets on the star**: $n$ currencies, exchange rates $R_{uv}>0$, $R_{vu}=1/R_{uv}$
  (frictionless); round-trip holonomy $\prod_{\text{cycle}}R$; `thm:star:noarb` (PROVE): no
  arbitrage cycle ⇔ $\log R_{uv}=\phi_v-\phi_u$ for a potential (prices in a numéraire) ⇔
  trivial holonomy on all triangles through a base node; gauge transformations = changes of
  numéraire (CITE GemanElKarouiRochet1995 for the continuous-time analogue). With bid–ask
  spreads (matrix $\pi_{uv}$ of costs of one unit of $v$ in units of $u$): no arbitrage ⇔ every
  cycle product $\ge1$ ⇔ existence of a consistent price vector $p$ with
  $p_v/p_u\le\pi_{uv}$ (PROVE via shortest paths/potentials: no negative cycles of
  $\log\pi$ ⇔ feasible potentials), CITE Kabanov1999, Schachermayer2004.
* **Statistical Hodge decomposition** `thm:star:hodge`: noisy pairwise log-quotes
  $Y_{uv}=\phi_v-\phi_u+c_{uv}+\varepsilon_{uv}$ on the edges of $K_n$; edge space = gradient ⊕
  curl (harmonic part zero on $K_n$) (PROVE the decomposition on $K_n$); `prop:star:ls`
  (PROVE): least-squares potential = $L^+\delta^\top Y$ with the graph Laplacian $L=nI-J$,
  covariance $\sigma^2L^+$, $L^+=\frac1n(I-\frac1nJ)$ on $\mathbf 1^\perp$, so
  $\Var(\hat\phi_v-\hat\phi_u)=2\sigma^2/n$ — precision improves with the node count; Gauss–
  Markov optimality (PROVE). **Test of no-arbitrage**: under Gaussian errors and no curl, the
  residual sum of squares $/\sigma^2\sim\chi^2_{(n-1)(n-2)/2}$ (PROVE dimension count
  $\binom n2-(n-1)$); F-test when $\sigma^2$ is estimated from repeated quotes. CITE Jiang2011
  (HodgeRank). Analogy (labelled): holonomy ↔ Wilson loops of lattice gauge theory.
* **Network econometrics**: Granger causality between nodes in a VAR (definition; Wald test,
  CITE Granger1969, Lutkepohl2005); Diebold–Yılmaz connectedness from generalized forecast-
  error variance decompositions (define precisely for a VAR(1) with orthogonalized shocks; CITE
  DieboldYilmaz2014); partial-correlation networks and Gaussian graphical models
  (conditional independence ⇔ zero in the precision matrix: PROVE; CITE Lauritzen1996; graphical
  lasso CITE FriedmanHastieTibshirani2008, MeinshausenBuhlmann2006); distance covariance as a
  dependence measure between nodes of different dimensions (CITE SzekelyRizzoBakirov2007).
* **Systemic risk on the star**: Eisenberg–Noe clearing vector (model; existence of a greatest
  clearing vector via Tarski's fixed point theorem: PROVE; uniqueness under regularity: CITE
  EisenbergNoe2001); a numeric example on $K_3$.
* n and d: path counts factorial in n; LS precision $2\sigma^2/n$; curl degrees of freedom
  $\binom{n-1}2$; Granger network has $n(n-1)$ directed edges and $n^2d^2$ coefficients;
  graphical-lasso consistency in high dimension (CITE).

### s07_count — `\PartTitle{VARIATION OVER THE COUNT OF DATA-NODES}{POINT PROCESSES, COLLECTIVE RISK, EXCHANGEABILITY, PANELS AND LARGE MARKETS}\label{sec:count}` (22–26 pp.)
* Correspondence: [FP] pp. 13–16 ("Multiple observers, multi-agent RL", "Multi-agent,
  multi-observer swarm deployment", "Start rudimentarily with 5 nodes", "Starlink Orders 1,...5
  work. Generalization to higher orders would but require a heavier computer", "Microscale →
  Exascale", "Every technological vehicle ... can function as an observer"); the user's
  requirement of variation over the count of data-nodes (state it).
* Random counts: Wald's identities for random sums $S=\sum_{v\le\mathsf n}X_v$ (PROVE mean and
  variance); compound Poisson; **Panjer recursion** for the $(a,b,0)$ class (PROVE; CITE
  Panjer1981); **Cramér–Lundberg** risk process $U_t=u+ct-\sum_{i\le N_t}X_i$; Lundberg's
  inequality $\psi(u)\le e^{-Ru}$ `thm:count:lundberg` (PROVE via the exponential martingale and
  optional stopping; CITE AsmussenAlbrecher2010); net-profit condition; numeric example
  (exponential claims: $\psi(u)=\frac{1}{1+\theta}e^{-\frac{\theta}{(1+\theta)\mu}u}$, CITE).
* Nodes as points: Poisson point processes, marked point processes (data as marks); Campbell's
  formula and the Laplace functional (PROVE for Poisson); thinning and superposition (CITE
  Kingman1993, LastPenrose2017); nodes arriving over time (R4): Poisson arrivals with
  independent marks; Cox processes (remark).
* **Exchangeability**: de Finetti's theorem `thm:count:definetti` (state for Polish spaces;
  CITE deFinetti1937, HewittSavage1955, Aldous1985; PROVE the finite-$n$ inequality of Diaconis–
  Freedman as CITE only); Hewitt–Savage 0–1 law (CITE); Aldous–Hoover for exchangeable arrays
  (CITE Aldous1981, Hoover1979) — exchangeable panels of nodes × time; graphons as limits of
  exchangeable random graphs (CITE Lovasz2012).
* **Panel econometrics** with $n$ units (nodes) and $T$ periods: fixed effects / within
  estimator (PROVE unbiasedness under strict exogeneity); **Neyman–Scott incidental parameter
  problem** `prop:count:neymanscott` (PROVE: MLE of $\sigma^2$ with $n$ unit means and fixed
  $T$ converges to $\frac{T-1}{T}\sigma^2$; CITE NeymanScott1948); bias $O(1/T)$ in nonlinear
  panels (CITE HahnNewey2004); random effects (remark).
* **Large markets / factor models**: approximate factor structure (CITE
  ChamberlainRothschild1983); **arbitrage pricing theory** `thm:count:apt` (PROVE Huberman's
  version: if there is no asymptotic arbitrage in a sequence of economies with a $k$-factor
  structure and bounded idiosyncratic variances, then $\sum_i(\mu_i-\lambda_0-\beta_i^\top
  \lambda)^2<\infty$; CITE Ross1976, Huberman1982); PCA estimation of factors as $n,T\to\infty$
  (CITE StockWatson2002, Bai2003); number of factors via information criteria (CITE BaiNg2002).
* Many nodes and extremes/multiplicity: $\E\max_{v\le n}Z_v\le\sqrt{2\log n}$ for standard
  Gaussians (PROVE), Gumbel limit (CITE EmbrechtsKluppelbergMikosch1997); multiple testing across
  nodes: Bonferroni (PROVE FWER) and **Benjamini–Hochberg** FDR control under independence
  `thm:count:bh` (PROVE: FDR $=\frac{n_0}{n}q$), CITE BenjaminiHochberg1995.
* LLN/CLT for growing node counts: Lindeberg–Feller for triangular arrays (state, CITE
  Durrett2019); propagation of chaos for mean-field interacting nodes (state; PROVE the
  synchronous-coupling bound for Lipschitz bounded interactions, CITE Sznitman1991); mean-field
  games as context only (CITE Lasry2007mean, Huang2006large); continuum of agents: exact LLN via
  Fubini extension (CITE Sun2006), Aumann economies (CITE Aumann1964).
* Summary table: how each statistic of the paper scales with n (rates).

### s08_highdim — `\PartTitle{HIGH-DIMENSIONAL DATA AT A NODE}{COVARIANCE ESTIMATION, RANDOM MATRICES, SHRINKAGE, SPARSITY, PORTFOLIOS AND FUNCTIONAL DATA}\label{sec:highdim}` (22–26 pp.)
* Correspondence: [FP] pp. 1–2, 4–5, 16 ("Neuro-image by IC-scan in higher-dimensions",
  "Financial Time Series Databases (Large Scale Cyberspace)", "There are phenomena that,
  however, may barely be observable, or encodings that may cause information loss to great
  extents", "Feature-collection by VisionCNN captures many features", "The essence of any form
  of application lies in their respective domain-constants, translatable to learning
  architecture. (Examples ... Hubble's Law's cosmological constants for pre-filtering red-shift
  and blue-shift ...)" p. 1; "Delayed addition. Correctness check and efficiency consideration by
  fixing constant nature, such as constant Hubble's Law. For focus of learning on the unknown"
  p. 2; "Microscale → Exascale" p. 16).
* Sample covariance when $d/N\to\gamma$: **Marchenko–Pastur** law `thm:highdim:mp` (state
  precisely with density; CITE MarchenkoPastur1967, BaiSilverstein2010); $\E\,\tr S=\tr\Sigma$
  but eigenvalue spreading (PROVE $\E\|S-\Sigma\|_F^2$ formula for Gaussian data); spiked model
  and BBP transition (CITE BBP2005, Paul2007); **Ledoit–Wolf** linear shrinkage (PROVE the
  oracle shrinkage intensity formula minimizing $\E\|\alpha\mu I+(1-\alpha)S-\Sigma\|_F^2$; CITE
  LedoitWolf2004 for consistency).
* **Portfolios in high dimension**: Markowitz (CITE Markowitz1952): global minimum-variance
  weights $w=\Sigma^{-1}\mathbf1/\mathbf1^\top\Sigma^{-1}\mathbf1$; plug-in with Wishart
  $S$: $\E S^{-1}=\frac{N-1}{N-d-2}\Sigma^{-1}$ for the sample covariance with $N$ observations
  and unknown mean (state the exact Wishart inverse moment with correct degrees of freedom;
  CITE a textbook such as Anderson; if not in refs, use bib/s08_highdim.bib with a certain
  reference, e.g. T. W. Anderson, An Introduction to Multivariate Statistical Analysis, 3rd ed.,
  Wiley 2003); consequence: in-sample variance of the plug-in GMV portfolio underestimates the
  true one by a factor tending to $1-\gamma$ (state precisely and PROVE what you can, CITE the
  rest); remark on factor-model and shrinkage covariance for portfolios (CITE
  FanLiaoMincheva2013, LedoitWolf2004).
* **James–Stein** `thm:highdim:steinjs` (PROVE via Stein's lemma: for $X\sim\Nor_d(\theta,I)$,
  $d\ge3$, $\E\|\hat\theta_{JS}-\theta\|^2=d-(d-2)^2\E\|X\|^{-2}<d$; CITE JamesStein1961,
  Stein1981); empirical Bayes interpretation; [FP] "focus of learning on the unknown".
* **Sparsity**: Lasso `thm:highdim:lasso` (PROVE the oracle inequality under the
  restricted-eigenvalue/compatibility condition with Gaussian noise and $\lambda\asymp
  \sigma\sqrt{\log d/N}$: prediction error $\lesssim s\lambda^2/\phi^2$; CITE
  BickelRitovTsybakov2009, BuhlmannVanDeGeer2011); high-dimensional VAR (CITE
  BasuMichailidis2015); many/weak instruments (CITE StaigerStock1997, Bekker1994,
  Belloni2012); **double/debiased machine learning** (Neyman orthogonality: PROVE that an
  orthogonal score makes the estimator insensitive to first-order nuisance errors in the
  partially linear model $Y=D\theta+g(X)+U$, $D=m(X)+V$; state the $\sqrt N$-normality with
  cross-fitting, CITE Chernozhukov2018).
* **Domain constants** (`def:highdim:domainconst`): a domain constant = a known value of a
  sub-parameter (restricted model) or a known transformation applied before learning
  ("pre-filtering"); Hubble's law $v=H_0D+\varepsilon$ as regression through the origin; known
  constants ⇒ restricted least squares; **Frisch–Waugh–Lovell** `thm:highdim:fwl` (PROVE);
  efficiency gain from imposing a correct constant (PROVE variance comparison); F-test of the
  constants (PROVE distribution under Gaussian errors); **errors-in-variables**: measurement
  error in distances attenuates $\hat H_0$ by $\sigma_D^2/(\sigma_D^2+\sigma_u^2)$ (PROVE),
  instrumental variables as the cure (CITE Wooldridge2010); incidental node-specific constants
  (link to `sec:count` Neyman–Scott).
* **Infinite dimension (D3)**: Gaussian measures on Hilbert spaces, Cameron–Martin and
  Feldman–Hájek (state; CITE Feldman1958, Hajek1958, DaPratoZabczyk2014); functional data: the
  empirical covariance operator satisfies $\E\|\hat C-C\|_{HS}^2\le\E\|X\|^4/N$ (PROVE);
  functional PCA by Karhunen–Loève (CITE HsingEubank2015, RamsaySilverman2005); functional
  linear regression is ill-posed, rates (CITE HallHorowitz2007); curse of dimensionality in
  nonparametric regression (CITE Stone1982).
* n and d: everything with explicit dependence on $d/N$; for $n$ nodes each of dimension $d_v$
  the total dimension $\sum_vd_v$.

### s09_continuum — `\PartTitle{THE CONTINUUM IN CONTINUOUS TIME}{STOCHASTIC CALCULUS, ARBITRAGE THEORY AND HIGH-FREQUENCY ECONOMETRICS}\label{sec:continuum}` (24–28 pp.)
* Correspondence: [FP] pp. 16–19 ("Continuum supremacy", "Continuum computing", "Representation
  with ∞-information density, as Df has ∞-information density", "Computation must have
  throughput-level ∞", "portal, between simulation in full continuity ... or simulation in
  partial discretization", "For practical demonstration apply portal for transition from
  continuum to discrete realm", "Information density Df is without bound", "Mathematics of the
  continuum", the ε-δ definition of continuity p. 17, "Statistics over Machinal Configurations",
  "Mathematical Machine", "Mathematical Ocular", "Continuum Learning", "The statistics of the
  continuum", "Stochastic processes → Manifold Stochastic Fluctuation processes for
  initialization modeling Df" p. 18, "Stochasticity: Stochastic Processes and Stochastic
  Analysis" p. 18, "Stochastics → Specification definition 'Statistics of the continuum Df'"
  p. 19, "Specification definition 'Df as a continuum'" (sub-problem 8)); p. 2 "databases on
  elementary trade"; p. 8 synchronization of indices.
* $\Df$ as a continuum := a random element of a path space ($C[0,T]$, Skorokhod $D[0,T]$) or of
  a separable Hilbert space; continuity of paths in the ε-δ sense of [FP] p. 17 vs. Hölder
  continuity of Brownian paths (Kolmogorov–Chentsov; CITE KaratzasShreve1991; state precisely:
  Brownian paths are a.s. locally γ-Hölder for γ<1/2 and nowhere differentiable).
* Stochastic calculus (state with CITE): Brownian motion, Itô integral, Itô's formula,
  quadratic variation (PROVE $\sum(W_{t_{i+1}}-W_{t_i})^2\to t$ in $L^2$), Girsanov's theorem,
  martingale representation, Lévy's characterization.
* **Arbitrage theory**: one-period/finite-$\Omega$ **FTAP** `thm:continuum:ftap` (PROVE: no
  arbitrage ⇔ existence of an equivalent martingale measure, via separating hyperplanes in
  $\R^{|\Omega|}$; CITE HarrisonPliska1981, HarrisonKreps1979); multi-period discrete time
  (Dalang–Morton–Willinger, CITE DalangMortonWillinger1990); continuous time NFLVR
  (CITE DelbaenSchachermayer1994, DelbaenSchachermayer2006); completeness ⇔ uniqueness of the
  EMM (PROVE in finite Ω). **Black–Scholes–Merton** `thm:continuum:bs` (PROVE: under $\Q$ the
  discounted stock is a martingale; derive the PDE via Itô and the self-financing condition,
  and the call price formula by computing the lognormal expectation; CITE BlackScholes1973,
  Merton1973); Feynman–Kac link to `sec:dynamics`. Merton's portfolio problem: HJB and the
  constant optimal fraction $\pi^*=(\mu-r)/(\gamma\sigma^2)$ for CRRA utility (verification
  argument: PROVE or proof sketch labelled; CITE Merton1969).
* **Statistics of the continuum = infill (high-frequency) asymptotics**: realized variance
  $RV_n=\sum(\Delta_iX)^2\convp\int_0^T\sigma_s^2ds$ for continuous Itô semimartingales
  `thm:continuum:rv` (PROVE for deterministic bounded σ and zero drift; CITE JacodProtter2012,
  AitSahaliaJacod2014, BarndorffNielsenShephard2002 for the general case and the mixed-normal
  CLT $\sqrt n(RV_n-\int\sigma^2)\to MN(0,2T\int\sigma^4)$ for equally spaced data on $[0,T]$ —
  state the constant correctly); jumps and bipower variation (CITE
  BarndorffNielsenShephard2004); **microstructure noise**: observed $Y_i=X_{t_i}+\epsilon_i$ ⇒
  $\E RV_n=\int\sigma^2+2n\E\epsilon^2$ (PROVE), so RV diverges; two-scale estimator (CITE
  ZhangMyklandAitSahalia2005) with rate $n^{-1/6}$, optimal $n^{-1/4}$ (CITE); **non-
  synchronous observations** ([FP]'s "synchronization in index"): previous-tick
  synchronization and the Epps effect (CITE Epps1979); **Hayashi–Yoshida** estimator: define;
  PROVE unbiasedness for two correlated Brownian motions observed at independent random times
  (sum over overlapping intervals); CITE HayashiYoshida2005.
* Portals discrete ↔ continuum: Euler–Maruyama strong order 1/2 / weak order 1 (CITE
  KloedenPlaten1992); Monte Carlo error $\sigma/\sqrt N$ independent of dimension (PROVE);
  **multilevel Monte Carlo** complexity theorem `thm:continuum:mlmc` (state Giles's theorem with
  its hypotheses and conclusion $O(\varepsilon^{-2}(\log\varepsilon)^2)$ for $\beta=1$; PROVE
  the telescoping identity and the variance/cost optimization of level sample sizes; CITE
  Giles2008); worst-case deterministic integration suffers the curse of dimensionality (state
  Bakhvalov-type rate $\varepsilon^{-d/r}$ with CITE Novak? only if in refs — else CITE
  Glasserman2004 discussion) while MC does not: this is the stochastic content of
  "continuum computing" and "throughput-level ∞".
* **Continuum of nodes (R5)**: the term structure of interest rates as an infinite-dimensional
  state (forward curve $f(t,T)$); **HJM drift condition** `thm:continuum:hjm` (PROVE: no
  arbitrage under $\Q$ forces $\alpha(t,T)=\sigma(t,T)\int_t^T\sigma(t,u)du$ for a one-factor
  model, via Itô/Fubini for the bond price $P(t,T)=\exp(-\int_t^Tf(t,u)du)$ — interchange of
  integrals justified under stated regularity; CITE HeathJarrowMorton1992); large financial
  markets and continuum of assets (remark); continuum of agents (exact LLN, CITE Sun2006).
* "Mathematical Ocular" := continuous-time observation with noise; Kalman–Bucy filter (state the
  equations; CITE KalmanBucy1961, BainCrisan2009); Gaussian white-noise channel capacity per unit
  time $P/(2\sigma^2)$ nats (state with CITE CoverThomas2006) as the "information throughput".
* Remark: "Manifold Stochastic Fluctuation processes" := diffusions on manifolds (Brownian
  motion on a Riemannian manifold generated by $\frac12\Delta_g$; CITE Hsu2002) — definitions
  only; Ricci flow is treated in `sec:millennium`.
* n and d: realized covariance matrices for $n$ assets ($d=n$) with $n/(\text{number of
  observations})$ not small: RMT effects (link `sec:highdim`); MC dimension-free; HJM infinite-
  dimensional.

### s10_config — `\PartTitle{CALIBRATION, ESTIMATION AND THE CONFIGUROR}{MODEL CALIBRATION, EXTREMUM ESTIMATORS, MODEL SELECTION AND STOCHASTIC APPROXIMATION}\label{sec:config}` (20–24 pp.)
* Correspondence: [FP] pp. 1–3, 6–9, 12–13 ("Learner-calibration DRL", "Walker-calibration
  DRL", "Scoper of Parametrization DRL", "Conv3D Network Chip placement assembly possible by
  calibrating on one time-varying variable", "Hyperparametric consideration ... value for
  variable in calibration is set under oculary's initial position, e.g., or is searched by
  orientation", First/Second/Third Preliminary Algorithm (Algorithms 1–3) pp. 6, "Reinforcement
  Learning Configuror with state-space (s3, a3, loss-configuration(r))", "iterate until threshold
  criterion or (near) guaranteed eventual convergence", "CNN-Encoder construction by greedy
  feature-identifier selection" p. 7, "A brute-force approach ... can however come with
  excessive computational cost" p. 8, "mathematical optimization over all of a neural-network's
  parameters, leaving no room for human intuition in tweaking hyperparameters" p. 2, "λ_n
  (Consideration trade-off training multiple small networks versus training one big network)"
  p. 12, "RL-route gives leeway for continuous or discrete ... iterative sharpening, an
  attribute that is not shared with manual initialization or basic grid-search" p. 9).
* **Calibration in financial mathematics**: calibrating model parameters to observed prices as
  a (nonlinear) least-squares inverse problem; identifiability; ill-posedness; Tikhonov
  regularization (PROVE existence and stability of the regularized solution for a linear
  compact operator with the standard rate under a source condition, or CITE
  EnglHankeNeubauer1996 and PROVE the linear finite-dimensional bias–variance decomposition);
  Dupire's local volatility formula (state; CITE Dupire1994) and its instability as an
  ill-posed differentiation of data (remark).
* **Extremum estimators**: consistency `thm:config:consistency` (PROVE the Newey–McFadden theorem:
  compact parameter set, unique maximizer, continuity, uniform convergence ⇒ consistency; CITE
  NeweyMcFadden1994); asymptotic normality with sandwich variance (state; CITE); GMM and optimal
  weighting, Hansen's J-test (CITE Hansen1982).
* **Nested decision problems as two-step estimation** `thm:config:twostep` (PROVE the
  asymptotic variance formula of a two-step M-estimator with an estimated first-step
  (hyper)parameter, Murphy–Topel correction, under stated smoothness via a joint stacked
  M-estimator argument; CITE MurphyTopel1985, NeweyMcFadden1994 Theorem 6.1); calibrating learners
  of [FP] = the first step, the learner = the second step.
* **Model selection**: AIC as an asymptotically unbiased estimator of expected KL risk (state
  hypotheses; PROVE the bias $\approx k$ for nested regular parametric models in the Gaussian
  linear case exactly), BIC consistency (CITE Schwarz1978), cross-validation (CITE Stone1977);
  greedy forward selection = [FP]'s "greedy feature-identifier selection": approximation
  guarantee $1-e^{-\gamma}$ under weak submodularity (state; CITE DasKempe2011,
  Nemhauser1978), PROVE the classical $1-1/e$ bound for monotone submodular set functions.
* **The configuror as stochastic approximation**: Robbins–Monro `thm:config:rm` (PROVE a.s.
  convergence for a strongly monotone mean field with martingale-difference noise via the
  Robbins–Siegmund lemma; CITE RobbinsMonro1951, RobbinsSiegmund1971); Kiefer–Wolfowitz (CITE);
  Polyak–Ruppert averaging (state; CITE PolyakJuditsky1992); ODE method (CITE KushnerYin2003);
  **policy gradient** (PROVE the score-function identity $\nabla_\theta\E_\theta R=\E_\theta[R\nabla\log
  p_\theta]$ under domination, and that a baseline leaves it unbiased; optimal scalar baseline,
  PROVE); PPO's clipped surrogate (define; CITE Schulman2017); natural gradient and Fisher
  information (CITE Amari2016, Kakade2001).
* **Hyperparameter search as a bandit problem**: UCB1 regret $O(\sum_a\log T/\Delta_a)$ (PROVE,
  CITE AuerCesaBianchiFischer2002), Lai–Robbins lower bound (CITE LaiRobbins1985), Thompson
  sampling (CITE Thompson1933); Bayesian optimization with Gaussian processes (GP posterior:
  PROVE the Gaussian conditioning formula; GP-UCB regret CITE Srinivas2010); grid search vs
  adaptive search (remark).
* **Algorithms 1–3 of [FP]** restated as `algorithm` boxes `alg:config:first`,
  `alg:config:second`, `alg:config:third` in statistical terms (exploration = estimation of the
  environment, navigation learning = policy optimization, generation = a generative model fit),
  each followed by a proposition on what is guaranteed (consistency/convergence conditions).
* Small vs big networks (λ_n, r′): bias–variance/estimation–approximation trade-off as model
  selection over nested classes (oracle inequality for selection among $K$ models by
  hold-out: PROVE with Hoeffding + union bound).
* n and d: two-step variance grows with the first-step dimension; Robbins–Monro in dimension d
  (rates with d); bandit search over $K$ configurations, $K$ exponential in depth.

### s11_oagsi — `\PartTitle{OMNI-OBSERVANT ARTIFICIAL GENERAL SUPERINTELLIGENCE}{FROM HUTTER'S AIXI TO OAGSI IN STOCHASTICS, FINANCE AND ECONOMETRICS}\label{sec:oagsi}` (28–34 pp.)
* Correspondence: [FP] p. 26 ("OMNI-OBSERVANT ARTIFICIAL GENERAL SUPERINTELLIGENCE (OAGSI) [ALI
  NAJIB]. Last problem. Project Objective ... Query: Build the mathematics at a level that
  transcends those of the solutions to the millennium-problems"), p. 28 ("Momentary Order of
  Script-Coverage ... Artificial General Super Intelligence I (Marcus Hutters) → ... →
  Omni-Observant Artificial General Super Intelligence I (towards project Objective)"), p. 1 ("a
  grand theorizer, a grand observer", "observations at the sharpest level and of the largest
  scale", "guarantees monetary flow"), p. 2 ("'knowing where to look over all things that can be
  seen'"), p. 5 ("The device subsequently observes, learns, observes, learns, . . . ., until
  reached terminal criterion"), p. 9 ("Would observation over a setting in its completion be
  necessary"), pp. 13–14 (multiple observers, central coordinator), p. 15 ("Gain in sum of
  existing trade-offs by lowering movement capacity for higher observation capacity").
* Hutter's setting (CITE Hutter2005, Hutter2024 if appropriate): chronological environments
  `def:oagsi:env` with lens-selecting actions (action = (lens, motion)); Bayes mixture
  `def:oagsi:mixture` $\xi=\sum_\nu w_\nu\nu$, posterior $w_t$; AIXI = Bayes-optimal policy for
  $\xi$; existence of an optimal policy for finite horizon and finite action/percept sets
  (PROVE by backward induction / expectimax); discounted infinite horizon (CITE).
* **Dominance and the total-KL bound** `thm:oagsi:dominance` (PROVE): for every policy and
  every $\mu\in\Mc$, $\sum_{t\le T}\E_\mu\KL(\mu(\cdot|h_{<t}a_t)\Vert\xi(\cdot|h_{<t}a_t))=
  \E_\mu\log\frac{\mu(e_{1:T}\|a_{1:T})}{\xi(e_{1:T}\|a_{1:T})}\le\log\frac1{w_\mu}$; corollary via
  Pinsker: $\sum_t\E_\mu\TV^2\le\frac12\log\frac1{w_\mu}$; Solomonoff's bound (CITE
  Solomonoff1978).
* **Financial reading — universal betting**: sequential horse races; the Bayes-mixture bettor
  equals the wealth-weighted mixture of the $\nu$-Kelly bettors, hence pathwise
  $\log W^{\nu}_T-\log W^{\xi}_T\le\log\frac1{w_\nu}$ (PROVE); expected regret against the true
  environment = the KL in `thm:oagsi:dominance`; **the identity** $\E[\log W^{\theta}_T-\log
  W^{\xi}_T]=I(\theta;X_{1:T})\le H(w)$ for $\theta\sim w$ (PROVE); Cover's universal portfolio
  for constant-rebalanced portfolios, regret $\frac{m-1}2\log T+O(1)$ (state; CITE Cover1991,
  CoverOrdentlich1996); log-optimal/numéraire portfolio and its asymptotic optimality (CITE
  Breiman1961, AlgoetCover1988, Long1990, KaratzasKardaras2007); Kelly as the [FP]'s "monetary
  flow" (neutral remark).
* **Merging** `thm:oagsi:merging`: Blackwell–Dubins (state precisely for $\mu\ll\xi$; CITE
  BlackwellDubins1962); PROVE the on-policy one-step merging $\TV(\mu_t,\xi_t)\to0$ in
  $\mu$-probability (indeed $\sum_t\E\TV^2<\infty$) from dominance; posterior concentration on the
  true environment when environments are distinguishable along the policy (PROVE: $w_t(\mu)$
  converges $\mu$-a.s. by the martingale convergence theorem; PROVE $w_t(\mu)/w_t(\nu)$ is a
  nonnegative $\mu$-... use the likelihood-ratio martingale).
* **Game-theoretic probability**: Skeptic/Forecaster/Reality protocol (CITE ShaferVovk2001,
  ShaferVovk2019); capital processes as nonnegative (super)martingales; Ville's inequality
  (`lem:prelim:ville`) ⇒ $\Prob(\sup_t\xi(h_{1:t})/\mu(h_{1:t})\ge c)\le1/c$... (formulate
  correctly: $\xi/\mu$ is a nonnegative $\mu$-supermartingale — PROVE), test martingales,
  Martin-Löf/Schnorr randomness via martingales (definitions; CITE MartinLof1966, Schnorr1971,
  LiVitanyi2019), prequential principle (CITE Dawid1984), defensive forecasting (CITE
  VovkTakemuraShafer2005).
* **Information budget** `thm:oagsi:budget` (PROVE): with $\theta\sim w$ indexing the
  environment and any (possibly lens-selecting, history-dependent) policy, the expected
  information gains $\IG_t=I(\theta;e_t\mid h_{<t},a_t)$ satisfy $\sum_{t\ge1}\E\,\IG_t=
  I(\theta;h_{1:\infty})\le H(w)$; in Kelly units, the cumulative expected financial value of all
  lenses ever bought is at most $H(w)$; equality cases; countable class with $H(w)=\infty$ and
  continuous classes: replace by rates (next item).
* **Omni-observance** `def:oagsi:omni`: given a lens system (all lenses at all nodes), the
  omni-observant filtration is generated by all lens readings; an agent is omni-observant if its
  information filtration contains it (up to null sets). `thm:oagsi:omni` (PROVE): (a) the
  Bayes value (any bounded utility) is monotone in the filtration; (b) in a horse-race market
  the growth-rate gain of omni-observance over an agent with filtration $\Gc$ equals
  $I(X;\text{all readings}\mid\Gc)$ per period; (c) observing the outcome itself yields at most
  $H(X)$ per period (fair odds: exactly $H(X)$), finite per period but unbounded in total —
  the discrete analogue of the insider arbitrage of Karatzas–Pikovsky (CITE KaratzasPikovsky1996,
  AmendingerImkellerSchweizer1998): an agent anticipating the future breaks the martingale
  property / NUPBR.
* **OAGSI** (definition): the Bayes-optimal lens-and-action policy for the mixture over an
  environment class with lens costs (rational inattention cost $\lambda\cdot$mutual information,
  CITE Sims2003); existence for finite horizon (PROVE); asymptotic optimality in mean of Thompson
  sampling under the assumptions of Leike et al. (CITE Leike2016; state only finite action and
  percept sets, countable class with positive prior weights, and the discount conditions of that
  paper by reference); Bayes-optimal agents need not be asymptotically optimal (CITE Orseau2010
  / LeikeHutter2015 if appropriate — verify keys in refs.bib).
* **Diagonalization** `thm:oagsi:diag` (PROVE): (a) for every predictor of binary outcomes there
  is a sequence on which its log-loss is at least $\log2$ per step; in betting terms, Reality can
  force every Skeptic's capital never to exceed its initial value; (b) for every computable
  predictor there is a computable such sequence (construct by simulation); hence no computable
  agent is optimal for all computable environments; the universal mixture is only lower
  semicomputable (CITE LiVitanyi2019, Leike2015computability).
* **Many observers / traders**: a team of observers with a central coordinator is a single
  agent with product action and percept spaces — the budget applies to the pooled information
  (PROVE corollary); markets with many Bayesian traders: rational expectations and the
  Grossman–Stiglitz impossibility of informationally efficient markets with costly information
  (state the model and result precisely; CITE Grossman1976, GrossmanStiglitz1980); Kyle's model
  of informed trading with Gaussian noise traders (state the linear equilibrium $\lambda=
  \frac{\sigma_v}{2\sigma_u}$, $\beta=\frac{\sigma_u}{\sigma_v}$ and PROVE it in the one-period
  model; CITE Kyle1985) as the prototype of how information enters prices; merging of opinions
  among observers and rational learning to Nash equilibrium (CITE KalaiLehrer1993).
* **Quantitative dependence on n and d** (PROVE): zeta prior on the node count
  ($P(\mathsf n=k)=k^{-s}/\zeta(s)$, $s>1$) has finite entropy (PROVE) and enters the budget
  additively; for a Gaussian linear environment with $d$ parameters, prior $\Nor(0,\tau^2I_d)$
  and design $\mathbf X$, $I(\theta;Y)=\frac12\log\det(I_d+\frac{\tau^2}{\sigma^2}\mathbf X^\top
  \mathbf X)$ (PROVE), $\approx\frac d2\log N$ for regular designs (the Clarke–Barron/Rissanen rate,
  CITE Clarke1990information, Rissanen1986stochastic); infinite dimension (Gaussian sequence
  model with prior variances $j^{-2\alpha}$, $\alpha>1/2$): $I\asymp N^{1/(2\alpha)}$ (PROVE
  upper and lower bounds); optimal lens selection = Bayesian D-optimal design (PROVE: in the
  Gaussian linear model maximizing $I(\theta;Y)$ over designs is maximizing
  $\det(I+\frac{\tau^2}{\sigma^2}\mathbf X^\top\mathbf X)$).
* Closing: what OAGSI is and is not (no claim of transcending the Millennium problems; the
  "Query" of [FP] p. 26 is recorded as an aim).

### s12_millennium — `\PartTitle{THE MILLENNIUM PRIZE PROBLEMS IN STOCHASTICS AND STATISTICS}{STATEMENTS, CORRECTIONS AND THE SURROUNDING PROBABILISTIC MATHEMATICS}\label{sec:millennium}` (20–24 pp.)
* Correspondence: [FP] pp. 16–26 (the list of sub-problems 1–8 p. 19, the essays quoted pp.
  21–26 with script-counts, "Stochastics → Specification definition 'Statistics of the
  continuum Df'", "Riemann Hypothesis. This, in fact, is not at all difficult." p. 18, "Either
  prove or disprove" p. 18, Collatz as sub-problem 7). State at the outset that the problems
  remain open (Poincaré: proved by Perelman) and that this section states them precisely and
  develops the established probability and statistics around them; no progress is claimed.
* **Navier–Stokes**: `def:millennium:ns` with one equation label per condition (0.1)–(0.11)
  (`eq:millennium:ns1`…`eq:millennium:ns11`) and the four statements
  `prob:millennium:nsA`…`prob:millennium:nsD`, transcribed from [FP] pp. 21–22 and corrected
  where [FP] deviates from Fefferman (CITE Fefferman2006): sign of the pressure term, the list of
  conditions in (B), (0.9) etc. — each correction in a `Correction to [FP]` remark (verify
  against source/FP_text.txt lines 1158–1230). Stochastic NS: definition of a martingale
  (weak) solution of the 3D stochastic NS equations with additive noise and existence (CITE
  FlandoliGatarek1995); 2D ergodicity under degenerate forcing (CITE HairerMattingly2006);
  Lagrangian tracers as SDEs (link `sec:dynamics`); a precise remark that these results do not
  bear on (A)–(D).
* **Riemann hypothesis**: `def:millennium:zeta` (ζ for Re s>1, analytic continuation, nontrivial
  zeros, RH; CITE Titchmarsh1986, Bombieri2006); **zeta distribution** and
  `prop:millennium:zetaindep` (PROVE: if $\Prob(\mathsf N=k)=k^{-s}/\zeta(s)$, $s>1$, then the
  prime exponents $(v_p(\mathsf N))_p$ are independent with $\Prob(v_p(\mathsf N)\ge j)=p^{-js}$;
  hence the Euler product); the zeta distribution as a prior on node counts (link
  `sec:count`, `sec:oagsi`); RH ⇔ $M(x)=O(x^{1/2+\varepsilon})$ for all ε>0 (state; CITE
  Titchmarsh1986); Denjoy's probabilistic heuristic (PROVE for i.i.d. Rademacher signs
  $S_x=O(x^{1/2+\varepsilon})$ a.s.; label the transfer to μ(n) as a heuristic); random matrix
  connections: Montgomery's pair correlation (conditional on RH, partial; state as conjecture/
  theorem appropriately; CITE Montgomery1973), Keating–Snaith moment conjecture (CITE
  KeatingSnaith2000).
* **Yang–Mills**: the Jaffe–Witten statement as quoted (CITE JaffeWitten2006); Euclidean field
  theory as probability: Osterwalder–Schrader axioms (state; CITE Osterwalder1973axioms,
  Osterwalder1975axioms, GlimmJaffe1987); lattice Gaussian free field (define on $\Z^d$ with mass
  $m>0$; PROVE exponential decay of its covariance via the random-walk representation);
  lattice gauge theory: `def:millennium:lattice` Wilson-action Gibbs measure on $G^{E}$ with
  Haar reference measure (define; PROVE gauge invariance of the Gibbs measure); mass gap ↔
  exponential clustering (explain precisely; labelled analogy where appropriate).
* **P versus NP**: `def:millennium:np` (Turing machines, $t_M$, $T_M$, P, checking relations,
  NP — as quoted in [FP] p. 23–24 from Cook, corrected: the missing "a language L", the missing
  "#", "calss"; CITE Cook2006, Sipser1997); probabilistic classes BPP/RP (define); one-way
  functions and pseudorandom generators (CITE Yao1982, HILL1999); statistical–computational gaps
  (planted clique hypothesis; sparse PCA detection lower bound conditional on it — CITE
  BerthetRigollet2013); finance: computational complexity and information asymmetry in
  derivatives (CITE AroraBarakBrunnermeierGe2011) — conditional statements, labelled.
* **Hodge conjecture**: `def:millennium:hodge` ((p,q)-forms, Hodge decomposition, Hodge
  classes, the conjecture; CITE Deligne2006, Voisin2002hodge, Griffiths1978principles);
  corrections of [FP]'s transcription (missing $d$ in $dz_{i_p}$, misattributed referentials);
  the combinatorial Hodge decomposition of `sec:star` is a different object sharing the name
  (state precisely; analogy only).
* **Birch and Swinnerton-Dyer**: `def:millennium:bsd` (elliptic curves over ℚ, Mordell–Weil,
  rank, $N_p$, $a_p$, the L-series with Euler factors for $p\nmid2\Delta$, convergence for
  $\mathrm{Re}\,s>3/2$, analytic continuation by modularity, the conjecture; CITE Wiles2006,
  Silverman2009arithmetic, Wiles1995modular, Taylor1995ring, Breuil2001modularity); corrections
  of [FP] (`y^2=x^3+ac+b`, "$p|2\Delta$", "Re(s) 3/2", "homomorphic"); **statistics of ranks**:
  Bhargava–Shankar (average size of 2-Selmer groups is 3, hence average rank ≤ 1.5; CITE
  BhargavaShankar2015), Poonen–Rains random model (heuristic; CITE PoonenRains2012).
* **Poincaré conjecture** (theorem; CITE Perelman2002, Perelman2003, Morgan2007ricci, Milnor2006):
  statement; Perelman's $\mathcal W$-entropy on flat $\R^m$ written in terms of Shannon entropy
  and Fisher information of the density $u=(4\pi\tau)^{-m/2}e^{-f}$ (PROVE the identity
  $\mathcal W=\tau J(u)+h(u)-\frac m2\log(4\pi\tau)-m$); its nonnegativity is equivalent to the
  Euclidean logarithmic Sobolev inequality / Stam's inequality (CITE Stam1959); diffusion
  interpretation (heat flow = Brownian motion).
* **Collatz** (sub-problem 7 of [FP]): statement; Terras's parity-vector bijection (PROVE: the
  map from residues mod $2^k$ to parity vectors of length $k$ is a bijection); **density
  theorem** (PROVE: the set of $n$ with finite stopping time has natural density 1, via the
  bijection and the weak LLN for the number of odd steps; CITE Terras1976stopping); the
  random-walk heuristic with drift $\frac12\log\frac34<0$ (label heuristic); Tao's theorem (CITE
  Tao2022), Lagarias's survey (CITE Lagarias1985). The conjecture remains open.
* Curriculum data: [FP]'s script-counts (54, 9, 50, 38, 11, 27; and 30 for the supplementary
  list) recorded in a small table; their use is in `sec:plan`.

### s13_plan — `\PartTitle{THE PLAN OF SCRIPT-COVERAGE}{A STOCHASTIC SCHEDULING AND LEARNING FORMALIZATION, FROM HUTTER'S UNIVERSAL ARTIFICIAL INTELLIGENCE TO OAGSI}\label{sec:plan}` (12–16 pp.)
* Correspondence: [FP] pp. 19–20, 26–28 ("Sub-problems that serve to solve the final problem",
  "We approach our creation by solving these problems, tracking all the intermediary
  mathematics and physics, and collecting all notions towards a complete definition of our first
  machine", "REGARD CLAYMATH REFERENCE-LIST ... AS MATHEMATICAL CURRICULUM", script-counts,
  "SUPPLEMENTARY REFERENTIAL ... Script-Count 30 ... meant to be Read Fast", "MOMENTARY ORDER OF
  SCRIPT-COVERAGE. (Read fast, solve fast, track solutions. Towards definitions theme General
  Intelligence over General Realms.)", the chain "Artificial General Super Intelligence I (Marcus
  Hutters) → (Dynamical Systems) ODE I → ... → Millenials → Omni-Observant Artificial General
  Super Intelligence I (towards project Objective)", "Extend Script-Coverage by picking from
  Bibliographies Millenium-Referentials").
* `def:plan:plan`: the scripts $\mathsf S_0,\dots,\mathsf S_{27}$ exactly as listed on [FP]
  p. 28 (note that "The Physics of Quantum Mechanics, James Binney → David Skinner" splits one
  book by Binney and Skinner into two entries; record neutrally), the prerequisite relation, the
  chain as a linear extension; the proposed stochastic/financial/econometric prerequisites
  $\mathsf S_{-k}$ (measure-theoretic probability, stochastic calculus, asymptotic statistics,
  stochastic finance, time series and econometrics) inserted before $\mathsf S_0$ with
  justification by the dependencies of Sections 1–12.
* **Stochastic scheduling** (PROVE Smith's ratio rule by an interchange argument for
  deterministic durations and linear delay costs, CITE Smith1956; Gittins index theorem for the
  stochastic version, CITE Gittins1979, Whittle1980, Weber1992, GittinsGlazebrookWeber2011; with
  the chain precedence of [FP] the order is forced and the only decision is how long to spend on
  each script — an optimal stopping problem).
* **"Read fast, solve fast"** as optimal stopping: reading a script = sampling noisy evidence
  about its value; stop when the posterior crosses a threshold: Wald's SPRT (state optimality,
  CITE Wald1945, WaldWolfowitz1948); finite-horizon Snell envelope (PROVE).
* **Coverage as adaptive information gathering**: expected information gain per unit time;
  greedy near-optimality under adaptive submodularity (state; CITE GolovinKrause2011); the
  information budget of `thm:oagsi:budget` bounds what any curriculum can extract.
* `tab:plan:coverage`: every script / sub-problem of [FP] ↦ the sections of this paper whose
  stochastic, statistical, financial or econometric content serves it (one-page table).
* A second table: [FP]'s script-counts (data) with the problem names.
* "From the plan to the problem": precise list of what has been formalized (definitions,
  theorems with labels) and what remains open (each Millennium problem except Poincaré; the
  existence of an OAGSI in the strong sense of [FP]'s Query).

## 5. Bibliography policy

`refs.bib` holds ≈460 verified entries, including (non-exhaustively) for this paper:
KaratzasShreve1991, RevuzYor1999, Protter2005, JacodShiryaev2003, Oksendal2003, Williams1991,
Kallenberg2002, Durrett2019, Billingsley1999, Ville1939, Doob1953, Feller1971, Norris1997,
LevinPeres2017, DemboZeitouni1998, BoucheronLugosiMassart2013, Vershynin2018, Wainwright2019,
DaleyVereJones2003, Kingman1993, LastPenrose2017, Aldous1981, Aldous1985, Hoover1979,
deFinetti1937, HewittSavage1955, Kingman1962, Sznitman1991, Sun2006, Aumann1964, Kac1949,
Nualart2006, EmbrechtsKluppelbergMikosch1997, vanderVaart1998, LehmannCasella1998,
LehmannRomano2005, LeCam1964, LeCam1986, LeCamYang2000, Strasser1985, Torgersen1991,
Blackwell1951, Blackwell1953, Blackwell1965, Hajek1970, JamesStein1961, Stein1981,
BenjaminiHochberg1995, Hoeffding1948, Hoeffding1963, Serfling1980, White1982, Akaike1974,
Schwarz1978, Stone1977, Stone1982, Tsybakov2009, BickelRitovTsybakov2009, Tibshirani1996,
BuhlmannVanDeGeer2011, MarchenkoPastur1967, BBP2005, Paul2007, BaiSilverstein2010,
LedoitWolf2004, FanLiaoMincheva2013, FriedmanHastieTibshirani2008, MeinshausenBuhlmann2006,
Chernozhukov2018, Belloni2012, Anderson2003, RamsaySilverman2005, HsingEubank2015, Bosq2000,
HallHorowitz2007, Li1991sliced, Feldman1958, Hajek1958, CameronMartin1944, DaPratoZabczyk2014,
Bogachev1998, Wald1945, WaldWolfowitz1948, Thompson1933, LaiRobbins1985, LattimoreSzepesvari2020,
CesaBianchiLugosi2006, RasmussenWilliams2006, Sklar1959, Nelsen2006, Joe2014, Lauritzen1996,
SzekelyRizzoBakirov2007, Kalman1960, KalmanBucy1961, DurbinKoopman2012, BainCrisan2009, Yu1994,
Bradley2005, MohriRostamizadeh2010, Bruna2015intermittent, Mallat2012, Dahlhaus1997,
Priestley1981, BrockwellDavis1991, Hamilton1994, Lutkepohl2005, Hayashi2000, Wooldridge2010,
EngleGranger1987, Johansen1991, Johansen1995, DickeyFuller1979, Phillips1987, White1958,
Anderson1959, Granger1969, Sims1980, DieboldYilmaz2014, Engle1982, Bollerslev1986, Nelson1990,
Hansen1982, NeweyMcFadden1994, MurphyTopel1985, Rust1987, Rust1994, HotzMiller1993,
MagnacThesmar2002, McFadden1974, McFadden1989, GourierouxMonfortRenault1993, Lucas1976,
NeymanScott1948, HahnNewey2004, BaiNg2002, StockWatson2002, Bai2003, Manski2003,
StaigerStock1997, Bekker1994, BasuMichailidis2015, Sims2003, MatejkaMcKay2015, Gittins1979,
Whittle1980, Weber1992, GittinsGlazebrookWeber2011, Rothschild1974, Weitzman1979, Smith1956,
AuerCesaBianchiFischer2002, RobbinsMonro1951, RobbinsSiegmund1971, KieferWolfowitz1952,
KieferWolfowitz1960, PolyakJuditsky1992, KushnerYin2003, Williams1992simple, Schulman2017,
Amari2016, Kakade2001, EnglHankeNeubauer1996, Srinivas2010, GolovinKrause2011, DasKempe2011,
Nemhauser1978, StokeyLucas1989, Puterman1994, BertsekasShreve1978, Ng1999, Kaelbling1998,
EasleyKiefer1988, Manne1960, Good1953, Chao1984, McAllesterSchapire2000, McAllesterOrtiz2003,
BladtSorensen2005, Billingsley1961, Phillips1973, HansenSargent1983, MandelbrotVanNess1968,
GrangerJoyeux1980, Hosking1981, CoverThomas2006, Kelly1956, Breiman1961, Cover1991,
CoverOrdentlich1996, AlgoetCover1988, BarronCover1988, ShaferVovk2001, ShaferVovk2019,
BlackwellDubins1962, KalaiLehrer1993, MartinLof1966, Schnorr1971, Dawid1984,
VovkTakemuraShafer2005, HarrisonKreps1979, HarrisonPliska1981, DalangMortonWillinger1990,
DelbaenSchachermayer1994, DelbaenSchachermayer2006, FollmerSchied2016, BlackScholes1973,
Merton1973, Merton1969, Markowitz1952, Ross1976, Huberman1982, ChamberlainRothschild1983,
HeathJarrowMorton1992, Dupire1994, Kabanov1999, Schachermayer2004, JarrowLandoTurnbull1997,
IsraelRosenthalWei2001, EisenbergNoe2001, Artzner1999, AmendingerImkellerSchweizer1998,
KaratzasPikovsky1996, Jacod1985, KaratzasKardaras2007, Long1990, GemanElKarouiRochet1995,
AsmussenAlbrecher2010, Panjer1981, Kyle1985, Back1992, GrossmanStiglitz1980, Grossman1976,
Samuelson1965, Glasserman2004, Giles2008, KloedenPlaten1992, BarndorffNielsenShephard2002,
BarndorffNielsenShephard2004, ZhangMyklandAitSahalia2005, HayashiYoshida2005,
AitSahaliaJacod2014, JacodProtter2012, Epps1979, Hutter2005, Hutter2024, Solomonoff1978,
LiVitanyi2019, Leike2016, LeikeHutter2015, Leike2015computability, Orseau2010, Orseau2013,
LattimoreHutter2011, Clarke1990information, Rissanen1986stochastic, Lasry2007mean,
Huang2006large, Carmona2018probabilistic, Jiang2011, Villani2009, GhosalVanDerVaart2017,
Doob1949, FlandoliGatarek1995, HairerMattingly2006, Montgomery1973, KeatingSnaith2000,
Titchmarsh1986, Bombieri2006, GlimmJaffe1987, Osterwalder1973axioms, Osterwalder1975axioms,
JaffeWitten2006, Wilson1974, Yao1982, HILL1999, BerthetRigollet2013,
AroraBarakBrunnermeierGe2011, Cook2006, Sipser1997, Deligne2006, Voisin2002hodge,
Griffiths1978principles, Wiles2006, Silverman2009arithmetic, Wiles1995modular, Taylor1995ring,
Breuil2001modularity, PoonenRains2012, BhargavaShankar2015, Perelman2002, Perelman2003,
Morgan2007ricci, Milnor2006, Fefferman2006, CMI2006, Stam1959, Hsu2002, Terras1976stopping,
Tao2022, Lagarias1985, FP, FF1. Always `grep` for the exact key before citing.

## 6. Self-check before finishing (mandatory)

1. Re-read every theorem-like statement: hypotheses complete? constants/exponents right?
   proof complete or properly cited? Verify small cases numerically with `python3` where
   possible (path counts, Wishart moments, Kyle equilibrium, Panjer recursion, ruin formula,
   James–Stein risk, MLMC cost, etc.).
2. Every [FP] quotation is verbatim (check `source/FP_text.txt`), with the right page.
3. No result outside stochastics/statistics/finance/econometrics is numbered as a main result.
4. Variation over the count of data-nodes and high dimension are explicitly addressed.
5. `./build_section.sh <name>` clean (no errors, no undefined citations, no "Float too large",
   no overfull > 5pt); inspect 3–4 pages of `_test_<name>.pdf` visually.
