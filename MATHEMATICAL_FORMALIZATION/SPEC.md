# SPEC — Mathematical formalization of the Proposal "FINAL_PROPOSAL__PRIME_FILE_ (2).pdf"

Working directory: `/home/user/claude-ccyclei-2/MATHEMATICAL_FORMALIZATION/`

## 0. What is being produced

A single, long, **highly formal mathematics paper** (LaTeX, compiled with pdfLaTeX) that
"describes and implements in higher mathematics and statistics, and only in higher
mathematics and statistics" the research proposal of Ali Najib, referred to as **[FP]**
(cite key `FP`). The plain-text extraction of [FP] is in `source/FP_text.txt`
(page breaks are marked by page numbers). The original PDF is
`../FINAL_PROPOSAL__PRIME_FILE_ (2).pdf` (32 pages; you may look at pages with the Read tool).

The user's explicit requirements (all mandatory):
1. Describe and implement every part of [FP] in higher mathematics and statistics **only**
   (no software engineering, no hardware, no product names except as names of formal
   objects that are then *defined mathematically*).
2. Be very elaborate: definitions, theorems, complete proofs, examples, remarks.
3. Account for **variation over the count of data-nodes** (number `n` of data-nodes fixed but
   arbitrary; random; growing in time; `n -> infinity`, continuum of nodes).
4. Account for **high-dimensionality of the data at any data-node** (`d_v` large, `d_v >> N_v`
   sample size, `d_v = infinity` i.e. separable Hilbert/Polish-space valued data).
5. **Use the mathematics already in [FP]**: matrix exponentials, Jordan blocks, the Fibonacci
   matrix, the ODE "location equals acceleration", the obs-CNN tree and `CombPer` loss tensors,
   the rewards `r̂_i = L_{s_i} - L_{s_{i-1}}`, `r̃_i = -r̂_i`, the hypersimplex illustration,
   the DL-StarSystem of order n (Figure 1 of [FP]), the ε-δ continuity definition, the
   Navier–Stokes formulation (0.1)–(0.11), the Turing-machine definitions of P and NP,
   Hodge decomposition/filtration, the BSD L-series, Perelman's Ricci-flow papers, etc.
   Where [FP]'s mathematics is incorrect, give the correct statement with proof and add a
   neutral `remark` titled e.g. `\begin{remark}[Correction to {\cite[p.~10]{FP}}]`.
6. Formalize the plan to tackle the **last problem: Omni-Observant Artificial General
   Superintelligence (OAGSI)**, *starting from Marcus Hutter's universal AI (AIXI)*
   ("Artificial General Super Intelligence I (Marcus Hutters)" in [FP]'s
   "Momentary Order of Script-Coverage").
7. Style must mimic [FP] exactly (already guaranteed by `preamble.tex`: Computer Modern 12pt,
   A4, twoside, same margins, header/footer rules, bold run-in headings, centred bold upper-case
   part titles with a roman bracketed subtitle, algorithm2e `ruled` boxes, biblatex).
8. Formality of a highly formal paper in mathematics.

## 1. Hard rules for every section file

> Status after drafting: all per-section files `bib/<name>.bib` have been merged into
> `refs.bib` and the `bib/` directory has been removed; the rules below describe the drafting
> phase, and any further reference is added to `refs.bib` directly.

* Write ONLY your file `sections/<name>.tex` (and, if you need new references,
  `bib/<name>.bib`). Never edit `preamble.tex`, `refs.bib`, other sections, or other bib files.
* The file starts with exactly one
  `\PartTitle{UPPER-CASE TITLE}{UPPER-CASE BRACKET SUBTITLE}\label{sec:<tag>}`
  (titles/tags are fixed in Section 4 of this SPEC). Do **not** use `\section`, `\subsection`,
  `\chapter`, `\paragraph`.
* Sub-structure: use `\Para{Bold run-in heading.}` (heading text ends with a period; text follows
  on the same line). For a numbered subsection-like block you may write
  `\Para{4.3. Occupation measures.}` — use the section number by hand ONLY via
  `\Para{\thesection.1. Title.}`, `\Para{\thesection.2. Title.}` etc. (so numbering stays correct).
* Theorem-like environments available (shared counter, numbered within section):
  `theorem, proposition, lemma, corollary, conjecture, problem, definition, assumption,
  construction, example, remark, notation`; unnumbered `question*`. Use `proof` (amsthm);
  if a proof ends with a display, put `\qedhere` inside the display.
* Equations: `equation`, `align`, `gather`, `multline` (numbered (k.m)); use `\eqref`.
* Labels: prefix with the section tag: `def:<tag>:...`, `thm:<tag>:...`, `eq:<tag>:...`,
  `prop:<tag>:...`, `lem:<tag>:...`, `rem:<tag>:...`, `fig:<tag>:...`, `alg:<tag>:...`.
  Cross-references to OTHER sections are allowed only to `sec:<tag>` labels and to the
  *registry labels* in Section 3 below (exact spelling). Nothing else across sections.
* Citations: `\cite{key}` / `\cite[Theorem~3.1]{key}`. Use keys from `refs.bib` (grep it!).
  If you need a reference that is not there, first `grep -i` all of `refs.bib` and `bib/*.bib`;
  if absent, add a correct biblatex entry to `bib/<name>.bib` with a key of the form
  `FirstauthorYEARword`. NEVER invent or guess bibliographic data; if you are not sure that a
  paper exists with that title/venue/year, do not cite it — state the result as "standard"
  and give a textbook reference that you are sure of instead.
  Cite [FP] as `\cite{FP}` (renders as [n]); you may also write \FP{} for the text "[FP]".
* Allowed packages are those loaded in `preamble.tex` only (amsmath, amssymb, amsthm,
  mathtools, xcolor, graphicx, array, tikz (+arrows.meta, positioning, calc, shapes.geometric,
  decorations.markings), tikz-cd, caption, algorithm2e[ruled] with `\SetAlgoNoLine`,
  `\DontPrintSemicolon`, fancyhdr, biblatex, hyperref). No `\usepackage` in section files.
* Global macros (use them): `\N \Z \Q \R \C \Prob \E \Var \Cov \Law \Df` (𝒟_f, the target
  encounter of [FP]) `\Dd \Sp \Ac \Ob \Xc \Yc \Zc \Mc \Hc \Fc \Gc \Bor \Pc \KL \TV \IG \tr
  \rank \diag \supp \Sym \Lip \argmax \argmin \dd \ind \abs{} \norm{} \ip{}{} \CrossDL
  \WalkerDRL \FP`. Define additional macros only locally with `\newcommand` *inside your
  file* using a name prefixed by your tag in letters (e.g. `\walkerV`) to avoid clashes,
  or better avoid new macros.
* Figures: TikZ inside `figure` with `\caption{...}` (renders "Figure k:" bold, small font,
  like [FP]). Algorithms: `\begin{algorithm}[htbp] \caption{...} ... \end{algorithm}`,
  lines end with `\;`, and the last line ends with `$\square$` like [FP].
* Tables: plain `tabular` with `\hline` (no booktabs), wrapped in `\begin{center}...\end{center}`
  or `table` with `\caption`.
* Typography: never exceed the text width (no overfull boxes > 5pt): break long displays
  with `multline`/`split`/`aligned`.
* Honesty and rigor (MOST IMPORTANT):
  - Every `theorem/proposition/lemma/corollary` must be TRUE as stated, with all hypotheses.
  - Either give a complete proof, or attribute it with a precise citation
    ("Theorem (Blackwell [x])" + `\cite`) and write "We do not reproduce the proof." Never
    present someone else's theorem as new; never present a sketch as a proof (label it
    "Proof sketch." via `\begin{proof}[Proof sketch]`).
  - Never claim to solve or to have made progress on an open problem (the Millennium Prize
    Problems, P vs NP, Collatz, etc.). When [FP] is optimistic about such problems, state
    neutrally that the problems remain open and explain precisely which *established*
    mathematics from their circle is used here.
  - Analogies (e.g. "mass gap" vs. spectral gap) must be explicitly labeled as analogies.
  - Prefer fewer, correct, fully proved results over many shaky ones. But be elaborate.
* Prose: formal, third person plural ("we"), complete sentences. Each section begins with a
  paragraph `\Para{Correspondence with \FP.}` quoting (in italics, `\emph{...}`) the
  passages of [FP] being formalized (with page numbers, `\cite[p.~k]{FP}`) and saying which
  formal objects replace them. Each section ends with a paragraph
  `\Para{Variation over the count of data-nodes and high dimensionality.}` summarizing how
  that section's results depend on `n` and on `d_v` (with explicit rates/constants where
  possible), unless these were treated in-line in dedicated subsections.
* Length target: as indicated per section (pages of the compiled A4 12pt output).
* Build check: run `./build_section.sh <name>` (e.g. `./build_section.sh s04_walker`). It must
  report **no LaTeX errors, no undefined citations**, and undefined references only to labels
  of other sections/registry. Fix overfull boxes > 5pt. Look at the produced PDF pages with
  the Read tool (`_test_<name>.pdf`, pages parameter) to check layout of figures/tables.

## 2. Shared notation (use consistently)

* Probability space $(\Omega,\Fc,\Prob)$; Polish spaces; Borel σ-algebra $\Bor(\Xc)$;
  $\Pc(\Xc)$ probability measures with the weak topology.
* Markov kernel $K:\Xc\to\Pc(\Yc)$, written $K(x,\dd y)$; composition
  $(K\circ L)(x,\dd z)=\int L(x,\dd y)K(y,\dd z)$ means "first $L$ then $K$";
  write $\mu K$ for $\int \mu(\dd x)K(x,\cdot)$.
* Data-nodes: finite or countable index set $V$, $n=|V|\in\N\cup\{\infty\}$; node $v$ carries a
  Polish data space $\Xc_v$ (typically $\R^{d_v}$, $d_v\in\N$, or a separable Hilbert space
  $\Hc_v$, "$d_v=\infty$"), a law $P_v\in\Pc(\Xc_v)$ and $N_v$ samples. Joint law $P_V$ on
  $\prod_{v}\Xc_v$. Interlinks: kernels $K_{uv}:\Xc_u\to\Pc(\Xc_v)$.
  Regimes of the node count: (R1) fixed $n$; (R2) arbitrary $n$, bounds uniform/explicit in $n$;
  (R3) random $n$; (R4) growing $n_t$; (R5) $n\to\infty$ (continuum of nodes).
  Regimes of dimension: (D1) fixed $d$; (D2) $d\to\infty$, $d/N\to\gamma$; (D3) $d=\infty$.
* Target encounter $\Df$ ([FP]): a random element of a Polish space $\Yc$ (finite or infinite
  dimensional); "representation" of $\Df$; loss $L$.
* Lens (oculary): Markov kernel $\ell:\mathcal W\to\Pc(\Ob)$ from world states to observations.
* MDP: $(\Sp,\Ac,P,r,\gamma)$, transition kernel $P(\dd s'\mid s,a)$ — NOTE [FP] writes
  "p(a|s)" for transition probabilities; we write $P(\cdot\mid s,a)$ and $\pi(\dd a\mid s)$
  for policies, and say so once.
* Information: $\KL(\mu\Vert\nu)$, $\TV(\mu,\nu)=\sup_A|\mu(A)-\nu(A)|$, mutual information
  $I(X;Y)$, entropy $H$, natural logarithms unless stated.
* Universal AI: actions $\Ac$, percepts $\mathcal E$, history $h_{<t}$, environment $\nu$,
  mixture $\xi=\sum_{\nu\in\Mc}w_\nu\nu$, posterior $w_t(\nu)=w(\nu\mid h_{<t})$, true environment
  $\mu$, information gain $\IG_t(\lambda)$, lens set $\Lambda_t$.

## 3. Registry of cross-section labels (owner must define them exactly)

Section labels: `sec:prelim`, `sec:lenses`, `sec:obscnn`, `sec:walker`, `sec:dynamics`,
`sec:star`, `sec:count`, `sec:highdim`, `sec:continuum`, `sec:config`, `sec:oagsi`,
`sec:millennium`, `sec:plan`.

Owned by s01 (prelim): `def:prelim:kernel` (Markov kernel and composition),
`lem:prelim:pinsker` (Pinsker), `lem:prelim:chainrule` (chain rules for KL and mutual
information), `lem:prelim:dpi` (data-processing inequality), `thm:prelim:doob` (Doob's
martingale convergence theorem), `thm:prelim:levy` (Lévy's upward theorem),
`thm:prelim:ionescu` (Ionescu-Tulcea), `lem:prelim:hoeffding` (Hoeffding),
`lem:prelim:mcdiarmid` (McDiarmid), `def:prelim:nodes` (data-node system and regimes R1–R5,
D1–D3), `tab:prelim:dictionary` (dictionary table informal→formal).
Owned by s02 (lenses): `def:lenses:lens`, `def:lenses:blackwell` (Blackwell order of lenses),
`def:lenses:sufficient` (sufficient representation), `def:lenses:architecture`.
Owned by s04 (walker): `def:walker:mdp`, `thm:walker:shaping` (loss-configuration rewards),
`thm:walker:occupation` (occupation polytope / hypersimplex).
Owned by s06 (star): `def:star:system` (DL-StarSystem of order n), `prop:star:paths`
(count of inquiry paths), `thm:star:hodge` (discrete Hodge decomposition).
Owned by s11 (oagsi): `def:oagsi:env`, `def:oagsi:omni`, `thm:oagsi:budget`, `thm:oagsi:omni`.
Owned by s12 (millennium): `def:millennium:ns` (the Navier--Stokes and Euler formulation
(0.1)--(0.11) of Fefferman's official description, quoted in [FP] pp. 21--22), the equation
labels `eq:millennium:ns1`, ..., `eq:millennium:ns11` (one per condition (0.1)--(0.11), in
this order), `prob:millennium:nsA`, `prob:millennium:nsB`, `prob:millennium:nsC`,
`prob:millennium:nsD` (statements (A)--(D)), `lem:millennium:periodic` (a smooth
$\Z^3$-periodic field with the decay (0.4) vanishes identically), `def:millennium:np`
(Turing machines, polynomial time, the classes P and NP via checking relations),
`def:millennium:hodge` ((p,q)-forms, Hodge classes), `thm:millennium:hodgedec` (Hodge
decomposition for compact K\"ahler manifolds, cited), `def:millennium:bsd` (elliptic curves
over Q, the L-series), `def:millennium:zeta` (the Riemann zeta function and the Riemann
hypothesis), `rem:millennium:bsd` (Correction to [FP, pp. 25--26]).

## 4. Sections: titles, tags, files, content requirements

Section numbers are automatic in this order:
1 s01_prelim, 2 s02_lenses, 3 s03_obscnn, 4 s04_walker, 5 s05_dynamics, 6 s06_star,
7 s07_count, 8 s08_highdim, 9 s09_continuum, 10 s10_config, 11 s11_oagsi,
12 s12_millennium, 13 s13_plan.

### s01_prelim — `\PartTitle{PRELIMINARIES}{MEASURE, PROBABILITY, INFORMATION AND NOTATION}\label{sec:prelim}` (8–10 pp.)
* Correspondence: [FP] p.1 "Project Progress-Essay, Research Proposal. (Formalize later)" — this
  paper is the formalization; principle "each informal notion ↦ a formal object".
* Standing conventions: Polish spaces, Borel sets, $\Pc(\Xc)$, weak topology (Prokhorov /
  bounded-Lipschitz metric), regular conditional probabilities/disintegration (cite
  Kallenberg2002), Markov kernels and composition, Chapman–Kolmogorov, the Kleisli category of
  the Giry monad as a remark (Giry1982, Fritz2020).
* Data-node systems (Definition `def:prelim:nodes`): $V$, $n$, $\Xc_v$, $d_v$, $N_v$, joint law,
  countable products of Polish spaces are Polish (so $n=\infty$ is admissible); Kolmogorov
  extension; regimes R1–R5 and D1–D3 precisely defined.
* Information measures: KL (definition via densities), TV, Hellinger; Pinsker (state; proof
  optional but if given must be correct), chain rules for KL and for mutual information (with
  proof), data-processing inequality (with proof), entropy, Kraft–McMillan inequality (state,
  cite McMillan1956/CoverThomas2006) — needed in s11.
* Martingales: Doob's convergence theorem, Lévy's upward theorem (state, cite Williams1991),
  nonnegative supermartingales, Doob's posterior consistency (cite Doob1949,
  GhosalVanDerVaart2017).
* Concentration: Hoeffding, McDiarmid (state with constants, cite), union bound.
* Ionescu-Tulcea theorem (state precisely; cite) — existence of the law of interaction
  processes (agent ⇄ environment).
* Dictionary table `tab:prelim:dictionary` (≈25 rows, small font allowed via `\small`,
  p-columns): informal term of [FP] | formal object | section where treated. Rows must
  include at least: Reality; Vision/lens/oculary; lens sharpening; interpretation;
  representation; navigation; inspection; correction; [CrossDL]; [WalkerDRL];
  Learner-calibration DRL; Scoper of Parametrization DRL; DGN; $\Df$ (encounter);
  feature-collection/identification; obs-CNN tree; CombPer; loss-configuration; hypersimplex;
  exploration completion by circularity; DL-StarSystem / Starlink order n; intralink;
  interlink; links of links; preconceptualization; $\Df$ as a continuum; statistics of the
  continuum; portal discrete/continuum; Mathematical Machine / continuum computing;
  OAGSI; script-coverage plan.

### s02_lenses — `\PartTitle{REALITY, OBSERVERS AND LENSES}{THE ARCHITECTURE AS A MATHEMATICAL OBJECT}\label{sec:lenses}` (9–11 pp.)
* Correspondence: [FP] pp.1–4 (architecture blueprint, Legend One, "interpretation /
  representation / navigation / inspection / correction", "Representing any target",
  "Pinpointing the problems", "Feature-collection", Stage 1/Stage 2 deployment,
  "First Data-space Set-up": synchronization of indices, virtuality/reality synchronization).
* Reality: probability space, world-state process in Polish $\mathcal W$.
* Lens (Definition `def:lenses:lens`): Markov kernel world→observations; deterministic lenses;
  lens families. Blackwell order (Definition `def:lenses:blackwell`): ℓ is sharper than ℓ' iff
  ℓ' = G∘ℓ for a kernel G (garbling). Theorem: garbling cannot decrease Bayes risk in any
  decision problem (full proof). Blackwell's theorem (converse, finite parameter set; cite
  Blackwell1951, Blackwell1953, LeCam1964 — no proof). Lens sharpening as a monotone chain; σ-algebra
  version for deterministic lenses; limit lens.
* Interpretation/representation: encoder E, decoder R; sufficiency for $\Df$
  (Definition `def:lenses:sufficient`: $\Df \perp O \mid E(O)$); Proposition: E sufficient ⇔
  $I(\Df;E(O))=I(\Df;O)$ (when finite) and Bayes-optimal predictions factor through E (proof);
  minimal sufficiency; information-bottleneck functional (cite Tishby1999) as the
  "loss of information" of a representation. Stage 1 / Stage 2 deployment of [FP] formalized as
  two-stage estimation (first estimate a sufficient representation, then learn on it), with a
  proposition quantifying the excess risk of an insufficient representation.
* The architecture (Definition `def:lenses:architecture`): finite directed multigraph of modules,
  each module a Polish space, each arrow a Markov kernel/measurable map with a type in
  {interpretation, representation, navigation, inspection, correction}; reproduce [FP]'s
  blueprint diagram (boxes "Reality", "cross-DL", "Learner-calibration DRL", "Scoper of
  Parametrization DRL", "(simulated) World", "Walker DRL (†)", "Walker-calibration DRL",
  "DGN", "Cross-DL", and the two big boxes) faithfully in TikZ, with arrow labels (1)–(9) and
  ⇆ (use `\leftrightarrows`), then the formal object it denotes. Closed loops ⇒ existence and
  uniqueness of the law of the closed-loop process via Ionescu-Tulcea (`thm:prelim:ionescu`).
* Reality ⇆ DGN: generative model as push-forward $(G_\theta)_\#\gamma$; inspection = a
  discrepancy (MMD, $W_1$, KL); correction = an update map; existence of a minimizer
  (compact parameter set + lower semicontinuity) with proof.
* Virtuality/reality synchronization: index synchronization (time/location index sets, order
  structure), coupling of simulated and real processes, the bound
  $|\E_P f-\E_{P'} f|\le \Lip(f)\,W_1(P,P')$ (Kantorovich–Rubinstein, cite) as the sim-to-real gap.
* n and d: modules indexed by data-nodes; $\prod_{v\in V}\Xc_v$ Polish for countable $V$;
  Blackwell order for product lenses (product of sharper lenses is sharper, proof).

### s03_obscnn — `\PartTitle{CROSS-OBSERVATION}{THE OBS-CNN TREE, LOSS TENSORS AND THE FEATURE FILTRATION}\label{sec:obscnn}` (9–11 pp.)
* Correspondence: [FP] pp.5–8 ("[CrossDL]_{Df}(D_data) →L′ (L_{(i1..in)})_{CombPer}",
  "One elaboration on CNN-encoding of vision observations" with D ↦ (D_1..D_k) ↦ (D_11..D_kk)
  ↦ ..., "D is indexable to an order exponential to the amount of applications", layers of
  dimension $C_i\times C_o\times K\times K$, up/down-sampling, greedy feature-identifier selection).
* Convolutional layer on the discrete torus $G=\Z_{H}\times\Z_{W}$ (and $\Z^m$): formula,
  parameter count $C_oC_iK^2(+C_o)$; Theorem: a linear map $\ell^2(G)^{C_i}\to\ell^2(G)^{C_o}$
  commutes with all translations iff it is a multichannel convolution (full proof on the
  finite torus); generalization to group convolutions (cite CohenWelling2016,
  KondorTrivedi2018). Receptive-field growth formula with proof; strides/pooling.
* The obs-CNN tree: filter bank $h_1..h_k$, $U[j]x=|x\ast h_j|$; depth-m index set $[k]^m$,
  total count $\sum_{j\le m}k^j$ (exponential, as [FP] says, proved). Theorem (tight frame
  $\sum_j|\hat h_j|^2\equiv1$): energy conservation and non-expansiveness of every depth
  (full proof via Parseval and $||a|-|b||\le|a-b|$). Cite Mallat2012 for scattering, deformation
  stability (no proof).
* CombPer: action of $S_m$ on $[n]^m$; orbits = multisets, number $\binom{n+m-1}{m}$;
  symmetrization projection onto $\Sym^m(\R^n)$, dimension $\binom{n+m-1}{m}$; alternating part
  $\binom nm$; formal definition of the loss tensor and its symmetric scalarizations; polynomial
  growth in $n$ (variation over node count).
* Feature filtration $\Fc_m$; Lévy's upward theorem ⇒ $\E[\Df\mid\Fc_m]\to\E[\Df\mid\Fc_\infty]$;
  Bayes risk nonincreasing in depth (proof); exact recovery iff $\Df$ is $\Fc_\infty$-measurable.
* Dimension-free generalization: linear readout on depth-m features, $\|w\|\le B$, inputs
  $\|x\|\le R$; empirical Rademacher complexity $\le BR/\sqrt N$ independent of input dimension
  and depth (full proof, using energy conservation); risk bound via contraction (cite
  BartlettMendelson2002, LedouxTalagrand1991).
* Multimodal lenses: spectrogram/short-time Fourier transform as a lens with energy identity
  (cite Grochenig2001).

### s04_walker — `\PartTitle{THE WALKER}{NAVIGATION AS CONTROLLED MARKOV PROCESSES}\label{sec:walker}` (11–13 pp.)
* Correspondence: [FP] pp.4–8, 10, 12–13 ([WalkerDRL]: S pixel-value set, A movement,
  R loss-configuration, p(a|s), on-policy π; states $s_i=(\mathcal D_{m_i})_{i=1}^r$,
  $\hat r_i=L_{s_i}-L_{s_{i-1}}$, $\tilde r_i=-\hat r_i$, "simplest loss-configuration";
  "actions only allow transition between states distanced in index by 1"; "Local optimum if any
  action results in negative reward"; "Indication for completion exploration phase may lie in
  a detected circularity in random traversal"; "Hypersymplectic illustration One"; POMDP).
* MDP (Definition `def:walker:mdp`) on Borel spaces; policies; Bellman operators; contraction
  and existence/uniqueness of $V^*$, optimal stationary policies (full proof for finite S,A;
  cite BertsekasShreve1978 / Puterman1994 for Borel case).
* Theorem `thm:walker:shaping` (loss-configuration rewards). (a) Undiscounted finite horizon:
  return of $\tilde r$ telescopes to $L(s_0)-L(s_T)$; every cycle ("circularity") has zero
  return. (b) Discounted: the potential-based form $F(s,s')=\gamma\Phi(s')-\Phi(s)$ preserves
  optimal policies when added to a base reward, $Q^*_{r+F}=Q^*_r-\Phi$ (Ng1999, full proof).
  (c) IMPORTANT: with base reward $0$ and bounded $\Phi$, every policy has value
  $V^\pi(s)=-\Phi(s)$ — pure loss-difference rewards are uninformative in the discounted
  infinite-horizon criterion; they become informative only with termination/stopping or a
  finite horizon. Give the optimal-stopping formulation: value $=L(s_0)-\min$ of $L$ over the
  reachable set within the horizon (proof). (d) [FP]'s $r_i=\{\hat r_i,\tilde r_i\}$ as a
  vector reward with exactly opposed components (remark).
* Local optima: one-step greedy descent stops at local minima of $L$ on the transition graph;
  example (path graph) showing greedy suboptimality; finite-horizon optimal policy reaches the
  global minimum within reach.
* Nearest-neighbour ("distance 1 in index") chains = birth–death chains; hitting and cover
  times: simple random walk on a path of $M+1$ states has expected cover time $\Theta(M^2)$
  (exact value from an endpoint $M^2$, proof); Matthews bound (cite Matthews1988,
  LevinPeres2017). Proposition: a "circularity" (first revisit) is detected after O(1) steps
  (nearest-neighbour walk) or $O(\sqrt M)$ (i.i.d. uniform, birthday bound — prove the bound),
  while coverage needs $\Theta(M^2)$ resp. $\Theta(M\log M)$ (coupon collector, prove) ⇒
  circularity is NOT a valid completion criterion. Replacement: Good–Turing missing mass
  $N_1/N$: bias in $[0,1/N]$ (full proof), McDiarmid concentration for $N_1/N$ (proof), upper
  tail of the missing mass (cite McAllesterOrtiz2003, BerendKontorovich2013), resulting
  high-probability stopping rule (theorem). Number of states unknown (variation over count):
  Chao1 lower-bound estimator (cite Chao1984). Remark: for Markov exploration use thinned
  subsampling (sketch, cite LevinPeres2017).
* Estimation of transition kernels from exploration; L1 deviation (cite Weissman2003); simulation
  lemma $|V^\pi_P-V^\pi_{\hat P}|\le \frac{\gamma\|r\|_\infty}{(1-\gamma)^2}\max_{s,a}\|P-\hat P\|_1$
  (full proof); sample complexity in $|\Sp|$ (curse of dimensionality when
  $\Sp=\prod_v\Xc_v$, $|\Sp|=\prod_v|\Xc_v|$).
* POMDP and belief MDP (cite Kaelbling1998); the lens of s02 as observation kernel; belief space
  = simplex.
* Hypersimplex (Theorem `thm:walker:occupation`): the classical hypersimplex
  $\Delta(k,n)=\{x\in[0,1]^n:\sum x_i=k\}$ (vertices, dimension; cite GGMS1987, Ziegler1995);
  [FP]'s object (durations in states with sum bounded by $L$) = scaled occupation measures;
  theorem: the set of discounted state–action occupation measures equals the flow polytope
  $Q=\{\mu\ge0:\sum_a\mu(s',a)=(1-\gamma)\rho(s')+\gamma\sum_{s,a}P(s'|s,a)\mu(s,a)\}$,
  $\max_\pi V^\pi_\rho=\frac1{1-\gamma}\max_{\mu\in Q}\langle\mu,r\rangle$, deterministic policies
  ↔ vertices (full proof of the polytope characterization; vertices part may be cited:
  Puterman1994, Altman1999). [FP]'s "actions on the hypersimplex" (shrink, expand, fluctuate)
  = displacements in $Q$; local optimum of a linear functional on a polytope is global ⇒
  "settle for local optimum" is optimal in the lifted problem (proof). Policy iteration as a
  simplex method (cite Ye2011).
* n and d: state spaces built from nodes, exponential size, function approximation remark.

### s05_dynamics — `\PartTitle{DYNAMICS OF THE OBSERVER}{LINEAR SYSTEMS, MATRIX EXPONENTIALS AND CONTINUOUS-TIME MOTION}\label{sec:dynamics}` (10–12 pp.)
* Correspondence: [FP] pp.10–12 ("Example. First (and quick) technicality check": Sample,
  One, Two, Three, Four, "Matrix-exponentials sample computations", $N$, $\tilde A=\lambda I+N$,
  $e^{tA}$, $e^{t\tilde A}$), and the deep-sea/ocean-current navigation passages pp.1–2
  (pseudospectral control for unknown ocean currents), and [FP] pp.21–22 (Navier–Stokes).
* Matrix exponential: definition, absolute convergence, $e^{A+B}=e^Ae^B$ for commuting $A,B$,
  Jordan form, $e^{tA}=Se^{tJ}S^{-1}$ (proofs).
* [FP] items, corrected and proved: (One) diagonalizable case
  $x(t)=\sum_j c_je^{\lambda_jt}v_j$ with $c=C^{-1}x_0$; (Two/Sample) "location equals
  acceleration" $y''=y$: $A=\begin{psmallmatrix}0&1\\1&0\end{psmallmatrix}$,
  $e^{tA}=\begin{psmallmatrix}\cosh t&\sinh t\\ \sinh t&\cosh t\end{psmallmatrix}$;
  (Three) $J=\begin{psmallmatrix}\lambda&1\\0&\lambda\end{psmallmatrix}$:
  $J^n=\begin{psmallmatrix}\lambda^n&n\lambda^{n-1}\\0&\lambda^n\end{psmallmatrix}$ (correction:
  [FP] has $(n-1)\lambda^{n-1}$), $e^{tJ}=e^{\lambda t}\begin{psmallmatrix}1&t\\0&1\end{psmallmatrix}$
  (correction of [FP]'s $\frac{\lambda-1}{\lambda}e^\lambda$ entry); (Four) Fibonacci matrix
  $F=\begin{psmallmatrix}1&1\\1&0\end{psmallmatrix}$, $F^n=\begin{psmallmatrix}F_{n+1}&F_n\\F_n&F_{n-1}\end{psmallmatrix}$,
  eigenvalues $\varphi=(1+\sqrt5)/2$, $\psi=(1-\sqrt5)/2=-1/\varphi$ (correction: [FP] states
  $\lambda_2=\varphi$), eigenvectors $(\varphi,1)^\top,(\psi,1)^\top$, Binet's formula, spectral
  projectors, $e^{tF}=\frac{1}{\sqrt5}\big(e^{\varphi t}(F-\psi I)-e^{\psi t}(F-\varphi I)\big)$,
  solution with $x(0)=(1,0)^\top$: $x(t)=\frac1{\sqrt5}(e^{\varphi t}(\varphi,1)^\top-e^{\psi t}(\psi,1)^\top)$
  (correction: [FP]'s constants depend on t). $(\lambda I+N)^k=\sum_j\binom kj\lambda^{k-j}N^j$ and
  $e^{t(\lambda I+N)}=e^{\lambda t}\sum_{j=0}^{m-1}\frac{t^j}{j!}N^j$ (correction of [FP]'s
  block display and of its $e^{t\tilde A}$). Every correction as a `remark` "Correction to [FP, p. k]".
* Continuous-time Markov chains: generator $Q$, $P(t)=e^{tQ}$, Kolmogorov equations (proof for
  finite state space); walk on the DL-StarSystem $\vec K_n$ with rate $\kappa$ per arc:
  $Q=\kappa(J-nI)$, $P(t)=\frac1nJ+e^{-n\kappa t}(I-\frac1nJ)$ (proof via $J^2=nJ$),
  $\TV(P_t(x,\cdot),\mathrm{unif})=(1-\frac1n)e^{-n\kappa t}$, mixing time; dependence on $n$
  (rate normalization $\kappa=1/(n-1)$). Product of independent node chains: Kronecker sum,
  $e^{t(Q_1\oplus Q_2)}=e^{tQ_1}\otimes e^{tQ_2}$ (proof) — state space size multiplies, cost
  factorizes (variation over count).
* Controlled motion in a current: $\dot x=u(x,t)+Ba(t)$; Picard–Lindelöf (cite); in the
  periodic Navier–Stokes setting of [FP] (0.8),(0.10),(0.11) a smooth periodic $u$ has bounded
  $\nabla_xu$ on $\R^3\times[0,T]$ ⇒ unique global trajectories on $[0,T]$ (proof); in $\R^3$
  the global statement for all smooth data would follow from a positive answer to the open
  Millennium problem (state carefully; no claim). Stochastic currents: SDE, Fokker–Planck
  (cite Oksendal2003).
* Optimal navigation in continuous time: HJB equation, viscosity solutions (cite
  CrandallLions1983, FlemingSoner2006), convergence of discrete Bellman schemes to the HJB
  viscosity solution (cite BarlesSouganidis1991) as the "portal" between [FP]'s discrete RL
  and continuous control. Pseudospectral (Fourier) approximation: $\|f-P_Nf\|_{L^2}\le
  N^{-s}|f|_{H^s}$ on the torus (full proof via Parseval).

### s06_star — `\PartTitle{THE DL-STARSYSTEM OF ORDER $n$}{DATA-NODES, INTERLINKS AND INQUIRY}\label{sec:star}` (12–14 pp.)
* Correspondence: [FP] pp.16 (Figure 1, Star-systematic configuration, "Start rudimentarily with 5
  nodes", "Inquiry towards D5, access to D1 and D2: try D1→D5, D2→D5, D1→D2→D5, D2→D1→D5",
  "learning links of links, notions: order of links", "Starlink Order 5", "Generalization to
  higher orders would but require a heavier computer", "Among the datasets are the
  vertex-intralinks").
* Definition `def:star:system`: complete symmetric digraph $\vec K_n$, intralinks (data), interlinks
  (kernels); TikZ figure of $\vec K_5$ in [FP]'s style plus a general-$n$ picture.
* Inquiry: path composition, joint inquiry kernel from a source set, Bayes-optimal inquiry;
  monotonicity of Bayes risk in the source set (adding nodes cannot hurt; proof).
* Proposition `prop:star:paths`: number of simple directed $u\to v$ paths with $m$ arcs
  $=(n-2)!/(n-m-1)!$, total $\sum_{j=0}^{n-2}(n-2)!/j!=\lfloor e\,(n-2)!\rfloor$ for $n\ge3$
  (proof); for $n=5$: $1+3+6+6=16$ (list the four paths named by [FP] among them). Walks:
  $(J-I)^m$ entries via spectral decomposition. Iterated line digraphs ("links of links",
  "order of links"): $|V(L^k(\vec K_n))|=n(n-1)^k$, arcs $n(n-1)^{k+1}$ (proof); simplicial view
  (clique complex of $K_n$ = $(n-1)$-simplex, $\binom{n}{j+1}$ $j$-faces).
* Error propagation along paths for Lipschitz maps / Wasserstein-Lipschitz kernels (proof);
  data processing along Markov paths $I(X_u;X_v)\le\min(I(X_u;X_w),I(X_w;X_v))$; strong
  data-processing / Dobrushin contraction coefficient (cite Dobrushin1956, Raginsky2016,
  PolyanskiyWu2017), submultiplicativity (proof for the Dobrushin TV coefficient);
  best inquiry path = shortest path with weights $-\ln\eta_e$: polynomial time (Dijkstra/
  Floyd–Warshall, cite Cormen2001) although the number of paths is $\lfloor e(n-2)!\rfloor$.
* Statistical path selection: held-out risks, Hoeffding + union bound over $|\Gamma|$ paths ⇒
  excess risk $\le\sqrt{2\ln(2|\Gamma|/\delta)/N}$ (state constants correctly); with Stirling,
  $N\gtrsim n\ln n/\varepsilon^2$ samples suffice (formalizes "heavier computer": also more data).
* Gauge-theoretic consistency (synchronization): linear interlinks $U_{uv}\in O(d)$, gauge
  action $U_{uv}\mapsto g_vU_{uv}g_u^{-1}$, holonomy, flatness on triangles ⇔ pure gauge
  ⇔ path-independent inquiry (full proof); Wilson-type energy $\sum_{\triangle}\|U_{\partial\triangle}-I\|_F^2$
  gauge invariant (proof); explicitly an *analogy* with lattice gauge theory (cite Wilson1974,
  JaffeWitten2006 only as context). Noisy synchronization: block matrix $Y=GG^\top+\sigma W$;
  spectral estimator; deterministic Davis–Kahan bound (cite YuWangSamworth2015) with full
  derivation, and with $\|W\|_{op}\le C\sqrt{nd}$ w.h.p. (cite BandeiraVanHandel2016) the error
  $\lesssim\sigma\sqrt{d/n}$ → 0 as $n\to\infty$ (more data-nodes ⇒ consistency; dimension costs
  $\sqrt d$). Connection Laplacian, Cheeger inequality (cite BandeiraSingerSpielman2013, Singer2011).
* Theorem `thm:star:hodge`: discrete Hodge decomposition on the clique complex of $K_n$:
  $C^1=\operatorname{im}\delta_0\oplus\ker\Delta_1\oplus\operatorname{im}\delta_1^*$ (full proof),
  harmonic part vanishes for $K_n$ (proof), application: (i) rewards/edge flows of s04 =
  gradient (loss-configuration) + curl; circulation around cycles comes only from curl;
  (ii) additive interlink consistency (HodgeRank, cite Jiang2011, Lim2020); link to the Hodge
  decomposition quoted in [FP] p.24 (as context, the Hodge conjecture stays open).

### s07_count — `\PartTitle{VARIATION OVER THE COUNT OF DATA-NODES}{EXCHANGEABILITY, SET FUNCTIONS, GRAPH LIMITS AND MEAN FIELD}\label{sec:count}` (11–13 pp.)
* Correspondence: [FP] "Start rudimentarily with 5 nodes", "Starlink Orders 1,...,5 work",
  "Generalization to higher orders", "Multiple observers, multi-agent RL", swarms, "Df as a
  continuum".
* Regimes R1–R5 (refer to `def:prelim:nodes`).
* Functions of a variable number of nodes: finite multisets $\mathcal M(\Xc)=\bigsqcup_n\Xc^n/S_n$.
  Theorem (prime encoding): for countable $\Xc$ with injection $c:\Xc\to\N$, every
  $f:\mathcal M(\Xc)\to\R$ equals $\rho(\sum_{x}\phi(x))$ with the single function
  $\phi(x)=\ln p_{c(x)}$ ($p_k$ the $k$-th prime), for ALL $n$ simultaneously (full proof by unique
  factorization; cite HardyWright2008). Continuous case: cite Zaheer2017 and the latent
  dimension lower bound of Wagstaff2019 (state carefully). $S_n$-equivariant linear maps
  $\R^n\to\R^n$ are exactly $aI+bJ$ ($n\ge2$; full proof) ⇒ parameter sharing independent of $n$.
* Empirical-measure functionals $F(\mu_n)$; Varadarajan (cite Kallenberg2002/Billingsley1999);
  rates: $\E W_1(\mu_n,\mu)\asymp n^{-1/d}$ for $d\ge3$ (cite FournierGuillin2015, Dudley1969) vs.
  MMD: $\E\|\mu_n-\mu\|_{\Hc_k}\le\sqrt{\E k(X,X)/n}$ (full proof) — dimension-free.
* Random node counts: Poisson($\lambda$) node process with high-dimensional marks; Campbell/Mecke
  (cite Kingman1993); $\E[N(N-1)]=\lambda^2$ interlinks (proof); thinning/superposition; zeta prior
  $\pi(n)=n^{-s}/\zeta(s)$, $s>1$, finite entropy (proof), code length $s\ln n+\ln\zeta(s)$.
* Unknown number of latent node classes: Dirichlet process / CRP, $\E K_N=\sum_{i=1}^N\frac{\alpha}{\alpha+i-1}\sim\alpha\ln N$
  (full proof), cite Ferguson1973, Pitman2006.
* Exchangeable interlink arrays and graph limits: Aldous–Hoover (cite Aldous1981, Hoover1979,
  Kallenberg2005), graphons, cut distance, Lovász–Szegedy limits (cite LovaszSzegedy2006,
  Lovasz2012); homomorphism densities as node-count-free statistics; random walk operator of a
  graphon.
* Mean-field (continuum of nodes): $n$ interacting node-learners
  $\dd\theta^i=\frac1n\sum_jb(\theta^i,\theta^j)\dd t+\sigma\dd B^i$; McKean–Vlasov limit and
  propagation of chaos with $\sup_{t\le T}\E|\theta^i_t-\bar\theta^i_t|^2\le C(T)/n$ for bounded
  Lipschitz $b$ (FULL proof by synchronous coupling + Gronwall; cite Sznitman1991,
  McKean1966); nonlinear Fokker–Planck limit PDE.

### s08_highdim — `\PartTitle{HIGH-DIMENSIONAL DATA AT A NODE}{CONCENTRATION, RANDOM MATRICES, SPARSITY AND INFINITE DIMENSION}\label{sec:highdim}` (11–13 pp.)
* Correspondence: [FP] "Neuro-image by IC-scan in higher-dimensions", "Feature-collection by
  VisionCNN captures many features", "Information density Df is without bound", "∞-information
  density", "feature identification".
* Regimes D1–D3. Concentration: Gaussian concentration for Lipschitz functions (cite
  Ledoux2001/Vershynin2018), norm concentration, near-orthogonality (proofs or precise cites).
* Johnson–Lindenstrauss lemma with FULL proof (Gaussian projections, $\chi^2$ MGF bounds,
  Dasgupta–Gupta constants $k\ge4(\varepsilon^2/2-\varepsilon^3/3)^{-1}\ln n$); the target
  dimension depends on $\ln$ of the number of points/nodes — interplay of count and dimension.
* Covariance in high dimension: Koltchinskii–Lounici effective-rank bound (cite);
  Marchenko–Pastur law (state, cite); spiked model and BBP transition with eigenvector overlap
  (state, cite BBP2005, Paul2007, BenaychGeorgesNadakuditi2011) ⇒ "feature identifiability
  threshold" proposition (as consequence of cited theorems).
* Sparse regression: Lasso; oracle inequality under restricted eigenvalue condition with FULL
  proof ($\|\hat\beta-\beta^*\|_2\le 3\lambda\sqrt s/\kappa$ when $\lambda\ge2\|X^\top\varepsilon\|_\infty/N$),
  plus the probability of the event for Gaussian noise (union bound) ⇒ rate
  $\sigma\sqrt{s\ln d/N}$; NP-hardness of exact best subset (cite Natarajan1995).
* Minimax curse of dimensionality (cite Stone1982, Tsybakov2009) vs. manifold hypothesis with
  intrinsic dimension $m$ (cite BickelLi2007, Kpotufe2011).
* Infinite-dimensional nodes (D3): Gaussian measures on separable Hilbert spaces,
  Karhunen–Loève (proof of $L^2$ convergence), Cameron–Martin (cite CameronMartin1944,
  Bogachev1998), Feldman–Hájek dichotomy (cite Feldman1958, Hajek1958): perfect discrimination
  ⇒ formal meaning of "∞-information density". Fully proved example: quadratic variation
  $Q_n$ of $\sigma B$ on $[0,1]$: $\E Q_n=\sigma^2$, $\Var Q_n=2\sigma^4/n$ ⇒ $Q_n\to\sigma^2$ in
  $L^2$, hence the laws of $\sigma_1B$ and $\sigma_2B$ ($\sigma_1\ne\sigma_2$) are mutually singular
  (proof: a.s. convergence along $n=2^k$ by Borel–Cantelli). Discrete-to-continuum error
  $\sigma^2\sqrt{2/n}$.
* Kernel methods: RKHS, representer theorem (proof), dimension-free complexity.

### s09_continuum — `\PartTitle{THE CONTINUUM}{$\mathcal{D}_f$ AS A CONTINUUM, PORTALS AND CONTINUUM COMPUTING}\label{sec:continuum}` (11–13 pp.)
* Correspondence: [FP] pp.16–18 ("Continuum supremacy", "Continuum computing", "Representation
  with ∞-information density", "Consider interface, or portal", "f is continuous at a if
  [∀ε>0: ∃δ>0: ...]. We seek to generalize. How might such a generalization read?",
  "Df as a continuum", "Statistics over machinal configurations", "Mathematical Machine",
  "Algorithms of the continuum", "Line → Manifolds, Stochastic processes → Manifold Stochastic
  Fluctuation processes", "Complex Analysis: formulation traversal Mandelbrot set",
  "Analysis on Manifolds: Greene's Theorem. Algebra of differentials d", Ricci flow, entropy).
* Definition: $\Df$ as a continuum = random element of a separable Banach/Hilbert function
  space on a domain or compact Riemannian manifold; "information density" via Kolmogorov
  ε-entropy; theorem: $H_\varepsilon$ of Sobolev/Hölder balls $\asymp\varepsilon^{-m/s}$ (cite
  KolmogorovTikhomirov1959); fully proved lower bound for 1-Lipschitz functions on $[0,1]$.
* Generalized continuity (answering [FP]'s question): topological continuity ⇔ ε–δ in metric
  spaces (proof); modulus of continuity, Hölder; weak continuity of kernels (Feller);
  continuity in probability / mean square; sample-path continuity: Kolmogorov–Chentsov (state,
  cite Kallenberg2002/RevuzYor1999); statistical continuity = qualitative robustness, Hampel's
  theorem (cite Hampel1971).
* Portals discrete ↔ continuum: Shannon sampling theorem (state + proof via Fourier series/
  Poisson summation for $L^2$ band-limited functions; cite Shannon1949); aliasing; multiresolution
  analyses and Jackson-type estimates (cite Mallat2009, Daubechies1992); Lax equivalence
  theorem (state, cite LaxRichtmyer1956); Barles–Souganidis (refer to sec:dynamics).
* Manifold stochastic fluctuation processes: Brownian motion on compact Riemannian manifolds
  with generator $\frac12\Delta_g$ (cite Hsu2002); Whittle–Matérn fields
  $(\kappa^2-\Delta_g)^{\alpha/2}u=W$ (cite Lindgren2011): $u=\sum_k(\kappa^2+\lambda_k)^{-\alpha/2}\xi_ke_k$,
  finite variance iff $\alpha>m/2$ using Weyl's law (proof given Weyl's law, cite for Weyl).
* Statistics of the continuum: Fisher information; de Bruijn identity
  $\frac{\dd}{\dd t}h(X+\sqrt tZ)=\frac12J(X+\sqrt tZ)$ (proof under stated regularity; cite
  Stam1959, CoverThomas2006); Perelman's $\mathcal F(g,f)=\int_M(R+|\nabla f|^2)e^{-f}\dd V$:
  with $u=e^{-f}$, $\mathcal F=\E_u[R]+J(u)$, $J$ = Fisher information (proof); monotonicity under
  the coupled flow (cite Perelman2002, no proof); context Poincaré conjecture (Milnor2006,
  Perelman2003) — no claims.
* Algebra of differentials: $d\circ d=0$ (proof in $\R^n$), Green's theorem (state), exact
  1-forms have zero circulation; Poincaré lemma (cite Lee2013); link to discrete Hodge theory
  (`thm:star:hodge`) and to loss-configuration rewards (`thm:walker:shaping`).
* Continuum computing: BSS machines over $\R$ (definition), $P_\R$, $NP_\R$, NP$_\R$-completeness
  of real polynomial feasibility (cite BSS1989, BCSS1998); the "Mathematical Machine" of [FP]
  formalized as a BSS machine; Mandelbrot set: escape lemma (full proof: $|c|\le2$, $|z_k|>2$ ⇒
  escape; and $|c|>2$ ⇒ escape), complement semi-decidable, the set itself not BSS-decidable
  (cite BSS1989/BCSS1998; Shishikura1998 for boundary dimension) — "traversal of the Mandelbrot
  set" formalized.

### s10_config — `\PartTitle{CALIBRATION, CONSTRUCTION AND THE CONFIGUROR}{NESTED DECISION PROBLEMS AND THE PRELIMINARY ALGORITHMS}\label{sec:config}` (10–12 pp.)
* Correspondence: [FP] pp.2–8, 12–13 (Learner-calibration DRL, Scoper of Parametrization DRL,
  Walker-calibration DRL, First Algorithmic Set-up 1–5, Algorithms 1–3, Third Preliminary
  Algorithm "Reinforcement Learning Configuror", "CNN-Encoder construction by greedy
  feature-identifier selection", "brute-force approach ... excessive computational cost",
  Architectures 1–2 legends of hyperparameters $n, r', \lambda_n, s, h_s$, CNN/RNN optimization,
  $a$, $p(a|s)$, $\pi_\theta(a|s)$).
* Bilevel/nested formalization: configuration space $\mathcal C$, inner learning map, outer
  objective $J(c)$; existence of optimal configurations (compactness + usc, proof);
  tower of MDPs (Configuror over Navigator); product-space reduction (proposition).
* Construction as an MDP on architecture space (states = partial architectures, actions = layer
  specs $(C_i,C_o,K)$ or stop), finite horizon Bellman recursion on a tree; brute-force count
  $\sum_{j\le m}q^j$; a metric on architectures ("distance between network specifications") and
  the architecture graph; navigation on it as a walker (refer to `def:walker:mdp`).
* Greedy feature-identifier selection: $F(S)=I(\Df;X_S)$ monotone submodular when features are
  conditionally independent given $\Df$ (full proof; cite KrauseGuestrin2005); greedy achieves
  $\ge(1-1/e)\mathrm{OPT}$ (FULL proof; cite Nemhauser1978); exact optimum NP-hard
  (cite Natarajan1995) and $(1-1/e)$ not improvable in polynomial time unless P=NP for maximum
  coverage (cite Feige1998) — link to [FP]'s P vs NP curriculum, no claims about P vs NP.
* Policy optimization: policy gradient theorem (full proof, finite MDP; cite Sutton2000);
  performance-difference lemma (full proof; cite KakadeLangford2002); natural gradient /
  Fisher–Rao metric (cite Kakade2001, Amari2016); PPO clipped surrogate objective defined
  precisely (cite Schulman2017); convergence literature: Holzleitner2020, Fan2020,
  WatkinsDayan1992, Singh2000; Robbins–Monro conditions (cite RobbinsMonro1951,
  KushnerYin2003); Monte Carlo exploring starts: convergence in general is open (cite
  SuttonBarto2018) and the partial result of Tsitsiklis2002.
* Formal versions of [FP]'s Algorithms 1, 2, 3 as `algorithm` boxes (titles "First
  Preliminary Algorithm (formal).", etc.) with mathematically precise steps and a final $\square$.

### s11_oagsi — `\PartTitle{OMNI-OBSERVANT ARTIFICIAL GENERAL SUPERINTELLIGENCE}{FROM HUTTER'S AIXI TO OAGSI}\label{sec:oagsi}` (16–20 pp.) — the culminating section
* Correspondence: [FP] p.26 (OAGSI [ALI NAJIB]: "Last problem. Project Objective...
  Query: Build the mathematics at a level that transcends those of the solutions to the
  millenium-problems.") and p.28 ("Momentary Order of Script-Coverage ... Artificial General
  Super Intelligence I (Marcus Hutters) → ... → Omni-Observant Artificial General Super
  Intelligence I (towards project Objective)"). Start from Hutter's AIXI.
* Hutter's framework (cite Hutter2005, Hutter2024): finite $\Ac$, $\mathcal E=\Ob\times\mathcal R$,
  histories, chronological (semi)measures, policies, discounted value, Bayes mixture
  $\xi=\sum_{\nu\in\Mc}w_\nu\nu$, dominance $\xi\ge w_\nu\nu$, AIXI with
  $w_\nu=2^{-K(\nu)}$ (Kraft ⇒ $\sum w\le1$), expectimax formula. Known facts with citations
  only: incomputability / limit computability, Pareto optimality and its triviality
  (Hutter2002, LeikeHutter2015), lack of asymptotic optimality (Orseau2010, Orseau2013),
  Thompson sampling asymptotically optimal in mean (Leike2016), knowledge-seeking agents
  (Orseau2013KSA), Legg–Hutter intelligence (LeggHutter2007), approximations (Veness2011).
* Theorem (on-policy merging): $\E^\pi_\mu\sum_{t\ge1}\KL(\mu(\cdot|h_{<t}a_t)\Vert\xi(\cdot|h_{<t}a_t))\le\ln(1/w_\mu)$
  (FULL proof via chain rule + dominance), corollaries (Pinsker; on-policy only).
* OAGSI interaction model (Definition `def:oagsi:env`): actions $a_t=(\lambda_t,m_t)$ with lens
  $\lambda_t\in\Lambda_t$ (navigation through observables) and motor action $m_t$;
  $\Lambda_t=\bigsqcup_{v\in V_t}\Lambda^{(v)}$ with growing node sets $V_t\subseteq V_{t+1}$
  (variation over count); percept $(o_t,r_t)$ with $o_t\in\Ob_{\lambda_t}$ Polish (possibly
  high-/infinite-dimensional); environment kernels; countable class $\Mc$; prior $w$.
* Definitions (`def:oagsi:omni`): expected information gain
  $\IG_t(\lambda)=\sum_\nu w_t(\nu)\KL(\nu(\cdot|h_{<t},\lambda)\Vert\xi_t(\cdot|h_{<t},\lambda))$
  (cite Lindley1956); omni-observance; asymptotic omniscience; asymptotic optimality in mean;
  OAGSI policy.
* Proposition: tempered universal prior $w_\nu\propto2^{-(1+\delta)K(\nu)}$ has finite entropy
  (proof using $\#\{\nu:K(\nu)=k\}\le2^k$) and still dominates; the plain universal prior has
  infinite entropy (remark; argue carefully or cite).
* Theorem `thm:oagsi:budget` (information budget): for every policy,
  $\E\sum_t\IG_t(\lambda_t)\le H(w)$ (full proof, chain rule for mutual information; careful
  about randomization independent of $\nu$).
* Theorem `thm:oagsi:omni` (omni-observance in static worlds): static observation kernels
  $\nu_\lambda$, countable lenses each available from a finite time, Polish observation spaces,
  $H(w)<\infty$, infinitely many (approximately) IG-greedy exploration steps ⇒ for every
  $\mu\in\Mc$ and every lens and bounded measurable test function,
  $\xi_t(\varphi\mid\lambda)\to\mu_\lambda(\varphi)$ $\mu$-a.s.; weak convergence of predictive laws
  for all lenses simultaneously. FULL proof: bounded martingales (`thm:prelim:levy`),
  $\Var_t(\nu_\lambda\varphi)\le2\|\varphi\|_\infty^2\IG_t(\lambda)$ (Pinsker), the budget theorem,
  non-vanishing of the true posterior: $\Prob_\mu(w_\infty(\mu)=0)=0$ (proof via
  $\E[\ind\{\nu=\mu\}\ind\{w_\infty(\mu)=0\}]=\E[w_\infty(\mu)\ind\{w_\infty(\mu)=0\}]=0$), and
  absolute continuity $\Prob_\mu\le\Prob/w_\mu$. Corollary: under lens-identifiability,
  $w_t(\mu)\to1$ (proof with $\sum_\nu w_\infty(\nu)=1$ a.s.).
* Theorem (quantitative; count and dimension): ε-grid priors per node ($\le(C/\varepsilon)^{d_v}$
  points), zeta prior on $n$ ⇒ $H(w)\le H(\pi_n)+\E[\sum_{v\le n}d_v]\ln(C/\varepsilon)$; hence
  $\E\#\{t\in T:\IG_t(\lambda_t)>\eta\}\le H(w)/\eta$ (proof). Interpretation: price of
  omni-observance linear in total dimension, logarithmic in resolution.
* Theorem (OAGSI in static worlds): rewards $\rho(\lambda,o)\in[0,1]$; ε_t-mixture of IG-greedy
  exploration and posterior-mean exploitation with independent coins, $\varepsilon_t\to0$,
  $\sum\varepsilon_t=\infty$, finite eventually-constant lens set ⇒ omni-observance and average
  regret → 0 $\mu$-a.s. (FULL proof: Borel–Cantelli II, Kolmogorov SLLN for independent bounded
  variables, convergence of predictive means).
* Theorem (no computable OAGSI over all computable deterministic environments): diagonalization
  (cite Legg2006), full proof; corollary: incomputability as for AIXI.
* General (history-dependent) environments: omni-observance at exploration times (theorem +
  proof adapting the above), and an explicit remark/example why predictions at non-exploration
  times need not converge.
* Quantum limits on omni-observance (context of [FP]'s QFT curriculum): Robertson's uncertainty
  relation (full proof via Cauchy–Schwarz; cite Robertson1929, NielsenChuang2010) ⇒ no single
  lens is sharp for non-commuting observables; informational completeness needs $\ge d^2$
  POVM outcomes for a $d$-level system (proof by dimension count).
* The OAGSI problem: precise open problems (existence/computability for structured classes,
  minimax rates in $(H(w),n,d)$, continuum limit $n\to\infty$, quantum version). State plainly:
  [FP]'s query "build the mathematics at a level that transcends those of the solutions to the
  millennium-problems" is not addressed by any claim here; the Millennium problems remain open.

### s12_millennium — `\PartTitle{THE MILLENNIUM PRIZE PROBLEMS AS A CURRICULUM}{DEFINITIONS, CORRECTIONS AND THE SURROUNDING ESTABLISHED MATHEMATICS}\label{sec:millennium}` (14–18 pp.)
Purpose: [FP] pp. 18–26 quote, as its "mathematical curriculum" ("Regard ClayMath reference-list
of ClayMath Millenium Problem essays as mathematical curriculum", p. 20), the official problem
descriptions of the Clay Mathematics Institute (cite CMI2006 and the essays Fefferman2006,
Cook2006, Deligne2006, Wiles2006, Bombieri2006, JaffeWitten2006, Milnor2006; Collatz:
Lagarias1985). This section makes that quoted mathematics rigorous. For EACH problem give, in
this order: (i) the precise definitions (as in the official description quoted by [FP]), (ii) the
established mathematics of its circle that is elementary enough to prove here (WITH full proofs),
and the deeper established theorems (stated precisely, cited, "We do not reproduce the proof"),
(iii) a `remark` "Correction to {\cite[p.~k]{FP}}" wherever [FP]'s transcription is wrong or
incomplete (check every claim against source/FP_text.txt and the official description),
(iv) the role that this circle of mathematics plays elsewhere in the paper (refer to sections by
`\ref{sec:...}` and to registry labels only), (v) the status: open (Poincaré: proved by Perelman).
NEVER claim progress on any open problem; [FP]'s optimistic statements (e.g. p. 18, "Riemann
Hypothesis. This, in fact, is not at all difficult") get a neutral remark that the problem is open.
Note the clash of symbols: in Fefferman's description n is the space dimension; in this paper n is
the node count — write the space dimension as $m$ (with $m=3$) and say so once.
* Correspondence paragraph quoting [FP] pp. 18–26 (the list of sub-problems p. 18–19, the
  "Main Referential" lists, the quoted official descriptions) with page numbers.
* Navier–Stokes (Fefferman2006): Definition `def:millennium:ns` displaying the conditions
  (0.1)–(0.11) (each display labelled `eq:millennium:ns1` … `eq:millennium:ns11`, and say that
  (12.k) corresponds to (0.k) of the official description): equations (0.1)–(0.3) on
  $\R^m\times[0,\infty)$ with viscosity $\nu>0$, decay of data (0.4)–(0.5), smoothness (0.6), bounded
  energy (0.7), periodic setting (0.8)–(0.11); the Euler equations ($\nu=0$). Problems (A)–(D) as
  `problem` environments `prob:millennium:nsA`…`nsD` (statement (B) uses (0.1), (0.2), (0.3), (0.10),
  (0.11) only). Lemma `lem:millennium:periodic` with proof: a smooth $\Z^3$-periodic $u^\circ$ satisfying
  the decay (0.4) vanishes identically (so a reading of (B) with (0.4) would be trivial — compare the
  correction in sec:dynamics). Fully proved established facts for SMOOTH periodic solutions with
  $f=0$: energy identity $\frac{d}{dt}\frac12\|u\|_{L^2}^2=-\nu\|\nabla u\|_{L^2}^2$ (proof by integration by
  parts on the torus, using div u = 0), hence energy decay; conservation of energy for smooth Euler
  solutions. Cited (survey Fefferman2006): Leray's global weak solutions, local-in-time smooth
  solutions, global regularity in two space dimensions. Role: currents in sec:dynamics.
* P versus NP (Cook2006): Definition `def:millennium:np`: Turing machine
  $M=(Q,\Sigma,\Gamma,\delta,q_0,q_{\mathrm{acc}},q_{\mathrm{rej}})$ as in Cook's description, configurations,
  computation on input $w$, acceptance, $t_M(w)$, $T_M(n)$, polynomial time
  ($\exists k\,\forall n: T_M(n)\le n^k+k$), the class P; checking relations $R\subseteq\Sigma^*\times\Sigma_1^*$,
  the language $L_R=\{w\#y:R(w,y)\}$ with a separator $\#\notin\Sigma\cup\Sigma_1$, polynomial-time checking
  relations, the class NP. Proposition P ⊆ NP with full proof. Cited: NP equals nondeterministic
  polynomial time; Cook–Levin (SAT is NP-complete) (Cook2006, AroraBarak2009 or Sipser1997 —
  grep refs.bib). Remark "Correction to [FP, pp. 23–24]" ([FP]'s definition of NP names no defined
  object and omits the separator; check the text). Role: NP-hardness and inapproximability in
  sec:config, P_R versus NP_R in sec:continuum (BSS); no claim.
* Hodge (Deligne2006): almost complex structure $J$ ($J^2=-1$), complex manifolds, the decomposition
  $A^k=\bigoplus_{p+q=k}A^{p,q}$, $d=\partial+\bar\partial$; Lemma with proof:
  $\partial^2=\bar\partial^2=\partial\bar\partial+\bar\partial\partial=0$; Definition
  `def:millennium:hodge`: $H^{p,q}$ = closed (p,q)-forms modulo $\partial\bar\partial A^{p-1,q-1}$ (as in
  Deligne's description; Bott–Chern), Hodge filtration $F^p$, Hodge classes
  $H^{2p}(X,\Q)\cap H^{p,p}$, algebraic cycles and their classes cl(Z) (cite); Theorem
  `thm:millennium:hodgedec` (Hodge decomposition and Hodge symmetry for COMPACT KÄHLER manifolds;
  cite a standard text, e.g. Voisin2002 "Hodge Theory and Complex Algebraic Geometry I", CUP, or
  GriffithsHarris1978 "Principles of Algebraic Geometry", Wiley — add to bib/s12_millennium.bib
  only if sure of the data); Lemma with proof: for compact Kähler $X$,
  $H^{2p}(X,\Q)\cap H^{p,p}=H^{2p}(X,\Q)\cap F^p$; statement of the Hodge conjecture; Remark "Correction
  to [FP, p. 24]": the natural map $\bigoplus_{p+q=n}H^{p,q}\to H^n(X,\C)$ is not an isomorphism for
  arbitrary complex analytic $X$ (proof with $X=\C$, $n=1$: $[dz]\ne0$ in $H^{1,0}$ but
  $H^1_{dR}(\C)=0$); compactness and the Kähler condition are needed. Role: the discrete Hodge
  decomposition of edge flows (`thm:star:hodge`) is a finite-dimensional theorem of linear algebra
  and an analogue only.
* BSD (Wiles2006): Definition `def:millennium:bsd`: elliptic curve $E:y^2=x^3+ax+b$ over $\Q$,
  discriminant $\Delta=-16(4a^3+27b^2)\neq0$, $N_p$, $a_p$, the incomplete L-series
  $L(E,s)=\prod_{p\nmid2\Delta}(1-a_pp^{-s}+p^{1-2s})^{-1}$; cited: Mordell–Weil theorem
  $E(\Q)\cong\Z^r\oplus E(\Q)_{\mathrm{tors}}$ (e.g. Silverman's GTM 106), Faltings' theorem for genus
  $\ge2$ ([FP]'s unattributed statement), Hasse's bound $|a_p|\le2\sqrt p$; Proposition with full proof:
  the Euler product converges absolutely for $\operatorname{Re}s>3/2$ (Hasse ⇒ $1-a_pT+pT^2=(1-\alpha_pT)
  (1-\beta_pT)$ with $|\alpha_p|=|\beta_p|=\sqrt p$); analytic continuation via modularity (cite
  Wiles1995/TaylorWiles1995/BCDT2001 only if sure; otherwise Wiles2006); statement of BSD; Remark
  `rem:millennium:bsd` "Correction to [FP, pp. 25–26]" (Weierstrass model $y^2=x^3+ax+b$; the product
  runs over $p\nmid2\Delta$; convergence for Re s > 3/2; holomorphic continuation).
* Riemann hypothesis (Bombieri2006): Definition `def:millennium:zeta`: $\zeta(s)=\sum n^{-s}$,
  Re s > 1; Euler product with full proof; meromorphic continuation with a simple pole at 1,
  functional equation, trivial zeros (cite); the hypothesis. Remark on [FP] p. 18's sentence
  "This, in fact, is not at all difficult" (neutral: open). Role: only $s>1$ is used, as the
  normalizing constant and entropy $\ln\zeta(s)-s\zeta'(s)/\zeta(s)$ of the zeta prior on the node count
  (sec:count, sec:oagsi); prove that entropy formula here if not proved elsewhere (it is elementary).
* Yang–Mills (JaffeWitten2006): classical Yang–Mills: connection on a principal bundle (or, in a
  trivialization, a Lie-algebra-valued 1-form $A$), curvature $F=dA+A\wedge A$, the action
  $\int\operatorname{tr}F\wedge*F$, gauge invariance (proof of $F\mapsto g^{-1}Fg$ in the matrix case);
  lattice gauge theory on a finite graph (Wilson action) as the bridge to the gauge theory on the
  DL-StarSystem (sec:star) — an ANALOGY; mass gap = spectral gap of the Hamiltonian; statement of the
  problem (Osterwalder–Schrader / Wightman axioms, cited). The [FP] quotation "position and velocity of
  a particle are noncommuting operators" is Jaffe–Witten's sentence quoted in [FP]; link to the
  quantum part of sec:oagsi.
* Poincaré (Milnor2006): statement; Perelman's proof (Perelman2002, Perelman2003) via Hamilton's Ricci
  flow (Hamilton1982) — cite; Remark: "compact" must mean closed (compact without boundary) and
  connected (counterexamples: the closed 3-ball, $S^3\sqcup S^3$); classification of closed surfaces as
  context ([FP] quotes Milnor on surfaces). Role: Perelman's $\mathcal F$-functional and Fisher information
  in sec:continuum.
* Collatz (Lagarias1985; listed in [FP], not a Millennium problem): statement; Proposition with
  full proof (Terras–Everett parity lemma): for the map $T(m)=m/2$ (m even), $(3m+1)/2$ (m odd), the
  map $m\bmod2^k\mapsto(T^j(m)\bmod2)_{j<k}$ is a bijection $\Z/2^k\Z\to\{0,1\}^k$; cited: undecidability of
  generalized Collatz problems (Conway1972). Role: a computable deterministic environment whose
  long-run behaviour is unknown (sec:oagsi diagonalization context).
* A closing remark "On the sources quoted in [FP]" (neutral bibliographic observations, e.g. which
  essay a quoted passage comes from), and a short closing paragraph on where the node count n and the
  dimension enter (space dimension m, input length, complex dimension) — keep it brief and honest.

### s13_plan — written later by the coordinator (curriculum mapping).
