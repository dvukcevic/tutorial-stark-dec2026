Author

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Presented on

10 December 2026

# Motivating example for permutation/randomization tests: an RCT

11 pairs of rats, each pair from the same litter.

Randomly, independently, and uniformly (e.g., by independent fair coin tosses) put one of each pair into “enriched” environment; other sib gets “normal” environment.

After 65 days, measure cortical mass (mg).

| Environment | Pair 1 | Pair 2 | Pair 3 | Pair 4 | Pair 5 | Pair 6 | Pair 7 | Pair 8 | Pair 9 | Pair 10 | Pair 11 |
|:---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Enriched | 689 | 656 | 668 | 660 | 679 | 663 | 664 | 647 | 694 | 633 | 653 |
| Impoverished | 657 | 623 | 652 | 654 | 658 | 646 | 600 | 640 | 605 | 635 | 642 |
| Difference | 32 | 33 | 16 | 6 | 21 | 17 | 64 | 7 | 89 | -2 | 11 |

**How should we analyze the data?**

Cartoon of Rosenzweig, M.R., E.L. Bennet, and M.C. Diamond, 1972. Brain changes in response to experience, *Scientific American*, *226*, 22–29 report an experiment in which 11 triples of male rats, each triple from the same litter, were assigned at random to three different environments, “enriched” (E), standard, and “impoverished.” See also Bennett et al., 1969.

## Informal null and alternative hypotheses

Null hypothesis: treatment has “no effect.”

Alternative hypothesis: enrichment increases cortical mass.

Suggests 1-sided test for an increase.

## Test contenders

- 2-sample Student $t$-test: $$\begin{equation*}  
              \frac{\mbox{mean(treatment) - mean(control)}}
                   {\mbox{pooled estimate of SD of difference of means}}
  \end{equation*}$$

- 1-sample Student $t$-test on the differences: $$\begin{equation*}
          \frac{\mbox{mean(differences)}}{\mbox{SD(differences)}/\sqrt{11}}
  \end{equation*}$$\
  Better, since littermates are presumably more homogeneous.

- Permutation test using $t$-statistic of differences: same statistic, different way to calculate $P$-value. Even better?

## Strong null hypothesis

**Treatment has no effect whatsoever—as if cortical mass were assigned to each rat before the randomization.**

Then equally likely that the rat with the heavier cortex will be assigned to treatment or to control, independently across littermate pairs.

Gives $2^{11} = 2,048$ equally likely possibilities:

|  | Pair 1 | Pair 2 | Pair 3 | Pair 4 | Pair 5 | Pair 6 | Pair 7 | Pair 8 | Pair 9 | Pair 10 | Pair 11 |
|:---|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| Difference | $\pm 32$ | $\pm 33$ | $\pm 16$ | $\pm 6$ | $\pm 21$ | $\pm 17$ | $\pm 64$ | $\pm 7$ | $\pm 89$ | $\pm 2$ | $\pm 11$ |

For example, just as likely to observe original differences as

|  | Pair 1 | Pair 2 | Pair 3 | Pair 4 | Pair 5 | Pair 6 | Pair 7 | Pair 8 | Pair 9 | Pair 10 | Pair 11 |
|:---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Difference | -32 | -33 | -16 | -6 | -21 | -17 | -64 | -7 | -89 | -2 | -11 |

## Weak null hypothesis

On average across pairs, treatment makes no difference.

## Alternatives

1.  Individual’s response depends only on that individual’s assignment
    - Special cases: shift, scale, etc.
2.  Interactions/Interference: my response could depend on whether you are assigned to treatment or control.

## Assumptions of the tests

1.  2-sample $t$-test:
    - masses are iid sample from normally distributed superpopulations, same unknown variance, same unknown mean.
    - Tests weak null hypothesis (plus normality, independence, non-interference, etc.).
2.  1-sample $t$-test on the differences:
    - mass differences are iid sample from normal distribution, unknown variance, zero mean.
    - Tests weak null hypothesis (plus normality, independence, non-interference, etc.)
3.  Randomization test:
    - Randomization fair, independent across pairs.
    - Tests strong null hypothesis, but for the $t$ statistic, asymptotically conservative under the weak null as well (Wu & Ding, 2021).

Assumptions of the randomization test (except non-interference) are true by design: That’s how treatment was assigned. Whether the non-interference assumption is good is a subject matter question.

## Python

Code

``` python
# boilerplate
import math
import numpy as np
import scipy as sp
from scipy import stats  # distributions
from scipy import special # special functions
from numpy import random # random variables, distributions, etc.

treat = np.array([689, 656, 668, 660, 679, 663, 664, 647, 694, 633, 653])
control = np.array([657, 623, 652, 654, 658, 646, 600, 640, 605, 635, 642])
diffr = treat - control

print(f'P = {sp.stats.ttest_1samp(diffr, 0.0).pvalue:.5f}')  # two-sided one-sample t-test
```

    P = 0.00881

## R

Code

``` r
treat <- c(689, 656, 668, 660, 679, 663, 664, 647, 694, 633, 653)
control <- c(657, 623, 652, 654, 658, 646, 600, 640, 605, 635, 642)
diffr <- treat - control

cat(sprintf("P = %.5f\n", t.test(diffr, mu = 0)$p.value))  # two-sided one-sample t-test
```

    P = 0.00881

## Student $t$-test calculations

Mean of differences: 26.73mg\
Sample SD of differences: 27.33mg\
$t$-statistic: $26.73/(27.33/\sqrt{11}) = 3.244$.

$P$-value for 2-sided $t$-test: 0.0088

- Why are the subjects random samples from superpopulations?
- Why do those superpopulations have normal distributions?
- Why is variance of the difference between treatment and control the same for different litters?
- Treatment and control are *dependent* because assigning a rat to treatment excludes it from the control group, and vice versa.
- $P$-value depends on assuming differences are iid sample from a normal distribution.
- If we reject the null, is that because there is a treatment effect, or because the other assumptions are wrong?

## Randomization $t$-test calculations

Can enumerate all $2^{11} = 2,048$ equally likely possibilities. Calculate $t$-statistic for each.

$P$-value is $$\begin{equation*}
    P = \frac{\mbox{number of possibilities with $t \ge 3.244$}}{\mbox{2,048}}
\end{equation*}$$ (Using the mean as the test statistic instead of $t$-statistic would yield $P = 2/2048 =  0.00098$.)

Let’s enumerate the 2048 possibilities and the corresponding $t$ statistics.

## Python

Code

``` python
from itertools import product
tsf = lambda x: (np.mean(x)/(np.std(x, ddof=1)/math.sqrt(len(x))))
ts = tsf(diffr)
hits = 0
for signs in product([-1,1], repeat=len(diffr)):
    hits += 1 if tsf(np.array(signs)*diffr) >= ts\
            else 0
print(f'P-value {hits}/{2**len(diffr)} = {hits/2**len(diffr):.6f}')   
```

    P-value 2/2048 = 0.000977

## R

Code

``` r
tsf <- function(x) mean(x) / (sd(x) / sqrt(length(x)))
observed_t <- tsf(diffr)
signs <- expand.grid(rep(list(c(-1, 1)), length(diffr)))
permuted_t <- apply(signs, 1, function(s) tsf(s * diffr))
hits <- sum(permuted_t >= observed_t)
cat(sprintf("P-value %d/%d = %.6f\n",
            hits,
            2^length(diffr),
            hits / 2^length(diffr)))
```

    P-value 2/2048 = 0.000977

If there were many more pairs, it would be impractical to enumerate all possible sign combinations, but we can still find a Monte Carlo $P$-value:

- Assign a random sign to each difference, independently across differences, with chance 1/2 of assigning +
- Compute $t$-statistic
- Repeat $N$ times $$\begin{equation*}
    P = \frac{1 + \mbox{number of simulations with $t \ge 3.244$}}{1+N}
  \end{equation*}$$

Will explain later why 1 is added to the numerator and denominator.

## Python

Code

``` python
iter = 100000 

def simT(z: np.ndarray, iter: int, rng: np.random.Generator) -> float:
    '''
    simulation P-value for a randomization t test
    '''
    tsf = lambda x: (np.mean(x)/(np.std(x, ddof=1)/math.sqrt(len(x))))
    ts = tsf(z) 
    return np.mean([1] + [ (tsf(z*(2*rng.integers(0, 2, size=len(z))-1)) >= ts) for i in range(iter)])
    
P = simT(diffr, iter, np.random.default_rng(seed=202611211))
print(f'{P = :.6f}')
```

    P = 0.001000

## R

Code

``` r
iter <- 100000
set.seed(202611211)
observed_t <- tsf(diffr)
randomized_t <- replicate(iter, {
  signs <- sample(c(-1, 1), length(diffr), replace = TRUE)
  permuted <- signs * diffr
  tsf(permuted)
})
P <- (1 + sum(randomized_t >= observed_t)) / (1 + iter)
cat(sprintf("P = %.6f\n", P))
```

    P = 0.001010

## Other tests: sign test, Wilcoxon signed-rank test

### Sign test

Count pairs where treated rat has heavier cortex, i.e., where difference is positive.

Under strong null, distribution of the number of positive differences is Binomial(11, 1/2). Like number of heads in 11 independent tosses of a fair coin. (Assumes no ties w/i pairs.)

$P$-value is chance of 10 or more heads in 11 tosses of a fair coin: 0.0059.

Only uses signs of differences, not information that only the smallest absolute difference was negative.

### Wilcoxon signed-rank test

uses information about the ordering of the differences: rank the absolute values of the differences, then give them the observed signs and sum them. Null distribution: assign signs at random and sum.

## Tests for other alternatives

The tests so far are sensitive to *shifts*—the alternative hypothesis is that treatment increases response (cortical mass).

There are also nonparametric tests that are sensitive to other treatment effects, e.g., treatment increases the variability of the response.

And there are tests for whether treatment has any effect at all on the distribution of the responses.

You can design a test statistic to be sensitive to any change that interests you, then use the randomization distribution to get a $P$-value (and simulation to obtain a $P$-value) under the strong null.

> **TIP:**
>
> Give examples of test statistics that are sensitive to a general effect–effects that change location, variability, or any other aspect of the responses.
>
> Can you think of other null hypotheses that let you find the randomization distribution of any test statistic?

Back to top
