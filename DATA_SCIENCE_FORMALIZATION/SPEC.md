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
in one sentence and develops the genuinely data-scientific side. The same rule applies to
results already PROVED in [FF1], or in [FF2] outside the topics just listed (JL, the representer
theorem, BBP, equivariance and receptive fields of convolutions, obs-CNN and CombPer counts, BPTT,
mean embeddings, multiset sum-decompositions, the $\Wass_1$ curse, Shannon sampling, spectral
synchronization, inquiry-path counts, the simulation lemma, the policy-gradient theorem and PPO
clipping, offline coverage, configuration counts, submodularity of information, the Gaussian design
information, diagonalization, information budgets, movement versus observation capacity, topological
sorting): restate them precisely with the numbered citation given in the contracts of Section 4, do
not re-prove them, and give the PROVE effort to the new data-science statement named there.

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
  $L_{\mathrm{sym}}=I-D^{-1/2}AD^{-1/2}$; complete graph $K_n$; incidence matrix $B\in\{0,\pm1\}^{E\times V}$ of a fixed orientation of the
  edges, $(Bx)_{(u,v)}=x_v-x_u$ (the graph gradient), so that $L=B^\top WB$ with $W$ the diagonal
  matrix of edge weights (in simplicial notation the boundary map is $B_1:=B^\top\in\R^{V\times E}$); effective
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
  property ⇔ ℓ1 recovery), `thm:lenses:rip` (RIP recovery, cited), `thm:lenses:design` (information-gain bound and Carathéodory reduction of designs; Gaussian
  design information and submodularity restated from [FF2]), `lem:lenses:iw` (importance-weighting
  lemma restated from \cite[Proposition~2.63]{FF2}; cited by `sec:walker` and `sec:count`), `thm:lenses:active` (active versus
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
  interpolator), `def:highdim:domainconst`, `thm:highdim:pod` (Eckart–Young–Schmidt and POD optimality; applied in
  `sec:obscnn`, `sec:dynamics`, `sec:millennium`), `prop:highdim:krr` (kernel ridge regression closed
  form; used in `sec:continuum`).
* s09 (continuum): `def:continuum:fdata`, `def:continuum:statcont` ("statistics of the
  continuum" in data-science terms), `thm:continuum:gp`, `thm:continuum:wrate` (cited; its lower
  bound restated from \cite[Proposition~7.11]{FF1}), `thm:continuum:sinkhorn`, `thm:continuum:stability` (cited),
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
topic, say so in one sentence with a numbered citation and do not redo it; (vi) where [FP]'s own
bibliography (pp. 29–32) contains a work on the topic being formalized, cite it there: verified keys
are `Mirhoseini2020`, `Mirhoseini2021` (chip placement; s10), `Holzleitner2020` (actor–critic and
PPO convergence; s04), `Fan2020` (deep Q-learning theory; s04), `Bengio2014` (representation
learning; s03), `Williams1989learning` (real-time recurrent learning; s03), `Li2022approximation`
(linear continuous-time RNNs; s03, s05), `Hajij2023` (topological deep learning; s06),
`Albrecht2024` (multi-agent RL; s04, s07), `Schrittwieser2020` (learned models; s04), `Lam2023`
(GraphCast; s05), `Jumper2021` (specialized observers; s03), `SuttonBarto2018`, `Goodfellow2016`
([FP]'s [DLB], p. 3); the other items of [FP]'s bibliography are verified keys as well:
`Hahsler2011` (transaction data; s01), `Michelucci2022` (autoencoders; s03), `Irie2024`,
`Javed2023`, `BirdPolivoda2021`, `Damadi2023` (real-time recurrent learning, backpropagation through
time, backpropagation; s03), `Abbas2023` (quantum backpropagation; s03, s12), `Villegas2023`
(video generation; s03), `Grathwohl2018` (control variates for gradient estimation; s04),
`Noel2021` (sparse rewards; s04), `Silver2017`, `Silver2018` (self-play; s04), `Vinyals2019`
(multi-agent reinforcement learning; s04, s07), `Chen2024mining` ([FP] p. 1, deep-sea mining
vehicle; s04), `SansMuntadas2016`, `SansMuntadas2019` (vision-restricted path planning; s04),
`Deng2013` ([FP] p. 2, pulsar-based navigation; s02, s04), `Robinson2022` (physics-guided networks;
s05), `Papamarkou2024`, `Li2021braingnn` (topological and graph deep learning; s06), `Hoi2021`
(online learning; s10, s11); cite each only for what it contains.

### s01_prelim — `\PartTitle{PRELIMINARIES OF DATA SCIENCE}{DATA, LEARNING PROBLEMS, COMPLEXITY, LOWER BOUNDS AND THE DATA-NODE SYSTEM}\label{sec:prelim}` (24–28 pp.)
* Correspondence: [FP] p. 1 "Project Progress-Essay, Research Proposal. (Formalize later)",
  "Outline of Continuous Pursuit", "a grand theorizer, a grand observer", "Financial Time Series
  Databases (Large Scale Cyberspace)"; p. 2 "Applications in financial time-series owe their
  origin in databases on elementary trade"; p. 5 "The device subsequently observes, learns,
  observes, learns, . . . ., until reached terminal criterion"; p. 8 "Deployment of algorithms are
  dependent on synchronization in index", "Time-delay poses no obstacle to synchronization over
  indices that include a time-index"; also p. 1 "Encoded observable information extraction from
  information-technology systems such as HIS, LIS, PACS, EMR ..." (record linkage), p. 2 "Autonomous
  vehicle localization and map-matching ..." (alignment), p. 4 "Learning may occur online or offline
  ..." and "One has some preconception of the relation between target and relevant features ..."
  (inductive bias; \cite[Definition~2.35, Proposition~2.38]{FF2}: cite), p. 8 "for synchronization
  over indices other than time does one need a sense of order over the indices more than
  enumeration" (check every quotation against FP_text.txt; quote verbatim).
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
  VapnikChervonenkis1971); examples with proofs: thresholds (VC 1), intervals (VC 2), affine halfspaces
  $\{x\mapsto\ind[w^\top x+b\ge0]\}$ in $\R^d$ (VC $d+1$: PROVE the lower bound by shattering
  $0,e_1,\dots,e_d$, which needs the offset $b$ — homogeneous halfspaces ($b=0$) always give the
  label $1$ to the point $0$ and have VC dimension $d$; CITE Radon's theorem
  argument or prove it); `thm:prelim:vc` uniform convergence and the fundamental theorem of PAC
  learning (state precisely, for binary classification with the 0–1 loss and under an explicitly
  stated measurability condition on $\Hc$, e.g. $\Hc$ countable or image-admissible Suslin, without
  which finite VC dimension does not imply uniform convergence: finite VC dimension ⇔ uniform
  convergence ⇔ PAC learnable ⇔ ERM learnable; sample complexity $\Theta((d+\log(1/\delta))/\varepsilon^2)$ agnostic and
  $\Theta((d+\log(1/\delta))/\varepsilon)$ realizable, the upper bound of the realizable case with
  an extra $\log(1/\varepsilon)$ for ERM; CITE ShalevShwartzBenDavid2014, BlumerEhrenfeucht1989,
  EhrenfeuchtHaussler1989, Hanneke2016 — no theorem numbers unless sure).
* Rademacher complexity: definitions; **symmetrization** $\E\sup_f(Pf-P_Nf)\le2\Rad_N(\Fcl)$
  (PROVE); `thm:prelim:rademacher` (PROVE: for $\Fcl\subseteq[0,1]^{\Zc}$, w.p. $\ge1-\delta$,
  $\sup_f(Pf-P_Nf)\le2\Rad_N(\Fcl)+\sqrt{\log(1/\delta)/(2N)}$, using McDiarmid — cite
  `\cite[Lemma~1.47]{FF2}` for McDiarmid's inequality, verify the number in the index);
  `lem:prelim:massart` (PROVE Massart's finite class lemma, CITE Massart2000); corollary for VC
  classes $\Rad_N\le\sqrt{2d\log(eN/d)/N}$ for $\{0,1\}$- or $\{\pm1\}$-valued classes (and their 0–1
  loss classes) and $N\ge d\ge1$ (PROVE, from Massart's lemma with $\norm a_2\le\sqrt N$ and Sauer–Shelah); contraction (CITE LedouxTalagrand1991; state
  the version used); covering numbers, Dudley's entropy integral (CITE Dudley1967, Vershynin2018);
  margin bounds (CITE KoltchinskiiPanchenko2002, BartlettMendelson2002); algorithmic stability
  (CITE Bousquet2002; PROVE the generalization bound in expectation for algorithms that are uniformly
  $\beta$-stable with respect to replacing one example, i.e. $|\ell(\mathcal A(S),z)-\ell(\mathcal A(S^{(i)}),z)|\le\beta$
  for all $S$, $i$, $z$ and all $S^{(i)}$ that differ from $S$ only in the $i$-th example:
  $|\E[\Risk(\mathcal A(S))-\eRisk_N(\mathcal A(S))]|\le\beta$; for uniform stability with respect to
  removing one example, the definition of Bousquet2002, the same argument gives $2\beta$).
* **No free lunch** `thm:prelim:nfl` (PROVE the statement of ShalevShwartzBenDavid2014,
  Theorem 5.1: for any learner and $N<|\Xc|/2$ there is a distribution realizable by some
  $f\colon\Xc\to\{0,1\}$ on which the learner has risk $\ge1/8$ with probability $\ge1/7$; verify
  the constants against your proof). Interpretation for [FP]'s "grand theorizer": no learner is
  universally good without prior assumptions (inductive bias); pointer to Section `sec:oagsi`.
* Minimax lower bounds: `lem:prelim:lecam` (PROVE, in a few lines from the testing bound \cite[Lemma~1.33(d)]{FF2}
  (restate it), the two-point bound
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
  as a finite marked point set (times, prices, volumes) — restate \cite[Definitions~1.57
  and~1.61]{FF2} (synchronization in index, previous-index map; trade record) with
  \cite[Proposition~1.64]{FF2} and \cite[Definition~2.42, Proposition~2.43]{FF1} for the
  probabilistic side, do not redefine them — and, as data, as a **transaction database** (a finite
  multiset of itemsets; [FP]'s reference [14], CITE Hahsler2011): support, confidence and lift; PROVE that support is anti-monotone under inclusion, so the
  level-wise (Apriori) candidate generation enumerates exactly the frequent itemsets (CITE AgrawalSrikant1994); for [FP] p. 8 ("a sense of order over the indices more
  than enumeration") PROVE that the as-of join below is well defined for every totally ordered index,
  give an example with a partially ordered index on which "the last tuple $\le t$" is not unique, and
  for a metric index (location) replace it by the nearest-neighbour join, computed after sorting in
  $O((|R|+|S|)\log(|R|+|S|))$ comparisons on the line (PROVE); map-matching of a trace to a road graph
  ([FP] p. 2) as alignment by dynamic programming (Viterbi recursion, PROVE its optimality together
  with the DTW recursion below); the **as-of join** `def:prelim:asof`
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
  `thm:prelim:fellegisunter` (PROVE the Fellegi–Sunter optimality theorem in its finite form: for a
  finite comparison space $\Gamma$ with laws $m=\Prob(\gamma\mid M)$, $u=\Prob(\gamma\mid U)$ and error
  levels $(\mu,\lambda)$ that are admissible — the Neyman–Pearson link region of level $\mu$ under $U$
  (randomized on its boundary) and the Neyman–Pearson non-link region of level $\lambda$ under $M$ are
  disjoint; otherwise no two-threshold rule with these levels exists — the likelihood-ratio rule $L_0$
  with two thresholds, $\Prob(A_1\mid U)=\mu$ and $\Prob(A_3\mid M)=\lambda$, satisfies
  $\Prob(A_2\mid M)\le\Prob(A_2'\mid M)$ and $\Prob(A_2\mid U)\le\Prob(A_2'\mid U)$ for every randomized
  rule with $\Prob(A_1'\mid U)\le\mu$ and $\Prob(A_3'\mid M)\le\lambda$ (Neyman–Pearson applied twice;
  ties of $m/u$ by randomization, $m/0:=\infty$); CITE FellegiSunter1969); a numerical example with two comparison fields.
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
  Preliminary Algorithms 1–3; Millennium curriculum; OAGSI; script-coverage plan; and also:
  preconception / preconceptualization; elementary-trade databases as transaction data; one-to-one
  translatability of network construction and chip placement; secondary network on primary
  networks; obstacle circumvention; offline training; velocity (momentum); monitoring and
  abnormality; setting of sure expected functionality; setting-distances; zooming in / telescope
  orientation / microscope shift; datatypes and audiogram; explainability; continuous
  re-adjustment of interpreter and lens; observer with infinite capacity; Mandelbrot traversal;
  Green's theorem and the algebra of differentials. Pointers by
  `Section~\ref{sec:...}` (and registry labels where useful).
* A short remark listing what is not formalized (hardware, software products, logistics, [FP]
  p. 12 "First Practical Detail", p. 15 stages 1–2, p. 14 "Human interface through, e.g. linguistic
  expression of output", p. 15 "Acquire necessary devices", p. 20 "America is a nation of explorers
  and great universities, pursue DARPA too", the file pointers of p. 28, the bibliographic entry on
  inter-universal Teichmüller theory of p. 19 (it concerns the abc conjecture, which is not one of
  the Millennium problems), URLs, file names); product names (AlphaFold, AlphaChip, Graphcast, ...)
  occur only as names of specialized observers, with [FP]'s references `Jumper2021`, `Lam2023`,
  `Mirhoseini2021`.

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
  functionality, but is necessary for generation correctness" p. 14; also p. 4 "predictability, or
  explainability", p. 5 "more information than mere binary encoding", p. 8 "Movement of the evolution
  can occur by an oculary's movement, or landscape's movement ...", p. 9 "would a setting-encoding
  network be better than interpretation after encoding?" and "asking the right questions", p. 14
  "Generalization to new settings to be ancored in deployment to setting of sure expected
  functionality", p. 15 "setting-distances are readily defined, or learned", p. 16 "Explore
  machine-deployment in the real-world, programmed according to machine-deployment in the
  virtual-world").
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
  of sample means of adaptively sampled bandit arms, under the conditions on the sampling rule
  stated there — the sign depends on the mechanism: the two-step stopping example has positive
  bias) and, for adaptive sampling over a fixed horizon $T$ (IPW does not remove the bias caused by a
  data-dependent stopping time), the remedy by inverse-propensity weighting with logged
  propensities: if $A_t$ is drawn from an $\mathcal F_{t-1}$-measurable law $\pi_t$ with $\pi_t(a)>0$
  a.s. and $\E[Y_t(a)\mid\mathcal F_{t-1}]=\mu_a$, then $\frac1T\sum_{t\le T}\ind[A_t=a]Y_t/\pi_t(a)$ is
  unbiased for $\mu_a$ (PROVE; deterministic rules such as UCB have $\pi_t(a)\in\{0,1\}$ and admit no
  such correction).
* **Compressed sensing as lens design**: sparse vectors, best $s$-term approximation;
  `thm:lenses:nsp` (PROVE: every $s$-sparse $x$ is the unique solution of
  $\min\{\norm z_1:\Phi z=\Phi x\}$ iff $\Phi$ has the null space property of order $s$; CITE
  CohenDahmenDeVore2009, FoucartRauhut2013); RIP; `thm:lenses:rip` (CITE Candes2008,
  CandesTao2005, FoucartRauhut2013: RIP of order $2s$ with a sufficiently small constant implies
  stable and robust recovery, error $\lesssim\sigma_s(x)_1/\sqrt s+\varepsilon$; do not state a
  numerical RIP threshold unless you verify it in the source); random Gaussian matrices satisfy RIP
  with $m\gtrsim s\log(ed/s)$ measurements (CITE Baraniuk2008), and this is optimal up to constants
  for stable recovery: any measurement matrix $\Phi$ with a decoder $\Delta$ such that
  $\norm{x-\Delta(\Phi x)}_2\le C\sigma_s(x)_1/\sqrt s$ for all $x$ needs $m\ge c_C\,s\log(ed/s)$
  (Gelfand widths of $\ell_1$-balls, in the range of $s$ stated in the source; CITE
  FoucartRauhut2013), whereas exact recovery of all $s$-sparse vectors alone is possible with $m=2s$
  (spark, below); phase transitions of $\ell_1$ recovery for Gaussian lenses (CITE
  AmelunxenLotzMcCoyTropp2014, DonohoTanner2009; owned here, Section `sec:highdim` points to
  it); PROVE the easy fact that, for $2s\le d$, $m\ge2s$ is necessary for unique recovery of
  all $s$-sparse vectors by any decoder, and that $\Phi$ with spark $>2s$ (every $2s$ columns
  independent) allows unique $\ell_0$ recovery. Lens sharpening = more measurements or less noise.
* **Optimal experimental design** ("How else might an optimal lens be chosen?"): linear model,
  information matrix, A-, D-, E-optimality (CITE Pukelsheim2006, KieferWolfowitz1960 for the
  equivalence theorem; state it precisely); a D-optimal design computed exactly for quadratic
  regression on $[-1,1]$ (support $\{-1,0,1\}$ with equal weights: PROVE via the equivalence
  theorem's variance-function criterion). Bayesian design `thm:lenses:design` (restate, do not
  re-prove: for $y=\Phi\theta+e$, $\theta\sim\Nor(0,\Sigma_0)$ with $\Sigma_0\succ0$ and
  $e\sim\Nor(0,\sigma^2I)$, $I(\theta;y)=\frac12\log\det(I+\sigma^{-2}\Phi\Sigma_0\Phi^\top)$ is
  `\cite[Theorem~11.52]{FF2}` (stated there in the $d\times d$ form; equal by Sylvester's
  determinant identity), and $A\mapsto I(\theta;y_A)$ over subsets $A$ of measurement rows with
  independent noise is monotone and submodular by `\cite[Proposition~11.55]{FF2}`, the gain of the
  row $\phi_v^\top$ of $\Phi$ being
  $I(\theta;y_v\mid y_A)=\frac12\log(1+\sigma^{-2}\phi_v^\top\Sigma_A\phi_v)$ with the posterior
  covariance $\Sigma_A=\Cov(\theta\mid y_A)$, nonincreasing in $A$ in the Loewner order (stated
  there for $\Sigma_0=\tau^2I_d$; the general case by the substitution
  $\theta=\Sigma_0^{1/2}\theta'$); the finite-alphabet case is `\cite[Proposition~2.51]{FF2}` and
  the general case under conditional independence `\cite[Theorem~10.30]{FF1}`; greedy $(1-1/e)$ by
  `\cite[Theorem~10.28]{FF2}` / Nemhauser1978; PROVE the new parts: (a) the information-gain bound:
  for $\Sigma_0=\tau^2I_d$ and readings $y_t=x_t^\top\theta+e_t$ with $\norm{x_t}_2\le1$,
  $I(\theta;y_{1:T})$ is at most both $\frac d2\log(1+\frac{T\tau^2}{d\sigma^2})$ and
  $\frac T2\log(1+\frac{\tau^2}{\sigma^2})$ for every fixed or sequential (adaptive) design (AM–GM
  on the eigenvalues of $I+\frac{\tau^2}{\sigma^2}\mathbf X^\top\mathbf X$, $\mathbf X$ the
  $T\times d$ matrix of readings; chain rule for the second term), attained when $T\le d$ or
  $d\mid T$ (orthonormal readings); hence a bound on the maximal information gain $\gamma_T$ of the
  linear kernel used for GP-UCB in Section `sec:config` (CITE Srinivas2010); (b) the reduction of a
  continuum of lenses (R5) to finitely many: every information matrix $\int ff^\top\dd\xi$ of a
  design measure $\xi$ on a compact design space with continuous $f$ (values in $\R^p$) is attained
  by a design with at most $p(p+1)/2+1$ support points (Carathéodory in $\Sym(\R^p)$; CITE
  Pukelsheim2006 for the refinement to $p(p+1)/2$ points for optimal designs); CITE
  ChalonerVerdinelli1995, KrauseGuestrin2005, KrauseSinghGuestrin2008).
* **Active learning** `thm:lenses:active` (PROVE: thresholds on $[0,1]$ under a continuous marginal,
  realizable case: binary search on a pool of $M=\lceil(1/\varepsilon)\log(1/\delta)\rceil$ unlabeled
  points uses $\lceil\log_2(M+1)\rceil$ labels and, for $h_a=\ind_{[a,1]}$ and the one-sided consistent
  output $\hat a=$ the smallest pool point labelled $1$ ($\hat a=1$ if there is none), achieves risk
  $\le\varepsilon$ w.p. $\ge1-\delta$ (for an arbitrary consistent output the union over the two sides
  of the target gives this only with $M=\lceil(1/\varepsilon)\log(2/\delta)\rceil$),
  whereas every passive learner needs $\Omega(1/\varepsilon)$ labels for some threshold — prove a
  clean version of the lower bound; and, for [FP] p. 5 "more information than mere binary encoding"
  and p. 9 "asking the right questions", PROVE that every adaptive deterministic learner that must
  identify one of the $M+1$ threshold labelings of the pool from noise-free answers taking $q$
  values needs $\lceil\log_q(M+1)\rceil$ queries in the worst case (decision-tree counting), so
  binary search is optimal for binary labels and $q$-ary labels shorten the search by the factor
  $\log_2q$); disagreement coefficient and CAL (CITE CohnAtlasLadner1994,
  Hanneke2014, BalcanBeygelzimerLangford2009; Dasgupta2005 for the fact that active learning does
  not always help).
* **Value of data**: the Shapley value of a cooperative game; `thm:lenses:shapley` (PROVE
  uniqueness under efficiency, symmetry, null player and additivity via unanimity games; CITE
  Shapley1953value); data Shapley (CITE GhorbaniZou2019, Jia2019); permutation-sampling Monte Carlo
  estimator is unbiased and its error is $O(\text{range}/\sqrt T)$ by Hoeffding (PROVE); a numerical
  example with 3 data points and an explicit utility; explainability ([FP] p. 4): the same
  uniqueness theorem applied to the feature game $v(S)=\E[f(X)\mid X_S=x_S]$ gives Shapley feature
  attributions (CITE LundbergLee2017; state that the attribution
  depends on the chosen conditional-expectation game).
* **Simulation, mirages and the sim-to-real gap**: covariate shift and importance weighting — for
  $Q\ll P$ and $w=\dd Q/\dd P$, the unbiasedness of the importance-weighted risk and its variance
  bound in terms of $\chi^2(Q\Vert P)+1=\E_Pw^2$ are `\cite[Proposition~2.63(b)]{FF2}`, weighted
  estimation under covariate shift is `\cite[Corollary~2.65]{FF2}` and exact reweighting of
  amplified laws is `\cite[Proposition~2.48(c)]{FF1}`: restate them, without re-proof, as the
  importance-weighting lemma `lem:lenses:iw` ($\E_Qf=\E_P[(\dd Q/\dd P)f]$ for $Q\ll P$), which
  Sections `sec:walker` (off-policy evaluation) and `sec:count` (missing data) cite instead of
  re-proving; PROVE instead the uniform learning bound: under covariate shift ($P(Y\mid X)$ is
  common, so $w=w(x)$), for losses in $[0,1]$, a finite class $\Hc$ and $w\le\bar w$, with
  probability $\ge1-\delta$, $\sup_{h\in\Hc}|\frac1N\sum_iw(X_i)\ell(h(X_i),Y_i)-\Risk_Q(h)|
  \le\sqrt{2(1+\chi^2(Q\Vert P))\log(2|\Hc|/\delta)/N}+2\bar w\log(2|\Hc|/\delta)/(3N)$, by
  Bernstein's inequality `\cite[Theorem~1.48]{FF2}` and a union bound; CITE
  Shimodaira2000improving, Sugiyama2007; [FP] p. 8 "Movement of the evolution can occur by an
  oculary's movement, or landscape's movement": a rigid movement of the landscape is the opposite
  movement of the oculary (`\cite[Proposition~3.46(b)]{FF2}`; moving lenses as space–time fields
  are `\cite[Definition~3.45, Propositions~3.46 and~3.47, Corollary~3.48]{FF2}`: cite, do not
  redo); in the supervised reading, an oculary moving over a fixed landscape changes the law of
  the inputs with $P(Y\mid X)$ fixed (covariate shift), while a change of the landscape itself
  changes $P(Y\mid X)$ (concept shift) — PROVE that weighting by $\dd Q_X/\dd P_X$ corrects the
  first and cannot correct the second (explicit two-point example: two targets with the same
  $X$-marginal receive the same weighted estimate); [FP] p. 14 "setting of sure expected
  functionality" (transfer from such a setting: `\cite[Proposition~2.50]{FF1}`,
  `\cite[Proposition~2.63(a)]{FF2}`) and p. 15 "setting-distances" are the source risk and the
  discrepancy $d_{\Hc\Delta\Hc}$ of the following bound;
  `thm:lenses:domain` (PROVE the bound $\Risk_T(h)\le\Risk_S(h)+\frac12d_{\Hc\Delta\Hc}(P_S,P_T)+\lambda^*$
  of BenDavid2010 for binary classification with the 0–1 loss, where
  $d_{\Hc\Delta\Hc}(P,Q)=2\sup_{h,h'\in\Hc}|P(h\ne h')-Q(h\ne h')|$ on the $\Xc$-marginals — the factor $2$
  of BenDavid2010; with the supremum alone the coefficient $\frac12$ must be replaced by $1$ — and
  $\lambda^*=\min_{h\in\Hc}(\Risk_S(h)+\Risk_T(h))$); estimating $d_{\Hc\Delta\Hc}$ from samples (CITE BenDavid2010); Lipschitz
  losses: $|\E_Pf-\E_Qf|\le\Lip(f)\Wass_1(P,Q)$ (\cite[Proposition~2.61(a)]{FF2}; CITE Villani2009); domain randomization as
  training on a mixture of simulators (CITE Tobin2017; PROVE that the risk of a mixture is the
  average risk, so a hypothesis good on the mixture is good on most simulators by Markov's
  inequality). "Simulated mirages for amplification" = data augmentation / oversampling: PROVE that
  reweighting a subpopulation by a factor changes the ERM target as a reweighted risk.
* Encoding/decoding and information loss: a representation $r(X)$ cannot lower the Bayes risk for
  any loss (`\cite[Theorem~2.9]{FF2}`); it is lossless for every loss iff it is sufficient,
  $Y\perp X\mid r(X)$ (`\cite[Proposition~2.19]{FF1}`: equal Bayes risks over randomized rules for
  every loss with values in $[0,\infty]$ on every Polish action space); for countable $\Yc$ with
  $H(Y)<\infty$ the log loss detects every loss of information: its excess Bayes risk is
  $I(Y;X\mid r(X))=I(Y;X)-I(Y;r(X))$ (`\cite[Proposition~2.30(b)]{FF1}`), which vanishes iff
  $Y\perp X\mid r(X)$ (`\cite[Theorem~2.30(b)]{FF2}`); the squared-loss excess-risk identity
  $\E|\E[Y|X]-\E[Y|r(X)]|^2$ is `\cite[Proposition~2.30(a)]{FF1}` (the middle term of
  `\cite[Theorem~2.32]{FF2}`) and two-stage learning is `\cite[Theorem~2.31]{FF1}`: restate these
  results, do not re-prove them; for [FP] p. 9 ("would a setting-encoding network be better than
  interpretation after encoding?") PROVE that learning over the composed class $\{g\circ r\}$ has
  approximation error at most that of interpretation after a fixed encoding $r_0$ of the class,
  while its estimation error is governed by the Rademacher complexity of the larger class
  (`thm:prelim:rademacher`), with a numerical example in which each choice wins; information
  bottleneck (CITE Tishby1999).
* n and d: $n$ lenses (nodes) with independent noise: Fisher information adds
  (`\cite[Proposition~2.71(a)]{FF2}`; restate), but mutual information about a common parameter does
  not: for lenses conditionally independent given $\theta$,
  $I(\theta;y_{1:n})=\sum_vI(\theta;y_v\mid y_{<v})\le\sum_vI(\theta;y_v)$, with equality iff
  $y_1,\dots,y_n$ are independent when $I(\theta;y_{1:n})<\infty$ (PROVE in two lines by summing the
  gain identity $I(\theta;y_v\mid y_{<v})=I(\theta;y_v)-I(y_v;y_{<v})$ of
  `\cite[Theorem~10.30]{FF1}`), e.g. when the lenses read independent components of $\theta$
  (`\cite[Theorem~11.52(c)]{FF2}`); for Gaussian lenses $y_v=\Phi_v\theta+e_v$,
  $e_v\sim\Nor(0,\sigma_v^2I)$ independent, $\theta\sim\Nor(0,\Sigma_0)$ with $\Sigma_0\succ0$, posterior precisions add,
  $\Sigma_{\mathrm{post}}^{-1}=\Sigma_0^{-1}+S$ with $S=\sum_v\sigma_v^{-2}\Phi_v^\top\Phi_v$, and
  $I(\theta;y_{1:n})=\frac12\log\det(I+\Sigma_0^{1/2}S\Sigma_0^{1/2})$ (`\cite[Theorem~2.23]{FF1}`,
  countably many lenses allowed under its summability condition, and `\cite[Theorem~11.52]{FF2}`:
  restate); $n$ identical lenses $y_v=\theta+e_v$ of a scalar $\theta\sim\Nor(0,\tau^2)$,
  $e_v\sim\Nor(0,\sigma^2)$ i.i.d., of signal-to-noise ratio $s=\tau^2/\sigma^2>0$ give
  $\frac12\log(1+ns)<\frac n2\log(1+s)$ for $n\ge2$, logarithmic versus linear growth in $n$
  (example with numbers); (R3)–(R4) a random observed or growing number of lenses
  (`\cite[Propositions~2.71(b) and~2.72(a)]{FF2}`) with the diminishing returns of `thm:lenses:design`; (R5) a
  continuum of lenses through design measures and the Carathéodory reduction of `thm:lenses:design`;
  (D3) a parameter in $\ell^2$ with prior variances $j^{-2\alpha}$, $\alpha>\frac12$, whose
  information grows like $(N/\sigma^2)^{1/(2\alpha)}$
  (`\cite[Proposition~11.54]{FF2}`); RIP measurements scale as $s\log(d/s)$; design in dimension $d$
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
  correctness" p. 14; also p. 2 "Detection and capture vision dependent on nature detectee and
  translatable to architecture learning" and "'zooming in', 'varying telescope orientation',
  'shifting microscope sample'" (equivariance to translations, rotations, scalings); p. 4 "The matter
  of feature-selection occurs itself by learning ..."; p. 5 "predictability, or computability, or
  learnability depends on this representation" (PROVE the XOR example: separable only after adding
  $x_1x_2$), "sound-representation in audiogram" and p. 7 "audiospectograms" (the short-time Fourier
  lens is \cite[Definition~3.32]{FF1}, \cite[Definition~3.58]{FF2}: cite), p. 5 "so that the
  representable target may be reconstructed and extended" (autoencoders); p. 7 "continue the
  procedure of data-point-entanglement until pre-defined threshold reached" (depth by a stopping
  rule, Section `sec:config`); p. 12 "n (Iteration count application convolutional layers)" and
  "[CrossDL]sDf might be 1 network, with D-dependent obs. CNNDf stacked after the previous ..."; p. 14
  "Input sensor interpreter other than convolutional neural network" and "Results in deep generative
  network will serve as a basis for observing beyond the plain"; p. 16 "Datatypes: Numeric Array,
  Image, Sound (convertible to Image), Numeric Array → Image by Image Generator, DeepDream" (tensor
  spaces $\R^{C\times G}$ over grid groups; DeepDream as gradient ascent on the input). Quote verbatim
  from FP_text.txt.
* Networks: feedforward networks, parameter counts; convolution layers: `thm:obscnn:equivariance`
  (restate, do not re-prove: the linear maps $(\R^{\Z_M^r})^{C_i}\to(\R^{\Z_M^r})^{C_o}$ commuting
  with all cyclic translations are exactly the multichannel circular convolutions
  `\cite[Theorem~3.6]{FF1}` (write $\Z_M$: $N$ is the sample size); equivariance alone leaves
  $C_oC_iM^r$ kernel parameters, and only locality — kernels supported in a window of $K^r$ sites,
  $K\le M$ — gives $C_oC_iK^r+C_o$, i.e. $C_oC_iK^2+C_o$ for [FP]'s $C_i\times C_o\times K\times K$
  layers, independently of $M$ (`\cite[Proposition~3.4 and Remark~3.5]{FF1}`); the receptive field
  $1+\sum_\ell(K_\ell-1)\prod_{j<\ell}s_j$ of stacked layers with strides $s_j$ is
  `\cite[Proposition~3.8]{FF1}`; [FF2]'s identification of a layer from second moments,
  `\cite[Proposition~3.5]{FF2}`, in one sentence); pooling and invariance; PROVE instead the
  statistical benefit of weight sharing: for
  $\Fcl=\{x\mapsto|G|^{-1}\sum_{g\in G}\sigma(\ip w{P_gx}):\norm w_2\le1\}$, with
  $P_gx\in\R^{C_iK^r}$ the patch of $x$ at $g\in G=\Z_M^r$, $\sigma$ $1$-Lipschitz with
  $\sigma(0)=0$, and $\norm{P_gx_i}_2\le R$, $\hat\Rad_S(\Fcl)\le R/\sqrt N$ independently of $|G|$
  and of the input dimension $C_i|G|$ (the supremum of an average is at most the average of the
  suprema; contraction lemma, `\cite[Lemma~3.30(b)]{FF1}`); group equivariance (CITE
  CohenWelling2016, Bronstein2021); the learning benefit of invariance (group averaging never
  increases the squared-loss risk) is proved in Section `sec:highdim` — refer to it.
* The obs-CNN tree `def:obscnn:tree` (hierarchical feature extraction, depth-$m$ index set $[k]^m$)
  and `prop:obscnn:count` (RESTATE, do not re-prove: the count $\sum_{j\le m}k^j=(k^{m+1}-1)/(k-1)$
  for $k\ge2$ ($m+1$ for $k=1$), the $k^m|G|$ coordinates of the depth-$m$ layer ($G$ the pixel
  grid) and [FP]'s exponential indexability are `\cite[Proposition~3.11]{FF1}` and
  `\cite[Proposition~3.9]{FF2}`; check [FP] for any incorrect count and restate the corrections of
  [FF1]/[FF2], if any; PROVE only the learning-side consequences: (a) for single-channel fields, one
  shared bank of $k$ learned filters of size $K^r$ per depth gives the depth-$m$ tree $mkK^r$
  weights although it has $(k^{m+1}-1)/(k-1)$ feature maps, while separate filters at every node
  need $kK^r(k^m-1)/(k-1)$; (b) with $N$ samples, a linear readout of the depth-$m$ layer has
  $p=k^m|G|>N$ parameters as soon as $m>\log_k(N/|G|)$, so depth must be paired with norm control
  (the dimension- and depth-free bound `\cite[Theorem~3.29]{FF1}`) or with sparsity (Section
  `sec:highdim`)); the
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
  BartlettFosterTelgarsky2017, GolowichRakhlinShamir2018); VC dimension of ReLU (more generally
  piecewise-linear) networks with $W$ weights and $L$ layers: $O(WL\log W)$ for every architecture
  and $\Omega(WL\log(W/L))$ for some architectures (in the range of $W,L$ stated there), so the
  largest VC dimension over such architectures is $\Theta(WL\log W)$ when $L\le W^{1-\delta}$ for a
  fixed $\delta>0$, and $\Theta(WU)$ in terms of the number $U$ of non-linear units (CITE
  BartlettHarveyLiawMehrabian2019; state exactly these bounds — the source does not claim
  $\Theta(WL\log W)$ in general); memorization and the limits of uniform
  convergence (CITE Zhang2017rethinking; empirical, labelled as such).
* Recurrent networks ("[CrossDL] = [CrossCNNRNN]", "history of feature observation"): RNN as a
  discrete-time dynamical system $h_t=\sigma(Wh_{t-1}+Ux_t+b)$; vanishing/exploding gradients (the
  linear case — the adjoint equations of back-propagation through time, the two-sided growth
  $\norm{W^k}\asymp k^{q-1}\rho(W)^k$ for $\rho(W)>0$, $q$ the largest size of a Jordan block of $W$
  for an eigenvalue of modulus $\rho(W)$, and transient growth — and the Jacobian product formula
  with the bound $\norm W^{T-t}$ for $|\sigma'|\le1$ are `\cite[Propositions~3.39 and~5.22]{FF1}`:
  restate, do not re-prove; PROVE only the extension
  $\norm{\partial h_T/\partial h_t}\le(\gamma_\sigma\norm W)^{T-t}$ for differentiable $\sigma$ with
  $\gamma_\sigma=\sup|\sigma'|$ and the spectral norm, an upper bound that shows vanishing when
  $\gamma_\sigma\norm W<1$ but not explosion; CITE BengioSimardFrasconi1994, Pascanu2013);
  real-time recurrent learning versus back-propagation through time ([FP]'s references [5], [18],
  [19], [44]; cite [44] as `Williams1989learning`, [5] as
  `BirdPolivoda2021`, [18] as `Irie2024` and [19] as `Javed2023`; the linear
  case, with its forward recursion for the sensitivities, is described after
  `\cite[Proposition~3.39]{FF1}`: cite it): PROVE, for the nonlinear network above, that forward
  (RTRL) and reverse (BPTT) accumulation compute the same gradient, that RTRL for a fully connected
  network with $m$ units costs $O(m^4)$ operations per step with $O(m^3)$ memory for the
  sensitivities $\partial h_t/\partial W$, and that BPTT costs $O(m^2)$ per step with $O(mT)$
  memory; approximation theory of linear continuous-time RNNs (CITE Li2022approximation, [FP]'s
  reference [24]); LSTM (define; CITE HochreiterSchmidhuber1997); computational
  power (CITE SiegelmannSontag1995); Conv3D attached to an RNN as a spatio-temporal model (define).
  The Kalman/HMM/GARCH filters are in [FF2] (cite by number); here: spectral learning of hidden
  Markov models (CITE HsuKakadeZhang2012; PROVE the observable-operator identity
  $\Prob(x_1,\dots,x_t)=\mathbf 1^\top A_{x_t}\cdots A_{x_1}\pi$).
* Attention: self-attention defined; PROVE permutation equivariance without positional encodings;
  PROVE that one attention head with query $q$ is the Nadaraya–Watson smoother with kernel
  $\exp(\ip{q}{k_j})$; transformers (CITE Vaswani2017; universality CITE Yun2020).
* **Multi-view learning** (cross-observation = several views of the same target): CCA
  `thm:obscnn:cca` (PROVE: for $\Sigma_{11}\succ0$ and $\Sigma_{22}\succ0$, canonical correlations are the
  singular values of $\Sigma_{11}^{-1/2}\Sigma_{12}\Sigma_{22}^{-1/2}$; CITE Hotelling1936); co-training (CITE
  BlumMitchell1998); contrastive learning: `thm:obscnn:infonce` (PROVE
  $I(X;Y)\ge\log M-\mathcal L_{\mathrm{InfoNCE}}$ for every measurable critic $f$, where $M$ is the batch
  size counting the positive — $(X,Y_1)\sim P_{XY}$ and $Y_2,\dots,Y_M\iidsim P_Y$ independent of $(X,Y_1)$ —
  and $\mathcal L_{\mathrm{InfoNCE}}=-\E\log\big(e^{f(X,Y_1)}/\sum_{j=1}^Me^{f(X,Y_j)}\big)$ (write $M$: $K$ is
  [FP]'s kernel size in this section), CITE Oord2018, Poole2019); spectral
  contrastive loss (CITE HaoChen2021, Arora2019contrastive).
* Dependence across views and nodes: HSIC and MMD (CITE Gretton2005, Gretton2012,
  Sriperumbudur2010, Muandet2017); `thm:obscnn:mmd` (RKHS basics and the one-sample deviation of mean embeddings are
  \cite[Definition~8.47, Theorem~8.48, Theorem~7.12, Proposition~8.50]{FF1}: restate them here, since
  Section `sec:highdim` comes later, and derive the two-sample statement from them; PROVE:
  $\MMD_k(P,Q)=\norm{\mu_P-\mu_Q}_{\Hc_k}$,
  the unbiased U-statistic estimator of $\MMD^2$ is unbiased, and the biased estimator
  $\MMD_b=\norm{\hat\mu_P-\hat\mu_Q}_{\Hc_k}$ from samples of sizes $m,n$ satisfies
  $|\MMD_b-\MMD_k(P,Q)|\le\norm{\hat\mu_P-\mu_P}_{\Hc_k}+\norm{\hat\mu_Q-\mu_Q}_{\Hc_k}$, so that for
  $\bar k:=\sup_xk(x,x)<\infty$, by \cite[Proposition~8.50(b)]{FF1} (restate it, do not re-prove; see
  also \cite[Theorem~7.12]{FF1}), w.p. $\ge1-\delta$,
  $|\MMD_b-\MMD_k(P,Q)|\le\sqrt{\bar k}\,(1+\sqrt{2\log(2/\delta)})(m^{-1/2}+n^{-1/2})$ — the confidence term
  carries the factor $\sqrt{\bar k}$ too, so the rate is $O(\sqrt{\bar k\log(1/\delta)/N})$, not
  $O(\sqrt{K/N}+\sqrt{\log(1/\delta)/N})$ (for $0\le k\le K$ Gretton2012 has
  $2(\sqrt{K/m}+\sqrt{K/n})+\sqrt{2K(m+n)\log(2/\delta)/(mn)}$); do not denote the kernel bound by $K$,
  [FP]'s kernel size); U-statistic theory and permutation tests are
  in [FF2] (cite by number).
* **CombPer loss tensors as tensors** `def:obscnn:combper`: the tensor $(L_{i_1\dots i_m})$ over $n$
  nodes; symmetric tensors ($\dim\Sym^m(\R^n)=\binom{n+m-1}m$ is `\cite[Proposition~3.18]{FF1}`; the
  CombPer counts, with the orbit count $\binom{n+m-1}m$ in part (a), are
  `\cite[Proposition~3.17]{FF1}` and `\cite[Proposition~3.21]{FF2}`: restate, do not
  re-prove); CP and Tucker decompositions
  (CITE KoldaBader2009); Kruskal's uniqueness theorem (CITE Kruskal1977, state precisely); tensor
  methods for latent-variable models (CITE Anandkumar2014).
* **Generative models** ("Reality ⇆ DGN", "generation correctness"): the evidence lower bound
  `thm:obscnn:elbo` (PROVE $\log p_\theta(x)=\mathrm{ELBO}(q)+\KL(q\Vert p_\theta(\cdot\mid x))$;
  CITE KingmaWelling2014); GANs `thm:obscnn:gan` (PROVE: for fixed generator the optimal
  discriminator is $p_{\mathrm{data}}/(p_{\mathrm{data}}+p_g)$ and the value is
  $-\log4+2\,\mathrm{JS}(p_{\mathrm{data}}\Vert p_g)$; CITE Goodfellow2014); $f$-GAN and Wasserstein
  GAN (CITE Nowozin2016, Arjovsky2017); "generation correctness" as a distributional criterion
  (MMD or Wasserstein distance between generated and real data); autoencoders ([FP] p. 5; [FP]'s reference [27], CITE Michelucci2022): PROVE that the minimizers of the empirical reconstruction
  error of a linear autoencoder with code dimension $k$ are exactly the encoder–decoder pairs whose
  product is the orthogonal projection onto a top-$k$ principal subspace (if $\lambda_k>\lambda_{k+1}$
  and the data matrix has full column rank),
  as a corollary of `thm:highdim:pod`; "observing beyond the plain" ([FP] p. 14): PROVE that the
  forward Kullback–Leibler (maximum-likelihood) objective depends on a model only through its
  restriction to the support of the data law, so extrapolation outside that support is not
  identified by data (neutral remark).
* n and d: CombPer counts are polynomial in $n$ for fixed $m$; weight sharing makes the CNN
  parameter count independent of the input size (`\cite[Proposition~3.4]{FF1}`; cite, do not
  re-prove) while a dense layer needs $d\cdot m$ parameters; (R2)–(R5) for tokens, views or nodes:
  softmax attention at a query $q$ is a function of the empirical measure of the key–value pairs;
  PROVE that it is weakly continuous for keys and values in compact sets (the denominator is at
  least $e^{-\norm q R}$ for keys in the ball of radius $R$), so that by the extension statement of
  `thm:count:deepsets` it is defined for every number of tokens and extends to $n=\infty$ and to a
  continuum of tokens; Rademacher bounds above are dimension-free given norm bounds; CCA in high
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
  platform if given the required sensors" p. 1; multi-agent (DMARL/DRL) pp. 13–15; also p. 1
  "Obstacle detection and circumvention ...", "a secondary, iteratively transformable,
  neural-network that takes inputs on iteratively transforming primary neural-networks" and
  "(Complication in state-representation must correspond to complexity in area of deployment.)";
  p. 2 "Navigation through observables is an observable learnable ..."; p. 4 "Training by performing
  any offline reinforcement learning algorithm will take much time before convergence due to space's
  breadth"; p. 5 "to define the states in some state-space so as to optimize environment
  generation"; p. 6 "environment-specification in terms of the space defined by state-action-reward
  tuples"; p. 7 "Vision-adequacy ..."; p. 8 "Time-interval between movements tweakable, e.g. 4 seconds
  to 4 days ..." and "determinism in p(a|s) is no obstacle"; p. 13 "immediate exploration dictates
  on-policy learning").
* Finite MDPs `def:walker:mdp`, value and Bellman operators (contraction and existence of optimal
  stationary policies are in [FF2]; cite by number and restate). Learning-theoretic focus below.
* Loss-configuration rewards `thm:walker:shaping`: restate briefly the telescoping and
  potential-based shaping facts proved in [FF2] (cite `\cite[Theorem~4.8]{FF2}`, verify), and PROVE
  the learning-dynamics statement: tabular Q-learning (and tabular SARSA/TD-type updates whose
  targets are affine in the reward and the current $Q$-values — not ``any value-based method'': with
  a function class that cannot represent $\Phi$ the equivalence fails) with shaping reward
  $F=\gamma\Phi(s')-\Phi(s)$ and initialization $Q_0$ satisfies $Q^{\mathrm{shaped}}_t=Q^{\mathrm{unshaped}}_t-\Phi$
  along the same experience and learning rates, hence produces the same greedy actions (same
  tie-breaking) at every step as unshaped learning with initialization $Q_0+\Phi$, provided $\Phi=0$ on
  terminal states of episodic tasks (CITE Wiewiora2003; verify the exact
  statement; prove it for tabular Q-learning with the same sample path and learning rates).
* Model-based learning with a generative model `thm:walker:generative`: RESTATE, do not re-prove,
  the plug-in bound of `\cite[Theorem~4.25(b), Corollary~4.26]{FF2}` and
  `\cite[Lemma~4.28, Corollary~4.29]{FF1}` (simulation lemma and sample size): with $N$ samples per
  $(s,a)$, the optimal policy $\hat\pi$ of the empirical MDP satisfies
  $\norm{V^*-V^{\hat\pi}}_\infty\le\frac{2\gamma\norm r_\infty}{(1-\gamma)^2}
  \max_{s,a}\norm{P(\cdot|s,a)-\hat P(\cdot|s,a)}_1$, and, by the $L^1$ deviation inequality (CITE
  Weissman2003), $N=O\big(\frac{|\Sp|+\log(|\Sp||\Ac|/\delta)}{(1-\gamma)^4\varepsilon^2}\big)$ per
  pair suffices; PROVE instead (i) the state-space-free bound (regime of huge $|\Sp|$): for rewards
  in $[0,1]$ and $N$ samples per pair, with probability $\ge1-\delta$,
  $\norm{Q^*-\hat Q^*}_\infty\le\frac{\gamma}{(1-\gamma)^2}\sqrt{\log(2|\Sp||\Ac|/\delta)/(2N)}$,
  from the identity $Q^*-\hat Q^*=\gamma(P-\hat P)V^*+\gamma\hat P(V^*-\hat V^*)$ and Hoeffding's
  inequality applied to the deterministic $V^*$; with the greedy-policy lemma
  $\norm{V^*-V^{\pi_Q}}_\infty\le2\norm{Q-Q^*}_\infty/(1-\gamma)$ (PROVE), $\hat\pi$ is
  $\varepsilon$-optimal once $N\ge2\gamma^2\log(2|\Sp||\Ac|/\delta)/((1-\gamma)^6\varepsilon^2)$ —
  the per-pair sample size grows only logarithmically in $|\Sp|$, at the price of the horizon
  factor; (ii) the matching-order lower bound on the per-pair sample size by the two-point method
  (`lem:prelim:lecam` and Pinsker): in the MDP with states $x,y,z,0$ (a single action at $y,z,0$),
  at $x$ action $a_1$ leads to $y$ and $a_2$ to $z$ with reward $0$; $y$ pays $1$ and stays with
  probability $p\in\{p_0,p_1\}$, else moves to the absorbing state $0$ of reward $0$; $z$ is
  absorbing with reward $c=\frac{1-\gamma}2(V_{p_0}(y)+V_{p_1}(y))$, $V_p(y)=1/(1-\gamma p)$; the
  choice $p_1=(2\gamma-1)/\gamma$, $p_1-p_0=64\varepsilon(1-\gamma)^2/\gamma^2$ shows that for
  $\gamma\ge3/4$, $\delta<1/2$ and $\varepsilon\le\gamma/(32(1-\gamma))$ every algorithm returning,
  on both MDPs, an $\varepsilon$-optimal policy w.p. $\ge1-\delta$ from $N$ samples per pair needs
  $N\ge c_0(1-2\delta)^2/((1-\gamma)^3\varepsilon^2)$ with an absolute $c_0>0$ that you derive (e.g.
  $c_0=9/65536$; rewards in $[0,1]$); minimax rate
  $\tilde\Theta(|\Sp||\Ac|/((1-\gamma)^3\varepsilon^2))$ for the total number of samples, i.e.
  $\tilde\Theta((1-\gamma)^{-3}\varepsilon^{-2})$ per pair (against $(1-\gamma)^{-4}$, an extra
  factor $|\Sp|$ and $\norm r_\infty^2$ in the restated plug-in bound, and $(1-\gamma)^{-6}$ in
  (i)), for rewards in $[0,1]$ and $\varepsilon$ in the range stated in the sources (CITE
  AzarMunosKappen2013, AgarwalKakadeYang2020).
* Exploration and regret: explore-then-commit for $K$-armed bandits (PROVE its regret bound);
  UCB1 is \cite[Theorem~10.46]{FF2} (cite by number); [FF2] has no regret theorem for Thompson
  sampling on bandits (only \cite[Theorem~11.42]{FF2}, in general environments), so CITE
  LattimoreSzepesvari2020 for its regret; episodic tabular RL regret
  $\tilde O(H\sqrt{SAT})=\tilde O(\sqrt{H^2SAT})$ for UCBVI with Hoeffding bonuses and
  $\tilde O(\sqrt{HSAT}+H^2S^2A+H\sqrt T)$ with Bernstein bonuses, which matches the lower bound
  $\Omega(\sqrt{HSAT})$ up to logarithms when $T\ge H^3S^3A$ and $SA\ge H$ — time-homogeneous episodic
  MDPs, rewards in $[0,1]$, $T=KH$ steps (CITE AzarOsbandMunos2017, JakschOrtnerAuer2010; state the
  setting and normalization precisely);
  PAC exploration (CITE KearnsSingh2002, BrafmanTennenholtz2002, Strehl2009). "Circularity" versus
  coverage: the expected cover time of a simple random walk on a connected graph is at most
  $2|E|(|V|-1)$; this bound, the commute-time identity
  $\E_x\tau_y+\E_y\tau_x=2|E|R_{\mathrm{eff}}(x,y)$ and Matthews' bounds are
  `\cite[Theorem~4.34(b)--(d)]{FF2}`: restate in one sentence, do not re-prove (CITE
  AleliunasKarpLiptonLovaszRackoff1979); the first revisit happens much earlier than coverage: after
  $\Theta(\sqrt M)$ draws under uniform exploring starts on $M$ states and $\Theta(\sqrt n)$ steps
  on the DL-StarSystem (birthday bound), and after at most $3$ steps in expectation for the simple
  random walk on a path, whereas coverage takes $\Theta(M\log M)$, $\Theta(n\log n)$ and
  $\Theta(M^2)$ (`\cite[Proposition~4.18 and Corollary~4.19]{FF1}`, `\cite[Proposition~4.27]{FF2}`;
  cite, do not re-prove); restate in a neutral `remark` titled `Correction to {\cite[p.~7]{FP}}` the
  correction of `\cite[Remark~4.20]{FF1}` and `\cite[Remark~4.29]{FF2}`: a first circularity occurs
  long before completion of exploration, so it does not indicate completion; missing-mass
  certificates are in [FF2].
* Value-based learning with function approximation (SARSA(λ), DQN of [FP]): Q-learning
  convergence (CITE WatkinsDayan1992, Jaakkola1994, Tsitsiklis1994); TD with linear function
  approximation converges to the projected fixed point (CITE TsitsiklisVanRoy1997); divergence of
  off-policy TD with function approximation (CITE Baird1995: present the counterexample and verify
  the divergence numerically); DQN (CITE Mnih2015human) as fitted Q-iteration; linear MDPs and
  Bellman–eluder dimension (CITE Jin2020linear, JinLiuMiryoosefi2021); exponential lower bounds
  with linearly realizable $Q^*$ (CITE Weisz2021).
* Policy optimization (PPO of [FP]): `thm:walker:pg` — restate, do not re-prove: the policy gradient
  theorem $\nabla V_\rho(\theta)=\frac1{1-\gamma}\E[A^{\pi_\theta}(s,a)\psi_\theta(s,a)]$, where
  $\psi_\theta(s,a)=\nabla_\theta\log\pi_\theta(a\mid s)$, $s\sim d^{\pi_\theta}_\rho$ (the
  normalized discounted occupancy) and $a\sim\pi_\theta(\cdot\mid s)$, and the
  performance-difference lemma are `\cite[Theorems~10.39 and~10.38]{FF1}` (CITE Sutton2000,
  KakadeLangford2002); the unbiasedness of REINFORCE with baselines for a finite horizon is
  `\cite[Theorem~10.38, Corollary~10.39]{FF2}` (CITE Williams1992simple); the
  compatible-function-approximation theorem (if $f_w=w^\top\psi_\theta$ and $w$ minimizes
  $\E(Q^{\pi_\theta}-f_w)^2$ under the same law of $(s,a)$, then
  $\nabla V_\rho(\theta)=\frac1{1-\gamma}\E[f_w\psi_\theta]$) follows in one line from
  `\cite[Proposition~10.41(a)]{FF1}` (CITE Sutton2000, Kakade2001); PROVE instead the estimation
  statements for the discounted objective $J=\E\sum_{t\ge0}\gamma^tr_t$ with $|r|\le\bar R$ and
  $\norm{\psi_\theta}\le B$: the truncated estimator
  $\hat g_H=\sum_{t<H}\gamma^t\big(\sum_{u=t}^{H-1}\gamma^{u-t}r_u\big)\psi_\theta(s_t,a_t)$ — with
  the factor $\gamma^t$, without which it is not the gradient of the discounted objective — is
  unbiased for $\nabla J_H$, $J_H=\E\sum_{t<H}\gamma^tr_t$, and
  $\norm{\nabla J-\nabla J_H}\le\bar RB\gamma^H(\frac{H+1}{1-\gamma}+\frac\gamma{(1-\gamma)^2})$;
  the mean of $N$ independent copies has mean squared error about $\nabla J_H$ at most
  $\bar R^2B^2H^2/((1-\gamma)^2N)$; and the variance of the REINFORCE estimator without baseline can
  grow linearly in the horizon while the gradient vanishes (explicit example: undiscounted horizon $H$, a single reward $1$ at the last step, $H$ independent Bernoulli$(\sigma(\theta))$ actions of a logistic policy, gradient
  $0$, variance $H\sigma(\theta)(1-\sigma(\theta))$); [FP] p. 1's "secondary, iteratively
  transformable, neural-network that takes inputs on iteratively transforming primary
  neural-networks" as an actor–critic whose critic/encoder and policy learn on two time scales (CITE
  Holzleitner2020, [FP]'s reference [17], stated as in the source); natural gradient (CITE
  Kakade2001); PPO's clipped surrogate (define precisely as in `\cite[Definition~10.41]{FF2}`, CITE
  Schulman2017): the inequality clipped $\le$ unclipped surrogate for fixed advantages, the local
  agreement of the two and the improvement guarantee under total-variation control are
  `\cite[Proposition~10.42]{FF2}` and `\cite[Proposition~10.43]{FF1}`: restate in one sentence, do
  not re-prove; global convergence of softmax policy gradient (CITE Agarwal2021pg, Mei2020softmax).
* Off-policy evaluation from logged data `thm:walker:ope` (PROVE: per-trajectory importance
  sampling is unbiased under coverage, as `lem:lenses:iw` applied to trajectory laws whose ratio is
  $\prod_t\pi(a_t|s_t)/\mu(a_t|s_t)$ because the unknown dynamics cancel; its variance can grow like $2^H$ — explicit two-action
  example; CITE Precup2000, JiangLi2016 for doubly robust estimators).
* Imitation and inverse RL: `thm:walker:bc` (PROVE: if the learned policy errs with probability
  $\le\varepsilon$ under the expert's state distribution at each step, the cost gap over horizon $H$
  is $\le H^2\varepsilon$ for costs in $[0,1]$; CITE RossBagnell2010) and DAgger's guarantee
  $J(\hat\pi)\le J(\pi^*)+uH\varepsilon_N+O(1)$ after $\tilde O(uH)$ iterations of a no-regret learner, where
  $u$ bounds the increase of the expert's cost-to-go after one deviation (recoverability) and
  $\varepsilon_N$ is the best loss on the aggregated, learner-induced state distributions — not the
  $\varepsilon$ of the behaviour-cloning bound (CITE RossGordonBagnell2011; state it exactly as there); inverse RL from an optimal policy does not identify the reward even up to shaping: the
  consistent rewards form the polyhedral cone of NgRussell2000, which contains $r\equiv0$ and all
  positive multiples (CITE NgRussell2000); potential-based shaping preserves optimal policies
  (\cite[Theorem~4.8(b)]{FF2}), and in the entropy-regularized (logit) model the reward is identified
  exactly up to potentials once the payoff of one reference action is known (\cite[Theorem~4.18]{FF2}).
* Occupation measures `thm:walker:occupation`: restate the polytope characterization (proved in
  [FF2], cite by number) and PROVE the data-science consequence: the empirical occupation measure
  of $K$ independent episodes concentrates — define the estimator so that it is unbiased for the
  normalized discounted occupation measure, e.g. one state–action pair per episode at an independent
  time $T\sim\mathrm{Geom}(1-\gamma)$, $\Prob(T=t)=(1-\gamma)\gamma^t$ (truncation at a fixed horizon $H$ loses
  mass $\gamma^H$); Hoeffding per coordinate, and the $L^1$ deviation of \cite[Lemma~4.27]{FF1} (cite,
  do not re-prove) — and
  constrained RL is a linear program over occupation measures (CITE Altman1999). [FP]'s "Hypersymplectic illustration One" (p. 10): recall the hypersimplex of durations
  (\cite[Definition~4.39, Proposition~4.40]{FF1}, \cite[Definition~4.49, Proposition~4.50]{FF2}) and
  formalize its data-science reading: [FP]'s actions ("direction of shrinkage, direction of expansion,
  fluctuation of hypersimplex (restricted to those with sum bounded by constant L), length of
  expansion") and reward ("Loss reduction") are a step direction and a step length of projected online
  gradient descent on the scaled hypersimplex $c\Delta(k,m)$ against the generation losses; PROVE that
  the Euclidean projection onto $c\Delta(k,m)$ is $y_i=\min\{c,\max\{0,x_i-\tau\}\}$ with $\tau$ fixed
  by $\sum_iy_i=kc$, and that for linear losses in $[0,1]^m$ the regret is at most
  $c\sqrt{2\min\{k,m-k\}\,m\,T}$ (regret form of `thm:config:sgd`, diameter $c\sqrt{2\min\{k,m-k\}}$,
  gradient norm $\sqrt m$).
* POMDPs (p. 12): belief states (\cite[Theorem~4.42]{FF2}, \cite[Proposition~4.31]{FF1}); learning
  POMDPs: the spectral (observable-operator) method is presented in Section `sec:obscnn` — refer to
  it, do not repeat it — and the hardness of learning general POMDPs (remark).
* Multi-agent learning (DMARL): Markov games `def:walker:markovgame`, Nash equilibria in
  stationary strategies exist for discounted finite games (CITE Fink1964equilibrium); minimax-Q
  (CITE Littman1994); in two-player zero-sum matrix games fictitious play has empirical
  mixed strategies whose payoffs converge to the value, every limit point being a pair of optimal
  strategies (CITE Robinson1951; PROVE nothing deep, verify a numerical example); independent learners face
  non-stationarity (example); mean-field multi-agent RL for many agents (CITE Yang2018meanfield).
* Transfer across platforms ("reconstructible in traversal over every other platform if given the
  required sensors"): value gap bounds under model mismatch (simulation lemma, from [FF2]) and a
  robust-policy formulation over an uncertainty set of transition kernels (define; PROVE that the robust
  Bellman operator $(TV)(s)=\max_a[r(s,a)+\gamma\inf_{p\in\mathcal P_{s,a}}\sum_{s'}p(s')V(s')]$ is a
  $\gamma$-contraction in $\norm\cdot_\infty$ for $(s,a)$-rectangular sets $\mathcal P=\prod_{s,a}\mathcal P_{s,a}$ of
  probability vectors — for $s$-rectangular sets the maximum must be taken over randomized actions;
  exact and approximate transfer between platforms are \cite[Propositions~4.36 and~4.37]{FF1}, cite
  them).
* **Constraints, coverage, time and representation** (the passages of pp. 1, 2, 4, 8 quoted above):
  (a) obstacles: the discounted obstacle occupancy is the value of the reward $\ind_{\mathsf O}$, so
  obstacle avoidance is a linear constraint on occupation measures (`thm:walker:occupation`); PROVE
  that a policy whose occupancy under an estimated kernel $\hat P$ is at most
  $c-\gamma\varepsilon/(1-\gamma)^2$, $\varepsilon=\max_{s,a}\norm{P(\cdot|s,a)-\hat P(\cdot|s,a)}_1$,
  satisfies the true constraint (cite \cite[Definition~4.37, Theorem~4.38]{FF2} for reach–avoid
  probabilities); (b) offline learning: restate \cite[Proposition~10.45]{FF1} and PROVE its
  consequence under uniform logging on $\Sp\times\Ac$: if $N\le|\Sp||\Ac|$, then for every offline
  learner and every pair $(\bar s,\bar a)$ some reward forces $\E[(1-\gamma)(V^*-V^{\hat\pi})]\ge w^*/16$ with
  $w^*\ge(1-\gamma)\rho(\bar s)$, while $N\ge|\Sp||\Ac|\log(|\Sp||\Ac|/\delta)$ samples see every pair
  with probability $\ge1-\delta$ — "space's breadth" is an obstacle of coverage, not of running time
  (neutral remark); (c) "determinism in p(a|s) is no obstacle": one sample per pair identifies a
  deterministic kernel and the plug-in policy is exactly optimal (PROVE), against the minimax rate
  above for stochastic kernels; (d) "4 seconds to 4 days": in a semi-Markov decision process with
  holding times $\tau\ge\tau_{\min}>0$ and discount $\gamma^\tau$ the Bellman operator is a
  contraction with modulus $\max_{s,a}\E[\gamma^\tau\mid s,a]\le\gamma^{\tau_{\min}}$ (PROVE; CITE SuttonPrecupSingh1999); (e) "Complication in state-representation
  must correspond to complexity in area of deployment": PROVE that if $\phi\colon\Sp\to\Sp_\phi$ and
  $\tilde Q$ on $\Sp_\phi\times\Ac$ satisfy $\sup_{s,a}|Q^*(s,a)-\tilde Q(\phi(s),a)|\le\varepsilon$,
  the greedy policy for $\tilde Q\circ\phi$ loses at most $2\varepsilon/(1-\gamma)$, while learning
  $\tilde Q$ costs samples in proportion to $|\Sp_\phi||\Ac|$ — an approximation–estimation trade-off
  in the size of the representation (CITE LiWalshLittman2006); (f)
  "Navigation through observables is an observable learnable": navigation traces as supervised data
  for behaviour cloning (`thm:walker:bc`); "Local optimum if any action results in negative reward,
  after which settle for optimal optimum" with \cite[Proposition~4.15, Corollary~4.43]{FF1} and
  \cite[Theorem~4.8]{FF2} (cite).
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
  $A$ of $\dot x=Ax$ from samples $x(k\Delta)$ needs a matrix logarithm and is ambiguous (aliasing and
  identification from data sampled at spacing $\Delta$ are \cite[Proposition~5.23]{FF2}: restate,
  do not re-prove; the data-science reading is that a known frequency bound $|b|<\pi/\Delta$ in the
  setting of \cite[Proposition~5.23(a)]{FF2} is a Nyquist-type prior that removes the ambiguity; the
  stationary-VAR facts used in the consistency proof above are \cite[Theorems~5.9 and~5.15]{FF2}:
  cite them and keep that proof short).
* (Two) "location equals acceleration": **sparse identification of dynamics** (SINDy, CITE
  Brunton2016sindy): library $\Theta(X)$, sparse regression $\dot X\approx\Theta(X)\Xi$; PROVE that
  with exact derivative data and a library matrix of full column rank the least-squares solution
  recovers $\Xi$ exactly, and apply it to $y''=y$ written as $\dot x=Ax$, $A=\begin{psmallmatrix}0&1\\1&
  0\end{psmallmatrix}$, with a monomial library — degree $\le1$ works from one trajectory whose initial
  value lies on neither eigenline $x_1=\pm x_2$, but for degree $\ge2$ a single trajectory makes the
  library rank-deficient because $x_1^2-x_2^2$ is a first integral ($1,x_1^2,x_2^2$ are linearly
  dependent along it; rank $5$ of $6$ for degree $2$, $7$ of $10$ for degree $3$), so use several
  trajectories with different values of $x_1^2-x_2^2$ (PROVE the rank statement: full column rank is a
  property of the data, not of the library); derivative estimation by finite differences (PROVE
  the $O(h^2)$ error of the central difference for $C^3$ trajectories); convergence of sequential
  thresholded least squares (CITE ZhangSchaeffer2019).
* (Three) Jordan blocks: **Koopman operators and dynamic mode decomposition**: `def:dynamics:koopman`
  (Koopman operator $\mathcal K g=g\circ F$ on observables; CITE Koopman1931, Mezic2005);
  `thm:dynamics:dmd` (PROVE: if $Y=AX$ with snapshot matrix $X\in\R^{d\times m}$ of full row rank,
  exact DMD returns $YX^+=A$, including for non-diagonalizable $A$ such as a Jordan block; DMD
  eigenvalues are then the eigenvalues of $A$; CITE Schmid2010, Tu2014, Rowley2009); extended DMD
  as a Galerkin approximation of the Koopman operator and its convergence (CITE Williams2015edmd,
  KordaMezic2018); a worked example with a $2\times2$ Jordan block and noisy data (bias of
  least squares under measurement noise: the i.i.d. errors-in-variables attenuation is
  \cite[Proposition~8.42]{FF2}, cite it; PROVE only the autoregressive version: for a stationary
  $x_{t+1}=ax_t+w_t$ observed as $y_t=x_t+v_t$ with independent white $v$, $\hat a\to a\gamma_x(0)/(\gamma_x(0)+\sigma_v^2)$
  almost surely).
* (Four) The Fibonacci recurrence as data: `prop:dynamics:fibhankel` (PROVE: the Hankel matrix
  $(F_{i+j})_{i,j\ge0}$ has rank 2 and every Hankel section with at least $2$ rows and $3$ columns (equivalently, any $4$ consecutive
  terms) determines the order-$2$ recurrence $F_{k+2}=F_{k+1}+F_k$, and every square section of size
  $k\ge3$ has rank $2$ with kernel spanned by the shifts of $(1,1,-1)$; a $2\times2$ section does not
  suffice: it is invertible by Cassini's identity but contains only $3$ terms, e.g. $2,3,5$ also fits
  $F_{k+2}=\frac52F_k$; DMD/linear prediction recovers the companion matrix and the eigenvalues
  $\phi$ and $-1/\phi$ from any 4 consecutive Fibonacci numbers); `rem:dynamics:jordancorr` (Correction to {\cite[pp.~10--12]{FP}}: restate neutrally, with the
  correct statements $J^k=\begin{psmallmatrix}\lambda^k&k\lambda^{k-1}\\0&\lambda^k\end{psmallmatrix}$
  and $e^{tJ}=e^{\lambda t}\begin{psmallmatrix}1&t\\0&1\end{psmallmatrix}$, the corrections of items
  One and Two, of the Jordan-block powers and of the exponentials of $\tilde A=\lambda I+N$, with
  pointers to \cite[Remarks~5.9, 5.11, 5.13 and~5.15]{FF1} and \cite[Remarks~5.2 and~5.3]{FF2}) and
  `rem:dynamics:fibcorr` (Correction
  to [FP] on the Fibonacci matrix: verify [FP] p. 10–11 against FP_text.txt and the corrections of
  [FF1]/[FF2], restate each error neutrally with the correct statement and proof).
* **Realization theory**: Markov parameters, block Hankel matrices; `thm:dynamics:hokalman`
  (PROVE: for a minimal system $(A,B,C)$ of order $r$, the Hankel matrix of depth $\ge r$ has rank $r$
  and factors as observability × controllability; CITE HoKalman1966 for the realization algorithm;
  finite-sample Ho–Kalman CITE OymakOzay2019); Prony / linear prediction as the scalar case.
* **Data-driven control** ("pseudospectral control for unknown ocean currents"):
  persistency of excitation, `thm:dynamics:willems` (state the fundamental lemma precisely, CITE
  Willems2005; PROVE the inclusion "every column of the data Hankel matrix is a trajectory, hence
  their span is contained in the set of trajectories" and the dimension count: the space of
  length-$L$ input/output trajectories has dimension $mL+\rank\mathcal O_L$ ($\mathcal O_L$ the $L$-step
  observability matrix), hence $mL+r$ for a minimal state-space representation of order $r$ with $m$
  inputs if and only if $L\ge\ell$, the observability index (lag); $L\ge r$ suffices, and for $L<\ell$
  the dimension is smaller, e.g. $2L<L+r$ for a generic single-input single-output system with $L<r$); data-driven predictive
  control (CITE Coulson2019, DePersisTesi2020); learning an unknown current field from drifter data
  by Gaussian-process regression of a vector field (the projection estimator of a current on the
  torus with rate $n_s^{-2s/(2s+m)}$ and Fourier spectral accuracy are \cite[Theorems~5.47 and~5.46]{FF1}:
  cite them, do not redo) (define; posterior formula from Section
  `sec:continuum`'s registry `thm:continuum:gp`); pseudospectral (Chebyshev) approximation of
  trajectories from samples (CITE Trefethen2013 for spectral convergence; state precisely).
* **Time series as data** ("temporal basis for time-series"): basis-expansion features
  (Fourier/Chebyshev/wavelet), the time-delay embedding (Takens; CITE Takens1981; state precisely)
  and its use for learning dynamics from a scalar time series; reservoir computing / echo state
  networks (CITE Jaeger2001, GrigoryevaOrtega2018: universality for fading-memory filters, state
  carefully; PROVE the sufficient condition for the echo state property — for
  $x_{t+1}=\tanh(Wx_t+Uu_{t+1})$ with $\norm W_2<1$ the state is a contraction of the past inputs,
  so it is a uniquely defined, exponentially fading function of the input history — and note that
  Jaeger's later erratum to Jaeger2001 states that one of the conditions of the report is too weak:
  do not present a spectral-radius condition $\rho(W)<1$ as sufficient for the echo state
  property for all inputs); neural ODEs (CITE Chen2018neuralode) and the adjoint identity for gradients (PROVE for
  a linear ODE or a general $C^1$ vector field with a finite horizon).
* **Data assimilation**: `thm:dynamics:fourdvar` (PROVE: for a linear model with Gaussian prior on
  the initial state and Gaussian observation noise, the strong-constraint 4D-Var cost (model $x_{k+1}=M_kx_k$ without error) is the negative log
  posterior of $x_0$ up to a constant and its minimizer, propagated by the model, equals the Kalman
  (Rauch–Tung–Striebel) smoother mean of that model with zero process noise; with model error
  $x_{k+1}=M_kx_k+\eta_k$, $\eta_k\sim\Nor(0,Q_k)$, it is the weak-constraint 4D-Var cost over
  $(x_0,\dots,x_K)$, with the additional term $\frac12\sum_k\norm{x_{k+1}-M_kx_k}^2_{Q_k^{-1}}$, whose minimizer
  equals the smoother means (strong-constraint 4D-Var is not the smoother of a model with $Q_k\ne0$);
  all covariances positive definite — cite FF2's Kalman filter by
  number and prove the 4D-Var identity directly); the ensemble Kalman filter (define the stochastic
  EnKF; CITE Evensen1994sequential, Evensen2009; consistency as ensemble size $\to\infty$ in the
  linear-Gaussian case CITE LeGlandMonbetTran2011, MandelCobbBeezley2011); assimilation of drifter
  data in an unknown current (example).
* n and d: a linear system on $n$ nodes with $d$-dimensional states has $(nd)^2$ parameters;
  sample complexity of least-squares identification scales with $nd$ (CITE Simchowitz2018); sparse
  network structure allows Lasso-type identification (cite [FF2] by number for the Lasso);
  low-rank (truncated SVD) DMD for $d\gg m$ snapshots (PROVE that the projected DMD matrix
  $\tilde A=U_r^\top YV_r\Sigma_r^{-1}$, with $X\approx U_r\Sigma_rV_r^\top$ the truncated SVD, is
  the compression $U_r^\top A_{\mathrm{DMD}}U_r$ of the exact DMD operator
  $A_{\mathrm{DMD}}=YV_r\Sigma_r^{-1}U_r^\top$ to the POD subspace $\operatorname{range}U_r$ of
  `thm:highdim:pod`, that both have the same nonzero eigenvalues, and that $\tilde A$ represents the
  restriction of $A_{\mathrm{DMD}}$ to $\operatorname{range}U_r$ iff that subspace is invariant,
  i.e. iff $\operatorname{range}(YV_r)\subseteq\operatorname{range}U_r$); Koopman operators are
  infinite-dimensional (D3); (R4) snapshots arriving over time: recursive least squares updates the
  identification with $O((nd)^2)$ operations per new snapshot (PROVE via Sherman–Morrison, from an
  invertible initial Gram matrix); (R5) a continuum of coupled nodes evolves by an integral operator
  on $L^2(V,\nu)$, of which the system on $n$ sampled nodes is a Nyström discretization (CITE vonLuxburgBelkinBousquet2008 for the convergence of the spectra of the
  sampled operators, stated exactly as in the source).

### s06_star — `\PartTitle{THE DL-STARSYSTEM AS GRAPH DATA}{SPECTRAL METHODS, RANKING, SYNCHRONIZATION, COMMUNITIES, GRAPH NEURAL NETWORKS AND CAUSAL STRUCTURE}\label{sec:star}` (26–30 pp.)
* Correspondence: [FP] pp. 5, 16 (Scale One: "data-entanglement with Df occurs near Df",
  "relations that exist over large distances in space, either temporal, physical or virtual";
  Figure 1 "Complete bidirectional graph for a so-called DL-StarSystem of the fifth order,
  vertices represent intralinks, edges represent interlinks", "DL-StarSystems of the n'th order";
  "Example. Inquiry towards D5, access to D1 and D2: try D1 → D5, D2 → D5, try D1 → D2 → D5 and
  D2 → D1 → D5"; "learning links of links, learning links, notions: order of links; links between
  environments"; "Starlink Order 5"; "Generalization to higher orders would but require a heavier
  computer"; "Microscale → Exascale"; also pp. 1–2 "Traversal over Internet of Things ... brain-network
  topology representation in structure" (graph data; `Hajij2023`); p. 2 "X-ray pulsar capture"
  (\cite[Proposition~3.52]{FF2}); p. 9 "deploy virtual agent over graph for any sought after
  deduction" (random-walk inquiry, `thm:star:pagerank`); p. 16 "We have experimental evidence, soon to
  be reported, of superior performance" (neutral remark: [FP] reports no data; a claim of superior
  performance requires a paired comparison, \cite[Proposition~10.69]{FF2}); p. 17 "Algebra of
  differentials d" and "Greene's Theorem" (discrete counterparts below; continuum versions
  \cite[Proposition~9.36, Theorem~9.37]{FF1}); "links of links" and "order of links" are line digraphs
  and Markov order in \cite[Definition~6.17, Propositions~6.18 and~6.19]{FF1}, data-entanglement is
  \cite[Definition~6.29]{FF1}: cite them; here they become simplicial structure and dependence
  measured from data).
* `def:star:system`: the DL-StarSystem of order $n$ as graph data: complete bidirected graph on the
  data-nodes, node datasets (intralinks) and edge relations (interlinks) learned from data; Figure
  1 reproduced in TikZ ($K_5$ with nodes $D_1,\dots,D_5$). `prop:star:paths` (RESTATE, do not
  re-prove: the number of directed simple paths from $u$ to $v$ in the complete digraph is
  $\sum_{j=0}^{n-2}\frac{(n-2)!}{(n-2-j)!}=\lfloor e(n-2)!\rfloor$ for $n\ge3$ ($1$ for $n=2$), as
  in `\cite[Proposition~6.15(b)]{FF1}` and `\cite[Proposition~6.7(a)]{FF2}`; check small cases
  ($1,2,5,16,65$ for $n=2,\dots,6$); the data-science consequence — exhaustive inquiry is
  super-exponential, so inquiry must be learned or sampled — is the held-out selection of inquiry
  paths `\cite[Theorem~6.34, Corollary~6.35]{FF1}`: cite it; the new content of this section is
  learned inquiry by message passing and the causal path decomposition below).
* Spectral graph theory for data: Laplacian facts (PROVE $x^\top Lx=\sum_{uv\in E}w_{uv}(x_u-x_v)^2$,
  positive semidefiniteness, multiplicity of $0$ = number of connected components); Cheeger
  inequality (CITE Chung1997); spectral clustering (CITE ShiMalik2000, NgJordanWeiss2001,
  vonLuxburg2007) and its consistency (CITE vonLuxburgBelkinBousquet2008); Davis–Kahan (CITE
  DavisKahan1970, YuWangSamworth2015; state the version used).
* `thm:star:pagerank` (PROVE: for damping $\alpha\in(0,1)$, a row-stochastic $P$ (rows of dangling
  nodes replaced, e.g. by the teleportation law $q$) and $\pi_0$ a probability vector, the Google matrix
  $P_\alpha=\alpha P+(1-\alpha)\mathbf 1q$ (notation of SPEC §2 and of the final s06; $q\in\Delta(V)$ a row vector) has a unique stationary
  distribution and power iteration converges geometrically, $\norm{\pi_t-\pi}_1\le\alpha^t\norm{\pi_0-\pi}_1$;
  CITE BrinPage1998, LangvilleMeyer2006); random-walk embeddings as matrix factorization (CITE
  Perozzi2014, GroverLeskovec2016, Qiu2018).
* **Ranking from pairwise data**: HodgeRank `thm:star:hodge` (the least-squares potential $\hat\phi=L^+B^\top Y$ on a connected
  comparison graph is \cite[Proposition~6.32(a),(e)]{FF2} and the decomposition on $K_n$, without
  harmonic part, is \cite[Theorem~6.31]{FF2} and \cite[Theorem~6.45]{FF1}: restate, do not re-prove;
  PROVE the general-graph statement: for the clique complex of a connected comparison graph,
  $\R^E=\operatorname{im}B\oplus\operatorname{im}B_2\oplus\ker L_1$ orthogonally ($B_2$ the edge–triangle
  incidence matrix), the least-squares residual $Y-B\hat\phi$ is the sum of its curl part in
  $\operatorname{im}B_2$ and its harmonic part in $\ker L_1$, and the harmonic part vanishes for all $Y$ iff
  every cycle (element of $\ker B^\top$) is a real linear combination of triangle boundaries, i.e. iff
  the first Betti number of the clique complex is $0$; the $4$-cycle has a one-dimensional harmonic
  space; CITE Jiang2011, Lim2020;
  [FF2] (\cite[Theorem~6.31, Proposition~6.32]{FF2}) and [FF1] (\cite[Theorem~6.45,
  Proposition~6.47]{FF1}, for Hilbert-valued interlinks) prove the decomposition and the
  least-squares potentials on $K_n$, including $\Var(\hat\phi_u-\hat\phi_v)=2\sigma^2/n$ — cite them
  and prove only the general-graph statements); `prop:star:resistance` (RESTATE, do not re-prove — it is
  \cite[Proposition~6.32(e)]{FF2}: under the model $Y_{uv}=\phi_v-\phi_u+\varepsilon_{uv}$ with i.i.d. noise
  of variance $\sigma^2$, one observation per edge, $\Var(\hat\phi_u-\hat\phi_v)=\sigma^2R_{\mathrm{eff}}(u,v)$,
  which equals $2\sigma^2/n$ on $K_n$ and the graph distance on a tree; PROVE instead the design
  consequence (A-optimal choice of the pairs to compare, cf. Section `sec:lenses`):
  $\sum_{u<v}R_{\mathrm{eff}}(u,v)=n\tr L^+\ge n(n-1)^2/(2m)$ for every connected comparison graph of
  total edge weight $m$, with equality iff all nonzero Laplacian eigenvalues coincide, i.e. for the
  complete graph with equal weights $m/\binom n2$); Bradley–Terry–Luce model, existence and
  uniqueness of the MLE (up to the scale normalization) iff the win digraph — an arc $i\to j$
  whenever $i$ beat $j$ at least once — is strongly connected (Ford's condition) (CITE Zermelo1929, Ford1957,
  Hunter2004); spectral ranking and topology-dependent minimax rates (CITE NegahbanOhShah2017,
  Shah2016).
* **Synchronization** (synchronization in index; clock offsets from pairwise lags):
  `thm:star:sync` (restate, do not re-prove: spectral synchronization with Davis–Kahan constants and
  its consistency as $n\to\infty$ are `\cite[Theorem~6.40, Lemma~6.41, Corollary~6.42]{FF1}` for
  $O(d)$; in the phase case $z_u=e^{i\theta_u}$, observed as $zz^*+W$ with Hermitian noise $W$, the
  same argument over $\C$ (eigengap $n$) gives
  $\min_{|c|=1}\norm{\hat v-cz/\sqrt n}_2\le\sqrt2\sin\vartheta\le2\sqrt2\norm W_{\mathrm{op}}/n$
  for the unit top eigenvector $\hat v$ of $zz^*+W$, $\vartheta$ its angle with $z$ (Davis–Kahan in
  the form of YuWangSamworth2015); CITE Singer2011, BandeiraSingerSpielman2013; [FP] p. 2 "X-ray
  pulsar capture": timing-based navigation as clock synchronization, with the information bound of
  `\cite[Proposition~3.52]{FF2}`); PROVE instead the reduction for synchronization in index: lags
  known only modulo a period $T$, $Y_{uv}\equiv t_v-t_u+\varepsilon_{uv}\pmod T$ with
  $Y_{vu}=-Y_{uv}$, give $H_{vu}=e^{2\pi iY_{uv}/T}=z_v\bar z_ue^{2\pi i\varepsilon_{uv}/T}$
  ($H_{vv}=1$) with $z_v=e^{2\pi it_v/T}$, and for independent symmetric $\varepsilon_{uv}$, $u<v$,
  with $\varphi=\E\cos(2\pi\varepsilon_{uv}/T)>0$ one has $\E H=\varphi zz^*+(1-\varphi)I$, so the
  top eigenvector of $H$ is that of $\varphi zz^*+(H-\E H)$, whose noise has independent bounded
  entries, and the phase error is $O(\sqrt{\log n/n}/\varphi)$ w.h.p. by matrix Bernstein (CITE
  Tropp2015; derive the constants); offset estimation from pairwise lag measurements on a graph is
  least squares on the graph, with variance governed by effective resistances
  (`prop:star:resistance`).
* **Communities** (clusters of data-nodes): stochastic block model (CITE HollandLaskeyLeinhardt1983);
  `thm:star:sbm` (CITE AbbeBandeiraHall2016 for exact recovery with $p=a\log n/n$, $q=b\log n/n$:
  solvable if $(\sqrt a-\sqrt b)^2>2$ and not if $<2$; CITE MosselNeemanSly2015,
  MosselNeemanSly2018, Massoulie2014 for weak recovery with $p=a/n$, $q=b/n$ iff $(a-b)^2>2(a+b)$;
  survey Abbe2018); consistency of spectral clustering in the SBM (CITE LeiRinaldo2015); PROVE that,
  for two blocks $C_1,C_2$ and $p>q>0$, the edge-probability matrix $\mathbf P=\E A+pI$ ($\E A=\mathbf P-pI$ itself has zero diagonal and eigenvalues
  $\lambda_1-p>\lambda_2-p>-p$, the last with multiplicity $n-2$, so its rank is $n$ or $n-1$,
  generically $n$, and not $2$ when $n\ge3$) has rank $2$ with eigenvectors for its two nonzero
  eigenvalues that are constant on each block, the second one taking values of opposite signs on
  $C_1$ and $C_2$; for balanced blocks they are $\mathbf 1$ and $\ind_{C_1}-\ind_{C_2}$ with eigenvalues
  $\frac n2(p+q)$ and $\frac n2(p-q)$; $\E A$ has the same eigenvectors (eigenvalues shifted by $-p$), so
  the signs of the eigenvector of its second largest eigenvalue $\lambda_2-p$ recover the
  communities (it need not be the second largest in absolute value: for $n=4$, $p=\frac12$,
  $q=\frac14$ the eigenvalues of $\E A$ are $1,0,-\frac12,-\frac12$). State the thresholds above for two
  communities of size $n/2$.
* **Graph neural networks** (learning links and links of links): message passing (CITE
  Gilmer2017, KipfWelling2017); PROVE permutation equivariance; `thm:star:wl` (PROVE: if the 1-WL
  colour refinement, initialized with the input node features and run jointly on the graphs
  concerned, assigns the same colour to two nodes after $t$ rounds then every $t$-layer
  message-passing network $h^{(\ell+1)}_v=\phi_\ell\big(h^{(\ell)}_v,\{\!\{h^{(\ell)}_u:u\in N(v)\}\!\}\big)$ with
  these input features assigns them the same embedding; CITE Xu2019gin, Morris2019 for the
  converse with injective aggregators); graph signal processing (CITE Shuman2013); transferability
  across graph sizes is in Section `sec:count`.
* Higher-order structure ("links of links", "Scale One"): simplicial complexes and Hodge Laplacians
  $L_1=B_1^\top B_1+B_2B_2^\top$ (PROVE $B_1B_2=0$, the discrete form of $\dd\circ\dd=0$ and of
  [FP]'s "Algebra of differentials d", and the discrete Green identity: for coherently oriented
  triangles of a triangulated disc, the sum of the curl $B_2^\top f$ over the triangles equals the
  circulation of the edge flow $f$ along the boundary cycle; then PROVE: $\ker L_1$ is orthogonal to gradients and curl-adjoints and
  $\dim\ker L_1$ equals the first Betti number over $\R$ of the complex; CITE Lim2020,
  SchaubBensonHornLippnerJadbabaie2020, BarbarossaSardellitti2020); graph matching between
  environments ("links between environments") via Gromov–Wasserstein (CITE Memoli2011).
* **Causal structure on the star** ("Inquiry towards D5 ... try D1 → D5, D1 → D2 → D5"):
  structural causal models on DAGs (CITE Pearl2009, PetersJanzingScholkopf2017); linear SEMs
  $X=BX+\varepsilon$ with $B$ supported on a DAG; `thm:star:pathtracing` (PROVE Wright's path rules — the tracing rule
  proper expresses covariances, $\Sigma=(I-B)^{-1}\Omega(I-B)^{-\top}$ with diagonal $\Omega=\Cov(\varepsilon)$, as
  sums over treks; the form used here is the path decomposition of total effects, with the total
  effect defined as $\partial\E[X_v\mid\doop(X_u=x)]/\partial x=[(I-B)^{-1}]_{vu}$: the total causal effect of $X_u$ on $X_v$ equals the sum over directed paths $u\to\dots\to v$
  of the products of edge coefficients, because $(I-B)^{-1}=\sum_{k<n}B^k$ for nilpotent $B$; CITE
  Wright1921, Wright1934) — so [FP]'s inquiry paths D1 → D5 and D1 → D2 → D5 are exactly the terms
  of the path decomposition of the effect of $D_1$ on $D_5$; `prop:star:backdoor` (PROVE the
  back-door adjustment formula $\Prob(Y=y\mid\doop(X=x))=\sum_z\Prob(Y=y\mid X=x,Z=z)\Prob(Z=z)$ for a
  single observed confounder $Z$ with discrete variables, in the SCM with arcs $Z\to X$, $Z\to Y$,
  $X\to Y$ and independent exogenous noises, under positivity $\Prob(X=x,Z=z)>0$ whenever
  $\Prob(Z=z)>0$; CITE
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
  Exascale", "Every technological vehicle ... can function as an observer"); p. 14 "Learners over virtual space,
  including IoT Networks", p. 20 "There, however, is no bound to the extent of data-collection, and so
  is the extent of scale boundless" (regimes (R4)–(R5)); the user's requirement of variation over the
  count of data-nodes (state it). The stochastic side (random sums,
  Lundberg, point processes, de Finetti, panels, APT) is in [FF2]: cite by number.
* **Distributed estimation**: one-shot averaging of local estimators (PROVE: the average of $n$
  local OLS estimators is unbiased with covariance $\frac{\sigma^2}{n^2}\sum_v\E[(X_v^\top X_v)^{-1}]$ when the nodes are
  independent, $y_v=X_v\beta+\varepsilon_v$, $\E[\varepsilon_v\mid X_v]=0$, $\Cov(\varepsilon_v\mid X_v)=\sigma^2I_{N_v}$, and $X_v^\top X_v$ is
  a.s. invertible with $\E(X_v^\top X_v)^{-1}$ finite (Gaussian rows: $N_v\ge d+2$; for $d\ge N_v$ local OLS is
  undefined, see `sec:highdim`); PROVE that this covariance dominates the pooled OLS covariance
  $\sigma^2\E[(\sum_vX_v^\top X_v)^{-1}]$ in the Loewner order, pathwise in the designs, by the identity
  $\frac1{n^2}\sum_vA_v^{-1}-(\sum_vA_v)^{-1}=\frac1{n^2}\sum_v\bar A^{-1}(A_v-\bar A)A_v^{-1}(A_v-\bar A)\bar A^{-1}\succeq0$ ($A_v=X_v^\top X_v$,
  $\bar A=\frac1n\sum_vA_v$), with equality iff all $A_v$ coincide; for Gaussian rows with covariance $\Sigma$
  and $N_v=m$ the two covariances are $\frac{\sigma^2\Sigma^{-1}}{n(m-d-1)}$ and $\frac{\sigma^2\Sigma^{-1}}{nm-d-1}$
  (`\cite[Lemma~8.15]{FF2}`); PROVE with an explicit example that averaging does not remove the bias of
  order $1/N_v$ of nonlinear local estimators (the average keeps bias of order $1/N_v$, the pooled
  estimator has bias of order $1/\sum_vN_v$)); CITE ZhangDuchiWainwright2013,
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
  finite-sample replacement breakdown point of the median of $n$ values is $\lfloor(n+1)/2\rfloor/n$, which tends to
  $1/2$ (PROVE); geometric median (CITE Minsker2015); Byzantine-
  robust gradient aggregation (CITE Blanchard2017, ChenSuXu2017, Yin2018byz).
* **Many annotators / observers** `thm:count:majority` (PROVE: majority vote of $n$ independent
  observers each correct with probability $p>1/2$ errs with probability $\le e^{-2n(p-1/2)^2}$, and
  the weighted vote with weights $\log(p_v/(1-p_v))$ is the Bayes (MAP) rule for a binary label with uniform
  prior when the votes are conditionally independent given the label with class-independent accuracies
  $p_v\in(0,1)$, ties broken arbitrarily — for a prior $\pi$ the Bayes rule is
  $\sign(\log\frac{\pi}{1-\pi}+\sum_vV_v\log\frac{p_v}{1-p_v})$, and without the intercept the weighted vote is not Bayes
  (one observer with $p=0.6$ and $\pi=0.9$); the Hoeffding step is that of `\cite[Lemma~12.44]{FF2}`, cite it);
  Dawid–Skene (CITE DawidSkene1979, ZhangChenZhouJordan2016).
* **Multi-task and meta-learning** (nodes = tasks): learning-to-learn bounds with $n$ tasks and $N$
  samples per task (CITE Baxter2000, MaurerPontilRomeraParedes2016; state the form $O(1/\sqrt n+1/\sqrt N)$
  only as in the sources), MAML (CITE Finn2017); empirical-Bayes shrinkage across nodes (restate
  with numbered citations, do not re-prove: the Bayes risk of the posterior-mean (linear shrinkage)
  rule in the Gaussian hierarchical model, its James–Stein plug-in and shrinkage across nodes are
  `\cite[Theorem~8.23, Propositions~8.24 and~8.25]{FF2}`, partial pooling (random effects, BLUP) is
  `\cite[Proposition~7.41]{FF2}`; CITE Robbins1956, Efron2010).
* **Inputs with a variable number of nodes**: `thm:count:deepsets` (restate, with numbered citations
  and without re-proof, `\cite[Definition~7.4, Theorems~7.5--7.6 and Proposition~7.7]{FF1}`: over a
  countable universe the prime encoding $\varphi(x)=\log p_{c(x)}$ ($c$ injective into
  $\{1,2,\dots\}$, $p_k$ the $k$-th prime) gives one sum-decomposition $\rho(\sum_i\varphi(x_i))$
  valid for all finite multisets and all node counts $n$ simultaneously (the fixed-base encodings of
  Zaheer2017 are injective only on sets, or on multisets of multiplicity below the base), power sums
  give continuous decompositions for counts $\le n_{\max}$, and continuity forces latent dimension
  $\ge nd$; CITE Zaheer2017, Wagstaff2019 for the limitations of continuous sum-decompositions
  (state them exactly as in the source), Maron2019invariant); PROVE the transfer across node counts:
  each symmetric function $f_n$ of $n$ points is a function of the empirical measure, and a family
  $(f_n)_{n\ge1}$ satisfies $f_n(x_1,\dots,x_n)=F(\frac1n\sum_i\delta_{x_i})$ for one $F$ on
  finitely supported probability measures iff it is replication-invariant ($f_{rn}$ at the $r$-fold
  repetition of $(x_1,\dots,x_n)$ equals $f_n(x_1,\dots,x_n)$), whereas continuity of the $f_n$ does
  not link different $n$ (e.g. $f_n=\sum_ix_i$); if moreover $F$ is uniformly continuous (e.g.
  $L$-Lipschitz) for $\Wass_1$ on the empirical measures of a compact $K\subset\R^d$, it extends
  uniquely to a continuous function on $\Pc(K)$ (R5): mean pooling $\rho(\int\varphi\,\dd\mu)$ with
  continuous $\varphi,\rho$ is of this kind, sum pooling is not even a function of the empirical
  measure — this is the extension statement cited in Section `sec:obscnn`; for i.i.d. node data with
  law $P$, $F(P_n)\to F(P)$ almost surely (Varadarajan's theorem, `\cite[Theorem~7.10]{FF1}`) and,
  for $L$-Lipschitz $F$, $\E|F(P_n)-F(P)|\le L\,\E\Wass_1(P_n,P)=O(n^{-1/d})$ for $d\ge3$ (CITE
  FournierGuillin2015); PROVE also the learning-theoretic complement: for mean-pooled models
  $X\mapsto w^\top|X|^{-1}\sum_{x\in X}\varphi(x)$ with a fixed $\varphi$,
  $\sup_x\norm{\varphi(x)}\le B$, and $\norm w\le W$, the empirical Rademacher complexity over $N$
  sets is at most $WB/\sqrt N$ whatever the set sizes, whereas the same bound for sum pooling scales
  with the largest set size; mean-field limits of wide networks concern the number of neurons, not
  of data-nodes, and are treated in Section
  `sec:config`; GNNs on graphs sampled from a graphon and transferability across $n$ (CITE
  RuizChamonRibeiro2020, Keriven2020; graphons are in [FF2], cite by number).
* **Sampling nodes from a population** (when $n$ is huge): `thm:count:ht` (PROVE unbiasedness and
  the variance formula of the Horvitz–Thompson estimator; CITE HorvitzThompson1952, Cochran1977,
  SarndalSwenssonWretman1992); stratification (PROVE: for a population of $n$ nodes in strata of sizes $n_h$, $W_h=n_h/n$, stratum
  means $\mu_h$ and variances $\sigma_h^2$ (divisor $n_h$), sampling with replacement within strata and proportional
  allocation $m_h=mW_h\in\N$ give $\Var(\bar y_{\mathrm{st}})=\frac1m\sum_hW_h\sigma_h^2=\frac{\sigma^2}m-\frac1m\sum_hW_h(\mu_h-\mu)^2\le\frac{\sigma^2}m$
  (law of total variance); for sampling without replacement the exact comparison is
  $V_{\mathrm{SRS}}-V_{\mathrm{prop}}=\frac{1-f}{m(n-1)}\bigl[\sum_hn_h(\bar Y_h-\bar Y)^2-\frac1n\sum_h(n-n_h)S_h^2\bigr]$ ($f=m/n$, $S_h^2$ with
  divisor $n_h-1$), which can be negative: PROVE it and give the example of two strata $\{0,2\}$,
  $\{0,2\}$ and $m=2$, where $V_{\mathrm{prop}}=\frac12>\frac13=V_{\mathrm{SRS}}$; CITE Cochran1977).
* **Streams of nodes** (R4 and unknown $n$): `prop:count:reservoir` (PROVE that reservoir sampling
  keeps a uniform sample of size $k$; CITE Vitter1985); Misra–Gries heavy hitters (PROVE
  $f_x-N/(k+1)\le\hat f_x\le f_x$ for the version with $k$ counters (when all $k$ are occupied, decrement all of them and
  discard the arriving item); CITE MisraGries1982); count-min sketch (PROVE the
  $(\varepsilon,\delta)$ guarantee with width $\lceil e/\varepsilon\rceil$ and depth
  $\lceil\log(1/\delta)\rceil$ (natural logarithm) under pairwise independent hash functions drawn independently for the
  rows, for streams of nonnegative updates; CITE CormodeMuthukrishnan2005);
  **counting the nodes**: `prop:count:kmv` (PROVE: with independent uniform hash values of the $n$
  distinct nodes, $(k-1)/U_{(k)}$ is unbiased for $n$ (for $n\ge k\ge2$) and has variance $n(n-k+1)/(k-2)$ for $n\ge k\ge3$ (if $n<k$ the
  sketch stores all $n$ hash values and returns $n$);
  CITE BarYossef2002, Beyer2007kmv; HyperLogLog CITE FlajoletMartin1985, Flajolet2007;
  CITE Muthukrishnan2005).
* **Missing nodes and missing data**: MCAR/MAR/MNAR (CITE Rubin1976, LittleRubin2019);
  `thm:count:mar` (PROVE the factorization of the likelihood and the ignorability of the missingness
  mechanism under MAR and distinct parameters; derive unbiasedness of inverse-probability weighting
  under MAR with known response probabilities from `lem:lenses:iw` (do not re-prove the change of
  measure); show by an explicit example that complete-case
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
  (1+2/\varepsilon)^d$ (restate `\cite[Proposition~9.5]{FF1}`, proved there with the lower bound $\varepsilon^{-d}$; do not
  re-prove; Stone's theorem is `\cite[Theorem~8.39]{FF1}`); minimax rate $N^{-2\beta/(2\beta+d)}$ for $\beta$-Hölder regression (CITE
  Stone1982, Tsybakov2009, GyorfiKohlerKrzyzakWalk2002); `thm:highdim:concentration` (PROVE: for
  i.i.d. points whose coordinates are i.i.d. copies of a real $X_1$ with $0<\Var X_1<\infty$ (a
  point of $\R^d$ being the first $d$ coordinates of an infinite sequence),
  $\norm{X-X'}^2/d\to2\Var(X_1)$ almost surely by the strong law, and, if $\E X_1^4<\infty$,
  $\E(\norm{X-X'}^2/d-2\Var X_1)^2=\Var((X_1-X_1')^2)/d$; hence the ratio of the largest to the
  smallest distance among a fixed number of points tends to 1 a.s.; CITE Beyer1999, Aggarwal2001);
  nearest-neighbour methods (CITE CoverHart1967) and adaptivity to intrinsic dimension (CITE
  Kpotufe2011); the empty-space lemma and nearest-neighbour coverage at the intrinsic dimension
  (`\cite[Lemma~8.38, Proposition~8.40]{FF1}`), Gaussian norm and distance concentration
  (`\cite[Lemma~8.3]{FF2}`, `\cite[Corollary~8.5]{FF1}`) and Stone's rate above
  (`\cite[Theorem~8.51]{FF2}`, `\cite[Theorem~8.39]{FF1}`) are restated with citation, not
  re-proved; the non-Gaussian almost-sure statement above is the new result.
* **Random projections** `thm:highdim:jl` (restate, do not re-prove, the Gaussian
  Johnson–Lindenstrauss lemma on any Hilbert space with the Dasgupta–Gupta constant
  $c_\varepsilon=\frac{\varepsilon^2}2-\frac{\varepsilon^3}3$, `\cite[Theorem~8.8]{FF1}`, and its
  count-versus-dimension corollary `\cite[Corollary~8.9]{FF1}` (regimes R1–R2 and R4, necessity of
  $\log n$, impossibility for $n=\infty$ in R5); in particular, for $n\ge2$ points,
  $k\ge6c_\varepsilon^{-1}\log n$ (e.g. $k\ge36\varepsilon^{-2}\log n$, $\varepsilon\in(0,1)$)
  preserves all pairwise squared distances within $1\pm\varepsilon$ with probability $\ge1-1/n$ (the
  case $\delta=1/n$ of `\cite[Theorem~8.8(c)]{FF1}`); PROVE the data-science corollaries, as parts
  of `thm:highdim:jl` that Section `sec:plan` can cite: (a) applied to
  $\{0,\pm u_1/\norm{u_1},\dots,\pm u_n/\norm{u_n}\}$ (with $\log(2n+1)$ in place of $\log n$), the
  map preserves inner products of unit vectors up to an additive $\varepsilon$ and cosine
  similarities up to an additive $2\varepsilon/(1-\varepsilon)$ (no multiplicative guarantee is
  possible: orthogonal vectors acquire cosines of order $k^{-1/2}$); (b) if the query is one of the
  projected points, its nearest neighbour computed after projection is a
  $\sqrt{(1+\varepsilon)/(1-\varepsilon)}$-approximate nearest neighbour; and PROVE (c) the
  database-friendly version (CITE Achlioptas2003, stated and with constants as in the source): with
  i.i.d. Rademacher entries and $k\ge(4+2\beta)\log n/(\varepsilon^2/2-\varepsilon^3/3)$, all
  pairwise squared distances among $n$ points are preserved within factors $1\pm\varepsilon$ with
  probability $\ge1-n^{-\beta}$, via the moment comparison $\E(\sum_ia_i\epsilon_i)^{2q}\le
  \E(\sum_ia_ig_i)^{2q}$ for Rademacher $\epsilon_i$ and Gaussian $g_i$; CITE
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
  (CITE vandeGeer2014, JavanmardMontanari2014); phase transitions of convex recovery are owned by
  Section `sec:lenses` (point to it).
* **PCA in high dimension**: spiked covariance model; `thm:highdim:bbp` (restate
  `\cite[Theorem~8.10]{FF2}` (one spike) and `\cite[Theorem~8.19]{FF1}` ($r$ spikes) with their
  hypotheses — Gaussian data and $\gamma\in(0,1)$ — without re-proof, and extend the same limits to
  $\gamma\in[1,\infty)$, i.e. $d\ge N$ (regime D2), citing BenaychGeorgesNadakuditi2011 for that
  range (verify in the source; Paul2007 assumes $\gamma<1$); add the data-science reading: PCA
  detects the spike iff $\theta>\sqrt\gamma$, i.e. iff $N>d/\theta^2$, the feature-identifiability
  threshold of `\cite[Proposition~8.21]{FF1}`; CITE BBP2005, Paul2007, Johnstone2001,
  BenaychGeorgesNadakuditi2011: in the convention $\Sigma=I_d+\theta vv^\top$, $\norm v=1$,
  $d/N\to\gamma\in(0,\infty)$, the top sample eigenvalue converges to $(1+\theta)(1+\gamma/\theta)$
  if $\theta>\sqrt\gamma$ and to the bulk edge $(1+\sqrt\gamma)^2$ if $\theta\le\sqrt\gamma$, and
  $|\langle\hat v,v\rangle|^2\to\frac{1-\gamma/\theta^2}{1+\gamma/\theta}$ above the threshold, $0$
  below; e.g. $\gamma=2$, $\theta=3$ gives the limits $20/3$ and $7/15$; verify the formulas in the
  sources and with a simulation); sparse PCA and its computational barrier (CITE JohnstoneLu2009,
  AminiWainwright2009, BerthetRigollet2013; planted clique is in [FF2]); POD/PCA optimality
  `thm:highdim:pod` (the $L^2(P)$ form — for centred square-integrable data a top-$r$ principal
  subspace minimizes the mean squared projection error among all $r$-dimensional subspaces, with
  value $\sum_{j>r}\lambda_j$ — is the Karhunen–Loève truncation `\cite[Theorem~8.12(c)]{FF1}`:
  restate it, do not re-prove; PROVE the matrix form it does not contain, the Eckart–Young–Schmidt
  theorem (a truncated SVD is a best rank-$r$ approximation in Frobenius norm, with error
  $(\sum_{j>r}\sigma_j^2)^{1/2}$), and deduce the empirical (snapshot) form; CITE EckartYoung1936;
  registry label, applied in Sections `sec:obscnn`, `sec:dynamics` and `sec:millennium`).
* **Low-rank matrix completion** (recommender data, node × feature matrices; [FP] p. 16 "Having
  access to all that surely knows currently, infer the rest as good as possible"):
  `thm:highdim:completion` (CITE CandesRecht2009, CandesTao2010, Recht2011, Gross2011: nuclear-norm
  minimization recovers an incoherent rank-$r$ $d_1\times d_2$ matrix from
  $O(\mu r(d_1+d_2)\log^2(d_1+d_2))$ uniformly sampled entries w.h.p., where $\mu$ stands for Recht's
  $\max\{\mu_0,\mu_1^2\}$ (coherence $\mu_0$ and joint incoherence $\mu_1$); state the sample bound exactly
  as in Recht2011); PROVE the necessity of incoherence and of $\Omega(r(d_1+d_2))$ observations
  (degrees of freedom of rank-$r$ matrices: PROVE $r(d_1+d_2-r)$); noisy completion (CITE
  KoltchinskiiLouniciTsybakov2011); nuclear norm as convex envelope of rank (CITE
  RechtFazelParrilo2010); recommender systems (CITE KorenBellVolinsky2009).
* **Kernel methods**: RKHS (Moore–Aronszajn, CITE Aronszajn1950; `\cite[Theorem~8.48]{FF1}`);
  `thm:highdim:representer` (restate `\cite[Theorem~8.49]{FF1}`, the representer theorem for
  strictly increasing regularizers, with existence (loss term continuous and bounded below) and
  uniqueness (convex loss) when the penalty is $\lambda\norm f_{\Hc_k}^2$, without re-proof; CITE
  KimeldorfWahba1971, ScholkopfHerbrichSmola2001); kernel ridge regression closed form
  `prop:highdim:krr` (registry label, used in Sections `sec:continuum` and `sec:config`; PROVE, with
  the normalization stated: for $\lambda>0$ the unique minimizer of
  $\sum_i(y_i-f(x_i))^2+\lambda\norm f_{\Hc_k}^2$ is $\hat f=\sum_i\alpha_ik(\cdot,x_i)$ with
  $\alpha=(K+\lambda I_N)^{-1}y$, and that of the normalized objective
  $\frac1N\sum_i(y_i-f(x_i))^2+\lambda\norm f_{\Hc_k}^2$ has $\alpha=(K+N\lambda I_N)^{-1}y$; the
  normalized case is also derived after `\cite[Theorem~8.49]{FF1}`); Mercer (CITE Mercer1909,
  SteinwartChristmann2008); optimal rates (CITE CaponnettoDeVito2007); `thm:highdim:rff` (PROVE:
  random Fourier features $z(x)=\sqrt{2/D}\,(\cos(w_j^\top x+b_j))_{j\le D}$, $w_j\iidsim\Lambda$, $b_j\iidsim\Unif[0,2\pi]$, are
  unbiased for continuous shift-invariant kernels normalized by $k(x,x)=1$ ($\Lambda$ the spectral probability
  measure of Bochner's theorem; rescale otherwise) and satisfy the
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
  PROVE, as a corollary of `thm:highdim:minnorm` (isotropic Gaussian design $x\sim\Nor(0,I_d)$,
  noise independent of $x$, centred, of variance $\sigma^2$), that fixing $k$ known coefficients
  lowers $\E\norm{\hat\beta-\beta}^2$ from $\sigma^2d/(N-d-1)$ ($N>d+1$) to
  $\sigma^2(d-k)/(N-d+k-1)$ ($N>d-k+1$), exactly, and that fixing them at values wrong by
  $\Delta\in\R^k$ gives $\norm\Delta^2+(\sigma^2+\norm\Delta^2)(d-k)/(N-d+k-1)$ (isotropy is
  needed: for a general design covariance both formulas change); this is the random-design
  counterpart of the fixed-design results of [FF1]/[FF2] — the notion is
  `\cite[Definition~8.29]{FF1}`, `\cite[Definition~8.35]{FF2}` (cite them in
  `def:highdim:domainconst`), and the fixed-design value of a known constant, the price of a wrong
  constant and the exact $F$-test of a domain constant are
  `\cite[Proposition~8.32, Theorem~8.36]{FF1}` and `\cite[Proposition~8.37, Theorem~8.40]{FF2}`
  (restate, do not re-prove); invariance under a finite group
  $G$ acting on inputs: averaging a predictor over $G$ never increases its squared-loss risk when
  the regression function is $G$-invariant and the law of the input is $G$-invariant ($gX\overset{d}{=}X$ for all
  $g\in G$; without the second hypothesis the claim is false: $G=\{\pm1\}$ acting on $\R$ by sign,
  $X\sim\Unif[0,1]$, target $0$, $f=100\cdot\ind_{(-\infty,0)}$ has excess risk $0$ and its $G$-average has excess
  risk $2500$) (PROVE via Jensen; CITE Elesedy2021, BiettiVenturiBruna2021); Hubble-law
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
  dicrete realm" (sic), "apply portal for transition from discrete realm to continuum", "infinitely
  progressive in level of detail", "formulation traversal Mandelbrot set, Analysis on Manifolds:
  Greene's Theorem. Algebra of differentials d", "Assume first observal with infinite capacity and
  deduce therefrom", "Restrictive parametrics in e.g., Extent of scope, Definition of Data-capture,
  (point-wise, or, e.g., Manifold-encoding)" (all p. 17), "Information density Df is without bound", "Mathematics of the continuum", the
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
* The ε-δ definition and learnability: moduli of continuity (the equivalent forms of the ε-δ
  definition are `\cite[Proposition~9.11]{FF1}`: cite); PROVE that a function known on an
  $\varepsilon$-net is determined up to $\omega(\varepsilon)$ by nearest-neighbour interpolation
  (the random-sample version at the intrinsic dimension is `\cite[Proposition~8.40]{FF1}`: cite);
  the metric entropy in the sup norm of
  $\mathcal L_d=\{f\colon[0,1]^d\to\R:\ |f(x)-f(y)|\le\norm{x-y}_\infty,\ \norm f_\infty\le1\}$ is
  of order $\varepsilon^{-d}$ for $\varepsilon\in(0,1)$ (a uniform bound such as
  $\norm f_\infty\le1$ or $f(0)=0$ is necessary: the class of all $1$-Lipschitz functions contains
  the constants and is not totally bounded); the case $d=1$ with explicit constants is
  `\cite[Proposition~9.6]{FF1}` and the general theorem `\cite[Theorem~9.7]{FF1}` (CITE
  KolmogorovTikhomirov1959); PROVE the upper bound for general $d$ on the covering numbers of
  $\mathcal L_d$, $\log\mathcal N(\varepsilon)\le(\lceil2/\varepsilon\rceil+1)^d\log3
  +\log(2\lceil2/\varepsilon\rceil+1)$, by quantizing the values on a grid of mesh $\varepsilon/2$
  along a spanning tree of the grid; consequences for sample
  complexity (the continuum of nodes costs $\varepsilon^{-d}$ samples).
* Sampling ("portal from continuum to discrete"): the Shannon sampling theorem for band-limited
  $L^2$ functions is `\cite[Theorem~9.21]{FF1}`, proved there together with aliasing (restate it
  with its hypotheses, do not re-prove; CITE Shannon1949 — in refs.bib "Communication in the
  presence of noise" — and Unser2000); super-resolution of sparse spikes (CITE
  CandesFernandezGranda2014, state the separation condition exactly as in the source); Monte Carlo
  versus quasi-Monte Carlo quadrature (Koksma–Hlawka, CITE Niederreiter1992; the dimension-free
  $1/\sqrt N$ Monte Carlo rate and the $\varepsilon^{-d}$ lower bound for deterministic rules on
  $1$-Lipschitz integrands, the curse of dimensionality, are `\cite[Theorem~9.58]{FF2}`: restate,
  do not re-prove).
* **Data capture and the converse portal** (p. 17): (a) the portal from the discrete realm to the
  continuum as reconstruction — for the kernel interpolant $s_{f,X}$ of $f\in\Hc_k$ on a finite set
  $X$ with invertible kernel matrix $K$, PROVE $|f(x)-s_{f,X}(x)|\le P_X(x)\norm f_{\Hc_k}$ with the
  power function $P_X(x)^2=k(x,x)-k_X(x)^\top K^{-1}k_X(x)$, with equality for some $f\ne0$, so that
  $P_X(x)^2$, the noise-free posterior variance of `thm:continuum:gp`, is the worst-case squared
  error over the unit ball of $\Hc_k$; (b) "Definition of Data-capture, (point-wise, or, e.g.,
  Manifold-encoding)" as standard versus linear information — for the unit ball of a Hilbert space
  compactly embedded in $L^2$ with singular values $\sigma_1\ge\sigma_2\ge\dots$, PROVE that the
  minimal worst-case $L^2$ error of reconstructions from $n$ continuous linear functionals is
  $\sigma_{n+1}$, so point evaluations, which on a reproducing-kernel Hilbert space are particular
  continuous linear functionals, cannot do better (CITE Novak1988deterministic for the framework,
  without a theorem number); (c) "infinitely progressive in level of detail" as multiresolution:
  restate `\cite[Definition~9.22, Proposition~9.23]{FF1}` and use it for coarse-to-fine estimation
  from samples; (d) "formulation traversal Mandelbrot set" as data: the traversal sets
  $\mathbf M_K$ decrease to the Mandelbrot set $\mathbf M$ by the escape lemma
  `\cite[Lemma~9.50]{FF1}` (with `\cite[Definition~9.49, Theorem~9.51]{FF1}`), and the Monte Carlo
  estimator of $\mathrm{area}(\mathbf M_K)$ from uniform points of the disc $\{|c|\le2\}$, with a
  Hoeffding bound and no rate in $K$, is discussed after `\cite[Theorem~9.51]{FF1}`: cite, do not
  re-prove; PROVE only the data-science reading — for $N$ uniform points of a set
  $Q\supseteq\{|c|\le2\}$ of finite area, as an estimate of $\mathrm{area}(\mathbf M)$ the
  estimator has bias $\mathrm{area}(\mathbf M_K\setminus\mathbf M)\ge0$, decreasing to $0$ as
  $K\to\infty$ (assert no rate), and standard error at most $\mathrm{area}(Q)/(2\sqrt N)$, so its
  mean squared error is the squared bias plus at most $\mathrm{area}(Q)^2/(4N)$ and both $K$ and
  $N$ must grow (worked example with python3 for several $K$ and $N$); (e) "Assume first observal
  with infinite capacity": cite `\cite[Proposition~8.45]{FF1}` and `\cite[Corollary~9.40]{FF2}`.
* **Functional data analysis**: Karhunen–Loève expansion (CITE HsingEubank2015,
  RamsaySilverman2005); FPCA estimation (CITE HallHosseiniNasab2006, YaoMullerWang2005 for sparse
  designs); functional linear regression rates (CITE CaiHall2006, HallHorowitz2007); the $N^{-1/2}$
  Hilbert–Schmidt rate in $L^2(\Prob)$ of the empirical covariance operator of i.i.d. $\Hil$-valued
  data with $\E\norm X^4<\infty$ (known or estimated mean), the root-$N$ consistency of functional
  principal components and spectral cut-off regression are
  `\cite[Proposition~8.47, Corollary~8.49, Proposition~8.50]{FF2}` (the Gaussian operator-norm rate
  in terms of the effective rank is `\cite[Theorem~8.16]{FF1}`): restate, do not re-prove; PROVE
  instead (a) the excess reconstruction risk of empirical FPCA as a dimension reduction: for i.i.d.
  centred $X_1,\dots,X_N$ with covariance $C$ (eigenvalues $\lambda_j$) and the projection
  $\hat P_K$ onto the top-$K$ eigenspace of $\hat C$, an independent copy $X$ satisfies
  $0\le\E[\norm{X-\hat P_KX}^2\mid X_{1:N}]-\sum_{j>K}\lambda_j
  \le2\sqrt K\,\norm{\hat C-C}_{\mathrm{HS}}$ (Ky Fan's maximum principle, in the form
  `\cite[Theorem~8.12(c)]{FF1}`, for $C$ and $\hat C$), hence $O(\sqrt{K/N})$ in expectation;
  (b) the sparse-design fact behind YaoMullerWang2005: for centred curves observed at $m\ge2$ random
  points per curve (independent of the curves) with independent centred noise of variance
  $\sigma^2$, conditionally on the points the off-diagonal raw products $Y_{ij}Y_{il}$, $j\ne l$,
  are unbiased for $C(t_{ij},t_{il})$, whereas the diagonal ones are biased by $\sigma^2$.
* **Gaussian processes** `thm:continuum:gp` (restate the posterior mean and covariance formulas of
  GP regression with Gaussian noise from `\cite[Proposition~10.52]{FF2}`, proved there for finite
  index sets, sequential designs and $\sigma>0$ with the Gaussian conditioning lemma
  `\cite[Lemma~3.33]{FF2}`, which also gives the noise-free case $\sigma=0$ for invertible $K$,
  without re-proof; PROVE only the extension to an arbitrary index set, by applying it to the
  finite set of design and test points (finite-dimensional marginals)); posterior contraction rates
  (CITE vanderVaartvanZanten2008, vanderVaartvanZanten2011, GhosalVanDerVaart2017); kriging and the
  RKHS link (PROVE that the posterior mean is the kernel ridge regression estimator of
  `prop:highdim:krr`, with $\lambda=\sigma^2$ for the unnormalized objective
  $\sum_{i=1}^N(y_i-f(x_i))^2+\lambda\norm f_{\Hc_k}^2$, i.e. with $\lambda=\sigma^2/N$ for the
  normalized objective $\frac1N\sum_i(y_i-f(x_i))^2+\lambda\norm f_{\Hc_k}^2$ — use the
  normalization stated in `prop:highdim:krr`; and recall that for $\sigma=0$ and invertible $K$ the
  posterior variance at $x$ equals $\sup\{(f(x)-\hat f(x))^2:\norm f_{\Hc_k}\le1\}$, $\hat f$ the
  kernel interpolant of $f$, i.e. the worst-case error of kriging, proved in item (a) of the
  converse portal above).
* **Optimal transport between data distributions**: Kantorovich problem, $\Wass_p$ (CITE
  Villani2009, Santambrogio2015, PeyreCuturi2019); discrete OT as a linear program;
  `thm:continuum:sinkhorn` (PROVE: entropic OT has a unique solution of the form
  $\mathrm{diag}(u)\,K\,\mathrm{diag}(v)$ with the Gibbs kernel $K_{ij}=e^{-C_{ij}/\varepsilon}$ (entrywise exponential, not a matrix
  exponential; $C$ need not be square), and Sinkhorn's alternating scaling is the
  block-coordinate ascent of the dual; CITE Cuturi2013, Sinkhorn1967, FranklinLorenz1989 for
  convergence); `thm:continuum:wrate` (CITE FournierGuillin2015, WeedBach2019, Dudley1969:
  $\E\Wass_1(P_N,P)\asymp N^{-1/d}$ for $d\ge3$ under compact support and absolute continuity; the
  volume lower bound $\Wass_1(P_N,U)\ge c_dN^{-1/d}$, $c_d=\frac12(2\omega_d)^{-1/d}$ ($\omega_d$
  the volume of the unit ball), valid surely for every $N$-point measure and $U$ uniform on
  $[0,1]^d$, is `\cite[Proposition~7.11]{FF1}`: restate it, do not re-prove it; PROVE the sharper
  constant $\Wass_1(P_N,U)\ge\int\min_i\norm{x-X_i}\,U(\dd x)\ge\frac d{d+1}(\omega_dN)^{-1/d}$
  surely (layer-cake formula with $U(\min_i\norm{x-X_i}<r)\le N\omega_dr^d$), and the consequence
  for comparing two data-nodes, $|\Wass_1(P_N,Q_N)-\Wass_1(P,Q)|\le\Wass_1(P_N,P)+\Wass_1(Q_N,Q)$
  (triangle inequality)) — the curse of dimensionality of comparing data distributions;
  sliced Wasserstein (CITE Bonneel2015sliced).
* **Topological data analysis** ("Mathematics of the continuum" from samples): simplicial
  complexes, Čech and Vietoris–Rips complexes; `prop:continuum:ripcech` (PROVE
  $\check C_r\subseteq\mathrm{VR}_r\subseteq\check C_{2r}$ with the conventions $\check C_r(X)=\{\sigma\subseteq X\text{ finite}:\bigcap_{x\in\sigma}\bar B(x,r)\ne\emptyset\}$
  (closed balls of radius $r$) and $\mathrm{VR}_r(X)=\{\sigma:\mathrm{diam}\,\sigma\le2r\}$; with the convention $\mathrm{diam}\,\sigma\le r$ the
  chain reads $\check C_{r/2}\subseteq\mathrm{VR}_r\subseteq\check C_r$ and $\check C_r\subseteq\mathrm{VR}_r$ fails (three points at mutual distance $1$,
  $r=0.6$); state the $H_0$/single-linkage result below in the same parametrization: with $\mathrm{diam}\le2r$
  the finite $H_0$ bars die at half the single-linkage merge heights, i.e. half the edge lengths of a
  minimum spanning tree); nerve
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
  with manual initialization or basic grid-search" p. 9; also p. 1 "Convolutional Neural Network
  construction by Deep Reinforcement Learning and Chip-placement by Deep Reinforcement Learning are
  one-to-one translatable"; p. 3 "Conv3D network assembly in stages defined by distance between
  network specifications ..."; p. 7 "For positive r, seek optimal loss-configuration ..." and
  "gradual addition of convolutional layers"; p. 9 "Lens construction occurs by layer-after-layer
  assembly of a convolutional neural network according to a trained reinforcement learning agent
  ..."; p. 12 "Test architectures by deployment, i.e. grade constructions by simulation" and "r'
  (Consideration trade-off training multiple small networks versus training one big network)"
  (described exactly like λn); p. 13 "hyperparameters in optimization algorithm (velocity,
  parameters)"; p. 14 "Monitoring Learner activity and performance"; p. 15 "Addition or subtraction
  of complexity in Learner's construction ... whether this is good is to be observed from
  performance monitoring" and "Improve machines if improvement found by abnormality in Engine
  capacity or monitored results ..."). Extremum estimators, AIC/BIC,
  Robbins–Monro, hold-out selection and greedy submodular selection are in [FF2]: cite by number.
* **Stochastic optimization for training** `thm:config:sgd` (PROVE: (a) the regret form — projected
  online (sub)gradient descent on a closed convex set of diameter $R$ against convex losses $f_t$
  with subgradients of norm $\le G$ and $\eta=R/(G\sqrt T)$ has
  $\sum_{t\le T}(f_t(\theta_t)-f_t(u))\le RG\sqrt T$ for every $u$ in the set; Sections
  `sec:walker` (hypersimplex) and `sec:oagsi` (online convex optimization) cite this part instead
  of re-proving it; (b) its online-to-batch consequence — projected SGD on a convex $G$-Lipschitz
  objective $F$ over such a set, with stochastic subgradients satisfying
  $\E[g_t\mid\theta_t]\in\partial F(\theta_t)$ and $\E[\norm{g_t}^2\mid\theta_t]\le G^2$ (e.g.
  $f(\cdot,z)$ convex and $G$-Lipschitz for every $z$; Lipschitz continuity of $F$ alone does not
  suffice), $\bar\theta_T=\frac1T\sum_{t\le T}\theta_t$ and $\eta=R/(G\sqrt T)$, has
  $\E F(\bar\theta_T)-F^*\le RG/\sqrt T$; for $L$-smooth nonconvex $F$ with stochastic gradients of
  variance $\le\sigma^2$, $\min_{t<T}\E\norm{\nabla F(\theta_t)}^2\le\frac{2(F(\theta_0)-F^*)}{\eta T}+L\eta\sigma^2$
  for $\eta\le1/L$ — verify the constants in your proof; CITE GhadimiLan2013, Bottou2018, Bubeck2015);
  Polyak–Łojasiewicz linear convergence of gradient descent (PROVE; CITE Polyak1963,
  KarimiNutiniSchmidt2016); adaptive methods (CITE DuchiHazanSinger2011, KingmaBa2015, and
  ReddiKaleKumar2018 for the non-convergence example of Adam); saddle points (CITE Ge2015,
  Jin2017saddle); overparametrized networks and the neural tangent kernel (CITE Jacot2018, Du2019,
  AllenZhuLiSong2019; state carefully); mean-field limits of wide two-layer networks (CITE
  MeiMontanariNguyen2018, ChizatBach2018; moved here from Section `sec:count`).
* **Implicit regularization**: early stopping of gradient descent on least squares from zero is
  spectral filtering with filter $(1-(1-\eta\lambda)^t)/\lambda$ (PROVE), compared with ridge
  $1/(\lambda+\mu)$ (PROVE); CITE YaoRosascoCaponnetto2007.
* **Model selection and cross-validation**: hold-out (cite [FF2] by number), `prop:config:loo`
  (PROVE the leave-one-out shortcut $y_i-\hat y_{-i}=(y_i-\hat y_i)/(1-H_{ii})$ for ridge regression
  with objective $\sum_j(y_j-x_j^\top\beta)^2+\lambda\norm\beta^2$, $\lambda>0$,
  $H=\mathbf X(\mathbf X^\top\mathbf X+\lambda I)^{-1}\mathbf X^\top$, and for kernel ridge
  regression (the unnormalized objective of `prop:highdim:krr`) with $H=K(K+\lambda I)^{-1}$, the
  leave-one-out fit using the same $\lambda$ (with the normalized objective $\frac1N\sum_j$ and a
  fixed penalty the identity is not exact); the OLS case is `\cite[Lemma~10.27]{FF2}`: restate it,
  do not re-prove);
  K-fold CV and the impossibility of an unbiased variance estimator (CITE BengioGrandvalet2004);
  CV for time series (blocked CV, CITE BergmeirBenitez2012); leave-one-node-out validation for
  generalization to new data-nodes (PROVE unbiasedness for i.i.d. nodes); structural risk
  minimization (CITE Vapnik1998); survey (CITE ArlotCelisse2010, Stone1974).
* **Hyperparameter optimization and algorithm configuration** (the Configuror):
  `prop:config:randomsearch` (PROVE: if the objective depends on only one of $D$ hyperparameters
  and the good set is an interval of length $v$ in that coordinate, $T$ random points hit it with
  probability $1-(1-v)^T$ while a full grid with $T=m^D$ points tests only $m=T^{1/D}$ values of that
  coordinate; CITE BergstraBengio2012); the combinatorial size of configuration spaces ("brute-force
  ... excessive computational cost"): the count of specifications, the unavoidability of brute
  force for unstructured evaluations and the lower bound, exponential in the dimension, for
  adaptive and grid search on Lipschitz objectives are
  `\cite[Lemma~10.16, Propositions~10.19 and~10.20]{FF1}` (restate, do not
  re-prove); successive halving and Hyperband (CITE KarninKorenSomekh2013, JamiesonTalwalkar2016,
  Li2018hyperband; state the guarantee); Bayesian optimization and GP-UCB (CITE Srinivas2012,
  Srinivas2010, Snoek2012: regret $O^*(\sqrt{T\beta_T\gamma_T})$ with the information gain
  $\gamma_T$, stated as in the source); algorithm configuration (CITE HutterHoosLeytonBrownStutzle2009,
  Hutter2011smac); neural architecture search (CITE ZophLe2017, ElskenMetzenHutter2019).
* **One time-varying variable** ("calibrating on one time-varying variable"):
  `thm:config:fibsearch` (PROVE: for a strictly unimodal function on an interval (strictly decreasing, then strictly increasing;
  for merely unimodal functions with plateaus the interval rule can discard every minimizer),
  golden-section search with $k\ge2$ evaluations leaves an interval of uncertainty of length $\phi^{-(k-1)}L_0$,
  $\phi=(1+\sqrt5)/2$ (one factor $1/\phi$ per evaluation after the first), and Fibonacci search with $k\ge2$
  evaluations leaves length $L_0/F_{k+1}$ with $F_1=F_2=1$, up to an additive term of the order of the
  separation $\delta>0$ of the last two points — verify on examples ($k=4$: $0.2L_0$ versus $0.236L_0$); CITE Kiefer1953 for minimax optimality) — this uses [FP]'s golden ratio and
  Fibonacci numbers.
* **Calibration of predictions** (the second meaning of "calibration"): calibration definition,
  expected calibration error (CITE Dawid1982, FosterVohra1998, Guo2017); proper scoring rules
  (CITE GneitingRaftery2007, Brier1950); `thm:config:brier` (PROVE: the Brier score is strictly
  proper, and Murphy's decomposition Brier = reliability − resolution + uncertainty for forecasts
  with finitely many values; CITE Murphy1973); recalibration by Platt scaling and isotonic
  regression (CITE Platt1999, ZadroznyElkan2002). **Calibration of simulators** to data
  ("Learner-calibration", "virtuality/reality synchronization"; the distribution-shift bounds for
  simulated data are owned by Section `sec:lenses`, here only the calibration of simulator
  parameters): Bayesian calibration of computer
  models (CITE KennedyOHagan2001), approximate Bayesian computation (CITE Beaumont2002; PROVE that
  ABC with tolerance $0$, comparing the full data (or a sufficient statistic) on a discrete data space with
  $\Prob(Y=y_{\mathrm{obs}})>0$, samples the exact posterior (with a non-sufficient summary $S$ it samples
  $\pi(\theta\mid S(Y)=S(y_{\mathrm{obs}}))$)), simulation-based
  inference (CITE CranmerBrehmerLouppe2020, Talts2018).
* **Conformal prediction** `thm:config:conformal` (PROVE: split conformal prediction has coverage
  $\ge1-\alpha$ under exchangeability, and $\le1-\alpha+1/(n_{\mathrm{cal}}+1)$ when scores are almost
  surely distinct; CITE VovkGammermanShafer2005, Lei2018, AngelopoulosBates2023; covariate shift
  CITE Tibshirani2019conformal; jackknife+ CITE Barber2021jackknife).
* **Ensembles** ("λ_n: training multiple small networks versus training one big network"):
  bagging (the variance formula $\rho\sigma^2+(1-\rho)\sigma^2/B$ of an average of $B$
  equicorrelated predictors and the optimal combination of two predictors are
  `\cite[Proposition~10.57]{FF2}`, with the numerical comparison of five small networks and
  one big one in `\cite[Example~10.58]{FF2}`: restate, do not repeat; PROVE instead that a
  given observation is out of bag for a bootstrap replicate with probability
  $(1-1/N)^N\to e^{-1}$, which underlies out-of-bag validation; CITE Breiman1996); for [FP]'s
  $\lambda_n$ and $r'$ (p. 12) PROVE the approximation side: the average of $M$
  one-hidden-layer networks of width $w$ is a network of width $Mw$, and every network of
  width $Mw$ is such an average (rescale its output weights by $M$), so under a total-width
  budget the ensemble and the one big network have the same approximation power and any
  difference between them comes from estimation and optimization (independent versus joint
  training, variance reduction); `thm:config:adaboost` (PROVE the AdaBoost training
  error bound $\prod_t2\sqrt{\varepsilon_t(1-\varepsilon_t)}\le\exp(-2\sum_t\gamma_t^2)$; CITE
  FreundSchapire1997, SchapireFreund2012); gradient boosting and random forests (CITE Friedman2001,
  Breiman2001, ScornetBiauVert2015); stacking and the super learner oracle inequality (CITE
  Wolpert1992, vanderLaanPolleyHubbard2007); a comparison "many small versus one big" under
  a parameter budget (parameters counted exactly, $C_oC_iK^2+C_o$ per convolutional layer) that
  does not repeat the variance-formula comparison of `\cite[Example~10.58]{FF2}`: a numerical
  example of the width statement above with independently trained members — a case where the
  ensemble wins by variance reduction and a case where the one big network wins by the smaller
  bias of its jointly trained fit (e.g. least squares on $M$ sets of $w$ random ReLU features
  versus on $Mw$ such features, with $N\approx Mw$, resp. $N\gg Mw$); the training-error bound of
  `thm:config:adaboost` may serve as a further mechanism.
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
* **Momentum ("velocity", p. 13) and [FP]'s Jordan blocks**: for $F(\theta)=\frac12\theta^\top
  H\theta-b^\top\theta$ with $\mu I\preceq H\preceq LI$, $\kappa=L/\mu$, PROVE that gradient descent
  with $\eta=2/(L+\mu)$ contracts at rate $(\kappa-1)/(\kappa+1)$, and that the heavy-ball method
  $\theta_{t+1}=\theta_t-\eta\nabla F(\theta_t)+\beta(\theta_t-\theta_{t-1})$ with
  $\eta=4/(\sqrt L+\sqrt\mu)^2$, $\beta=((\sqrt\kappa-1)/(\sqrt\kappa+1))^2$ has, on every eigenvalue
  $\lambda$ of $H$, a $2\times2$ iteration matrix $T_\lambda=\begin{psmallmatrix}1+\beta-\eta\lambda&
  -\beta\\1&0\end{psmallmatrix}$ of spectral radius $\sqrt\beta=(\sqrt\kappa-1)/(\sqrt\kappa+1)$, with
  a double eigenvalue (a Jordan block) at $\lambda\in\{\mu,L\}$, and $\norm{T_\lambda^t}\le
  (t+1)(\sqrt\beta)^{t-1}(\norm{T_\lambda}+\sqrt\beta)$ — the factor linear in $t$ is the entry
  $t\lambda^{t-1}$ of the Jordan-block power of [FP] p. 10, in its corrected form; CITE Polyak1964;
  the stochastic heavy ball is \cite[Proposition~10.35]{FF2} (cite).
* **Translatability, specification distances and layer-wise construction** (pp. 1, 3, 7, 9): the
  one-to-one translatability of network construction and chip placement is the MDP isomorphism of
  \cite[Definition~10.60, Theorem~10.61, Corollary~10.63]{FF2} on the construction MDP of
  \cite[Definition~10.17]{FF1} (CITE Mirhoseini2020, Mirhoseini2021); PROVE its learning corollary:
  an $\varepsilon$-optimal policy learned on one problem transports to an
  $(\varepsilon+2\gamma\norm r_\infty\varepsilon_P/(1-\gamma)^2)$-optimal policy on an approximate
  translation with kernel error $\varepsilon_P$; distances between network specifications and the
  covariance kernels built from them are \cite[Definition~10.22]{FF1}, \cite[Definition~10.65,
  Proposition~10.68]{FF2} (cite; Bayesian optimization over architectures then uses the GP-UCB
  guarantee above); "gradual addition of convolutional layers" and "layer-after-layer assembly" as
  forward stagewise (boosting-type) construction, linked to `thm:config:adaboost`; the
  loss-configuration configuror of p. 7 with \cite[Definition~10.9, Proposition~10.10]{FF1} (cite).
* **Model selection by deployment and monitoring** (pp. 12, 14–15): "grade constructions by
  simulation" and "whether this is good is to be observed from performance monitoring" are hold-out
  and cross-validation selection (above; \cite[Theorem~10.50]{FF2}); "abnormality in Engine
  capacity or monitored results": PROVE that the conformal p-value $p_{n+1}=(1+\#\{i\le n:s_i\ge s_{n+1}\})/(n+1)$ satisfies
  $\Prob(p_{n+1}\le\alpha)\le\alpha$ under exchangeability (corollary of `thm:config:conformal`),
  i.e. anomaly detection with a guaranteed false-alarm rate; sequential change detection (CUSUM,
  Shiryaev–Roberts) is \cite[Definition~10.73, Theorem~10.74]{FF2} (cite).
* n and d: hyperparameter spaces of dimension $D$ (random search independent of $D$; GP-UCB's
  $\gamma_T$ grows with the input dimension, e.g. $(\log T)^{d+1}$ for the squared-exponential kernel —
  cite exactly); training cost and communication with $n$ nodes; calibration and conformal coverage
  per node versus pooled (PROVE that pooled conformal coverage is marginal over nodes and give a
  per-node (group-conditional) construction).

### s11_oagsi — `\PartTitle{OMNI-OBSERVANT ARTIFICIAL GENERAL SUPERINTELLIGENCE}{FROM HUTTER'S AIXI TO OAGSI AS UNIVERSAL LEARNING FROM DATA}\label{sec:oagsi}` (30–36 pp.)
* Correspondence: [FP] p. 26 ("OMNI-OBSERVANT ARTIFICIAL GENERAL SUPERINTELLIGENCE (OAGSI) [ALI
  NAJIB]. Last problem. Project Objective ... Query: Build the mathematics at a level that
  transcends those of the solutions to the millenium-problems"), p. 28 ("Momentary Order of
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
  acquisition. Cite [FF2] by number for its results and do not redo them. Quote also p. 4 "To learn
  an environment is to enable accurate generation of extensions of the environment ..." (the
  predictive distribution of `def:oagsi:env`); p. 2 "navigation through observables assumes inherent
  limitation in range observer vision ... excessive abundance of observables ..." and "'zooming in',
  'varying telescope orientation', 'shifting microscope sample'"; p. 14 "Continuous observer
  interpreter readjustment", p. 15 "Continuous lens-re-adjustment over visor movements"; p. 17
  "Assume first observal with infinite capacity and deduce therefrom" (\cite[Proposition~8.45]{FF1},
  \cite[Corollary~9.40]{FF2}); p. 26 "Mind the existence of theories in Artificial Intelligence"
  (the reason to start from AIXI and from learning theory).
* Universal prediction: `def:oagsi:env` (environments as semimeasures on percept sequences given
  actions; the passive case is sequence prediction), `def:oagsi:mixture` (Bayes mixture $\xi$ with
  prior $w$, universal prior $w_\nu=2^{-K(\nu)}$); `thm:oagsi:dominance` (PROVE: for log loss the
  mixture's cumulative loss exceeds that of any $\nu\in\Mc$ by at most $\log(1/w_\nu)$ on every
  sequence; hence the regret against a countable class is bounded by the code length of the best
  environment); `thm:oagsi:solomonoff` (its derivation for a countable class with $w_\mu=2^{-K(\mu)}$ is
  \cite[Corollary~11.11]{FF2}: restate, do not redo; CITE Solomonoff1978, Hutter2005, LiVitanyi2019:
  Solomonoff's
  bound on the total expected squared prediction error of the universal semimeasure $M$ in terms of
  $K(\mu)$ for computable $\mu$, stated with the constant as in the source; dominance
  $M\ge2^{-K(\mu)}\mu$ up to the multiplicative constant; incomputability); AIXI (define; CITE
  Hutter2005, Hutter2024, LeggHutter2007, Veness2011); known limitations (CITE LeikeHutter2015,
  Leike2016, Orseau2010; [FF2] for details).
* **Prediction with expert advice** `thm:oagsi:experts` (PROVE: exponential weights with
  $\eta=\sqrt{8\log K/T}$ has regret $\le\sqrt{(T/2)\log K}$ for losses in $[0,1]$ that are convex in the prediction (weighted-average
  forecaster), or for the expected loss of the randomized forecaster with arbitrary losses in $[0,1]$; PROVE the
  mixability bound: for log loss the Bayes mixture of $K$ experts has regret $\le\log K$; CITE
  CesaBianchiLugosi2006, LittlestoneWarmuth1994, Vovk1990, Vovk2001, FreundSchapire1997);
  online convex optimization (online gradient descent regret $\le RG\sqrt T$ is
  `thm:config:sgd`(a): cite it, do not re-prove; CITE Zinkevich2003, Hazan2016, ShalevShwartz2012,
  Orabona2019); tracking a changing comparator ([FP] pp. 14–15, continuous re-adjustment of
  interpreter and lens): fixed-share experts with switching regret (CITE HerbsterWarmuth1998; state the bound as in the source); online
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
  using lens $\lambda$ exactly $N_\lambda=Nq_\lambda\in\N$ times (deterministic allocation; if instead the lens of each observation is drawn i.i.d.\ from $q$
  and recorded, the same argument gives the exponent $-\log\sum_\lambda q_\lambda e^{-B_\lambda(\theta,\theta')}$, which is
  $\le\sum_\lambda q_\lambda B_\lambda(\theta,\theta')$ by Jensen's inequality, with equality iff
  $B_\lambda(\theta,\theta')$ is constant on $\{q_\lambda>0\}$; the displayed bound can then fail for large
  $N$ — e.g.\ for $M=2$, a lens with laws $\Ber(0.9)$, $\Ber(0.1)$, an uninformative lens and
  $q=(\frac12,\frac12)$ the exact error at $N=200$ is $e^{-47.31}>e^{-51.08}$ — although it does not
  fail for every family of lenses) identifies the truth by
  maximum likelihood (ties counted as errors) with
  error probability $\le(M-1)\exp(-N\min_{\theta'\ne\theta}\sum_\lambda q_\lambda
  B_\lambda(\theta,\theta'))$, $B_\lambda$ the Bhattacharyya distance; the omni-observer may optimize
  $q$ over all of $\Lambda$, whose exponent dominates that of every single lens; for a compact metric
  family of lenses (an uncountable extension of `def:oagsi:omni`, e.g. [FP]'s positions, orientations
  and zoom levels, p. 2) with $\lambda\mapsto B_\lambda$ continuous, PROVE by Carathéodory's theorem in
  $\R^{M-1}$ that an optimal design for a given truth $\theta$ exists and is supported on at most $M$
  lenses — a continuum of lenses (R5) reduces to finitely many; the omni-observance results of the
  companion files are of a different kind (\cite[Theorem~11.22, Proposition~11.24,
  Theorem~11.27]{FF1}, \cite[Theorem~11.33]{FF2}: cite them; this exponent result is new); CITE
  Chernoff1959 for adaptive sequential design); the value of observing everything versus choosing where to look
  (compare with the information budget below).
* `thm:oagsi:budget` (the information budget in data-science form, derived as a corollary of
  `lem:prelim:fano` and the chain rule, without re-proving Fano's inequality
  (`\cite[Lemma~1.44]{FF2}`): for observations produced by memoryless lenses of capacity $\le C$,
  chosen adaptively from past observations and randomness independent of the hypothesis, the mutual
  information between the hypothesis and $N$ observations is $\le NC$, so identifying one of $M$
  hypotheses with error probability $\le\delta$ on average under the uniform prior (in particular
  with maximal error $\le\delta$) needs $N\ge((1-\delta)\log M-\log2)/C$; the Gaussian case is
  `\cite[Proposition~9.55 and Corollary~9.56]{FF1}`, and the prior-entropy budget and the
  continuous-time throughput bound are `\cite[Theorem~11.19]{FF1}` and
  `\cite[Theorems~11.28 and~9.71]{FF2}`: cite them).
* **Learning curves and scaling** `prop:oagsi:learningcurve` (PROVE: for features with Zipf
  probabilities $p_i\propto i^{-(1+\alpha)}$, $\alpha>0$, the expected missing mass after $N$ samples,
  $\sum_ip_i(1-p_i)^N$, is of exact order $N^{-\alpha/(1+\alpha)}$ — prove matching upper and lower
  bounds; the error of a memorizing learner that predicts correctly on every feature already seen and errs on every
  unseen feature equals this missing mass (in general it is at most the missing mass)); CITE Hutter2021 (verify
  online which exponents it states before attributing them), empirical scaling laws (CITE
  Hestness2017, Kaplan2020, Hoffmann2022; Bahri2024 for theory), labelled empirical.
* **Impossibility** `thm:oagsi:diag` (the diagonal theorems — for every computable predictor a
  computable sequence on which it errs at every step, so no computable predictor is universal for
  all computable sequences; no computable policy is universal; OAGSI is incomputable — are
  `\cite[Theorem~11.43]{FF2}` and `\cite[Theorem~11.33, Corollary~11.34]{FF1}`: restate them with
  these citations, without re-proof; PROVE the online-learning form: weighted halving with prior
  weights $w_h$, $\sum_hw_h\le1$, over a countable class of binary sequences makes at most
  $\log_2(1/w_h)$ mistakes on every sequence $h$ of the class (with $w_h=1/|\Hc|$ this is the
  halving bound of the expert-advice item, so prove the weighted form once; with $w_h=2^{-K(h)}$: at
  most $K(h)$ mistakes on every computable sequence, by an incomputable learner), whereas the class
  of all computable sequences has infinite Littlestone dimension, so no learner has a uniform
  mistake bound, and no computable deterministic learner has a finite mistake bound on every
  computable sequence; CITE Legg2006); the no-free-lunch theorem of Section `sec:prelim`
  (`thm:prelim:nfl`); incomputability of Kolmogorov complexity (CITE LiVitanyi2019); computational
  hardness of learning (presented in Section `sec:millennium`, P versus NP: refer to it); universal
  learning rates (CITE Bousquet2021universal) and arbitrarily slow rates of every classifier
  sequence (CITE DevroyeGyorfiLugosi1996, without a theorem number unless verified).
* Multiple observers and a central coordinator: aggregation of $n$ observers' forecasts (log-linear
  pooling versus linear pooling; PROVE that on every outcome the log loss of the linear pool of $n$
  forecasters is at most the average of their log losses (convexity) and at most the smallest of
  them plus $\log n$); markets of forecasters: the logarithmic market scoring rule (CITE Hanson2003,
  Hanson2007; PROVE: a trader who moves the market from $q$ to their belief $p$ earns in expectation
  $b\,\KL(p\Vert q)$ under $p$, $b>0$ the liquidity parameter of the cost function $C(\mathbf s)=b\log\sum_je^{s_j/b}$
  ($\KL(p\Vert q)$ for $b=1$)); "guarantees monetary flow"
  formalized neutrally as the expected profit of better forecasts (cite [FF2]'s Kelly theorem by
  number).
* "Gain in sum of existing trade-offs by lowering movement capacity for higher observation
  capacity" (p. 15) and "inherent limitation in range observer vision" (p. 2): a budgeted
  acquisition problem (movement cost versus information gain); the trade-off itself is
  `\cite[Theorem~4.46, Proposition~4.47]{FF1}` (budgeted walkers as constrained MDPs; exact sweep
  trade-off) and `\cite[Example~11.39]{FF2}` (Gaussian readings, with numbers), diminishing returns
  of lenses are `\cite[Proposition~11.55]{FF2}`, and the cost-benefit greedy bound with budget
  overshoot is `\cite[Theorem~13.18(a)]{FF2}`: cite them, do not re-prove; add only the
  data-science version with unequal lens costs: PROVE the budget-feasible corollary of
  `\cite[Theorem~13.18(a)]{FF2}` — for a monotone submodular information gain $F$ with
  $F(\emptyset)=0$ and costs $0<c_e\le B$, the better of the cost-benefit greedy set truncated
  before the first element that exceeds the budget and the best single element attains at least
  $\frac12(1-1/e)$ of the optimum (CITE KhullerMossNaor1999) — whereas greedy by gain alone and
  greedy by gain per cost alone can each be arbitrarily bad (a new explicit two-instance numerical
  example, not the gain-alone instance discussed after `\cite[Theorem~13.18]{FF2}`); greedy with
  partial enumeration attains $1-1/e$ for budgeted coverage (CITE KhullerMossNaor1999); the
  cardinality bound of `\cite[Theorem~10.28]{FF2}`, used in `\cite[Proposition~11.55]{FF2}`, does
  not apply to unequal costs.
* **From AIXI to computable learners** (the first link of [FP]'s chain, p. 28): PROVE the
  Krichevsky–Trofimov redundancy bound — for every binary sequence $x_{1:T}$ with $k$ ones,
  $-\log_2\mathrm{KT}(x_{1:T})\le-\log_2\big((k/T)^k(1-k/T)^{T-k}\big)+\frac12\log_2T+1$ — as the
  computable, log-loss counterpart of `thm:oagsi:dominance` for the Bernoulli class, and CITE
  Veness2011 for the Monte-Carlo AIXI approximation with context-tree weighting (state its guarantee
  only as in the source; CITE WillemsShtarkovTjalkens1995); organize
  the section as a staged programme AIXI → computable mixtures → learning guarantees (dominance,
  regret, PAC-Bayes, compression) → active acquisition (omni-observance) → many observers → budgets
  and impossibility, each stage closing with its numbered results or with an open question in a
  `problem` environment labelled as a research aim (distinct from \cite[Problems~11.53--11.55]{FF1}
  and \cite[Problems~11.58--11.59]{FF2}, which are cited).
* `def:oagsi:oagsi` (OAGSI in data-science terms: a learning system given by a universal prior
  over data-generating environments, an omni-lens action set, a learning rule with dominance and
  regret guarantees, and an information budget), followed by a theorem collecting what is provably
  achievable (dominance, regret, PAC-Bayes, omni-observance exponent, budget) and what is provably
  impossible (no-free-lunch, diagonalization, incomputability), and a neutral remark that the
  "Query" of p. 26 is a research aim, not a theorem.
* n and d: dominance with $n$ environments costs $\log n$; (R3) with a random count of nodes and a
  prior $\pi_{\mathsf n}$ on it (e.g. the zeta prior, \cite[Proposition~7.18]{FF1},
  \cite[Proposition~11.51]{FF2}) the dominance cost is $\log(1/\pi_{\mathsf n}(n))+\log(1/w(\nu\mid
  n))$, i.e. $s\log n+\log\zeta(s)+\log(1/w(\nu\mid n))$ for the zeta prior (PROVE; one line); experts regret $\sqrt{T\log n}$; budget
  linear in the number of observers $n$; learning curves in $d$ (curse of dimensionality versus
  Zipfian structure); omni-observance exponent additive over independent lenses.

### s12_millennium — `\PartTitle{THE MILLENNIUM PRIZE PROBLEMS AND DATA}{STATEMENTS, CORRECTIONS, AND THE DATA-SCIENTIFIC MATHEMATICS AROUND THEM}\label{sec:millennium}` (24–28 pp.)
* Correspondence: [FP] pp. 16–26 (the list of sub-problems 1–8 p. 19, the essays quoted pp. 21–26
  with script-counts, "Riemann Hypothesis. This, in fact, is not at all difficult." p. 18, "Either
  prove or disprove" p. 18, "In the plain can new realms be discovered by considering continuity
  (Ricci Flow)" p. 16, "Follow pattern exemplary in development QFT. On the way, solve problem
  Yang–Mills existence and mass gap" p. 18, Collatz as sub-problem 7, "Stochastics → Specification definition
  'Statistics of the continuum Df'"). State at the outset that the problems remain open (Poincaré:
  proved by Perelman), that this section states them precisely and develops established
  data-science mathematics around them, that **no amount of data or computation constitutes a
  proof** of a universally quantified statement, and that no progress is claimed. The precise
  statements and corrections are in [FF1] and [FF2]: restate them compactly with numbered
  citations; do not reproduce the long Navier–Stokes transcription.
* For each problem: precise statement (`def:millennium:ns`, `def:millennium:np`,
  `def:millennium:hodge`, `def:millennium:bsd`, `def:millennium:zeta`) and its data-science circle:
  - **Navier–Stokes**: proper orthogonal decomposition of flow snapshots `thm:millennium:pod`
    (apply `thm:highdim:pod` of Section `sec:highdim` — POD optimality (Eckart–Young–Schmidt), whose
    population (Karhunen–Loève) form is `\cite[Theorem~8.12(c)]{FF1}` — to velocity snapshots in
    $L^2(D;\R^3)$, $D\subseteq\R^3$ the flow domain, without re-proof; PROVE the method of
    snapshots: for snapshots $u_1,\dots,u_m$ in a Hilbert space with
    $R=(\frac1m\ip{u_i}{u_k})_{i,k}$ and orthonormal eigenpairs $(\mu_j,v_j)$ of $R$, $\mu_j>0$, the
    vectors $\phi_j=(m\mu_j)^{-1/2}\sum_i(v_j)_iu_i$ are orthonormal eigenvectors of
    $\frac1m\sum_iu_i\otimes u_i$ with eigenvalues $\mu_j$, so the POD of high-dimensional or
    function-valued snapshots needs only an $m\times m$ eigenproblem; PROVE that the POD modes with
    positive eigenvalues of an ensemble of (weakly) divergence-free snapshots are divergence-free
    (they lie in the closed span of the snapshots, and divergence-free fields form a closed subspace
    of $L^2$), and compute the energy captured by $r$ modes in a worked example; CITE
    EckartYoung1936, Berkooz1993); DMD of flows (Section
    `sec:dynamics`); physics-informed learning of velocity and pressure fields (CITE
    Raissi2020hidden); machine-learning-assisted search for self-similar blow-up profiles of
    *related* equations (CITE Wang2023blowup, verified) — stated neutrally: such work concerns other
    equations or is numerical, and does not settle the problem.
  - **Riemann hypothesis**: data on zeros: numerical verification to a height (CITE
    PlattTrudgian2021) cannot prove RH; statistics of normalized zero spacings and the GUE
    conjecture (CITE Montgomery1973, Odlyzko1987; conjecture labelled); goodness-of-fit testing of
    spacing data with the DKW inequality (CITE DvoretzkyKieferWolfowitz1956, Massart1990; PROVE the
    resulting band: for i.i.d. real $S_1,\dots,S_N$ with any c.d.f. $F$,
    $\Prob(\sup_s|F_N(s)-F(s)|>\sqrt{\log(2/\delta)/(2N)})\le\delta$, the general case reduced to the uniform one by the
    quantile transform; state that normalized zeta-zero spacings are a deterministic sequence and GUE
    spacings are dependent, so the band is valid only for spacings drawn independently and uniformly
    with replacement from a fixed finite list, where it bounds the deviation from that list's empirical
    spacing law; it is a descriptive comparison with the GUE prediction, not a test of RH or of the GUE
    conjecture).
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
    expected change of $\log n$ is $\frac12\log\frac34<0$ per step of Terras's map $T$ ($n/2$ or
    $(3n+1)/2$) — derived in `\cite[Remark~12.74(a)]{FF2}` and `\cite[Remark~12.59(a)]{FF1}`, with
    its rigorous parity-vector basis `\cite[Proposition~12.71, Theorem~12.72]{FF2}` and
    `\cite[Proposition~12.58]{FF1}`: cite, do not re-derive or re-prove — equivalently
    $\log3-2\log2=\log\frac34$ per step of the odd-to-odd map
    $\mathrm{Syr}(n)=(3n+1)/2^{\nu_2(3n+1)}$, as $\nu_2(3n+1)=j$ for a fraction $2^{-j}$ of the odd
    residues modulo $2^{j+1}$ (derive this in two lines and label it heuristic; CITE Lagarias1985);
    the data-science content is the drift estimated from data (the empirical mean of
    $\log(\mathrm{Syr}(n)/n)$ is $-0.2877$ over odd
    $n\in[10^6,2\cdot10^6)$); stopping-time statistics as data (compute a table with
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
  "REGARD CLAYMATH REFERENCE-LIST ... AS MATHEMATICAL CURRICIULUM" (sic), script-counts, "SUPPLEMENTARY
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
  with prerequisites; the feasible reading orders are the linear extensions of the prerequisite
  order (coverage orders, `\cite[Definition~13.1]{FF2}`), and a greedy curriculum that always reads
  an available script never deadlocks if and only if the prerequisite relation on the finite set of
  scripts is acyclic: the existence of a linear extension by repeated removal of minimal elements is
  `\cite[Proposition~13.2]{FF1}` — cite both by number and do not re-prove; the converse (scripts on
  a cycle never become available) takes one line; the count of orders is the display following
  `\cite[Definition~13.1]{FF2}` (cite it there); for [FP] p. 14 "Simple settings will serve as
  foundations for complex setting for correctness verification", p. 15 "Evolve from simple
  environments to complex environments, e.g. 2D → 3D" and p. 20 "one can distinguish over levels of
  'difficulty' through which a configuration is brought to rise ... Therefore, pass the trivial, and
  pursue the non-trivial", PROVE the warm-start statement: if the solutions of consecutive tasks are
  within $\delta_j$ of each other and a method converges linearly with rate $\rho$
  ($\norm{x_t-x^*}\le\rho^t\norm{x_0-x^*}$), starting task $j+1$ at an $\varepsilon$-accurate
  solution of task $j$ reaches $\varepsilon$-accuracy for task $j+1$ after at most
  $\lceil\log((\delta_j+\varepsilon)/\varepsilon)/\log(1/\rho)\rceil$ iterations, against
  $\lceil\log(D/\varepsilon)/\log(1/\rho)\rceil$ from a cold start at distance $D$ (CITE
  Bengio2009curriculum for the empirical regularity); p. 20 "We serve to bring substance to The Main
  Plan, and so shall we bring changes to The Main Plain as directed by Millenium Problems. And shall
  we bring mathematics as directed by evolving Main Plan" as adaptive planning
  (`\cite[Definition~13.14, Theorem~13.16]{FF2}`: cite).
* Knowledge tracing ("track solutions"): Bayesian knowledge tracing `prop:plan:bkt` (PROVE that the
  BKT update of the mastery probability is Bayes' formula in a two-state hidden Markov model with
  learn, slip and guess parameters, and that the posterior mastery probability after a correct answer,
  $P(L_t\mid\text{correct})=\frac{P(L_t)(1-s)}{P(L_t)(1-s)+(1-P(L_t))g}$, exceeds $P(L_t)\in(0,1)$ iff $s+g<1$, whereas after the
  learning transition $P(L_{t+1})=P(L_t\mid\cdot)+(1-P(L_t\mid\cdot))T$ the condition $s+g<1$ is sufficient but not
  necessary for an increase (e.g. $s=0.5$, $g=0.6$, $P(L_t)=0.5$, $T=0.5$ give $P(L_{t+1})=0.727$); CITE CorbettAnderson1994, Piech2015).
* Choosing the next script: contextual bandits for recommendation (CITE Li2010linucb), budgeted
  maximum coverage of topics (for unit reading times, i.e. a cardinality constraint, greedy attains
  $1-1/e$: `\cite[Theorem~10.28]{FF2}`; that bound does not apply to unequal reading times, for
  which cost-effectiveness greedy alone can be arbitrarily bad, its maximum with the best single
  script attains $\frac12(1-1/e)$ and greedy with partial enumeration attains $1-1/e$ (CITE
  KhullerMossNaor1999); the version with budget overshoot is `\cite[Theorem~13.18(a)]{FF2}`, and the
  budget-feasible corollary is proved in Section `sec:oagsi`).
* "Extend Script-Coverage by picking from Bibliographies" (also p. 26 "Utilize all
  millenium-referentials for further bibliographies" and p. 20 "FIGURE OUT WAY OF GETTING AT ALL
  SOURCES"; the citation closure is \cite[Definition~13.6, Proposition~13.7]{FF1}: cite): information
  retrieval over bibliographies: the vector space model and tf–idf (CITE SaltonWongYang1975,
  ManningRaghavanSchutze2008), BM25 (CITE RobertsonZaragoza2009), citation-graph ranking (PageRank
  from Section `sec:star`'s `thm:star:pagerank`, HITS CITE Kleinberg1999); `thm:plan:prp` (PROVE the
  probability ranking principle: ranking by decreasing probability of relevance maximizes the
  expected number of relevant items among the top $k$ for every $k$ (linearity of expectation: no
  independence is needed, but the $p_i$ must be the conditional probabilities of relevance given the
  ranker's information); under independence of the relevance indicators it also maximizes the
  probability that at least one relevant item is among the top $k$, which fails under dependence
  (near-duplicates: example with three documents); CITE Robertson1977).
* "Read fast" as sketching a corpus (link to Section `sec:highdim`: random projections of
  bag-of-words vectors preserve all pairwise cosine similarities among $n$ documents up to an
  additive error: if a linear map $F$ preserves the squared norms of $u_i$ and $u_i\pm u_j$ within
  factors $1\pm\varepsilon$, where $u_i=x_i/\norm{x_i}$ are the normalized documents, then
  $|\cos(Fu_i,Fu_j)-\cos(u_i,u_j)|\le2\varepsilon/(1-\varepsilon)$ for all pairs (PROVE via the
  polarization identity — a corollary of `thm:highdim:jl`; if Section `sec:highdim` already proves
  it, cite it instead); `thm:highdim:jl` (stated for squared distances, as in `\cite[Theorem~8.8]{FF1}`) applied to the
  $2n+1$ points $\{0,\pm u_i\}$ gives this
  with probability $\ge1-1/(2n+1)$ when $k\ge6c_\varepsilon^{-1}\log(2n+1)$,
  $c_\varepsilon=\frac{\varepsilon^2}2-\frac{\varepsilon^3}3$ (`\cite[Theorem~8.8(b)]{FF1}`); a
  multiplicative $1\pm\varepsilon$ guarantee is impossible, since orthogonal documents acquire
  cosines of order $k^{-1/2}$ (numerical example)).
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
