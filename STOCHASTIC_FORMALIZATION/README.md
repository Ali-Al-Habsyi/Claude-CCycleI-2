# Stochastic, Financial and Econometric Foundations for Omni-Intelligence (Formal File II)

This directory has the LaTeX sources of the second formalization of
`FINAL_PROPOSAL__PRIME_FILE_ (2).pdf` ([FP]). It works in higher stochastics and statistics,
financial mathematics and econometrics. The first formal file ([FF1]), in higher mathematics and
statistics, is in `../MATHEMATICAL_FORMALIZATION/`.
The compiled paper is `../FINAL_PROPOSAL__STOCHASTIC_FINANCIAL_ECONOMETRIC_FORMALIZATION.pdf` (426 pages).

## Contents

| File | Content |
|---|---|
| `preamble.tex` | Typography of [FP], shared with [FF1]: pdfTeX, Computer Modern 12pt, A4 two-sided, the same text block, `fancyhdr` rules, `biblatex`, `hyperref` |
| `sections/s00_front.tex` | Title block, abstract, principle of formalization, plan of the paper, standing convention on the node count and the dimension |
| `sections/s01_prelim.tex` | 1. Stochastic preliminaries. Filtrations and stopping times; martingales and Ville's inequality; information measures; concentration over many nodes; the data-node system with its regimes of node count (R1–R5) and dimension (D1–D3); dictionary between [FP] and the formal objects |
| `sections/s02_lenses.tex` | 2. Information structures and the value of observation. Lenses as statistical experiments; Blackwell's order and Le Cam's deficiency; the Kelly value of a lens; the insider's additional utility; rational inattention; simulation and mirages |
| `sections/s03_obscnn.tex` | 3. Cross-observation as statistical feature extraction. The obs-CNN tree; U-statistics of the CombPer loss tensors; permutation tests; Kalman, hidden Markov and GARCH filters; learning from dependent data |
| `sections/s04_walker.tex` | 4. The walker as an economic agent. Markov decision processes; loss-configuration rewards; dynamic discrete choice and the identification of payoffs; structural estimation; bandits, optimal stopping and Gittins indices; obstacles; occupation measures |
| `sections/s05_dynamics.tex` | 5. Linear stochastic dynamics. Ornstein–Uhlenbeck processes and the Lyapunov equation; VARs with stationary, unit and explosive roots; the Fibonacci computations of [FP] corrected; cointegration; sampling and aliasing; Markov generators and the embedding problem; exit problems |
| `sections/s06_star.tex` | 6. The DL-StarSystem as a network of markets. Inquiry paths; absence of arbitrage as flatness of a connection; the statistical Hodge decomposition; Granger and variance-decomposition networks; Gaussian graphical models; clearing |
| `sections/s07_count.tex` | 7. Variation over the count of data-nodes. Collective risk and Lundberg's inequality; de Finetti's theorem; panels and the incidental-parameter problem; arbitrage pricing theory; false-discovery control; exact laws of large numbers |
| `sections/s08_highdim.tex` | 8. High-dimensional data at a node. The Marchenko–Pastur law; Ledoit–Wolf and James–Stein shrinkage; the minimum-variance portfolio; the Lasso and double machine learning; the Frisch–Waugh–Lovell theorem; infinite dimension and domain constants |
| `sections/s09_continuum.tex` | 9. The continuum in continuous time. Fundamental theorems of asset pricing; Black–Scholes–Merton; realized variance under noise and asynchronous trading; HJM term structures; the Kalman–Bucy filter; information throughput; multilevel Monte Carlo |
| `sections/s10_config.tex` | 10. Calibration, estimation and the configuror. Calibration as an inverse problem; extremum and two-step estimators; model selection; stochastic approximation; policy gradients; bandit search; the three preliminary algorithms of [FP] |
| `sections/s11_oagsi.tex` | 11. From Hutter's AIXI to Omni-Observant Artificial General Superintelligence (OAGSI). Dominance; universal betting; merging; the information budget; the value of omni-observance; a diagonal theorem; teams of observers and markets of informed traders |
| `sections/s12_millennium.tex` | 12. The Millennium Prize Problems as reproduced in [FP]. Precise statements, corrections, and the probability and statistics around them |
| `sections/s13_plan.tex` | 13. The plan of script-coverage, from Hutter's book to OAGSI, as stochastic scheduling and optimal stopping. Smith's rule and Gittins indices; sequential reading (SPRT); reading before a deadline; adaptive coverage; coverage tables |
| `refs.bib` | Bibliography (549 entries, of which 437 are cited) |
| `SPEC.md` | Drafting specification: notation, label registry, section contracts |

The sources hold 427 theorems, propositions, lemmas and corollaries and 104 definitions. Each
is either proved in full or attributed to the literature with a precise citation. Every section
treats both the count of data-nodes (fixed, random, growing or infinite) and the dimension of the
data at each node (fixed, growing or infinite). The open problems quoted in [FP] are stated
precisely and are not claimed to be solved.

## Building

```bash
./assemble.sh               # full paper -> main.pdf (pdflatex, biber, pdflatex x2) with checks
./build_section.sh s06_star # one section on its own -> _test_s06_star.pdf
```

Both scripts need a TeX Live installation with `biber`. They report LaTeX errors, undefined
references and citations, multiply defined labels, floats too large for the page, overfull
boxes over 5pt and biber warnings.
