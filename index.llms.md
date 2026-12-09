*A three-hour tutorial presented by [Philip B. Stark](https://statistics.berkeley.edu/people/philip-b-stark) at the [Department of Econometrics & Business Statistics](https://www.monash.edu/business/ebs) at [Monash University](https://www.monash.edu/).*

## Overview

Data are often analysed using parametric models that change the subject: the statistical null does not capture the scientific null and may even contradict how the data were collected. That results in a Type III error – testing a statistical null that has little to do with the scientific null. In many cases, an analysis that honours the real problem can be based on permutation or randomisation tests. Moreover, permutation and randomisation tests are easier to explain, teach, and reason about. This is not a new idea: it goes back at least to Fisher (1935) and Pitman (1937), but has been extended substantially. This interactive tutorial will explore how permutation and randomisation tests put experimental design and null hypotheses front and centre.

Topics include:

- simulation, randomisation, and permutation tests,
- Monte Carlo permutation tests versus “full group” permutation tests,
- exact Monte Carlo p-values,
- nonparametric combinations of tests,
- numerical issues and the quality of pseudorandom number generators (PRNGs),
- permutation confidence sets for a shift parameter in the two-sample problem,
- permutation confidence sets for the average treatment effect in RCTs with binary treatments and binary outcomes.

The tutorial includes software demos and hands-on coding exercises.

> **NOTE:**
>
> Designed especially for PhD students, junior academic staff, and researchers familiar with classical statistics. No prior experience with randomisation testing is required.

## Content

The tutorial is organized into the following sections:

1.  [Key ideas in this tutorial](notebook-01-key-ideas.llms.md)
2.  [Randomized tests](notebook-02-randomized-tests.llms.md)
3.  [Motivating example for permutation/randomization tests: an RCT](notebook-03-motivating-example-rct.llms.md)
4.  [The k-sample problem and RCTs](notebook-04-k-sample-problem-rcts.llms.md)
5.  [Pseudo-random number generators and pseudorandom sampling](notebook-05-pseudorandom-number-generators.llms.md)
6.  [Hypothesis tests based on Monte Carlo](notebook-06-monte-carlo-tests.llms.md)
7.  [Case study: Gender Bias in Student Evaluations of Teaching](notebook-07-gender-bias-case-study.llms.md)
8.  [Combining tests](notebook-08-combining-tests.llms.md)
9.  [Nonparametric combination of tests (NPC): combining dependent tests](notebook-09-npc-dependent-tests.llms.md)
10. [Permutation tests in greater generality](notebook-10-permutation-tests-general.llms.md)

The original version of the content is in the [Monash26.ipynb](https://github.com/pbstark/StatNotes/blob/main/Monash26.ipynb) Jupyter notebook, available in the [StatNotes](https://github.com/pbstark/StatNotes) repository.

## Licence

[![Creative Commons License](https://licensebuttons.net/l/by-nc-sa/4.0/88x31.png)](http://creativecommons.org/licenses/by-nc-sa/4.0/)\
This work is licensed under a [Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License](http://creativecommons.org/licenses/by-nc-sa/4.0/).

## Acknowledgements

Many thanks to [Damjan Vukcevic](https://damjan.vukcevic.net/) for feedback on the material, for converting the Jupyter notebook into a Quarto website, and converting the Python examples into R.

Back to top

## Reuse

[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)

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
