# SPEC — Formal File III: the Proposal "FINAL_PROPOSAL__PRIME_FILE_ (2).pdf" in higher data science

Working directory: `/home/user/claude-ccyclei-2/DATA_SCIENCE_FORMALIZATION/`

## 0. What is being produced

A single, long, **highly formal mathematics paper** (LaTeX, pdfLaTeX) that "describes and
implements in higher data science, and only in higher data science" the research proposal of
Ali Najib, referred to as **[FP]** (cite key `FP`; the macro `\FP` prints "[FP]"). The plain-text
extraction of [FP] is `source/FP_text.txt` (the page number of [FP] is the lone number at the end
of each page). The original PDF is `../FINAL_PROPOSAL__PRIME_FILE_ (2).pdf` (32 pages; you may
look at pages with the Read tool, `pages` parameter).

Two companion papers already exist (you MAY read them; never copy their text):
* **Formal File I** (cite key `FF1`, macro `\FFI`): [FP] in higher mathematics and statistics.
  PDF `../FINAL_PROPOSAL__MATHEMATICAL_FORMALIZATION.pdf`, sources
  `../MATHEMATICAL_FORMALIZATION/sections/`, list of its numbered results with their numbers:
  `source/FF1_index.txt` (label | kind | number | page | title).
* **Formal File II** (cite key `FF2`, macro `\FFII`): [FP] in higher stochastics and statistics,
  financial mathematics and econometrics. PDF
  `../FINAL_PROPOSAL__STOCHASTIC_FINANCIAL_ECONOMETRIC_FORMALIZATION.pdf`, sources
  `../STOCHASTIC_FORMALIZATION/sections/`, index `source/FF2_index.txt`.

The present paper is **Formal File III**. It must be **self-contained in its data-scientific
results**, **written anew**, and take the **data-science point of view throughout**. It may cite a
result of [FF1] or [FF2] by its number, e.g. `\cite[Theorem~8.28]{FF2}`, to avoid re-proving a
probabilistic, statistical or deterministic fact; the number MUST be taken from the index file and
the statement MUST have been read in the corresponding section file; a result used inside a proof
must be restated precisely. Whole topics of [FF2] are not redone: where [FF2] already treats a
topic (Blackwell order and Kelly value of lenses, Kalman/HMM/GARCH filters, U-statistics and
permutation tests, dynamic discrete choice, Good–Turing, Gittins, VAR and cointegration,
no-arbitrage on the star, Lundberg, de Finetti, panels, Marchenko–Pastur, James–Stein, the Lasso
oracle inequality, double machine learning, stochastic calculus and asset pricing, extremum
estimators, AIC/BIC, Robbins–Monro, the SPRT and scheduling of scripts), Formal File III cites it
in one sentence and develops the genuinely data-scientific side.

### What "higher data science" means here (binding)
The mathematical theory of **learning from data** and of **computing with data**. Every numbered
result (theorem, proposition, lemma, corollary) must belong to one of:
* (a) **statistical learning theory**: PAC learning, VC, Rademacher and covering-number complexity,
  generalization, stability, minimax lower bounds, online learning and regret, PAC-Bayes, sample
  compression, MDL and universal prediction;
* (b) **machine-learning theory**: approximation and generalization of neural networks
  (convolutional, recurrent, attention, graph networks), kernel methods, ensembles, representation,
  multi-view and contrastive learning, generative models, reinforcement learning, bandits,
  imitation learning;
* (c) **high-dimensional data analysis**: random projections, sparse recovery and compressed
  sensing, low-rank recovery and matrix completion, PCA in high dimension, interpolation and
  benign overfitting, manifold learning and intrinsic dimension;
* (d) **computational and algorithmic data science**: optimization for learning (SGD and
  variants), randomized numerical linear algebra, sketching and streaming, distributed, federated
  and decentralized learning, hyperparameter optimization and algorithm configuration,
  computational–statistical trade-offs;
* (e) **geometry and topology of data**: optimal transport between data distributions,
  topological data analysis, graph and network data, spectral methods, functional data;
* (f) **acquisition, quality and inference from data**: experimental design, active learning,
  sampling designs, missing data, record linkage and alignment, data valuation, domain adaptation
  and distribution shift, causal inference from data, calibration of predictions and conformal
  prediction, differential privacy, information retrieval and ranking;
* or an auxiliary lemma used in such a result.
Probability, statistics, linear algebra, analysis, topology, logic and computability enter as
tools. Finance and econometrics are not formalized again (cite [FF2]). No software engineering, no
hardware, no product names except as names of formal objects that are then defined mathematically.
Data-system notions (databases, relations, joins, indexes, streams, sketches, pipelines) are
formalized as mathematical objects (finite relations, maps, algorithms with proved guarantees).

### The user's requirements (all mandatory)
1. Describe and implement every part of [FP] that has mathematical content in **higher data
   science ONLY** (definition above).
2. Be **very elaborate**: definitions, theorems, complete proofs, precisely stated algorithms with
   proved guarantees, examples with numbers, remarks.
3. Account for **variation over the count of data-nodes** (number `n` of data-nodes fixed but
   arbitrary; random; growing in time; `n -> infinity`; a continuum of nodes).
4. Account for **high-dimensionality of the data at any data-node** (`d_v` large, `d_v >> N_v`,
   `d_v = infinity`, i.e. Hilbert-space or function-valued data).
5. **Use the mathematics already in [FP]**: matrix exponentials, Jordan blocks, the Fibonacci
   matrix and the golden ratio, the ODE "location equals acceleration", the obs-CNN tree and the
   `CombPer` loss tensors, layers `C_i x C_o x K x K`, Conv3D attached to an RNN, the rewards
   `r̂_i = L_{s_i} - L_{s_{i-1}}`, `r̃_i = -r̂_i`, PPO/SARSA(λ)/DQN, the hypersimplex illustration,
   the DL-StarSystem of order n (Figure 1 of [FP]) and the inquiry example D1 → D5, D1 → D2 → D5,
   synchronization in index, "Financial Time Series Databases" and "databases on elementary trade",
   Hubble's-law domain constants, the ε-δ continuity definition, the Navier–Stokes formulation
   (0.1)–(0.11), the Turing-machine definitions of P and NP, Hodge, the BSD L-series, Perelman's
   papers, the script-counts, the three Preliminary Algorithms (Algorithms 1–3 of [FP]). Where
   [FP]'s mathematics is incorrect, give the correct statement with proof and add a neutral
   `remark` titled `\begin{remark}[Correction to {\cite[p.~10]{FP}}]`; corrections already
   established in [FF1]/[FF2] are restated briefly with a pointer to them.
6. Formalize the plan to tackle the **last problem: Omni-Observant Artificial General
   Superintelligence (OAGSI)**, *starting from Marcus Hutter's universal AI (AIXI)*
   ("Artificial General Super Intelligence I (Marcus Hutters)" in [FP]'s "Momentary Order of
   Script-Coverage", p. 28) — in data-scientific terms (universal prediction, learning guarantees,
   active acquisition of data, information budgets, impossibility results).
7. Style must mimic [FP] exactly (guaranteed by `preamble.tex`: Computer Modern 12pt, A4,
   twoside, same margins, header/footer rules, bold run-in headings, centred bold upper-case part
   titles with a roman bracketed subtitle, algorithm2e `ruled` boxes, biblatex).
8. Formality of a highly formal paper in mathematics.

## 1. Hard rules for every section file

* Write ONLY your file `sections/<name>.tex` (and, if you need new references, `bib/<name>.bib`).
  Never edit `preamble.tex`, `refs.bib`, other sections, or other bib files.
* The file starts with exactly one `\PartTitle{UPPER-CASE TITLE}{UPPER-CASE BRACKET SUBTITLE}\label{sec:<tag>}`
  (titles/tags fixed in Section 4 of this SPEC). Do **not** use `\section`, `\subsection`,
  `\chapter`, `\paragraph`.
* Sub-structure: `\Para{Bold run-in heading.}` (heading ends with a period; text follows on the
  same line). Numbered subsection-like blocks: `\Para{\thesection.1. Title.}`,
  `\Para{\thesection.2. Title.}`, ... (never a hard-coded section number).
* Theorem-like environments (shared counter, numbered within section): `theorem, proposition,
  lemma, corollary, conjecture, problem, definition, assumption, construction, example, remark,
  notation`; unnumbered `question*`. Use `proof` (amsthm); if a proof ends with a display, put
  `\qedhere` inside the display.
* Equations: `equation`, `align`, `gather`, `multline` (numbered (k.m)); use `\eqref`.
* Labels: prefix with the section tag: `def:<tag>:...`, `thm:<tag>:...`, `eq:<tag>:...`,
  `prop:<tag>:...`, `lem:<tag>:...`, `cor:<tag>:...`, `rem:<tag>:...`, `ex:<tag>:...`,
  `fig:<tag>:...`, `tab:<tag>:...`, `alg:<tag>:...`, `ass:<tag>:...`.
  Cross-references to OTHER sections of this paper are allowed only to `sec:<tag>` labels and to
  the *registry labels* of Section 3 below (exact spelling). If you own a registry label you MUST
  define it exactly once with the content described.
* Citations: `\cite{key}`, `\cite[Theorem~3.1]{key}`, `\cite[p.~7]{FP}`. `refs.bib` holds about
  550 verified entries of [FF1]/[FF2] plus the verified data-science entries of Section 5 (grep it:
  `grep -n -i "author.*vapnik" refs.bib`). Use existing keys. If you need a reference that is not
  there: grep `refs.bib` and `bib/*.bib`; if absent, VERIFY its bibliographic data online —
  `curl -s "https://api.crossref.org/works?query.bibliographic=<title words>&query.author=<name>&rows=5"`
  or `curl -s "https://api.openalex.org/works?search=<title words>&per-page=5"` (both reachable;
  OpenAlex also covers arXiv and conference papers) — and add a correct biblatex entry to
  `bib/<name>.bib` with a key `FirstauthorYEARword`. NEVER invent or guess bibliographic data,
  theorem numbers or page numbers. If you are not certain that a work contains a result with a
  given number, cite the work without the number.
* Citing [FF1]/[FF2]: `\cite[Theorem~8.28]{FF2}` with the number from `source/FF2_index.txt`
  (resp. `FF1_index.txt`); read the statement in `../STOCHASTIC_FORMALIZATION/sections/` first.
* Allowed packages: those loaded in `preamble.tex` only (amsmath, amssymb, amsthm, mathtools,
  xcolor, graphicx, array, tikz (+arrows.meta, positioning, calc, shapes.geometric,
  decorations.markings), tikz-cd, caption, algorithm2e[ruled,noline], fancyhdr, biblatex,
  hyperref). No `\usepackage` in section files. No new fonts (the font must stay Computer Modern).
* Global macros: `\N \Z \Q \R \C \Prob \E \Var \Cov \Corr \Law \Df` (𝒟_f, the target encounter of
  [FP]) `\Dd \Sp \Ac \Ob \Xc \Yc \Zc \Mc \Hc \Fc \Gc \Bor \Pc \KL \TV \IG \tr \rank \diag \supp \Sym
  \Lip \argmax \argmin \dd \ind \abs{} \norm{} \ip{}{} \CrossDL \WalkerDRL \FP \FFI \FFII \Filt
  \Gfilt \Nor \iid \cadlag \plim \convd \convp \vecop \QV{}` and the data-science macros
  `\Fcl` (𝓕, a function class), `\Hil` (ℍ, a Hilbert space of node data), `\Rad` (𝔑, Rademacher
  complexity), `\Risk` (𝓡, risk), `\eRisk` (empirical risk 𝓡̂), `\VC`, `\Ldim`, `\sign`, `\conv`,
  `\poly`, `\polylog`, `\Wass` (Wasserstein 𝖶), `\MMD`, `\HSIC`, `\doop` (the do-operator; NEVER
  redefine `\do`), `\ReLU`, `\softmax`, `\Ber`, `\Unif`, `\Bin`, `\dist`, `\Reg` (regret),
  `\iidsim`. Note: `\Fc` is the fraktur 𝔉 (σ-algebras); `\Hc` = 𝓗 is a hypothesis class or an
  RKHS 𝓗_k. Define additional macros only inside your file with a name prefixed by your tag in
  letters (e.g. `\walkerV`), or better avoid new macros.
* Figures: TikZ inside `figure` with `\caption{...}`. Algorithms:
  `\begin{algorithm}[htbp] \caption{...} ... \end{algorithm}` (algorithm2e), lines end with `\;`,
  the last line ends with `$\square$` like [FP]. Every algorithm states its input and output and
  its guarantee is a numbered result (proved or cited).
* Tables: plain `tabular` with `\hline` (no booktabs), in `table` with `\caption`, or in `center`.
  Use `p{...}` columns with `\raggedright\arraybackslash` for text. A table must fit on one page.
* Typography: no overfull boxes > 5pt; break long displays with `multline`/`split`/`aligned`.
* **Honesty and rigor (MOST IMPORTANT):**
  - Every `theorem/proposition/lemma/corollary` must be TRUE as stated, with all hypotheses
    (measurability, boundedness of losses, realizability vs agnostic setting, independence,
    dimension conditions, step-size conditions, tie-breaking).
  - Either give a complete proof, or attribute it with a precise citation ("Theorem (Vapnik and
    Chervonenkis \cite{VapnikChervonenkis1971})", "\cite[Theorem~6.8]{ShalevShwartzBenDavid2014}"
    only if you are sure of the number) and write "We do not reproduce the proof." Never present
    someone else's theorem as new; never present a sketch as a proof (`\begin{proof}[Proof sketch]`).
  - Empirical findings of machine learning (scaling laws, double-descent curves, success of
    architectures, emergent behaviour) are stated as empirical regularities with citations, never
    as theorems.
  - Never claim to solve or to have made progress on an open problem (Millennium Prize Problems,
    P vs NP, Collatz, ...). When [FP] is optimistic (e.g. "This, in fact, is not at all difficult",
    p. 18), state neutrally that the problems remain open; data and learning cannot prove them;
    explain precisely which *established* data-science mathematics from their circle is used.
  - Conjectures are stated as conjectures/hypotheses; conditional results say so; analogies are
    labelled as analogies.
  - Prefer fewer, correct, fully proved results over many shaky ones — but be elaborate.
  - Check every constant, exponent and limit. Compute small cases with `python3` (numpy is
    available; check with `python3 -c "import numpy"`, otherwise use exact `fractions`).
* Prose: formal, "we", complete sentences, no bullet-point prose in the body except for lists of
  hypotheses/parts. Each section begins with `\Para{Correspondence with \FP.}` quoting (in italics,
  `\emph{``...''}`) the passages of [FP] being formalized, verbatim (keep [FP]'s spelling and
  typos), with page numbers (`\cite[p.~k]{FP}`), and saying which formal objects replace them.
  Each section ends with `\Para{Variation over the count of data-nodes and high dimensionality.}`
  summarizing how its results depend on `n` and on `d_v` (explicit rates/constants where possible),
  regime by regime (R1)–(R5), (D1)–(D3).
* Length target: as indicated per section (compiled A4 12pt pages).
* Build check: `./build_section.sh <name>` must report **no LaTeX errors, no undefined citations,
  no "Float too large"**, and undefined references only to labels of other sections/registry.
  Fix overfull boxes > 5pt. Look at a few produced PDF pages (`_test_<name>.pdf`) with the Read
  tool to check figures, tables and algorithms.

## 2. Shared notation (use consistently)

* Probability space $(\Omega,\Fc,\Prob)$; Polish (standard Borel) spaces; $\Pc(\Xc)$; Markov
  kernels $K(x,\dd y)$; filtrations $\Filt$ when needed.
* **Data.** Data space $\Zc$ (often $\Zc=\Xc\times\Yc$, features $\Xc\subseteq\R^d$, labels $\Yc$);
  sample $S=(Z_1,\dots,Z_N)$, i.i.d. from $P$ unless stated otherwise; empirical measure
  $P_N=N^{-1}\sum_i\delta_{Z_i}$; data matrix $\mathbf X\in\R^{N\times d}$ with rows $x_i^\top$;
  sample covariance $\hat\Sigma$.
* **Learning problem.** Hypothesis class $\Hc\subseteq\Yc^{\Xc}$ or function class $\Fcl$; loss
  $\ell\colon\Yc\times\Yc\to[0,\infty)$ (or $\ell(h,z)$); risk $\Risk(h)=\E\,\ell(h(X),Y)$;
  empirical risk $\eRisk_N(h)=N^{-1}\sum_i\ell(h(X_i),Y_i)$; Bayes risk $\Risk^*$; excess risk
  $\Risk(h)-\Risk^*$; learning algorithm $\mathcal A\colon\bigcup_N\Zc^N\to\Hc$ (measurable); ERM.
* **Complexity.** $\VC(\Hc)$; growth function $\Pi_{\Hc}(N)$; empirical and expected Rademacher
  complexities $\hat\Rad_S(\Fcl)$, $\Rad_N(\Fcl)$; covering numbers $\mathcal N(\varepsilon,\Fcl,
  \norm{\cdot})$; Littlestone dimension $\Ldim(\Hc)$.
* **Kernels.** Positive definite $k$ on $\Xc$, RKHS $\Hc_k$, feature map $\varphi$, kernel matrix
  $K=(k(x_i,x_j))_{i,j}$.
* **Networks.** $f_\theta$, depth $L$, width $m$, activation $\sigma$ ($\ReLU(t)=\max(t,0)$),
  parameters $\theta\in\R^p$; convolution kernel size $K$, channels $C_i,C_o$ (as in [FP]).
* **Optimization.** Objective $F(\theta)=\E f(\theta,Z)$, stochastic gradients $g_t$, step sizes
  $\eta_t$, iterates $\theta_t$.
* **Online learning.** Rounds $t=1,\dots,T$, experts/actions $1,\dots,K$, losses $\ell_t$, regret
  $\Reg_T$.
* **Reinforcement learning.** Finite MDP $(\Sp,\Ac,P,r,\gamma)$ or episodic MDP with horizon $H$;
  $V^\pi,Q^\pi,V^*,Q^*$; episodes $k=1,\dots,K$; regret $\Reg_K$; occupation measures. [FP]'s
  "p(a|s)" are transition probabilities; we write $P(s'\mid s,a)$, and $\pi(a\mid s)$ for policies.
* **Graphs.** $G=(V,E)$, adjacency $A$, degree matrix $D$, Laplacian $L=D-A$, normalized
  $L_{\mathrm{sym}}=I-D^{-1/2}AD^{-1/2}$; complete graph $K_n$; incidence matrix $B$; effective
  resistance $R_{\mathrm{eff}}(u,v)$.
* **Distances between distributions.** $\TV$, $\KL$, Hellinger $H$, $\Wass_p$, $\MMD_k$; $\HSIC$.
* **Causality.** Structural causal model (SCM) on a DAG, $\doop(X=x)$, potential outcomes
  $Y(1),Y(0)$, average treatment effect.
* **Lens (oculary).** An *acquisition kernel* $\kappa\colon\mathcal W\to\Pc(\Ob)$ from world states
  to observations, or a linear measurement operator $\Phi\in\R^{m\times d}$ with noise. (Not $\ell$:
  $\ell$ is a loss.)
* **Data-node system.** Finite or countable index set $V$ of data-nodes, $n=|V|\in\N\cup\{\infty\}$;
  node $v$ carries a data space $\Xc_v$ (typically $\R^{d_v}$, or a separable Hilbert space
  $\Hil_v$: "$d_v=\infty$") and a local sample $S_v$ of size $N_v$ (or a data stream). Regimes of
  the node count: (R1) fixed $n$; (R2) arbitrary $n$, bounds explicit and uniform in $n$; (R3)
  random $n$ (random variable $\mathsf n$, or a point process of nodes); (R4) growing $n_t$ (nodes
  arrive over time); (R5) $n=\infty$ (countable, or a continuum of nodes, i.e. a measure space of
  nodes). Regimes of dimension: (D1) fixed $d$; (D2) $d\to\infty$ with $d/N\to\gamma\in(0,\infty]$
  (and sparse or low-rank structure); (D3) $d=\infty$ (Hilbert-space or function-valued data).
  These regimes are the same as in [FF2]; state them in data-science terms.
* [FP]'s symbols kept: $\Df$ (target encounter), $\Dd$, $L_s$ (loss at state $s$), $\hat r_i$,
  $\tilde r_i$, $\CrossDL$, $\WalkerDRL$.
* **Universal AI.** Actions $\Ac$, percepts $\mathcal E$, history $h_{<t}$, environment $\nu$, class
  $\Mc$, prior $w$, mixture $\xi=\sum_{\nu\in\Mc}w_\nu\nu$, posterior $w_t(\nu)$, true environment
  $\mu$, Kolmogorov complexity $K(\cdot)$, universal semimeasure $M$.
* $\log$ is the natural logarithm unless stated; $\log_2$ binary; $[n]=\{1,\dots,n\}$.

## 3. Registry of cross-section labels (owner must define them exactly)

Section labels: `sec:prelim`, `sec:lenses`, `sec:obscnn`, `sec:walker`, `sec:dynamics`,
`sec:star`, `sec:count`, `sec:highdim`, `sec:continuum`, `sec:config`, `sec:oagsi`,
`sec:millennium`, `sec:plan`.

* s01 (prelim): `def:prelim:learning` (learning problem, risk, ERM, PAC learnability),
  `def:prelim:nodes` (data-node system, regimes R1–R5, D1–D3), `thm:prelim:finite` (finite-class
  bounds), `lem:prelim:sauer` (Sauer–Shelah), `thm:prelim:vc` (uniform convergence for VC classes),
  `thm:prelim:rademacher` (Rademacher generalization bound), `lem:prelim:massart` (Massart's finite
  class lemma), `thm:prelim:nfl` (no-free-lunch), `lem:prelim:lecam` (two-point lower bound),
  `lem:prelim:fano` (Fano's method), `def:prelim:asof` (as-of join / synchronization in index),
  `thm:prelim:fellegisunter`, `tab:prelim:dictionary`.
* s02 (lenses): `def:lenses:lens`, `def:lenses:architecture`, `thm:lenses:nsp` (null space
  property ⇔ ℓ1 recovery), `thm:lenses:rip` (RIP recovery, cited), `thm:lenses:design` (mutual
  information of a Gaussian design and its submodularity), `thm:lenses:active` (active versus
  passive label complexity), `thm:lenses:shapley` (uniqueness of the Shapley value; data Shapley),
  `thm:lenses:domain` (domain-adaptation bound), `prop:lenses:adaptive` (bias of adaptively
  collected data).
* s03 (obscnn): `def:obscnn:tree`, `prop:obscnn:count`, `def:obscnn:combper`,
  `thm:obscnn:equivariance` (translation-equivariant linear maps are convolutions),
  `thm:obscnn:depth` (depth separation), `thm:obscnn:rademacher` (Rademacher bound for two-layer
  networks), `thm:obscnn:cca`, `thm:obscnn:infonce`, `thm:obscnn:mmd`, `thm:obscnn:gan`
  (optimal discriminator and Jensen–Shannon divergence), `thm:obscnn:elbo`.
* s04 (walker): `def:walker:mdp`, `thm:walker:shaping`, `thm:walker:generative` (sample complexity
  with a generative model), `thm:walker:pg` (policy gradient theorem), `thm:walker:bc` (compounding
  error of behaviour cloning), `thm:walker:ope` (importance-sampling off-policy evaluation),
  `thm:walker:occupation`, `def:walker:markovgame`.
* s05 (dynamics): `def:dynamics:koopman`, `thm:dynamics:dmd` (exact DMD recovers the system
  matrix), `thm:dynamics:hokalman` (Hankel rank and realization), `thm:dynamics:sysid` (least-squares
  identification), `prop:dynamics:fibhankel` (Fibonacci Hankel matrix has rank 2),
  `rem:dynamics:fibcorr` (Correction to [FP] on the Fibonacci matrix), `thm:dynamics:willems`
  (fundamental lemma), `thm:dynamics:fourdvar`.
* s06 (star): `def:star:system`, `prop:star:paths`, `thm:star:hodge` (HodgeRank decomposition and
  least-squares ranking), `prop:star:resistance` (variance = effective resistance),
  `thm:star:sync` (spectral synchronization), `thm:star:pagerank`, `thm:star:wl` (message passing
  ≤ 1-WL), `thm:star:sbm` (thresholds, cited), `thm:star:pathtracing` (Wright's path-tracing rule),
  `prop:star:backdoor`.
* s07 (count): `thm:count:fedavg`, `thm:count:gossip`, `prop:count:mom` (median of means),
  `thm:count:deepsets`, `prop:count:kmv` (unbiased distinct-count estimator), `thm:count:ht`
  (Horvitz–Thompson), `thm:count:majority`, `thm:count:mar` (ignorability under MAR),
  `prop:count:reservoir`, `thm:count:laplace` (Laplace mechanism and composition).
* s08 (highdim): `thm:highdim:jl`, `thm:highdim:concentration` (distance concentration),
  `thm:highdim:bbp` (cited), `thm:highdim:completion` (cited), `thm:highdim:representer`,
  `thm:highdim:rff`, `thm:highdim:minnorm` (risk of least squares and of the minimum-norm
  interpolator), `def:highdim:domainconst`.
* s09 (continuum): `def:continuum:fdata`, `def:continuum:statcont` ("statistics of the
  continuum" in data-science terms), `thm:continuum:gp`, `thm:continuum:wrate` (cited, with the
  lower bound proved), `thm:continuum:sinkhorn`, `thm:continuum:stability` (cited),
  `prop:continuum:ripcech`, `thm:continuum:operator` (cited), `thm:continuum:scorematching`.
* s10 (config): `thm:config:sgd`, `thm:config:conformal`, `prop:config:loo`, `thm:config:adaboost`,
  `thm:config:fibsearch`, `prop:config:randomsearch`, `thm:config:brier`, `alg:config:first`,
  `alg:config:second`, `alg:config:third`.
* s11 (oagsi): `def:oagsi:env`, `def:oagsi:mixture`, `thm:oagsi:dominance`, `thm:oagsi:experts`,
  `thm:oagsi:pacbayes`, `thm:oagsi:occam`, `thm:oagsi:compression`, `thm:oagsi:solomonoff` (cited),
  `def:oagsi:omni`, `thm:oagsi:omni`, `thm:oagsi:budget`, `thm:oagsi:diag`,
  `prop:oagsi:learningcurve`, `def:oagsi:oagsi`.
* s12 (millennium): `def:millennium:ns`, `def:millennium:np`, `def:millennium:hodge`,
  `def:millennium:bsd`, `def:millennium:zeta`, `prop:millennium:effmass`, `thm:millennium:pod`,
  `rem:millennium:hodgeanalogy`, `tab:millennium:scripts`.
* s13 (plan): `def:plan:plan`, `tab:plan:coverage`, `thm:plan:prp`, `prop:plan:bkt`.

## 4. Sections: titles, tags, files, content requirements

Section numbers are automatic in this order: 1 s01_prelim, 2 s02_lenses, 3 s03_obscnn,
4 s04_walker, 5 s05_dynamics, 6 s06_star, 7 s07_count, 8 s08_highdim, 9 s09_continuum,
10 s10_config, 11 s11_oagsi, 12 s12_millennium, 13 s13_plan. (s00_front is written last by the
coordinator.)

In every section: (i) results must be data-scientific (see §0); (ii) give complete proofs for
everything marked PROVE, and precise citations for things marked CITE; (iii) include at least
three worked examples with explicit numbers (computed and checked with python3); (iv) treat the
node count and the dimension as required by §0.3–0.4; (v) where [FF2] (or [FF1]) treats a related
topic, say so in one sentence with a numbered citation and do not redo it.

### s01_prelim — `\PartTitle{PRELIMINARIES OF DATA SCIENCE}{DATA, LEARNING PROBLEMS, COMPLEXITY, LOWER BOUNDS AND THE DATA-NODE SYSTEM}\label{sec:prelim}` (24–28 pp.)
* Correspondence: [FP] p. 1 "Project Progress-Essay, Research Proposal. (Formalize later)",
  "Outline of Continuous Pursuit", "a grand theorizer, a grand observer", "Financial Time Series
  Databases (Large Scale Cyberspace)"; p. 2 "Applications in financial time-series owe their
  origin in databases on elementary trade"; p. 5 "The device subsequently observes, learns,
  observes, learns, . . . ., until reached terminal criterion"; p. 8 "Deployment of algorithms are
  dependent on synchronization in index", "Time-delay poses no obstacle to synchronization over
  indices that include a time-index" (check every quotation against FP_text.txt; quote verbatim).
  State the **principle of formalization**: every notion of [FP] with mathematical content is
  assigned a data-scientific object (a dataset and its generating distribution, a learning problem,
  an algorithm with a guarantee, a representation, a similarity structure, an acquisition scheme,
  a computation on data with proved complexity), as in §0 of this SPEC; cite Donoho2017,
  Breiman2001two and Cleveland2001 for data science as a discipline (one sentence, no claims
  beyond what they say).
* Data and the learning problem (`def:prelim:learning`): data spaces, samples, empirical measures;
  the statistical learning problem $(\Zc,P,\Hc,\ell)$ (CITE Vapnik1998); Bayes predictors: for
  squared loss the regression function, for 0-1 loss the Bayes classifier (PROVE both); excess-risk
  decomposition into approximation, estimation and optimization error (PROVE the identity and the
  ERM inequality $\Risk(\hat h)-\inf_{\Hc}\Risk\le2\sup_{\Hc}|\eRisk_N-\Risk|$); PAC learnability
  (realizable and agnostic; CITE Valiant1984, ShalevShwartzBenDavid2014).
* Finite classes `thm:prelim:finite` (PROVE): realizable: $N\ge(\log|\Hc|+\log(1/\delta))/\varepsilon$
  suffices for every consistent $h$ to have risk $\le\varepsilon$ w.p. $\ge1-\delta$; agnostic,
  losses in $[0,1]$: $\sup_{\Hc}|\eRisk_N-\Risk|\le\sqrt{\log(2|\Hc|/\delta)/(2N)}$ w.p. $\ge1-\delta$
  (Hoeffding + union bound; cite Hoeffding1963).
* VC theory: shattering, VC dimension, growth function; **Sauer–Shelah** `lem:prelim:sauer`
  (PROVE: $\Pi_{\Hc}(N)\le\sum_{i\le d}\binom Ni\le(eN/d)^d$ for $N\ge d$; CITE Sauer1972, Shelah1972,
  VapnikChervonenkis1971); examples with proofs: thresholds (VC 1), intervals (VC 2), halfspaces
  in $\R^d$ (VC $d+1$: PROVE the lower bound by shattering $0,e_1,\dots,e_d$, CITE Radon's theorem
  argument or prove it); `thm:prelim:vc` uniform convergence and the fundamental theorem of PAC
  learning (state precisely: finite VC dimension ⇔ uniform convergence ⇔ PAC learnable ⇔ ERM
  learnable; sample complexity $\Theta((d+\log(1/\delta))/\varepsilon^2)$ agnostic and
  $\Theta((d+\log(1/\delta))/\varepsilon)$ realizable, the upper bound of the realizable case with
  an extra $\log(1/\varepsilon)$ for ERM; CITE ShalevShwartzBenDavid2014, BlumerEhrenfeucht1989,
  EhrenfeuchtHaussler1989, Hanneke2016 — no theorem numbers unless sure).
* Rademacher complexity: definitions; **symmetrization** $\E\sup_f(Pf-P_Nf)\le2\Rad_N(\Fcl)$
  (PROVE); `thm:prelim:rademacher` (PROVE: for $\Fcl\subseteq[0,1]^{\Zc}$, w.p. $\ge1-\delta$,
  $\sup_f(Pf-P_Nf)\le2\Rad_N(\Fcl)+\sqrt{\log(1/\delta)/(2N)}$, using McDiarmid — cite
  `\cite[Lemma~1.47]{FF2}` for McDiarmid's inequality, verify the number in the index);
  `lem:prelim:massart` (PROVE Massart's finite class lemma, CITE Massart2000); corollary for VC
  classes $\Rad_N\le\sqrt{2d\log(eN/d)/N}$ (PROVE); contraction (CITE LedouxTalagrand1991; state
  the version used); covering numbers, Dudley's entropy integral (CITE Dudley1967, Vershynin2018);
  margin bounds (CITE KoltchinskiiPanchenko2002, BartlettMendelson2002); algorithmic stability
  (CITE Bousquet2002; PROVE the generalization bound in expectation for uniformly
  $\beta$-stable algorithms: $|\E[\Risk(\mathcal A(S))-\eRisk_N(\mathcal A(S))]|\le\beta$).
* **No free lunch** `thm:prelim:nfl` (PROVE the statement of ShalevShwartzBenDavid2014,
  Theorem 5.1: for any learner and $N<|\Xc|/2$ there is a distribution realizable by some
  $f\colon\Xc\to\{0,1\}$ on which the learner has risk $\ge1/8$ with probability $\ge1/7$; verify
  the constants against your proof). Interpretation for [FP]'s "grand theorizer": no learner is
  universally good without prior assumptions (inductive bias); pointer to Section `sec:oagsi`.
* Minimax lower bounds: `lem:prelim:lecam` (PROVE the two-point bound
  $\inf_\psi\max_j P_j(\psi\neq j)\ge\frac12(1-\TV(P_0,P_1))$ and its estimation form);
  `lem:prelim:fano` (PROVE Fano's method from Fano's inequality; cite `[FF2]` for Fano's inequality
  if it is there, by number); Assouad's lemma (CITE Assouad1983, Yu1997, Tsybakov2009); worked
  application: the minimax rate $\asymp\sigma^2d/N$ for the mean of $\Nor(\mu,\sigma^2I_d)$ in squared
  loss (PROVE the lower bound with Assouad or Fano and the upper bound with the sample mean).
* Concentration toolkit (statements with CITE; proofs only where new): Hoeffding, Bernstein,
  bounded differences (by number from [FF2] where possible), sub-Gaussian vectors, matrix
  Bernstein (CITE Tropp2015).
* **Databases and synchronization in index** (data-management formalism): relations as finite
  sets of tuples over attribute domains (CITE Codd1970, AbiteboulHullVianu1995); a financial time
  series database as a finite relation with a timestamp attribute; "databases on elementary trade"
  as a finite marked point set (times, prices, volumes); the **as-of join** `def:prelim:asof`
  (for each tuple of $R$ the last tuple of $S$ with timestamp $\le$ the tuple's timestamp, with the
  convention for ties): PROVE that a single merge pass over the two time-sorted relations computes
  it in $O(|R|+|S|)$ comparisons (loop invariant), and that it equals previous-tick sampling.
  Time-delay and synchronization: (a) lag estimation by cross-covariance: for $Y_t=X_{t-\tau}+
  \varepsilon_t$ with $X$ weakly stationary, $\varepsilon$ uncorrelated with $X$, and autocovariance
  $\gamma_X(h)<\gamma_X(0)$ for $h\ne0$, the map $h\mapsto\Cov(Y_t,X_{t-h})$ is uniquely maximized at
  $h=\tau$ (PROVE); (b) **dynamic time warping** (CITE SakoeChiba1978): definition by warping paths,
  the dynamic-programming recursion (PROVE optimality of the recursion), and DTW is not a metric
  (PROVE: DTW can vanish between different sequences, and give an explicit triangle-inequality
  violation found and checked with python3).
* **Record linkage across nodes** (linking the same entity in two data-nodes):
  `thm:prelim:fellegisunter` (PROVE the Fellegi–Sunter optimality theorem in its finite form: among
  all randomized linkage rules with prescribed error levels $\mu$ (false link) and $\lambda$
  (false non-link), the likelihood-ratio rule with two thresholds minimizes the probability of the
  "possible link" region; CITE FellegiSunter1969); a numerical example with two comparison fields.
* Data-node system `def:prelim:nodes`: nodes as datasets $S_v$ in $\Xc_v$ with local sizes $N_v$;
  heterogeneity (different $P_v$); pooled versus node-wise learning; regimes (R1)–(R5), (D1)–(D3)
  precisely defined; a proposition (PROVE): simultaneous finite-class bounds for all $n$ nodes cost
  only $\log n$ ($\log(2n|\Hc|/\delta)$), and for countably many nodes with weights $w_v$,
  $\sum_vw_v\le1$, cost $\log(1/w_v)$ (cf. `\cite{FF2}` for the mean-estimation analogue, by number).
* Dictionary `tab:prelim:dictionary` (≈ 40 rows, `\small`, p-columns, split into page-sized
  `table` floats, all parts after the first captioned "Table k (continued)"): informal term of
  [FP] | page | formal data-scientific object | section(s). Rows at least: Reality; Vision /
  lens / oculary; lens sharpening; interpretation; representation; navigation; inspection;
  correction; [CrossDL]; [CrossCNNRNN]; [WalkerDRL]; Learner-calibration DRL; Scoper of
  Parametrization DRL; Walker-calibration DRL; DGN; $\Df$ (encounter); feature-collection; obs-CNN
  tree; CombPer; reward specification / loss-configuration; hypersimplex; circularity; financial
  time-series databases; elementary-trade databases; synchronization in index; time-delay;
  virtuality/reality synchronization; simulated mirages; encoding/decoding; domain constants
  (Hubble); DL-StarSystem / Starlink order n; intralink; interlink; links of links; Scale One;
  multiple observers / swarm / central coordinator; matrix exponentials; pseudospectral control;
  $\Df$ as a continuum; statistics of the continuum; portal; Mathematical Machine / Ocular;
  Preliminary Algorithms 1–3; Millennium curriculum; OAGSI; script-coverage plan. Pointers by
  `Section~\ref{sec:...}` (and registry labels where useful).
* A short remark listing what is not formalized (hardware, software products, logistics, [FP]
  p. 12 "First Practical Detail", p. 15 stages 1–2, URLs, file names).

### s02_lenses — `\PartTitle{LENSES AS DATA ACQUISITION}{MEASUREMENT OPERATORS, COMPRESSED SENSING, EXPERIMENTAL DESIGN, ACTIVE LEARNING AND THE VALUE OF DATA}\label{sec:lenses}` (24–28 pp.)
* Correspondence: [FP] pp. 1–5, 8–9, 14 (architecture blueprint and Legend One with the arrow
  types interpretation/representation/navigation/inspection/correction; "Pinpointing the
  problems"; Stage 1/Stage 2 deployment; "Representing any target"; "encodings that may cause
  information loss"; "Feature-collection ... thermolens ... indicator-measurement"; "The sense of
  'lens' is highly general: ... virtual data-collectors over some virtual DataSpace";
  "RL-lens-sharpener-route"; "lens sharpness is adjusted by a learner"; "Exhibitability One";
  "How else might an optimal lens be chosen?"; "simulated mirages for amplification of subsets of
  setting features" p. 14; "virtuality/reality synchronization for simulation pre-deploy" p. 1;
  "engine simulation before robotics" p. 12; "Observation encoding/decoding is not necessary for
  functionality, but is necessary for generation correctness" p. 14).
* Lens = acquisition operator `def:lenses:lens`: (a) acquisition kernel; (b) linear measurement
  operator $y=\Phi x+e$; (c) sampling design (which units, labels or coordinates are acquired);
  the Blackwell order of lenses is treated in [FF2] (cite by number, one sentence).
* The architecture `def:lenses:architecture`: the blueprint of [FP] as a directed graph of learnable
  modules (a data pipeline) with typed arrows (interpretation, representation, navigation,
  inspection, correction) and the closed loop "observe, learn"; a TikZ figure reproducing [FP]'s
  blueprint (boxes "Reality", "cross-DL", "Learner-calibration DRL", "Scoper of Parametrization
  DRL", "(simulated) World", "Walker DRL (†)", "Walker-calibration DRL", "DGN", "Cross-DL", the two
  big boxes, arrow labels (1)–(9), ⇆ via `\leftrightarrows`); the loop makes data collection
  **adaptive**: `prop:lenses:adaptive` (PROVE: a sample mean computed at a data-dependent stopping
  time is biased in general, with an explicit two-step example; CITE Nie2018 for the negative bias
  of sample means of adaptively sampled bandit arms) and the remedy by inverse-propensity weighting
  with logged propensities (PROVE unbiasedness).
* **Compressed sensing as lens design**: sparse vectors, best $s$-term approximation;
  `thm:lenses:nsp` (PROVE: every $s$-sparse $x$ is the unique solution of
  $\min\{\norm z_1:\Phi z=\Phi x\}$ iff $\Phi$ has the null space property of order $s$; CITE
  CohenDahmenDeVore2009, FoucartRauhut2013); RIP; `thm:lenses:rip` (CITE Candes2008,
  CandesTao2005, FoucartRauhut2013: RIP of order $2s$ with a sufficiently small constant implies
  stable and robust recovery, error $\lesssim\sigma_s(x)_1/\sqrt s+\varepsilon$; do not state a
  numerical RIP threshold unless you verify it in the source); random Gaussian matrices satisfy RIP
  with $m\gtrsim s\log(ed/s)$ measurements (CITE Baraniuk2008), and this is optimal up to constants
  (CITE FoucartRauhut2013); PROVE the easy fact that $m\ge2s$ is necessary for unique recovery of
  all $s$-sparse vectors by any decoder, and that $\Phi$ with spark $>2s$ (every $2s$ columns
  independent) allows unique $\ell_0$ recovery. Lens sharpening = more measurements or less noise.
* **Optimal experimental design** ("How else might an optimal lens be chosen?"): linear model,
  information matrix, A-, D-, E-optimality (CITE Pukelsheim2006, KieferWolfowitz1960 for the
  equivalence theorem; state it precisely); a D-optimal design computed exactly for quadratic
  regression on $[-1,1]$ (support $\{-1,0,1\}$ with equal weights: PROVE via the equivalence
  theorem's variance-function criterion). Bayesian design `thm:lenses:design` (PROVE: for
  $y=\Phi\theta+e$, $\theta\sim\Nor(0,\Sigma_0)$, $e\sim\Nor(0,\sigma^2I)$,
  $I(\theta;y)=\frac12\log\det(I+\sigma^{-2}\Phi\Sigma_0\Phi^\top)$; PROVE that $A\mapsto I(\theta;y_A)$
  over subsets $A$ of measurement rows with independent noise is monotone and submodular; greedy
  $(1-1/e)$ by `\cite[Theorem~10.28]{FF2}` (verify the number) / Nemhauser1978; CITE
  ChalonerVerdinelli1995, KrauseGuestrin2005, KrauseSinghGuestrin2008).
* **Active learning** `thm:lenses:active` (PROVE: thresholds on $[0,1]$ under a continuous marginal,
  realizable case: binary search on a pool of $M=\lceil(1/\varepsilon)\log(1/\delta)\rceil$ unlabeled
  points uses $\lceil\log_2(M+1)\rceil$ labels and achieves risk $\le\varepsilon$ w.p. $\ge1-\delta$,
  whereas every passive learner needs $\Omega(1/\varepsilon)$ labels for some threshold — prove a
  clean version of the lower bound); disagreement coefficient and CAL (CITE CohnAtlasLadner1994,
  Hanneke2014, BalcanBeygelzimerLangford2009; Dasgupta2005 for the fact that active learning does
  not always help).
* **Value of data**: the Shapley value of a cooperative game; `thm:lenses:shapley` (PROVE
  uniqueness under efficiency, symmetry, null player and additivity via unanimity games; CITE
  Shapley1953value); data Shapley (CITE GhorbaniZou2019, Jia2019); permutation-sampling Monte Carlo
  estimator is unbiased and its error is $O(\text{range}/\sqrt T)$ by Hoeffding (PROVE); a numerical
  example with 3 data points and an explicit utility.
* **Simulation, mirages and the sim-to-real gap**: covariate shift and importance weighting
  (PROVE unbiasedness of the importance-weighted risk and its variance in terms of
  $\chi^2(Q\Vert P)+1=\E_Pw^2$; CITE Shimodaira2000improving, Sugiyama2007);
  `thm:lenses:domain` (PROVE the bound $\Risk_T(h)\le\Risk_S(h)+\frac12d_{\Hc\Delta\Hc}(P_S,P_T)+\lambda^*$
  of BenDavid2010); estimating $d_{\Hc\Delta\Hc}$ from samples (CITE BenDavid2010); Lipschitz
  losses: $|\E_Pf-\E_Qf|\le\Lip(f)\Wass_1(P,Q)$ (CITE Villani2009); domain randomization as
  training on a mixture of simulators (CITE Tobin2017; PROVE that the risk of a mixture is the
  average risk, so a hypothesis good on the mixture is good on most simulators by Markov's
  inequality). "Simulated mirages for amplification" = data augmentation / oversampling: PROVE that
  reweighting a subpopulation by a factor changes the ERM target as a reweighted risk.
* Encoding/decoding and information loss: a representation $r(X)$ cannot lower the Bayes risk for
  any loss; it is lossless for every loss iff it is sufficient (cite [FF2] by number for the
  general statement; PROVE the squared-loss excess-risk identity
  $\E|\E[Y|X]-\E[Y|r(X)]|^2$); information bottleneck (CITE Tishby1999).
* n and d: $n$ lenses (nodes) with independent noise: Fisher information and mutual information
  add (PROVE for Gaussian lenses); RIP measurements scale as $s\log(d/s)$; design in dimension $d$
  needs at least $d$ measurements for identifiability (PROVE); active-learning label complexity
  for homogeneous halfspaces in $\R^d$ under the uniform distribution scales with $d$ (CITE).

### s03_obscnn — `\PartTitle{CROSS-OBSERVATION AS REPRESENTATION LEARNING}{CONVOLUTIONAL, RECURRENT AND ATTENTION NETWORKS, MULTI-VIEW LEARNING, TENSORS AND GENERATIVE MODELS}\label{sec:obscnn}` (26–30 pp.)
* Correspondence: [FP] pp. 5–8, 12–14 ("[CrossDL]_{Df}(D_data) →L′ (L_{(i1..in)})_{CombPer}",
  "(L_ij)_{i,j∈{1..n}}", obs-CNN elaboration D ↦ (D_1..D_k) ↦ (D_11..D_kk) ↦ ... ↦
  CombPer((D_{i1..in})), "D is indexable to an order that is exponential to the amount of
  applications of obs-CNN", layers C_i×C_o×K×K, "Feature-collection with considered history of
  feature observation for capture of feature-movement", "[CrossDL] = [CrossCNNRNN]", h_s state
  history, RNN, "Conv3D Network ... attach Conv3D Network to RNN-Network", "CNN-Encoder
  construction by greedy feature-identifier selection", "Reality ⇆ DGN", "generation
  correctness" p. 14). Quote verbatim from FP_text.txt.
* Networks: feedforward networks, parameter counts; convolution layers: `thm:obscnn:equivariance`
  (PROVE: a linear map on $\C^{\Z_N}$ (or $\R^{\Z_N^r}$) commutes with all cyclic translations iff
  it is a circular convolution; multichannel version gives the $C_oC_iK^2$ parameter count with
  bias $+C_o$); pooling and invariance; receptive-field growth of stacked layers (PROVE the formula
  $1+\sum_\ell(K_\ell-1)\prod_{j<\ell}s_j$ for strides $s_j$, or the stride-1 case); group
  equivariance (CITE CohenWelling2016, Bronstein2021).
* The obs-CNN tree `def:obscnn:tree` (hierarchical feature extraction, depth-$m$ index set $[k]^m$)
  and `prop:obscnn:count` (PROVE the count $\sum_{j\le m}k^j=(k^{m+1}-1)/(k-1)$ and the statement
  of [FP] on exponential indexability; check [FP] for any incorrect count and correct it); the
  scattering transform as a mathematically analysed obs-CNN tree (CITE Mallat2012, BrunaMallat2013:
  non-expansiveness, translation invariance in the limit, Lipschitz stability to deformations; the
  stationary-process version is in [FF2], cite by number).
* Approximation: universal approximation (CITE Cybenko1989, Hornik1991, Leshno1993 — Leshno et al.:
  non-polynomial continuous activation ⇔ density); PROVE constructively that every continuous
  piecewise-linear function on $[a,b]$ with $k$ breakpoints is a one-hidden-layer ReLU network with
  $k+1$ units (up to an affine term) and deduce density in $C[a,b]$; Barron's dimension-free rate
  (CITE Barron1993); deep ReLU approximation rates (CITE Yarotsky2017); `thm:obscnn:depth` (PROVE:
  the tent map is a 2-unit ReLU network, its $m$-fold composition has $2^m$ linear pieces, and a
  one-hidden-layer ReLU network with $k$ units has at most $k+1$ pieces; CITE Telgarsky2016 for the
  resulting depth separation in $L^1$, stated precisely).
* Generalization of networks: `thm:obscnn:rademacher` (PROVE: for
  $\Fcl=\{x\mapsto\sum_ja_j\sigma(w_j^\top x):\sum_j|a_j|\le B,\ \norm{w_j}_2\le1\}$ with
  1-Lipschitz $\sigma$, $\sigma(0)=0$, inputs $\norm x_2\le R$: $\hat\Rad_S(\Fcl)\le2BR/\sqrt N$ via
  contraction; state the contraction lemma version used); norm-based and spectral bounds (CITE
  BartlettFosterTelgarsky2017, GolowichRakhlinShamir2018); VC dimension of ReLU networks
  $\Theta(WL\log W)$ (CITE BartlettHarveyLiawMehrabian2019); memorization and the limits of uniform
  convergence (CITE Zhang2017rethinking; empirical, labelled as such).
* Recurrent networks ("[CrossDL] = [CrossCNNRNN]", "history of feature observation"): RNN as a
  discrete-time dynamical system $h_t=\sigma(Wh_{t-1}+Ux_t+b)$; vanishing/exploding gradients
  (PROVE: $\norm{\partial h_T/\partial h_t}\le(\gamma_\sigma\norm W)^{T-t}$; CITE
  BengioSimardFrasconi1994, Pascanu2013); LSTM (define; CITE HochreiterSchmidhuber1997); computational
  power (CITE SiegelmannSontag1995); Conv3D attached to an RNN as a spatio-temporal model (define).
  The Kalman/HMM/GARCH filters are in [FF2] (cite by number); here: spectral learning of hidden
  Markov models (CITE HsuKakadeZhang2012; PROVE the observable-operator identity
  $\Prob(x_1,\dots,x_t)=\mathbf 1^\top A_{x_t}\cdots A_{x_1}\pi$).
* Attention: self-attention defined; PROVE permutation equivariance without positional encodings;
  PROVE that one attention head with query $q$ is the Nadaraya–Watson smoother with kernel
  $\exp(\ip{q}{k_j})$; transformers (CITE Vaswani2017; universality CITE Yun2020).
* **Multi-view learning** (cross-observation = several views of the same target): CCA
  `thm:obscnn:cca` (PROVE: canonical correlations are the singular values of
  $\Sigma_{11}^{-1/2}\Sigma_{12}\Sigma_{22}^{-1/2}$; CITE Hotelling1936); co-training (CITE
  BlumMitchell1998); contrastive learning: `thm:obscnn:infonce` (PROVE
  $I(X;Y)\ge\log K-\mathcal L_{\mathrm{InfoNCE}}$ for any critic, CITE Oord2018, Poole2019); spectral
  contrastive loss (CITE HaoChen2021, Arora2019contrastive).
* Dependence across views and nodes: HSIC and MMD (CITE Gretton2005, Gretton2012,
  Sriperumbudur2010, Muandet2017); `thm:obscnn:mmd` (PROVE: $\MMD_k(P,Q)=\norm{\mu_P-\mu_Q}_{\Hc_k}$,
  the unbiased U-statistic estimator of $\MMD^2$ is unbiased, and the biased estimator concentrates
  at rate $O(\sqrt{K/N}+\sqrt{\log(1/\delta)/N})$ by McDiarmid for a bounded kernel
  $0\le k\le K$, with explicit constants you verify); U-statistic theory and permutation tests are
  in [FF2] (cite by number).
* **CombPer loss tensors as tensors** `def:obscnn:combper`: the tensor $(L_{i_1\dots i_m})$ over $n$
  nodes; symmetric tensors; PROVE $\dim\Sym^m(\R^n)=\binom{n+m-1}m$; CP and Tucker decompositions
  (CITE KoldaBader2009); Kruskal's uniqueness theorem (CITE Kruskal1977, state precisely); tensor
  methods for latent-variable models (CITE Anandkumar2014).
* **Generative models** ("Reality ⇆ DGN", "generation correctness"): the evidence lower bound
  `thm:obscnn:elbo` (PROVE $\log p_\theta(x)=\mathrm{ELBO}(q)+\KL(q\Vert p_\theta(\cdot\mid x))$;
  CITE KingmaWelling2014); GANs `thm:obscnn:gan` (PROVE: for fixed generator the optimal
  discriminator is $p_{\mathrm{data}}/(p_{\mathrm{data}}+p_g)$ and the value is
  $-\log4+2\,\mathrm{JS}(p_{\mathrm{data}}\Vert p_g)$; CITE Goodfellow2014); $f$-GAN and Wasserstein
  GAN (CITE Nowozin2016, Arjovsky2017); "generation correctness" as a distributional criterion
  (MMD or Wasserstein distance between generated and real data).
* n and d: CombPer counts are polynomial in $n$ for fixed $m$; weight sharing makes the CNN
  parameter count independent of the input size (PROVE by counting) while a dense layer needs
  $d\cdot m$ parameters; Rademacher bounds above are dimension-free given norm bounds; CCA in high
  dimension requires regularization when $d>N$ (PROVE that the sample canonical correlation is $1$
  when $d_1+d_2>N$ under general position).

### s04_walker — `\PartTitle{THE WALKER AS A REINFORCEMENT LEARNER}{SAMPLE COMPLEXITY, EXPLORATION, POLICY OPTIMIZATION, OFF-POLICY EVALUATION, IMITATION AND MULTI-AGENT LEARNING}\label{sec:walker}` (26–30 pp.)
* Correspondence: [FP] pp. 1, 4–8, 10, 12–13 ([WalkerDRL]: S pixel-value set, A movement, R
  loss-configuration, p(a|s) "device-dependent, to be computed by explorative simulation (e.g. by
  MC)", on-policy π, PPO/SARSA(λ)/DQN; states $s_i=(D_{m_i})$; rewards $\hat r_i=L_{s_i}-L_{s_{i-1}}$,
  $\tilde r_i=-\hat r_i$, "simplest loss-configuration"; "actions only allow transition between
  states that are distanced in index by 1"; "Local optimum if any action results in negative
  reward, after which settle for optimal optimum"; "Indication for completion exploration phase
  may lie in a detected circularity in random traversal"; "Hypersymplectic illustration One"
  p. 10; POMDP p. 12; "Deep Sea deployment ... reconstructible in traversal over every other
  platform if given the required sensors" p. 1; multi-agent (DMARL/DRL) pp. 13–15).
* Finite MDPs `def:walker:mdp`, value and Bellman operators (contraction and existence of optimal
  stationary policies are in [FF2]; cite by number and restate). Learning-theoretic focus below.
* Loss-configuration rewards `thm:walker:shaping`: restate briefly the telescoping and
  potential-based shaping facts proved in [FF2] (cite `\cite[Theorem~4.8]{FF2}`, verify), and PROVE
  the learning-dynamics statement: Q-learning (and any value-based method) with shaping reward
  $F=\gamma\Phi(s')-\Phi(s)$ and initialization $Q_0$ produces the same greedy actions at every step
  as unshaped learning with initialization $Q_0+\Phi$ (CITE Wiewiora2003; verify the exact
  statement; prove it for tabular Q-learning with the same sample path and learning rates).
* Model-based learning with a generative model `thm:walker:generative` (PROVE: with $N$ samples per
  $(s,a)$, the optimal policy $\hat\pi$ of the empirical MDP satisfies
  $\norm{V^*-V^{\hat\pi}}_\infty\le\frac{2\gamma\norm r_\infty}{(1-\gamma)^2}\max_{s,a}\norm{P(\cdot|s,a)-
  \hat P(\cdot|s,a)}_1$ and, by the $L^1$ deviation inequality (CITE Weissman2003), a sample size
  $N=O\big(\frac{|\Sp|+\log(|\Sp||\Ac|/\delta)}{(1-\gamma)^4\varepsilon^2}\big)$ suffices; cite the
  simulation lemma of [FF2] by number); minimax rate $\tilde\Theta(|\Sp||\Ac|/((1-\gamma)^3\varepsilon^2))$
  (CITE AzarMunosKappen2013, AgarwalKakadeYang2020).
* Exploration and regret: explore-then-commit for $K$-armed bandits (PROVE its regret bound);
  UCB and Thompson sampling are in [FF2] (cite by number); episodic tabular RL regret
  $\tilde O(\sqrt{H^2SAT})$ for UCB-VI-type algorithms and lower bound $\Omega(\sqrt{HSAT})$ (CITE
  AzarOsbandMunos2017, JakschOrtnerAuer2010; state the setting and normalization precisely);
  PAC exploration (CITE KearnsSingh2002, BrafmanTennenholtz2002, Strehl2009). "Circularity" versus
  coverage: the expected cover time of a simple random walk on a connected graph is at most
  $2|E|(|V|-1)$ (PROVE via the commute-time identity — cite [FF2] for the identity by number if it is
  there; CITE AleliunasKarpLiptonLovaszRackoff1979); the first revisit happens much earlier
  (birthday bound, cite [FF2]); missing-mass certificates are in [FF2].
* Value-based learning with function approximation (SARSA(λ), DQN of [FP]): Q-learning
  convergence (CITE WatkinsDayan1992, Jaakkola1994, Tsitsiklis1994); TD with linear function
  approximation converges to the projected fixed point (CITE TsitsiklisVanRoy1997); divergence of
  off-policy TD with function approximation (CITE Baird1995: present the counterexample and verify
  the divergence numerically); DQN (CITE Mnih2015human) as fitted Q-iteration; linear MDPs and
  Bellman–eluder dimension (CITE Jin2020linear, JinLiuMiryoosefi2021); exponential lower bounds
  with linearly realizable $Q^*$ (CITE Weisz2021).
* Policy optimization (PPO of [FP]): `thm:walker:pg` (PROVE the policy gradient theorem for finite
  MDPs and the unbiasedness of the REINFORCE estimator; CITE Sutton2000, Williams1992simple);
  natural gradient (CITE Kakade2001); PPO's clipped surrogate (define precisely, CITE Schulman2017;
  PROVE that the clipped objective is a lower bound of the unclipped importance-weighted surrogate
  when advantages are fixed); global convergence of softmax policy gradient (CITE Agarwal2021pg,
  Mei2020softmax); performance-difference lemma (PROVE; CITE KakadeLangford2002).
* Off-policy evaluation from logged data `thm:walker:ope` (PROVE: per-trajectory importance
  sampling is unbiased under coverage; its variance can grow like $2^H$ — explicit two-action
  example; CITE Precup2000, JiangLi2016 for doubly robust estimators).
* Imitation and inverse RL: `thm:walker:bc` (PROVE: if the learned policy errs with probability
  $\le\varepsilon$ under the expert's state distribution at each step, the cost gap over horizon $H$
  is $\le H^2\varepsilon$ for costs in $[0,1]$; CITE RossBagnell2010) and DAgger's $O(H\varepsilon)$
  (CITE RossGordonBagnell2011); inverse RL identifies rewards only up to shaping (CITE NgRussell2000;
  identification results are in [FF2], cite by number).
* Occupation measures `thm:walker:occupation`: restate the polytope characterization (proved in
  [FF2], cite by number) and PROVE the data-science consequence: the empirical occupation measure
  of $K$ independent episodes concentrates (Hoeffding per coordinate and $L^1$ deviation), and
  constrained RL is a linear program over occupation measures (CITE Altman1999). [FP]'s
  "hypersymplectic illustration" (hypersimplex) recalled from [FF1]/[FF2].
* POMDPs (p. 12): belief states (in [FF2]); learning POMDPs: spectral methods (CITE
  HsuKakadeZhang2012) and the hardness of learning general POMDPs (remark).
* Multi-agent learning (DMARL): Markov games `def:walker:markovgame`, Nash equilibria in
  stationary strategies exist for discounted finite games (CITE Fink1964equilibrium); minimax-Q
  (CITE Littman1994); fictitious play converges in two-player zero-sum matrix games (CITE
  Robinson1951; PROVE nothing deep, verify a numerical example); independent learners face
  non-stationarity (example); mean-field multi-agent RL for many agents (CITE Yang2018meanfield).
* Transfer across platforms ("reconstructible in traversal over every other platform if given the
  required sensors"): value gap bounds under model mismatch (simulation lemma, from [FF2]) and a
  robust-policy formulation over an uncertainty set of transition kernels (define; PROVE the robust
  Bellman operator is a $\gamma$-contraction for rectangular sets).
* n and d: the joint state space $\prod_v\Xc_v$ grows exponentially in $n$ (factored MDPs, CITE
  KearnsKoller1999); sample complexity bounds above in terms of $|\Sp|$ become vacuous for
  high-dimensional observations; function-approximation bounds depend on the feature dimension
  $d$ instead (linear MDPs: regret $\tilde O(\sqrt{d^3H^3T})$ in the normalization of Jin2020linear —
  verify the exponent in the source before writing it).

### s05_dynamics — `\PartTitle{LEARNING DYNAMICS FROM DATA}{SYSTEM IDENTIFICATION, REALIZATION, KOOPMAN OPERATORS, DATA-DRIVEN CONTROL AND DATA ASSIMILATION}\label{sec:dynamics}` (24–28 pp.)
* Correspondence: [FP] pp. 10–12 ("Example. First (and quick) technicality check": "Sample. Let
  location equal acceleration", One ($x(t)=e^{tA}x_0$, diagonalizable A), Two ($y''-y=0$ rewritten as
  a first-order system with extended matrices), Three (Jordan block $A^n$), Four (Fibonacci matrix,
  golden ratio, eigenvectors, $x(t)$), "Matrix-exponentials sample computations" ($A^k$ formula,
  nilpotent N, $\tilde A=\lambda I+N$, $e^{t\tilde A}$)); p. 1 "Path-planning ... pseudospectral
  control for unknown ocean currents, generalizable to air currents"; p. 2 "comparable to temporal
  basis for time-series"; p. 8 "Time-delay poses no obstacle to synchronization over indices that
  include a time-index". The stochastic treatment (OU, VAR, cointegration, embedding problem) is in
  [FF2], the deterministic one in [FF1]: cite by number; here everything is *learned from data*.
* (One) **Least-squares system identification** `thm:dynamics:sysid`: for $x_{t+1}=Ax_t+w_t$ with
  i.i.d. centred $w_t$ of covariance $\sigma^2I$ and spectral radius $\rho(A)<1$, the least-squares
  estimator $\hat A_T=\sum x_{t+1}x_t^\top(\sum x_tx_t^\top)^{-1}$ is strongly consistent (PROVE via
  the martingale strong law for $\frac1T\sum w_tx_t^\top$ and the ergodic limit of
  $\frac1T\sum x_tx_t^\top$; you may cite FF2's results on stationary VARs by number); finite-sample
  rates without mixing (CITE Simchowitz2018, SarkarRakhlin2019); identification of the generator
  $A$ of $\dot x=Ax$ from samples $x(k\Delta)$ needs a matrix logarithm and is ambiguous (aliasing:
  cite [FF2] by number; PROVE the data-science consequence: two generators with the same
  $e^{\Delta A}$ cannot be distinguished by any amount of data sampled at spacing $\Delta$).
* (Two) "location equals acceleration": **sparse identification of dynamics** (SINDy, CITE
  Brunton2016sindy): library $\Theta(X)$, sparse regression $\dot X\approx\Theta(X)\Xi$; PROVE that
  with exact derivative data and a library matrix of full column rank the least-squares solution
  recovers $\Xi$ exactly, and apply it to $y''=y$ written as $\dot x=Ax$, $A=\begin{psmallmatrix}0&1\\1&
  0\end{psmallmatrix}$, with a monomial library; derivative estimation by finite differences (PROVE
  the $O(h^2)$ error of the central difference for $C^3$ trajectories); convergence of sequential
  thresholded least squares (CITE ZhangSchaeffer2019).
* (Three) Jordan blocks: **Koopman operators and dynamic mode decomposition**: `def:dynamics:koopman`
  (Koopman operator $\mathcal K g=g\circ F$ on observables; CITE Koopman1931, Mezic2005);
  `thm:dynamics:dmd` (PROVE: if $Y=AX$ with snapshot matrix $X\in\R^{d\times m}$ of full row rank,
  exact DMD returns $YX^+=A$, including for non-diagonalizable $A$ such as a Jordan block; DMD
  eigenvalues are then the eigenvalues of $A$; CITE Schmid2010, Tu2014, Rowley2009); extended DMD
  as a Galerkin approximation of the Koopman operator and its convergence (CITE Williams2015edmd,
  KordaMezic2018); a worked example with a $2\times2$ Jordan block and noisy data (bias of
  least squares under measurement noise: PROVE the attenuation formula in the scalar case).
* (Four) The Fibonacci recurrence as data: `prop:dynamics:fibhankel` (PROVE: the Hankel matrix
  $(F_{i+j})_{i,j\ge0}$ has rank 2 and every Hankel section of size $\ge2$ determines the recurrence
  $F_{k+2}=F_{k+1}+F_k$; DMD/linear prediction recovers the companion matrix and the eigenvalues
  $\phi$ and $-1/\phi$ from any 4 consecutive Fibonacci numbers); `rem:dynamics:fibcorr` (Correction
  to [FP] on the Fibonacci matrix: verify [FP] p. 10–11 against FP_text.txt and the corrections of
  [FF1]/[FF2], restate each error neutrally with the correct statement and proof).
* **Realization theory**: Markov parameters, block Hankel matrices; `thm:dynamics:hokalman`
  (PROVE: for a minimal system $(A,B,C)$ of order $r$, the Hankel matrix of depth $\ge r$ has rank $r$
  and factors as observability × controllability; CITE HoKalman1966 for the realization algorithm;
  finite-sample Ho–Kalman CITE OymakOzay2019); Prony / linear prediction as the scalar case.
* **Data-driven control** ("pseudospectral control for unknown ocean currents"):
  persistency of excitation, `thm:dynamics:willems` (state the fundamental lemma precisely, CITE
  Willems2005; PROVE the inclusion "every column of the data Hankel matrix is a trajectory, hence
  their span is contained in the set of trajectories" and the dimension count of the space of
  length-$L$ trajectories $mL+r$ for an $r$-th order system with $m$ inputs); data-driven predictive
  control (CITE Coulson2019, DePersisTesi2020); learning an unknown current field from drifter data
  by Gaussian-process regression of a vector field (define; posterior formula from Section
  `sec:continuum`'s registry `thm:continuum:gp`); pseudospectral (Chebyshev) approximation of
  trajectories from samples (CITE Trefethen2013 for spectral convergence; state precisely).
* **Time series as data** ("temporal basis for time-series"): basis-expansion features
  (Fourier/Chebyshev/wavelet), the time-delay embedding (Takens; CITE Takens1981; state precisely)
  and its use for learning dynamics from a scalar time series; reservoir computing / echo state
  networks (CITE Jaeger2001, GrigoryevaOrtega2018: universality for fading-memory filters, state
  carefully); neural ODEs (CITE Chen2018neuralode) and the adjoint identity for gradients (PROVE for
  a linear ODE or a general $C^1$ vector field with a finite horizon).
* **Data assimilation**: `thm:dynamics:fourdvar` (PROVE: for a linear model with Gaussian prior on
  the initial state and Gaussian observation noise, the 4D-Var cost is the negative log posterior up
  to a constant and its minimizer equals the Kalman smoother mean — cite FF2's Kalman filter by
  number and prove the 4D-Var identity directly); the ensemble Kalman filter (define the stochastic
  EnKF; CITE Evensen1994sequential, Evensen2009; consistency as ensemble size $\to\infty$ in the
  linear-Gaussian case CITE LeGlandMonbetTran2011, MandelCobbBeezley2011); assimilation of drifter
  data in an unknown current (example).
* n and d: a linear system on $n$ nodes with $d$-dimensional states has $(nd)^2$ parameters;
  sample complexity of least-squares identification scales with $nd$ (CITE Simchowitz2018); sparse
  network structure allows Lasso-type identification (cite [FF2] by number for the Lasso);
  low-rank (truncated SVD) DMD for $d\gg m$ snapshots (PROVE that projected DMD equals the
  restriction of exact DMD to the POD subspace); Koopman operators are infinite-dimensional (D3).

### s06_star — `\PartTitle{THE DL-STARSYSTEM AS GRAPH DATA}{SPECTRAL METHODS, RANKING, SYNCHRONIZATION, COMMUNITIES, GRAPH NEURAL NETWORKS AND CAUSAL STRUCTURE}\label{sec:star}` (26–30 pp.)
* Correspondence: [FP] pp. 5, 16 (Scale One: "data-entanglement with Df occurs near Df",
  "relations that exist over large distances in space, either temporal, physical or virtual";
  Figure 1 "Complete bidirectional graph for a so-called DL-StarSystem of the fifth order,
  vertices represent intralinks, edges represent interlinks", "DL-StarSystems of the n'th order";
  "Example. Inquiry towards D5, access to D1 and D2: try D1 → D5, D2 → D5, try D1 → D2 → D5 and
  D2 → D1 → D5"; "learning links of links, learning links, notions: order of links; links between
  environments"; "Starlink Order 5"; "Generalization to higher orders would but require a heavier
  computer"; "Microscale → Exascale").
* `def:star:system`: the DL-StarSystem of order $n$ as graph data: complete bidirected graph on the
  data-nodes, node datasets (intralinks) and edge relations (interlinks) learned from data; Figure
  1 reproduced in TikZ ($K_5$ with nodes $D_1,\dots,D_5$). `prop:star:paths` (PROVE: number of
  directed simple paths from $u$ to $v$ in the complete digraph is
  $\sum_{j=0}^{n-2}\frac{(n-2)!}{(n-2-j)!}=\lfloor e(n-2)!\rfloor$ for $n\ge3$; check small cases;
  [FF2] has the same count — cite it and add the data-science consequence: exhaustive inquiry is
  super-exponential, so inquiry must be learned or sampled).
* Spectral graph theory for data: Laplacian facts (PROVE $x^\top Lx=\sum_{uv\in E}w_{uv}(x_u-x_v)^2$,
  positive semidefiniteness, multiplicity of $0$ = number of connected components); Cheeger
  inequality (CITE Chung1997); spectral clustering (CITE ShiMalik2000, NgJordanWeiss2001,
  vonLuxburg2007) and its consistency (CITE vonLuxburgBelkinBousquet2008); Davis–Kahan (CITE
  DavisKahan1970, YuWangSamworth2015; state the version used).
* `thm:star:pagerank` (PROVE: for damping $\alpha\in(0,1)$ the Google matrix has a unique stationary
  distribution and power iteration converges geometrically, $\norm{\pi_t-\pi}_1\le\alpha^t\norm{\pi_0-\pi}_1$;
  CITE BrinPage1998, LangvilleMeyer2006); random-walk embeddings as matrix factorization (CITE
  Perozzi2014, GroverLeskovec2016, Qiu2018).
* **Ranking from pairwise data**: HodgeRank `thm:star:hodge` (PROVE: on a connected comparison
  graph, the least-squares ranking is $\hat\phi=L^+B^\top Y$ (normal equations), the residual
  decomposes into curl and harmonic parts, and the harmonic part vanishes when every cycle is a
  sum of triangles of the comparison graph, in particular on $K_n$; CITE Jiang2011, Lim2020;
  [FF2] proves the decomposition on $K_n$ — cite it); `prop:star:resistance` (PROVE: under the model
  $Y_{uv}=\phi_v-\phi_u+\varepsilon_{uv}$ with i.i.d. noise of variance $\sigma^2$,
  $\Var(\hat\phi_u-\hat\phi_v)=\sigma^2R_{\mathrm{eff}}(u,v)$, which equals $2\sigma^2/n$ on $K_n$ and
  grows linearly with the distance on a path graph); Bradley–Terry–Luce model, existence and
  uniqueness of the MLE iff the comparison digraph is strongly connected (CITE Zermelo1929, Ford1957,
  Hunter2004); spectral ranking and topology-dependent minimax rates (CITE NegahbanOhShah2017,
  Shah2016).
* **Synchronization** (synchronization in index; clock offsets from pairwise lags):
  `thm:star:sync` (PROVE: for $H=zz^*$ with $z_u=e^{i\theta_u}$, the top eigenvector recovers $z$ up
  to a global phase; with Hermitian noise $W$, the spectral estimator's error is bounded by
  $C\norm W_{\mathrm{op}}/n$ via Davis–Kahan — state constants you verify; CITE Singer2011,
  BandeiraSingerSpielman2013); offset estimation from pairwise lag measurements on a graph is
  least squares on the graph, with variance governed by effective resistances
  (`prop:star:resistance`).
* **Communities** (clusters of data-nodes): stochastic block model (CITE HollandLaskeyLeinhardt1983);
  `thm:star:sbm` (CITE AbbeBandeiraHall2016 for exact recovery with $p=a\log n/n$, $q=b\log n/n$:
  solvable if $(\sqrt a-\sqrt b)^2>2$ and not if $<2$; CITE MosselNeemanSly2015,
  MosselNeemanSly2018, Massoulie2014 for weak recovery with $p=a/n$, $q=b/n$ iff $(a-b)^2>2(a+b)$;
  survey Abbe2018); consistency of spectral clustering in the SBM (CITE LeiRinaldo2015); PROVE that
  the expected adjacency matrix of a two-block SBM has rank 2 with second eigenvector equal to the
  community indicator up to sign and scale.
* **Graph neural networks** (learning links and links of links): message passing (CITE
  Gilmer2017, KipfWelling2017); PROVE permutation equivariance; `thm:star:wl` (PROVE: if the 1-WL
  colour refinement assigns the same colour to two nodes after $t$ rounds then every $t$-layer
  message-passing network assigns them the same embedding; CITE Xu2019gin, Morris2019 for the
  converse with injective aggregators); graph signal processing (CITE Shuman2013); transferability
  across graph sizes is in Section `sec:count`.
* Higher-order structure ("links of links", "Scale One"): simplicial complexes and Hodge Laplacians
  $L_1=B_1^\top B_1+B_2B_2^\top$ (PROVE: $\ker L_1$ is orthogonal to gradients and curl-adjoints and
  $\dim\ker L_1$ equals the first Betti number over $\R$ of the complex; CITE Lim2020,
  SchaubBensonHornLippnerJadbabaie2020, BarbarossaSardellitti2020); graph matching between
  environments ("links between environments") via Gromov–Wasserstein (CITE Memoli2011).
* **Causal structure on the star** ("Inquiry towards D5 ... try D1 → D5, D1 → D2 → D5"):
  structural causal models on DAGs (CITE Pearl2009, PetersJanzingScholkopf2017); linear SEMs
  $X=BX+\varepsilon$ with $B$ supported on a DAG; `thm:star:pathtracing` (PROVE Wright's path-tracing
  rule: the total causal effect of $X_u$ on $X_v$ equals the sum over directed paths $u\to\dots\to v$
  of the products of edge coefficients, because $(I-B)^{-1}=\sum_{k<n}B^k$ for nilpotent $B$; CITE
  Wright1921, Wright1934) — so [FP]'s inquiry paths D1 → D5 and D1 → D2 → D5 are exactly the terms
  of the path decomposition of the effect of $D_1$ on $D_5$; `prop:star:backdoor` (PROVE the
  back-door adjustment formula for a single observed confounder with discrete variables; CITE
  Pearl1995, Pearl2009 for the general criterion and do-calculus); observational equivalence
  (CITE VermaPearl1990) and identifiability from multiple environments / interventions (CITE
  PetersBuhlmannMeinshausen2016; "links between environments"); causal discovery (CITE
  SpirtesGlymourScheines2000, KalischBuhlmann2007 for the high-dimensional PC algorithm;
  Shimizu2006 for LiNGAM).
* n and d: path counts are super-exponential in $n$; precision of node potentials improves like
  $1/n$ on $K_n$; SBM thresholds in terms of average degree; spectral sparsification keeps
  $O(n\log n/\varepsilon^2)$ edges of $K_n$ (CITE SpielmanSrivastava2011); GNN expressivity is
  independent of $n$ but limited by 1-WL; causal discovery in high dimension under sparsity (CITE
  KalischBuhlmann2007).

### s07_count — `\PartTitle{VARIATION OVER THE COUNT OF DATA-NODES}{DISTRIBUTED, FEDERATED AND DECENTRALIZED LEARNING, ROBUST AGGREGATION, SETS, STREAMS, SAMPLING, MISSING DATA AND PRIVACY}\label{sec:count}` (26–30 pp.)
* Correspondence: [FP] pp. 13–16 ("Multiple observers, multi-agent RL", "Multi-agent,
  multi-observer swarm deployment", "Start rudimentarily with 5 nodes", "Starlink Orders 1,...5
  work. Generalization to higher orders would but require a heavier computer", "Microscale →
  Exascale", "Every technological vehicle ... can function as an observer"); the user's requirement
  of variation over the count of data-nodes (state it). The stochastic side (random sums,
  Lundberg, point processes, de Finetti, panels, APT) is in [FF2]: cite by number.
* **Distributed estimation**: one-shot averaging of local estimators (PROVE: the average of $n$
  local OLS estimators is unbiased with covariance $\frac{\sigma^2}{n^2}\sum_v\E[(X_v^\top X_v)^{-1}]$,
  never smaller than the pooled OLS covariance $\sigma^2\E[(X^\top X)^{-1}]$ up to the Jensen gap —
  prove the matrix inequality you state; PROVE with an explicit example that averaging does not
  remove the $O(1/N)$ bias of nonlinear local estimators); CITE ZhangDuchiWainwright2013,
  ZhangDuchiWainwright2015; communication lower bounds (CITE Braverman2016).
* **Federated learning** `thm:count:fedavg` (PROVE: for quadratic local objectives
  $f_v(x)=\frac{a_v}2(x-b_v)^2$ and FedAvg with $E$ local gradient steps of size $\eta$ ($0<\eta a_v<2$),
  the global iterate converges to $\bar x=\sum_v(1-c_v)b_v/\sum_v(1-c_v)$ with $c_v=(1-\eta a_v)^E$,
  which equals the global minimizer $\sum_va_vb_v/\sum_va_v$ for $E=1$ but not in general for $E\ge2$
  (client drift); give the convergence condition and a numerical example); CITE McMahan2017,
  Li2020fedavg, Karimireddy2020, Kairouz2021.
* **Decentralized learning** `thm:count:gossip` (PROVE: for a symmetric doubly stochastic $W$ with
  $\lambda=\max(|\lambda_2|,|\lambda_n|)<1$, $\norm{W^tx-\bar x\mathbf1}_2\le\lambda^t\norm{x-\bar x\mathbf1}_2$;
  PROVE the spectrum of $W=\frac13(I+S+S^{-1})$ on the cycle $C_n$ and deduce the $\Theta(n^2)$ mixing
  time; contrast with $K_n$); CITE XiaoBoyd2004, BoydGhoshPrabhakarShah2006, NedicOzdaglar2009,
  YuanLingYin2016, Lian2017.
* **Robust aggregation over nodes** (some nodes faulty or adversarial): `prop:count:mom` (PROVE the
  median-of-means bound $\Prob(|\hat\mu_{\mathrm{MoM}}-\mu|>2\sigma/\sqrt m)\le e^{-k/8}$ for $k$ blocks
  of size $m$, and robustness to fewer than $k/4$ corrupted blocks with the corresponding exponent;
  CITE NemirovskyYudin1983, JerrumValiantVazirani1986, AlonMatiasSzegedy1999, LugosiMendelson2019);
  breakdown point of the median is $1/2$ (PROVE); geometric median (CITE Minsker2015); Byzantine-
  robust gradient aggregation (CITE Blanchard2017, ChenSuXu2017, Yin2018byz).
* **Many annotators / observers** `thm:count:majority` (PROVE: majority vote of $n$ independent
  observers each correct with probability $p>1/2$ errs with probability $\le e^{-2n(p-1/2)^2}$, and
  the weighted vote with weights $\log(p_v/(1-p_v))$ is the Bayes rule for known accuracies);
  Dawid–Skene (CITE DawidSkene1979, ZhangChenZhouJordan2016).
* **Multi-task and meta-learning** (nodes = tasks): learning-to-learn bounds with $n$ tasks and $N$
  samples per task (CITE Baxter2000, MaurerPontilRomeraParedes2016; state the form $O(1/\sqrt n+1/\sqrt N)$
  only as in the sources), MAML (CITE Finn2017); empirical-Bayes shrinkage across nodes (PROVE the
  Bayes risk of the linear shrinkage rule in the Gaussian hierarchical model; James–Stein is in
  [FF2], cite by number; CITE Robbins1956, Efron2010).
* **Inputs with a variable number of nodes**: `thm:count:deepsets` (PROVE: for a countable universe,
  a function on finite subsets is permutation invariant iff it equals $\rho(\sum_{x}\varphi(x))$ —
  construct $\varphi$ with injective sums; extend to multisets of bounded multiplicity; CITE
  Zaheer2017; CITE Wagstaff2019 for the continuous case and the necessity of latent dimension $\ge$
  the set size, and Maron2019invariant); PROVE that every symmetric function of $n$ points is a
  function of the empirical measure, and that continuity in the weak topology extends it to all
  $n$ and to $n=\infty$ (R5); mean-field limits of wide networks (CITE MeiMontanariNguyen2018,
  ChizatBach2018); GNNs on graphs sampled from a graphon and transferability across $n$ (CITE
  RuizChamonRibeiro2020, Keriven2020; graphons are in [FF2], cite by number).
* **Sampling nodes from a population** (when $n$ is huge): `thm:count:ht` (PROVE unbiasedness and
  the variance formula of the Horvitz–Thompson estimator; CITE HorvitzThompson1952, Cochran1977,
  SarndalSwenssonWretman1992); stratification (PROVE the variance reduction of proportional
  allocation).
* **Streams of nodes** (R4 and unknown $n$): `prop:count:reservoir` (PROVE that reservoir sampling
  keeps a uniform sample of size $k$; CITE Vitter1985); Misra–Gries heavy hitters (PROVE
  $f_x-N/(k+1)\le\hat f_x\le f_x$; CITE MisraGries1982); count-min sketch (PROVE the
  $(\varepsilon,\delta)$ guarantee with width $\lceil e/\varepsilon\rceil$ and depth
  $\lceil\log(1/\delta)\rceil$ under pairwise independent hashing; CITE CormodeMuthukrishnan2005);
  **counting the nodes**: `prop:count:kmv` (PROVE: with independent uniform hash values of the $n$
  distinct nodes, $(k-1)/U_{(k)}$ is unbiased for $n$ and has variance $n(n-k+1)/(k-2)$ for $k\ge3$;
  CITE BarYossef2002, Beyer2007kmv; HyperLogLog CITE FlajoletMartin1985, Flajolet2007;
  CITE Muthukrishnan2005).
* **Missing nodes and missing data**: MCAR/MAR/MNAR (CITE Rubin1976, LittleRubin2019);
  `thm:count:mar` (PROVE the factorization of the likelihood and the ignorability of the missingness
  mechanism under MAR and distinct parameters; PROVE unbiasedness of inverse-probability weighting
  under MAR with known response probabilities; show by an explicit example that complete-case
  means are biased under MAR).
* **Privacy across many data-nodes**: differential privacy (CITE Dwork2006, DworkRoth2014);
  `thm:count:laplace` (PROVE that the Laplace mechanism is $\varepsilon$-DP and the basic
  composition theorem); randomized response (CITE Warner1965; PROVE $\varepsilon$-local DP with
  $\varepsilon=\log(p/(1-p))$ and the variance of the unbiased frequency estimator, which decays like
  $1/n$ with a factor growing as $\varepsilon\to0$); locally private minimax rates (CITE
  DuchiJordanWainwright2018); DP-SGD (CITE Abadi2016).
* n and d: collect the dependence on $n$ of every result (rates $1/n$, $\log n$, $n^2$ mixing on a
  cycle, $e^{-cn}$ for majority votes, $1/\sqrt{k}$ relative error for KMV, ...), per regime
  (R1)–(R5), and on $d$ (communication of $d$-dimensional gradients, Byzantine aggregation in
  dimension $d$, Deep Sets latent dimension).

### s08_highdim — `\PartTitle{HIGH-DIMENSIONAL DATA AT A NODE}{RANDOM PROJECTIONS, SKETCHING, SPARSE AND LOW-RANK RECOVERY, KERNELS, MANIFOLDS AND INTERPOLATION}\label{sec:highdim}` (26–30 pp.)
* Correspondence: [FP] pp. 1–2, 4–5, 16 ("Neuro-image by IC-scan in higher-dimensions",
  "Financial Time Series Databases (Large Scale Cyberspace)", "There are phenomena that, however,
  may barely be observable, or encodings that may cause information loss to great extents",
  "Feature-collection by VisionCNN captures many features", "The essence of any form of
  application lies in their respective domain-constants, translatable to learning architecture.
  (Examples ... Hubble's Law's cosmological constants for pre-filtering red-shift and blue-shift
  ...)" p. 1; "Delayed addition. Correctness check and efficiency consideration by fixing constant
  nature, such as constant Hubble's Law. For focus of learning on the unknown" p. 2; "Microscale →
  Exascale" p. 16). Random-matrix theory, covariance shrinkage, the Lasso oracle inequality and
  double machine learning are in [FF2]: cite by number.
* **Curse of dimensionality**: volumetric covering bound $\mathcal N(\varepsilon,B_2^d,\norm\cdot_2)\le
  (1+2/\varepsilon)^d$ (PROVE); minimax rate $N^{-2\beta/(2\beta+d)}$ for $\beta$-Hölder regression (CITE
  Stone1982, Tsybakov2009, GyorfiKohlerKrzyzakWalk2002); `thm:highdim:concentration` (PROVE: for
  i.i.d. points with i.i.d. coordinates of finite fourth moment, $\norm{X-X'}^2/d\to2\Var(X_1)$ almost
  surely, hence the ratio of the largest to the smallest distance among a fixed number of points
  tends to 1; CITE Beyer1999, Aggarwal2001); nearest-neighbour methods (CITE CoverHart1967) and
  adaptivity to intrinsic dimension (CITE Kpotufe2011).
* **Random projections** `thm:highdim:jl` (PROVE the Johnson–Lindenstrauss lemma with Gaussian
  matrices: for $n$ points and $k\ge C\varepsilon^{-2}\log n$ with an explicit $C$ you derive, all
  pairwise distances are preserved within $1\pm\varepsilon$ with probability $\ge1-1/n$; CITE
  JohnsonLindenstrauss1984, DasguptaGupta2003); sparse and fast transforms (CITE Achlioptas2003,
  AilonChazelle2009, KaneNelson2014); optimality (CITE LarsenNelson2017). The node count enters only
  through $\log n$.
* **Randomized linear algebra and sketching**: randomized range finder and randomized SVD (CITE
  HalkoMartinssonTropp2011; state the expected error bound you verify in the source, else describe
  without constants); sketch-and-solve least squares with subspace embeddings (CITE Sarlos2006,
  Woodruff2014, Mahoney2011; PROVE: if $\Pi$ is a $(1\pm\varepsilon)$ subspace embedding for the
  column span of $[\mathbf X,y]$, the sketched solution has residual at most
  $\frac{1+\varepsilon}{1-\varepsilon}$ times the optimal one).
* **Sparse regression and selection** beyond [FF2]: model-selection consistency of the Lasso under
  the irrepresentable condition (CITE ZhaoYu2006, Wainwright2009); knockoffs and FDR control in high
  dimension (CITE BarberCandes2015, Candes2018knockoffs; PROVE the exchangeability property of
  fixed-X knockoff statistics in the simplest case if feasible, otherwise CITE); debiased Lasso
  (CITE vandeGeer2014, JavanmardMontanari2014); phase transitions of convex recovery (CITE
  AmelunxenLotzMcCoyTropp2014, DonohoTanner2009).
* **PCA in high dimension**: spiked covariance model; `thm:highdim:bbp` (CITE BBP2005, Paul2007,
  Johnstone2001, BenaychGeorgesNadakuditi2011: in the convention $\Sigma=I_d+\theta vv^\top$,
  $\norm v=1$, $d/N\to\gamma\in(0,\infty)$, the top sample eigenvalue converges to
  $(1+\theta)(1+\gamma/\theta)$ if $\theta>\sqrt\gamma$ and to the bulk edge $(1+\sqrt\gamma)^2$ if
  $\theta\le\sqrt\gamma$, and $|\langle\hat v,v\rangle|^2\to\frac{1-\gamma/\theta^2}{1+\gamma/\theta}$
  above the threshold, $0$ below; verify the formulas in the sources and with a simulation); sparse
  PCA and its computational barrier (CITE JohnstoneLu2009, AminiWainwright2009, BerthetRigollet2013;
  planted clique is in [FF2]); POD/PCA optimality (Eckart–Young, CITE EckartYoung1936; proved in
  Section `sec:millennium`'s `thm:millennium:pod` — do not duplicate).
* **Low-rank matrix completion** (recommender data, node × feature matrices):
  `thm:highdim:completion` (CITE CandesRecht2009, CandesTao2010, Recht2011, Gross2011: nuclear-norm
  minimization recovers an incoherent rank-$r$ $d_1\times d_2$ matrix from
  $O(\mu r(d_1+d_2)\log^2(d_1+d_2))$ uniformly sampled entries w.h.p.; state the sample bound exactly
  as in Recht2011); PROVE the necessity of incoherence and of $\Omega(r(d_1+d_2))$ observations
  (degrees of freedom of rank-$r$ matrices: PROVE $r(d_1+d_2-r)$); noisy completion (CITE
  KoltchinskiiLouniciTsybakov2011); nuclear norm as convex envelope of rank (CITE
  RechtFazelParrilo2010); recommender systems (CITE KorenBellVolinsky2009).
* **Kernel methods**: RKHS (Moore–Aronszajn, CITE Aronszajn1950); `thm:highdim:representer` (PROVE
  the representer theorem for strictly increasing regularizers; CITE KimeldorfWahba1971,
  ScholkopfHerbrichSmola2001); kernel ridge regression closed form (PROVE); Mercer (CITE Mercer1909,
  SteinwartChristmann2008); optimal rates (CITE CaponnettoDeVito2007); `thm:highdim:rff` (PROVE:
  random Fourier features are unbiased for shift-invariant kernels (Bochner) and satisfy the
  pointwise bound $\Prob(|z(x)^\top z(y)-k(x,y)|\ge\varepsilon)\le2e^{-D\varepsilon^2/8}$; CITE
  RahimiRecht2007 for the uniform bound, Rudi2017).
* **Manifold structure**: intrinsic dimension and its estimation (CITE LevinaBickel2005); Laplacian
  eigenmaps and diffusion maps converge to the Laplace–Beltrami operator (CITE BelkinNiyogi2003,
  BelkinNiyogi2008, CoifmanLafon2006, Singer2006; state the setting precisely); Isomap and LLE (CITE
  Tenenbaum2000, RoweisSaul2000).
* **Interpolation and double descent**: `thm:highdim:minnorm` (PROVE for $x\sim\Nor(0,I_d)$,
  $y=x^\top\beta+\varepsilon$, $\Var\varepsilon=\sigma^2$, $N$ samples: if $d<N-1$, the least-squares
  estimator has $\E\norm{\hat\beta-\beta}^2=\sigma^2d/(N-d-1)$; if $d>N+1$, the minimum-norm
  interpolator has $\E\norm{\hat\beta-\beta}^2=\norm\beta^2(1-N/d)+\sigma^2N/(d-N-1)$, using inverse
  Wishart moments and rotation invariance; check by simulation); double descent and benign
  overfitting (CITE Belkin2019, BelkinHsuXu2020, HastieMontanariRossetTibshirani2022,
  Bartlett2020benign; empirical curves labelled as such).
* **Domain constants** ("fixing constant nature ... For focus of learning on the unknown"):
  `def:highdim:domainconst` (known parameters and known invariances of the data-generating process);
  PROVE that fixing $k$ known coefficients in the Gaussian linear model lowers the least-squares
  risk from $\sigma^2d/(N-d-1)$ to $\sigma^2(d-k)/(N-d+k-1)$ (exact); invariance under a finite group
  $G$ acting on inputs: averaging a predictor over $G$ never increases its squared-loss risk when
  the target is invariant (PROVE via Jensen; CITE Elesedy2021, BiettiVenturiBruna2021); Hubble-law
  pre-filtering as a known transformation applied before learning (example with numbers).
* Neuro-image data as tensors (remark; CITE ZhouLiZhu2013), sparse coding (CITE OlshausenField1996,
  AharonEladBruckstein2006).
* n and d: JL with $n$ points needs $O(\log n/\varepsilon^2)$ dimensions independently of $d$; matrix
  completion over $n$ nodes × $d$ features needs $\approx r(n+d)\log^2(n+d)$ entries; kernel methods
  cost $O(N^3)$; distance concentration as $d\to\infty$; (D3) via kernels and functional data
  (Section `sec:continuum`).

### s09_continuum — `\PartTitle{THE CONTINUUM AS DATA}{FUNCTIONAL DATA, GAUSSIAN PROCESSES, OPTIMAL TRANSPORT, TOPOLOGICAL DATA ANALYSIS, OPERATOR LEARNING AND DIFFUSION MODELS}\label{sec:continuum}` (26–30 pp.)
* Correspondence: [FP] pp. 16–19 ("Continuum supremacy", "Continuum computing", "Representation
  with ∞-information density, as Df has ∞-information density", "Computation must have
  throughput-level ∞", "portal, between simulation in full continuity ... or simulation in partial
  discretization", "For practical demonstration apply portal for transition from continuum to
  discrete realm", "Information density Df is without bound", "Mathematics of the continuum", the
  ε-δ definition of continuity p. 17, "Statistics over Machinal Configurations", "Mathematical
  Machine", "Mathematical Ocular", "Continuum Learning", "The statistics of the continuum",
  "Stochastic processes → Manifold Stochastic Fluctuation processes for initialization modeling Df"
  p. 18, "Stochastics → Specification definition 'Statistics of the continuum Df'" p. 19,
  "Specification definition 'Df as a continuum'" (sub-problem 8)). Stochastic calculus, arbitrage
  theory, high-frequency econometrics and Gaussian channels are in [FF2]: cite by number.
* `def:continuum:fdata` ($\Df$ as a continuum, in data-science terms: a random element of a
  function space (e.g. $L^2(D)$, $C(D)$) observed through finitely many noisy functionals) and
  `def:continuum:statcont` ("the statistics of the continuum": inference and learning about a
  function-valued or measure-valued $\Df$ from finitely many samples, with error measured in a
  function-space norm; state the minimal data-science specification and its assumptions).
* The ε-δ definition and learnability: moduli of continuity; PROVE that a function known on an
  $\varepsilon$-net is determined up to $\omega(\varepsilon)$ by nearest-neighbour interpolation; the
  metric entropy of $1$-Lipschitz functions on $[0,1]^d$ in the sup norm is of order
  $\varepsilon^{-d}$ (CITE KolmogorovTikhomirov1959; PROVE the upper bound); consequences for sample
  complexity (the continuum of nodes costs $\varepsilon^{-d}$ samples).
* Sampling ("portal from continuum to discrete"): the Shannon sampling theorem for band-limited
  $L^2$ functions (PROVE or CITE Shannon1949, Unser2000 — read refs.bib to see which Shannon1949 it
  is); super-resolution of sparse spikes (CITE CandesFernandezGranda2014, state the separation
  condition exactly as in the source); Monte Carlo versus quasi-Monte Carlo quadrature
  (Koksma–Hlawka, CITE Niederreiter1992; PROVE the $1/\sqrt N$ Monte Carlo rate).
* **Functional data analysis**: Karhunen–Loève expansion (CITE HsingEubank2015,
  RamsaySilverman2005); FPCA estimation (CITE HallHosseiniNasab2006, YaoMullerWang2005 for sparse
  designs); functional linear regression rates (CITE CaiHall2006, HallHorowitz2007); PROVE that the
  empirical covariance operator of i.i.d. $\Hil$-valued data with $\E\norm X^4<\infty$ converges in
  Hilbert–Schmidt norm at rate $N^{-1/2}$ in $L^2(\Prob)$.
* **Gaussian processes** `thm:continuum:gp` (PROVE the posterior mean and covariance formulas for
  GP regression with Gaussian noise, citing the Gaussian conditioning lemma of [FF2] by number);
  posterior contraction rates (CITE vanderVaartvanZanten2008, vanderVaartvanZanten2011,
  GhosalVanDerVaart2017); kriging and the RKHS link (PROVE that the posterior mean is the kernel
  ridge regression estimator with $\lambda=\sigma^2$).
* **Optimal transport between data distributions**: Kantorovich problem, $\Wass_p$ (CITE
  Villani2009, Santambrogio2015, PeyreCuturi2019); discrete OT as a linear program;
  `thm:continuum:sinkhorn` (PROVE: entropic OT has a unique solution of the form
  $\mathrm{diag}(u)e^{-C/\varepsilon}\mathrm{diag}(v)$, and Sinkhorn's alternating scaling is the
  block-coordinate ascent of the dual; CITE Cuturi2013, Sinkhorn1967, FranklinLorenz1989 for
  convergence); `thm:continuum:wrate` (CITE FournierGuillin2015, WeedBach2019, Dudley1969:
  $\E\Wass_1(P_N,P)\asymp N^{-1/d}$ for $d\ge3$ under compact support and absolute continuity; PROVE the
  lower bound $\E\Wass_1(P_N,U)\ge cN^{-1/d}$ for the uniform law $U$ on $[0,1]^d$ by a volume
  argument, with an explicit $c$) — the curse of dimensionality of comparing data distributions;
  sliced Wasserstein (CITE Bonneel2015sliced).
* **Topological data analysis** ("Mathematics of the continuum" from samples): simplicial
  complexes, Čech and Vietoris–Rips complexes; `prop:continuum:ripcech` (PROVE
  $\check C_r\subseteq\mathrm{VR}_r\subseteq\check C_{2r}$ with the stated radius conventions); nerve
  lemma (CITE EdelsbrunnerHarer2010); persistent homology and barcodes (CITE
  EdelsbrunnerLetscherZomorodian2002, ZomorodianCarlsson2005, Carlsson2009, Ghrist2008);
  `thm:continuum:stability` (CITE CohenSteinerEdelsbrunnerHarer2007, Chazal2009proximity,
  Chazal2016structure: bottleneck stability; corollary for point clouds via the Gromov–Hausdorff
  distance, state precisely); homology inference from samples of a manifold (CITE
  NiyogiSmaleWeinberger2008; state the reach condition and the form of the sample bound without
  invented constants); confidence sets for diagrams (CITE Fasy2014); Mapper (CITE
  SinghMemoliCarlsson2007); survey (CITE ChazalMichel2021). Worked example: barcode of a noisy
  circle sample (compute with python3 by hand-coded 0- and 1-dimensional persistence of a small
  Rips filtration, or only $H_0$ via single linkage — PROVE that $H_0$ persistence equals
  single-linkage merge heights).
* "Manifold Stochastic Fluctuation processes" (p. 18) as data on manifolds: intrinsic (Fréchet)
  means and their consistency (CITE BhattacharyaPatrangenaru2003); diffusion-map embeddings (Section
  `sec:highdim`).
* **Operator learning** ("Continuum Learning", "Mathematical Machine", "continuum computing"):
  learning maps between function spaces; `thm:continuum:operator` (CITE ChenChen1995, Lu2021deeponet:
  universal approximation of continuous operators on compact sets by DeepONets, stated precisely;
  CITE Li2021fno, Kovachki2021fno, Kovachki2023 for Fourier neural operators); error decomposition
  into encoding, approximation and reconstruction (CITE LanthalerMishraKarniadakis2022);
  discretization invariance as a formal requirement (define); physics-informed learning (CITE
  Raissi2019, Shin2020pinn, MishraMolinaro2023; state carefully what is proved).
* **Diffusion models as a portal from noise to data** (continuum of noise levels):
  `thm:continuum:scorematching` (PROVE Hyvärinen's identity $\E\norm{s_\theta-\nabla\log p}^2=
  \E[\norm{s_\theta}^2+2\,\mathrm{div}\,s_\theta]+\mathrm{const}$ under the stated boundary/integrability
  conditions, and the equivalence of denoising score matching with explicit score matching for the
  Gaussian-smoothed law; CITE Hyvarinen2005, Vincent2011); reverse-time SDE (CITE Anderson1982,
  Song2021sde); DDPM (CITE Ho2020, SohlDickstein2015, SongErmon2019); sampling guarantees given an
  accurate score (CITE Chen2023sampling; state the form of the bound without invented constants).
* "∞-information density" and "throughput-level ∞": finitely many noisy samples carry finite
  information about $\Df$ (cite [FF2]'s throughput results by number); minimax nonparametric rates
  quantify how fast the continuum is learned (CITE Tsybakov2009).
* n and d: a continuum of nodes as a measure space of nodes; sampling $n$ nodes from it (rates
  $n^{-1/d_{\mathrm{int}}}$ in Wasserstein distance, with $d_{\mathrm{int}}$ the intrinsic dimension);
  persistence computations scale with the number of simplices (Rips complexes up to dimension $q$
  on $n$ points have $O(n^{q+1})$ simplices: PROVE); operator learning in (D3).

### s10_config — `\PartTitle{CALIBRATION, MODEL SELECTION AND THE CONFIGUROR}{STOCHASTIC OPTIMIZATION, CROSS-VALIDATION, HYPERPARAMETER SEARCH, CALIBRATED PREDICTION, CONFORMAL INFERENCE AND ENSEMBLES}\label{sec:config}` (26–30 pp.)
* Correspondence: [FP] pp. 1–3, 6–9, 12–13 ("Learner-calibration DRL", "Walker-calibration DRL",
  "Scoper of Parametrization DRL", "Conv3D Network Chip placement assembly possible by calibrating
  on one time-varying variable", "Hyperparametric consideration ... value for variable in
  calibration is set under oculary's initial position, e.g., or is searched by orientation",
  First/Second/Third Preliminary Algorithm (Algorithms 1–3) p. 6, "Reinforcement Learning
  Configuror with state-space (s3, a3, loss-configuration(r))", "iterate until threshold criterion
  or (near) guaranteed eventual convergence", "CNN-Encoder construction by greedy
  feature-identifier selection" p. 7, "A brute-force approach ... can however come with excessive
  computational cost" p. 8, "mathematical optimization over all of a neural-network's parameters,
  leaving no room for human intuition in tweaking hyperparameters" p. 2, "λ_n (Consideration
  trade-off training multiple small networks versus training one big network)" p. 12, "RL-route
  gives leeway for continuous or discrete ... iterative sharpening, an attribute that is not shared
  with manual initialization or basic grid-search" p. 9). Extremum estimators, AIC/BIC,
  Robbins–Monro, hold-out selection and greedy submodular selection are in [FF2]: cite by number.
* **Stochastic optimization for training** `thm:config:sgd` (PROVE: projected SGD on a convex
  $G$-Lipschitz objective over a set of diameter $R$ with $\eta=R/(G\sqrt T)$ has
  $\E F(\bar\theta_T)-F^*\le RG/\sqrt T$; for $L$-smooth nonconvex $F$ with stochastic gradients of
  variance $\le\sigma^2$, $\min_{t<T}\E\norm{\nabla F(\theta_t)}^2\le\frac{2(F(\theta_0)-F^*)}{\eta T}+L\eta\sigma^2$
  for $\eta\le1/L$ — verify the constants in your proof; CITE GhadimiLan2013, Bottou2018, Bubeck2015);
  Polyak–Łojasiewicz linear convergence of gradient descent (PROVE; CITE Polyak1963,
  KarimiNutiniSchmidt2016); adaptive methods (CITE DuchiHazanSinger2011, KingmaBa2015, and
  ReddiKaleKumar2018 for the non-convergence example of Adam); saddle points (CITE Ge2015,
  Jin2017saddle); overparametrized networks and the neural tangent kernel (CITE Jacot2018, Du2019,
  AllenZhuLiSong2019; state carefully).
* **Implicit regularization**: early stopping of gradient descent on least squares from zero is
  spectral filtering with filter $(1-(1-\eta\lambda)^t)/\lambda$ (PROVE), compared with ridge
  $1/(\lambda+\mu)$ (PROVE); CITE YaoRosascoCaponnetto2007.
* **Model selection and cross-validation**: hold-out (cite [FF2] by number), `prop:config:loo`
  (PROVE the leave-one-out shortcut $y_i-\hat y_{-i}=(y_i-\hat y_i)/(1-H_{ii})$ for ridge and OLS);
  K-fold CV and the impossibility of an unbiased variance estimator (CITE BengioGrandvalet2004);
  CV for time series (blocked CV, CITE BergmeirBenitez2012); leave-one-node-out validation for
  generalization to new data-nodes (PROVE unbiasedness for i.i.d. nodes); structural risk
  minimization (CITE Vapnik1998); survey (CITE ArlotCelisse2010, Stone1974).
* **Hyperparameter optimization and algorithm configuration** (the Configuror):
  `prop:config:randomsearch` (PROVE: if the objective depends on only one of $D$ hyperparameters
  and the good set is an interval of length $v$ in that coordinate, $T$ random points hit it with
  probability $1-(1-v)^T$ while a full grid with $T=m^D$ points tests only $m=T^{1/D}$ values of that
  coordinate; CITE BergstraBengio2012); the combinatorial size of configuration spaces ("brute-force
  ... excessive computational cost": PROVE the count and an exponential lower bound on exhaustive
  search); successive halving and Hyperband (CITE KarninKorenSomekh2013, JamiesonTalwalkar2016,
  Li2018hyperband; state the guarantee); Bayesian optimization and GP-UCB (CITE Srinivas2012,
  Srinivas2010, Snoek2012: regret $O^*(\sqrt{T\beta_T\gamma_T})$ with the information gain
  $\gamma_T$, stated as in the source); algorithm configuration (CITE HutterHoosLeytonBrownStutzle2009,
  Hutter2011smac); neural architecture search (CITE ZophLe2017, ElskenMetzenHutter2019).
* **One time-varying variable** ("calibrating on one time-varying variable"):
  `thm:config:fibsearch` (PROVE: for a unimodal function on an interval, golden-section search
  shrinks the interval of uncertainty by the factor $1/\phi$ per evaluation, $\phi=(1+\sqrt5)/2$,
  and Fibonacci search with $k$ evaluations reduces it by $F_{k+1}$ — state the exact convention and
  verify on examples; CITE Kiefer1953 for minimax optimality) — this uses [FP]'s golden ratio and
  Fibonacci numbers.
* **Calibration of predictions** (the second meaning of "calibration"): calibration definition,
  expected calibration error (CITE Dawid1982, FosterVohra1998, Guo2017); proper scoring rules
  (CITE GneitingRaftery2007, Brier1950); `thm:config:brier` (PROVE: the Brier score is strictly
  proper, and Murphy's decomposition Brier = reliability − resolution + uncertainty for forecasts
  with finitely many values; CITE Murphy1973); recalibration by Platt scaling and isotonic
  regression (CITE Platt1999, ZadroznyElkan2002). **Calibration of simulators** to data
  ("Learner-calibration", "virtuality/reality synchronization"): Bayesian calibration of computer
  models (CITE KennedyOHagan2001), approximate Bayesian computation (CITE Beaumont2002; PROVE that
  ABC with tolerance $0$ and a discrete data space samples the exact posterior), simulation-based
  inference (CITE CranmerBrehmerLouppe2020, Talts2018).
* **Conformal prediction** `thm:config:conformal` (PROVE: split conformal prediction has coverage
  $\ge1-\alpha$ under exchangeability, and $\le1-\alpha+1/(n_{\mathrm{cal}}+1)$ when scores are almost
  surely distinct; CITE VovkGammermanShafer2005, Lei2018, AngelopoulosBates2023; covariate shift
  CITE Tibshirani2019conformal; jackknife+ CITE Barber2021jackknife).
* **Ensembles** ("λ_n: training multiple small networks versus training one big network"):
  bagging (PROVE the variance formula $\rho\sigma^2+(1-\rho)\sigma^2/B$ of an average of $B$
  equicorrelated predictors; CITE Breiman1996); `thm:config:adaboost` (PROVE the AdaBoost training
  error bound $\prod_t2\sqrt{\varepsilon_t(1-\varepsilon_t)}\le\exp(-2\sum_t\gamma_t^2)$; CITE
  FreundSchapire1997, SchapireFreund2012); gradient boosting and random forests (CITE Friedman2001,
  Breiman2001, ScornetBiauVert2015); stacking and the super learner oracle inequality (CITE
  Wolpert1992, vanderLaanPolleyHubbard2007); a formal comparison "many small versus one big" under
  a parameter budget (example with numbers using the variance formula).
* **Greedy feature selection** ("CNN-Encoder construction by greedy feature-identifier
  selection"): orthogonal matching pursuit recovers every $s$-sparse vector when the mutual
  coherence satisfies $\mu<1/(2s-1)$ (CITE Tropp2004; PROVE the exact recovery condition step if
  feasible); greedy submodular selection is in [FF2] (cite by number).
* **The three Preliminary Algorithms of [FP]** restated in data-science form as algorithm2e boxes
  `alg:config:first` (explore with exploring starts, estimate the model, learn a policy; guarantee
  from Section `sec:walker`'s `thm:walker:generative`), `alg:config:second` (configuration search
  with hold-out or conformal selection; guarantee: oracle inequality), `alg:config:third` (the RL
  configuror iterating until a threshold criterion; guarantee: stopping by a sequential test or a
  bandit bound), each followed by a numbered result stating what it guarantees (proved or cited).
  [FF2] also restated these algorithms (statistical form); cite it and make this the
  data-science form (learning, search and validation guarantees).
* n and d: hyperparameter spaces of dimension $D$ (random search independent of $D$; GP-UCB's
  $\gamma_T$ grows with the input dimension, e.g. $(\log T)^{d+1}$ for the squared-exponential kernel —
  cite exactly); training cost and communication with $n$ nodes; calibration and conformal coverage
  per node versus pooled (PROVE that pooled conformal coverage is marginal over nodes and give a
  per-node (group-conditional) construction).

### s11_oagsi — `\PartTitle{OMNI-OBSERVANT ARTIFICIAL GENERAL SUPERINTELLIGENCE}{FROM HUTTER'S AIXI TO OAGSI AS UNIVERSAL LEARNING FROM DATA}\label{sec:oagsi}` (30–36 pp.)
* Correspondence: [FP] p. 26 ("OMNI-OBSERVANT ARTIFICIAL GENERAL SUPERINTELLIGENCE (OAGSI) [ALI
  NAJIB]. Last problem. Project Objective ... Query: Build the mathematics at a level that
  transcends those of the solutions to the millennium-problems"), p. 28 ("Momentary Order of
  Script-Coverage ... Artificial General Super Intelligence I (Marcus Hutters) → ... →
  Omni-Observant Artificial General Super Intelligence I (towards project Objective)"), p. 1 ("a
  grand theorizer, a grand observer", "observations at the sharpest level and of the largest
  scale", "guarantees monetary flow"), p. 2 ("'knowing where to look over all things that can be
  seen'"), p. 5 ("The device subsequently observes, learns, observes, learns, . . . ., until reached
  terminal criterion"), p. 9 ("Would observation over a setting in its completion be necessary"),
  pp. 13–14 (multiple observers, central coordinator), p. 15 ("Gain in sum of existing trade-offs by
  lowering movement capacity for higher observation capacity"). [FF2] treats AIXI with martingale
  methods, Kelly betting, merging, the information budget and a diagonal theorem; here the
  data-science side: universal prediction, regret, PAC-Bayes, compression, scaling, active
  acquisition. Cite [FF2] by number for its results and do not redo them.
* Universal prediction: `def:oagsi:env` (environments as semimeasures on percept sequences given
  actions; the passive case is sequence prediction), `def:oagsi:mixture` (Bayes mixture $\xi$ with
  prior $w$, universal prior $w_\nu=2^{-K(\nu)}$); `thm:oagsi:dominance` (PROVE: for log loss the
  mixture's cumulative loss exceeds that of any $\nu\in\Mc$ by at most $\log(1/w_\nu)$ on every
  sequence; hence the regret against a countable class is bounded by the code length of the best
  environment); `thm:oagsi:solomonoff` (CITE Solomonoff1978, Hutter2005, LiVitanyi2019: Solomonoff's
  bound on the total expected squared prediction error of the universal semimeasure $M$ in terms of
  $K(\mu)$ for computable $\mu$, stated with the constant as in the source; dominance
  $M\ge2^{-K(\mu)}\mu$ up to the multiplicative constant; incomputability); AIXI (define; CITE
  Hutter2005, Hutter2024, LeggHutter2007, Veness2011); known limitations (CITE LeikeHutter2015,
  Leike2016, Orseau2010; [FF2] for details).
* **Prediction with expert advice** `thm:oagsi:experts` (PROVE: exponential weights with
  $\eta=\sqrt{8\log K/T}$ has regret $\le\sqrt{(T/2)\log K}$ for losses in $[0,1]$; PROVE the
  mixability bound: for log loss the Bayes mixture of $K$ experts has regret $\le\log K$; CITE
  CesaBianchiLugosi2006, LittlestoneWarmuth1994, Vovk1990, Vovk2001, FreundSchapire1997);
  online convex optimization (PROVE online gradient descent regret $\le RG\sqrt T$ up to the
  constant you derive; CITE Zinkevich2003, Hazan2016, ShalevShwartz2012, Orabona2019); online
  learnability and the Littlestone dimension (CITE Littlestone1988, BenDavidPalShalevShwartz2009;
  PROVE the halving algorithm's mistake bound $\log_2|\Hc|$ in the realizable finite case).
* **Occam and compression**: `thm:oagsi:occam` (PROVE: for a prefix-free description language and
  consistent hypotheses, $\Risk(h)\le(|h|\log2+\log(1/\delta))/N$ simultaneously for all consistent $h$
  w.p. $\ge1-\delta$; CITE Blumer1987occam); `thm:oagsi:compression` (PROVE the sample-compression
  bound $\Prob(\Risk(h)>\varepsilon)\le\binom Nk(1-\varepsilon)^{N-k}$ (or the version for ordered
  index sequences) and the resulting sample complexity; CITE FloydWarmuth1995, MoranYehudayoff2016);
  MDL (CITE Rissanen1978, Grunwald2007, BarronRissanenYu1998; Barron–Cover index of resolvability
  CITE BarronCover1991); "learning is compression" (link to Hutter's prize and to log-loss
  prediction; CITE DeLetang2024 only if verified).
* **PAC-Bayes** `thm:oagsi:pacbayes` (PROVE a Catoni-type bound from the Donsker–Varadhan variational
  formula and Hoeffding's lemma: for fixed $\lambda>0$, w.p. $\ge1-\delta$, for all posteriors $\rho$,
  $\E_\rho\Risk\le\E_\rho\eRisk_N+\frac{\KL(\rho\Vert\pi)+\log(1/\delta)}\lambda+\frac\lambda{8N}$; CITE
  McAllester1999, Maurer2004, Catoni2007, Alquier2024, DonskerVaradhan1975); with the universal
  prior $\pi=2^{-K}$ this is a data-science version of Hutter's dominance.
* **Omni-observance as active acquisition** ("knowing where to look over all things that can be
  seen", "observations at the sharpest level and of the largest scale"): `def:oagsi:omni` (an agent
  that may choose, at each step, any lens from a countable family $\Lambda$, subject to a budget);
  `thm:oagsi:omni` (PROVE: for $M$ hypotheses and lens laws $P^\lambda_\theta$, a non-adaptive design
  sampling lens $\lambda$ with frequency $q_\lambda$ identifies the truth by maximum likelihood with
  error probability $\le(M-1)\exp(-N\min_{\theta'\ne\theta}\sum_\lambda q_\lambda
  B_\lambda(\theta,\theta'))$, $B_\lambda$ the Bhattacharyya distance; the omni-observer may optimize
  $q$ over all of $\Lambda$, whose exponent dominates that of every single lens; CITE Chernoff1959 for
  adaptive sequential design); the value of observing everything versus choosing where to look
  (compare with the information budget below).
* `thm:oagsi:budget` (the information budget in data-science form: the mutual information between
  the hypothesis and $N$ observations through channels of capacity $C$ is $\le NC$, so identifying
  one of $M$ hypotheses with error $\le\delta$ needs $N\ge((1-\delta)\log M-\log2)/C$ by Fano;
  PROVE; cite [FF2]'s budget theorem by number).
* **Learning curves and scaling** `prop:oagsi:learningcurve` (PROVE: for features with Zipf
  probabilities $p_i\propto i^{-(1+\alpha)}$, $\alpha>0$, the expected missing mass after $N$ samples,
  $\sum_ip_i(1-p_i)^N$, is of exact order $N^{-\alpha/(1+\alpha)}$ — prove matching upper and lower
  bounds; the error of a memorizing learner equals this missing mass); CITE Hutter2021 (verify
  online which exponents it states before attributing them), empirical scaling laws (CITE
  Hestness2017, Kaplan2020, Hoffmann2022; Bahri2024 for theory), labelled empirical.
* **Impossibility** `thm:oagsi:diag` (PROVE: for every computable predictor of binary sequences
  there is a computable sequence on which it errs at every step; hence no computable predictor is
  universal for all computable sequences; CITE Legg2006; [FF2]'s diagonal theorem by number); the
  no-free-lunch theorem of Section `sec:prelim` (`thm:prelim:nfl`); incomputability of Kolmogorov
  complexity (CITE LiVitanyi2019); computational hardness of learning (CITE KearnsValiant1994);
  universal learning rates (CITE Bousquet2021universal).
* Multiple observers and a central coordinator: aggregation of $n$ observers' forecasts (log-linear
  pooling versus linear pooling; PROVE that on every outcome the log loss of the linear pool of $n$
  forecasters is at most the average of their log losses (convexity) and at most the smallest of
  them plus $\log n$); markets of forecasters: the logarithmic market scoring rule (CITE Hanson2003,
  Hanson2007; PROVE: a trader who moves the market from $q$ to their belief $p$ earns in expectation
  $\KL(p\Vert q)$ under $p$); "guarantees monetary flow"
  formalized neutrally as the expected profit of better forecasts (cite [FF2]'s Kelly theorem by
  number).
* "Gain in sum of existing trade-offs by lowering movement capacity for higher observation
  capacity": a budgeted acquisition problem (movement cost versus information gain); greedy
  submodular solutions (cite [FF2] by number); explicit numerical example.
* `def:oagsi:oagsi` (OAGSI in data-science terms: a learning system given by a universal prior
  over data-generating environments, an omni-lens action set, a learning rule with dominance and
  regret guarantees, and an information budget), followed by a theorem collecting what is provably
  achievable (dominance, regret, PAC-Bayes, omni-observance exponent, budget) and what is provably
  impossible (no-free-lunch, diagonalization, incomputability), and a neutral remark that the
  "Query" of p. 26 is a research aim, not a theorem.
* n and d: dominance with $n$ environments costs $\log n$; experts regret $\sqrt{T\log n}$; budget
  linear in the number of observers $n$; learning curves in $d$ (curse of dimensionality versus
  Zipfian structure); omni-observance exponent additive over independent lenses.

### s12_millennium — `\PartTitle{THE MILLENNIUM PRIZE PROBLEMS AND DATA}{STATEMENTS, CORRECTIONS, AND THE DATA-SCIENTIFIC MATHEMATICS AROUND THEM}\label{sec:millennium}` (24–28 pp.)
* Correspondence: [FP] pp. 16–26 (the list of sub-problems 1–8 p. 19, the essays quoted pp. 21–26
  with script-counts, "Riemann Hypothesis. This, in fact, is not at all difficult." p. 18, "Either
  prove or disprove" p. 18, Collatz as sub-problem 7, "Stochastics → Specification definition
  'Statistics of the continuum Df'"). State at the outset that the problems remain open (Poincaré:
  proved by Perelman), that this section states them precisely and develops established
  data-science mathematics around them, that **no amount of data or computation constitutes a
  proof** of a universally quantified statement, and that no progress is claimed. The precise
  statements and corrections are in [FF1] and [FF2]: restate them compactly with numbered
  citations; do not reproduce the long Navier–Stokes transcription.
* For each problem: precise statement (`def:millennium:ns`, `def:millennium:np`,
  `def:millennium:hodge`, `def:millennium:bsd`, `def:millennium:zeta`) and its data-science circle:
  - **Navier–Stokes**: proper orthogonal decomposition of flow snapshots `thm:millennium:pod`
    (PROVE: the POD basis minimizes the mean squared projection error among all $r$-dimensional
    subspaces — Eckart–Young–Schmidt; CITE EckartYoung1936, Berkooz1993); DMD of flows (Section
    `sec:dynamics`); physics-informed learning of velocity and pressure fields (CITE
    Raissi2020hidden); machine-learning-assisted search for self-similar blow-up profiles of
    *related* equations (CITE Wang2023blowup, verified) — stated neutrally: such work concerns other
    equations or is numerical, and does not settle the problem.
  - **Riemann hypothesis**: data on zeros: numerical verification to a height (CITE
    PlattTrudgian2021) cannot prove RH; statistics of normalized zero spacings and the GUE
    conjecture (CITE Montgomery1973, Odlyzko1987; conjecture labelled); goodness-of-fit testing of
    spacing data with the DKW inequality (CITE DvoretzkyKieferWolfowitz1956, Massart1990; PROVE the
    resulting confidence band statement).
  - **Yang–Mills**: lattice gauge theory as a data-generating process (Monte Carlo); the effective
    mass estimator `prop:millennium:effmass` (PROVE: for $C(t)=\sum_ka_ke^{-E_kt}$ with $a_k>0$ and
    $0<E_0<E_1\le\dots$ (finite or summable), $m_{\mathrm{eff}}(t)=\log(C(t)/C(t+1))$ is nonincreasing,
    bounded below by $E_0$ and converges to $E_0$, by log-convexity of $C$); normalizing flows for
    lattice field theory (CITE AlbergoKanwarShanahan2019, Kanwar2020; GattringerLang2010).
  - **P vs NP**: computational learning theory and complexity: NP-hardness of proper learning
    (CITE PittValiant1988, BlumRivest1992), cryptographic hardness of learning (CITE
    KearnsValiant1994, Daniely2016), natural proofs and learning algorithms (CITE RazborovRudich1997,
    Carmosino2016); statistical–computational gaps (cite [FF2] for planted clique by number).
  - **Hodge conjecture**: machine learning on algebraic-geometry data (CITE He2017string, Bull2018,
    KreuzerSkarke2000) — no bearing on the conjecture; `rem:millennium:hodgeanalogy` (the Hodge
    decomposition of pairwise data in Section `sec:star` shares only the name and the
    linear-algebraic Hodge decomposition with the Hodge conjecture; analogy, labelled).
  - **Birch and Swinnerton-Dyer**: tables of elliptic curves (CITE Cremona1997), data-driven
    discoveries such as murmurations (CITE only after verifying the bibliographic data online),
    rank statistics and the Poonen–Rains heuristics (conjectural; CITE PoonenRains2012).
  - **Poincaré** (proved by Perelman, CITE Perelman2002, Perelman2003, Morgan2007ricci): homology
    inference from samples (Section `sec:continuum`); discrete Ricci curvature of networks (CITE
    Ollivier2009) as an analogy.
  - **Collatz** (sub-problem 7 of [FP]): computational verification (CITE Barina2021, verified);
    Tao's theorem on almost all orbits (CITE Tao2022); the heuristic random model in which the
    expected change of $\log n$ per odd step of the accelerated map is $\log(3/4)<0$ (derive it and
    label it heuristic; CITE Lagarias1985); stopping-time statistics as data (compute a table with
    python3).
* `tab:millennium:scripts`: the script-counts of [FP] pp. 21–27 (problem, page, count), checked
  against FP_text.txt.
* "Statistics of the continuum Df" (sub-problem 8) is defined in Section `sec:continuum`
  (`def:continuum:statcont`); point to it.
* n and d: the number of zeros, curves, configurations or orbits examined (the data size) versus
  the strength of the conclusions; high-dimensional lattice configurations ($d=4|\Lambda|\dim G$).

### s13_plan — `\PartTitle{THE PLAN OF SCRIPT-COVERAGE}{A CURRICULUM-LEARNING AND INFORMATION-RETRIEVAL FORMALIZATION, FROM HUTTER'S UNIVERSAL ARTIFICIAL INTELLIGENCE TO OAGSI}\label{sec:plan}` (16–20 pp.)
* Correspondence: [FP] pp. 19–20, 26–28 ("Sub-problems that serve to solve the final problem",
  "We approach our creation by solving these problems, tracking all the intermediary mathematics
  and physics, and collecting all notions towards a complete definition of our first machine",
  "REGARD CLAYMATH REFERENCE-LIST ... AS MATHEMATICAL CURRICULUM", script-counts, "SUPPLEMENTARY
  REFERENTIAL ... Script-Count 30 ... meant to be Read Fast", "MOMENTARY ORDER OF SCRIPT-COVERAGE.
  (Read fast, solve fast, track solutions. Towards definitions theme General Intelligence over
  General Realms.)", the chain "Artificial General Super Intelligence I (Marcus Hutters) →
  (Dynamical Systems) ODE I → ... → Millenials → Omni-Observant Artificial General Super
  Intelligence I (towards project Objective)", "Extend Script-Coverage by picking from
  Bibliographies Millenium-Referentials"). [FF2] formalized the plan as stochastic scheduling and
  optimal stopping (Smith's rule, Gittins, SPRT): cite it by number; here the data-science side.
* `def:plan:plan`: the scripts $\mathsf S_0,\dots,\mathsf S_{27}$ verbatim from [FP] p. 28 (verify
  against FP_text.txt; [FF2] has the same transcription — check consistency), the chain, the
  prerequisite (area) relation, and data-science prerequisites $\mathsf S_{-k}$ (e.g. statistical
  learning theory, high-dimensional probability, reinforcement-learning theory, optimal transport
  and TDA), each justified by the sections of this paper that depend on them.
* Curriculum learning (CITE Bengio2009curriculum, Graves2017automated): a formal model of learning
  with prerequisites; PROVE that the set of feasible reading orders is the set of linear extensions
  of the prerequisite order and that a greedy curriculum that always reads an available script
  never deadlocks; the count of orders is in [FF2] (cite by number).
* Knowledge tracing ("track solutions"): Bayesian knowledge tracing `prop:plan:bkt` (PROVE that the
  BKT update of the mastery probability is Bayes' formula in a two-state hidden Markov model with
  learn, slip and guess parameters, and that mastery probability increases after a correct answer
  iff an explicit condition on slip and guess holds; CITE CorbettAnderson1994, Piech2015).
* Choosing the next script: contextual bandits for recommendation (CITE Li2010linucb), budgeted
  maximum coverage of topics (CITE KhullerMossNaor1999; greedy $(1-1/e)$ results in [FF2], cite by
  number).
* "Extend Script-Coverage by picking from Bibliographies": information retrieval over
  bibliographies: the vector space model and tf–idf (CITE SaltonWongYang1975,
  ManningRaghavanSchutze2008), BM25 (CITE RobertsonZaragoza2009), citation-graph ranking (PageRank
  from Section `sec:star`'s `thm:star:pagerank`, HITS CITE Kleinberg1999); `thm:plan:prp` (PROVE the
  probability ranking principle: ranking by decreasing probability of relevance maximizes the
  expected number of relevant items among the top $k$ for every $k$, under independence of
  relevance; CITE Robertson1977).
* "Read fast" as sketching a corpus (link to Section `sec:highdim`: random projections of
  bag-of-words vectors preserve cosine similarities up to $1\pm\varepsilon$ — corollary of
  `thm:highdim:jl`, PROVE the corollary).
* Coverage tables `tab:plan:coverage` (two page-sized floats if necessary): every script
  $\mathsf S_j$ and every sub-problem of [FP] p. 19, plus "Statistics of the continuum" and OAGSI,
  mapped to sections and to numbered results of this paper (`\ref`); check every reference.
* n and d: scripts as data-nodes; the number of feasible orders and the coverage problem as $n$
  grows; vector-space retrieval in vocabulary dimension $d$ with JL sketches.

## 5. Bibliography policy

* `refs.bib` contains (i) the ~550 verified entries of [FF1]/[FF2] (including `FP`, `FF1`, `FF2`) and
  (ii) the data-science entries listed in `source/bib_todo.txt`, each verified against Crossref or
  OpenAlex (or the publisher's page) before this paper is written. The keys named in the contracts
  of Section 4 are those keys. If a key of a contract is **absent** from `refs.bib` (it could not be
  verified), do not cite it: cite another verified source, or state the result as classical and
  cite a textbook from `refs.bib` that certainly contains it.
* House style of entries: full author names `First Last and First Last`, titles in sentence case
  with braces protecting proper nouns and acronyms (`{Gaussian}`, `{PAC}`), full journal names,
  `volume`, `number`, `pages = {a--b}`, `year`; conference papers as `@inproceedings` with a
  `booktitle` of the form `Proceedings of ...` or `Advances in Neural Information Processing
  Systems 30`; PMLR papers with `series = {Proceedings of Machine Learning Research}` and
  `volume`; arXiv-only works as `@misc` with `howpublished = {arXiv:xxxx.xxxxx}`; no `doi`/`url`
  fields.
* Citing pages, theorems and sections of a source: only when you have checked them (in the source
  itself, or in a reliable secondary source you name). Otherwise cite the work without a locator.
* [FF1]/[FF2] are cited by number from `source/FF1_index.txt` / `source/FF2_index.txt`.

## 6. Self-check before finishing (mandatory)

1. Every PROVE item of your contract has a complete proof; every CITE item a precise statement and
   a verified citation; every registry label you own is defined exactly once.
2. Every numbered result is data-scientific (§0) and TRUE as stated (re-read hypotheses; test small
   cases with python3; check constants, exponents, signs, normalizations).
3. Every quotation of [FP] is verbatim and has the right page (`grep` FP_text.txt).
4. Every citation key exists; no invented bibliographic data, theorem numbers or pages; every
   `\cite[...]{FF2}` number checked in the index and the statement read in the source file.
5. At least three worked examples with numbers, each checked with python3.
6. The closing paragraph on the node count (R1)–(R5) and the dimension (D1)–(D3) is present and
   specific.
7. No duplication of [FF2]'s topics beyond a one-sentence numbered citation; no duplication of
   other sections of this paper (refer to them by `sec:` and registry labels).
8. `./build_section.sh <name>`: no errors, no undefined citations, no "Float too large", no
   overfull box > 5pt; look at 3–4 pages of `_test_<name>.pdf` (figures, tables, algorithms).
9. Formal prose throughout; no claim of progress on any open problem; empirical findings labelled
   as such; analogies labelled.
