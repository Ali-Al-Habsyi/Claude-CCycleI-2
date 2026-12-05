# Mathematical Foundations for Omni-Intelligence (formal file)

This directory has the LaTeX sources of the formalization of
`FINAL_PROPOSAL__PRIME_FILE_ (2).pdf` ([FP]) in higher mathematics and statistics.
The compiled paper is `../FINAL_PROPOSAL__MATHEMATICAL_FORMALIZATION.pdf` (320 pages).

## Contents

| File | Content |
|---|---|
| `preamble.tex` | Typography of [FP]: pdfTeX, Computer Modern 12pt, A4 two-sided, the same text block, `fancyhdr` rules, `biblatex`, `hyperref` |
| `sections/s00_front.tex` | Title block, abstract, principle of formalization, plan of the paper |
| `sections/s01_prelim.tex` | 1. Measure, probability, information; the data-node system and its regimes of node count (R1–R5) and dimension (D1–D3); dictionary between [FP] and the formal objects |
| `sections/s02_lenses.tex` | 2. Reality, observers and lenses as Markov kernels; Blackwell order, sufficiency, pre-filters, simulation and mirages |
| `sections/s03_obscnn.tex` | 3. The obs-CNN tree, CombPer, loss tensors, recurrent encoders and the feature filtration |
| `sections/s04_walker.tex` | 4. The walker: MDPs, POMDPs, loss-configuration rewards, occupation polytope, platforms and sensors |
| `sections/s05_dynamics.tex` | 5. Matrix exponentials, Jordan forms, transient growth, CTMCs, currents and Navier–Stokes |
| `sections/s06_star.tex` | 6. The DL-StarSystem of order n: interlinks, path counts, gauge synchronization, discrete Hodge theory |
| `sections/s07_count.tex` | 7. Variation over the count of data-nodes: exchangeability, set functions, graph limits, mean field |
| `sections/s08_highdim.tex` | 8. High-dimensional data at a node: concentration, random matrices, sparsity, infinite dimension, domain constants |
| `sections/s09_continuum.tex` | 9. The continuum: metric entropy, portals, Gaussian channels, continuum computing |
| `sections/s10_config.tex` | 10. Calibration, construction and the configuror as nested decision problems |
| `sections/s11_oagsi.tex` | 11. From Hutter's AIXI to Omni-Observant Artificial General Superintelligence (OAGSI) |
| `sections/s12_millennium.tex` | 12. The Millennium Prize Problems as reproduced in [FP]: definitions, corrections, surrounding mathematics |
| `sections/s13_plan.tex` | 13. The plan of script-coverage, formalized |
| `refs.bib` | Bibliography (254 entries) |
| `SPEC.md` | Drafting specification: notation, label registry, section contracts |

The sources hold 345 theorems, propositions, lemmas and corollaries and 102 definitions. Each
is either proved, or attributed to the literature with a precise citation. The open problems
quoted in [FP] are stated precisely and are not claimed to be solved.

## Building

```bash
./assemble.sh               # full paper -> main.pdf (pdflatex, biber, pdflatex x2) with checks
./build_section.sh s06_star # one section on its own -> _test_s06_star.pdf
```

Both scripts need a TeX Live installation with `biber`. They report LaTeX errors, undefined
references and citations, multiply defined labels, floats too large for the page, overfull
boxes over 5pt and biber warnings.
