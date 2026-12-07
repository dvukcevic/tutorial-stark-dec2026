*A three-hour tutorial presented by [Philip B. Stark](https://statistics.berkeley.edu/people/philip-b-stark) at [Monash University](https://www.monash.edu/).*

## Overview

Data are often analysed using parametric models that change the subject: the statistical null does not capture the scientific null and may even contradict how the data were collected. That results in a Type III error – testing a statistical null that has little to do with the scientific null. In many cases, an analysis that honours the real problem can be based on permutation or randomisation tests. Moreover, permutation and randomisation tests are easier to explain, teach, and reason about. This is not a new idea: it goes back at least to Fisher (1935) and Pitman (1937), but has been extended substantially. This interactive tutorial will explore how permutation and randomisation tests put experimental design and null hypotheses front and centre.

Topics include:

- simulation, randomisation, and permutation tests,
- Monte Carlo permutation tests versus “full group” permutation tests,
- exact Monte Carlo p-values,
- nonparametric combinations of tests,
- numerical issues and the quality of pseudorandom number generators (PRNGs),
- permutation confidence sets for a shift parameter in the two-sample problem,
- permutation confidence sets for the average treatment effect in RCTs with binary treatments and binary outcomes, and
- a brief discussion of the connection between permutation tests and conformal prediction.

The tutorial includes software demos and hands-on coding exercises.

> **NOTE:**
>
> Designed especially for PhD students, junior academic staff, and researchers familiar with classical statistics. No prior experience with randomisation testing is required.

## Content

1.  [Design, nulls & test inversion](01_notes_and_lab.llms.md)
2.  [Monte Carlo computation & reproducibility gotchas](02_notes_and_lab.llms.md)
3.  [Broader test structures & conformal teaser](03_notes_and_lab.llms.md)

## Setup & prerequisites

- **Software environment:** `[TODO: Specify R or Python version, key packages, and how participants access notebooks/scripts]`

- **Pre-session check:** `[TODO: Add a quick command or snippet to verify packages and random number generation work smoothly]`

## Further reading

- `[TODO: Add links/citations to papers]`
- `[TODO: Add links to other online resources]`

## Licence

[![Creative Commons License](https://licensebuttons.net/l/by-sa/4.0/88x31.png)](http://creativecommons.org/licenses/by-sa/4.0/)\
This work is licensed under a [Creative Commons Attribution-ShareAlike 4.0 International License](http://creativecommons.org/licenses/by-sa/4.0/).

## Acknowledgements

Thanks to… `[TODO: add any info here]`

This website is built with [Quarto](https://quarto.org).

Back to top

## Reuse

[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)

## Copyright

© 2026 Philip B. Stark

## Citation

BibTeX citation:

``` quarto-appendix-bibtex
@online{stark2026,
  author = {Stark, Philip B.},
  title = {Permutation \& {Randomisation} {Tests} in {Practice}},
  date = {2026-12-10},
  url = {https://dvukcevic.github.io/tutorial-stark-dec2026/},
  langid = {en}
}
```

For attribution, please cite this work as:

Stark, Philip B. 2026. “Permutation & Randomisation Tests in Practice.” December 10. <https://dvukcevic.github.io/tutorial-stark-dec2026/>.
