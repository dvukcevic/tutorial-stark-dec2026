# Permutation & randomisation tests in practice

A three-hour tutorial presented on 10 December 2026 by
[Philip B. Stark][philip] at the
[Department of Econometrics & Business Statistics][ebs] at
[Monash University][monash].

[philip]: https://statistics.berkeley.edu/people/philip-b-stark
[ebs]: https://www.monash.edu/business/ebs
[monash]: https://www.monash.edu/


## Overview

Data are often analysed using parametric models that change the subject: the
statistical null does not capture the scientific null and may even contradict
how the data were collected. That results in a Type III error – testing a
statistical null that has little to do with the scientific null. In many cases,
an analysis that honours the real problem can be based on permutation or
randomisation tests. Moreover, permutation and randomisation tests are easier
to explain, teach, and reason about. This is not a new idea: it goes back at
least to Fisher (1935) and Pitman (1937), but has been extended substantially.
This interactive tutorial will explore how permutation and randomisation tests
put experimental design and null hypotheses front and centre.

Topics include:

- simulation, randomisation, and permutation tests,
- Monte Carlo permutation tests versus “full group” permutation tests,
- exact Monte Carlo p-values,
- nonparametric combinations of tests,
- numerical issues and the quality of pseudorandom number generators (PRNGs),
- permutation confidence sets for a shift parameter in the two-sample problem,
- permutation confidence sets for the average treatment effect in RCTs with
  binary treatments and binary outcomes.

The tutorial includes software demos and hands-on coding exercises. No
prior experience with randomisation testing is required.

The original version of the content is in the [Monash26.ipynb](https://github.com/pbstark/StatNotes/blob/main/Monash26.ipynb) Jupyter notebook, available in the [StatNotes](https://github.com/pbstark/StatNotes) repository.


## Dependencies and required versions

The website is built with [Quarto](https://quarto.org/) and executes code using
the `knitr` engine. It contains examples in both R and Python, so rendering the
complete site requires R and Python.

- Quarto: 1.11.9 or newer
- R: 4.2 or newer
- R package: `knitr`
- Python: 3.14.7
- Python packages:
  - `numpy==2.5.5`
  - `scipy==1.18.1`
  - `pandas==3.1.2`
  - `matplotlib==3.11.2`


## Licence

[![Creative Commons License][cc-img]][cc]  
This work is licensed under a [Creative Commons
Attribution-NonCommercial-ShareAlike 4.0 International License][cc].

[cc]: http://creativecommons.org/licenses/by-nc-sa/4.0/
[cc-img]: https://licensebuttons.net/l/by-nc-sa/4.0/88x31.png


## Acknowledgements

Many thanks to [Damjan Vukcevic][damjan] for feedback on the material,
for converting the Jupyter notebook into a Quarto website,
and converting the Python examples into R.

[damjan]: https://damjan.vukcevic.net/
