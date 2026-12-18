# Data-Scientific Foundations for Omni-Intelligence (Formal File III)

This directory has the LaTeX sources of the third formalization of
`FINAL_PROPOSAL__PRIME_FILE_ (2).pdf` ([FP]). It works in higher data science, and only in higher
data science: statistical learning theory, the theory of machine learning, high-dimensional data,
algorithmic data science, the geometry and topology of data, the acquisition and quality of data and
inference from it, and universal prediction from Hutter's AIXI to Omni-Observant Artificial General
Superintelligence (OAGSI). The first formal file ([FF1], higher mathematics and statistics) is in
`../MATHEMATICAL_FORMALIZATION/`, the second ([FF2], stochastics, statistics, financial mathematics
and econometrics) in `../STOCHASTIC_FORMALIZATION/`.
The compiled paper is `../FINAL_PROPOSAL__DATA_SCIENCE_FORMALIZATION.pdf` (@PAGES@ pages).

## Contents

| File | Content |
|---|---|
| `preamble.tex` | Typography of [FP]: pdfTeX, Computer Modern 12pt, A4 two-sided, the text block of [FP] with its header and footer rules and page numbers at the positions they have there (measured to 0.01pt), `fancyhdr`, `biblatex`, `hyperref` |
| `sections/s00_front.tex` | Title block, abstract, principle of formalization, plan of the paper, standing conventions on the node count and the dimension |
| `sections/s01_prelim.tex` | 1. Preliminaries of data science. Data and the learning problem; concentration; finite classes, VC dimension, Rademacher complexity and stability; no free lunch and minimax lower bounds; databases, the as-of join, time-delay and record linkage; the data-node system with its regimes of node count (R1–R5) and dimension (D1–D3); dictionary between [FP] and the formal objects |
| `sections/s02_lenses.tex` | 2. Lenses as data acquisition. Acquisition operators; the blueprint as an adaptive data pipeline; compressed sensing; optimal experimental design; active learning; Shapley values of data and features; simulation, mirages and distribution shift; encodings and information loss |
| `sections/s03_obscnn.tex` | 3. Cross-observation as representation learning. Convolution, equivariance and weight sharing; the obs-CNN tree; approximation and generalization of networks; recurrent networks and spectral learning of hidden Markov models; attention; multi-view learning; kernel mean embeddings; CombPer loss tensors; generative models |
| `sections/s04_walker.tex` | 4. The walker as a reinforcement learner. Markov decision processes and loss-configuration rewards; sample complexity with a generative model; exploration and regret; function approximation; policy optimization; off-policy evaluation; imitation; occupation measures; partial observability; Markov games; robust and constrained walkers |
| `sections/s05_dynamics.tex` | 5. Learning dynamics from data. Least squares from one trajectory; sparse identification of vector fields; Koopman operators and dynamic mode decomposition; the Fibonacci recurrence and the Jordan block as data; realization; data-driven control and the fundamental lemma; delay embeddings and reservoirs; data assimilation |
| `sections/s06_star.tex` | 6. The DL-StarSystem as graph data. Spectral graph theory; random walks and PageRank; the clique complex and a discrete Green identity; HodgeRank and the Bradley–Terry–Luce model; synchronization of clocks; the stochastic block model; message passing and its limits; inquiry paths as path coefficients |
| `sections/s07_count.tex` | 7. Variation over the count of data-nodes. One-shot averaging; federated and decentralized learning; robust aggregation; many annotators; multi-task and meta-learning; inputs with a variable number of nodes; sampling nodes; streams and counting; missing data; privacy |
| `sections/s08_highdim.tex` | 8. High-dimensional data at a node. Concentration of distances; random projections; principal subspaces, POD and sketches; spiked covariance and sparse PCA; sparse regression; matrix completion; kernels; intrinsic dimension; interpolation and double descent; domain constants and invariances |
| `sections/s09_continuum.tex` | 9. The continuum as data. Nets and the price of a continuum; sampling, quadrature and reconstruction; functional data analysis; Gaussian processes; optimal transport; persistent homology; Fréchet means; operator learning; diffusion models; information density |
| `sections/s10_config.tex` | 10. Calibration, model selection and the configuror. Stochastic first-order methods; momentum and the Jordan block; implicit regularization; cross-validation; hyperparameter search; golden-section and Fibonacci search; calibrated prediction; calibrating simulators; conformal prediction; ensembles; boosting; greedy feature identification; the three preliminary algorithms of [FP] |
| `sections/s11_oagsi.tex` | 11. Omni-Observant Artificial General Superintelligence: from Hutter's AIXI to OAGSI as universal learning from data. Bayes mixtures and AIXI; computable mixtures and compressors; expert advice; the Littlestone dimension; Occam's razor, compression and MDL; PAC-Bayes and the universal prior; omni-observance; the information budget; pooling and markets; budgeted acquisition; learning curves; impossibility results |
| `sections/s12_millennium.tex` | 12. The Millennium Prize Problems and data. Precise statements and corrections of [FP]'s reproductions, and the data-scientific mathematics around each problem (snapshots and POD, zeros as data, lattice configurations, computational limits of learning, tables of varieties and curves, homology from samples, stopping times as data) |
| `sections/s13_plan.tex` | 13. The plan of script-coverage, from Hutter's universal artificial intelligence to OAGSI, as curriculum learning and information retrieval. Prerequisite orders and coverage; knowledge tracing; choosing the next script; retrieval over bibliographies; sketches of a corpus |
| `refs.bib` | Bibliography (@ENTRIES@ entries, of which @CITED@ are cited) |
| `SPEC.md` | Drafting specification: notation, label registry, section contracts |

The sources hold @THM@ theorems, propositions, lemmas and corollaries, @DEF@ definitions, @EX@
worked examples and @ALG@ algorithms. Each statement is either proved in full or attributed to the
literature, or to [FF1] or [FF2] by number, with a precise citation. Every section treats both the count of data-nodes
(fixed, random, growing, infinite or a continuum) and the dimension of the data at each node (fixed,
growing or infinite). The open problems quoted in [FP], the Millennium Prize Problems among them, are
stated precisely and are not claimed to be solved.

## Building

```bash
./assemble.sh                 # full paper -> main.pdf (pdflatex, biber, pdflatex x2) with checks
./build_section.sh s08_highdim  # one section on its own -> _test_s08_highdim.pdf
```

Both scripts need a TeX Live installation with `biber`. They report LaTeX errors, undefined
references and citations, multiply defined labels, floats too large for the page, overfull
boxes over 5pt and biber warnings.
