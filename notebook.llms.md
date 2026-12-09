# 

Workshop on Randomization and Permutation Inference\
Department of Econometrics and Business Statistics\
Monash School of Business\
Monash University

Authors

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Philip B. Stark, www.stat.berkeley.edu/~stark

Presented on

11 December 2026

# Key ideas in this workshop

1.  Nonparametric tests based on aspects of the null (e.g., group invariance, which yields permutation tests) or how the data were collected (e.g., RCT with known design, which yields randomization tests for some hypotheses) can test the “right” null, while parametric tests are often a poor fit to applied problems. Moreover, the “folk wisdom” that nonparametric tests are less powerful than parametric tests is often wrong.

2.  Don’t take it for granted that the PRNG or sampling algorithm in your programming language or software environment is adequate. Not every PRNG is adequate for every task, and algorithms for random sampling tax PRNGs differently. Popular packages have implemented basic things like generating random integers and random samples poorly.

3.  There are Monte Carlo tests that are exact or conservative, even though they rely on simulation.

4.  There are useful ways to combine evidence across tests to test intersection hypotheses. Such methods can be used for a broad variety of things, from combining independent experiments to building multivariate randomization tests from univariate randomization tests, where the methods automatically account for dependence among the components.

5.  There are useful general approaches for testing hypotheses that can be expressed as invariance under some transformation.

# Randomized tests

Family of probability distributions $\{\mathbb{P}_\eta: \eta \in \Theta\}$ on the measurable space $\mathcal{X}$, indexed by an abstract parameter $\eta \in \Theta$, with a common dominating measure $\mu$; $X \sim \mathbb{P}_\theta$ for some $\theta \in \Theta$.

Want to use $X$, and possibly an auxiliary random variable $U$ independent of $X$ (that takes values in the measurable space $\mathcal{U}$), to make inferences about $\theta$.

For each $\eta \in \Theta$, let $\phi_\eta(x, u): (\mathcal{X},  \mathcal{U}) \rightarrow \{0, 1\}$ be jointly measurable w.r.t. $\mathcal{X}$ and $\mathcal{U}$.

Interpret as a test function:

Reject the hypothesis $\theta = \eta$ when the data are $X=x$ and the auxiliary randomness is $U=u$ iff $\phi_\eta(x, u) = 1$.

Resulting test has (conservative) significance level $\alpha$ for the hypothesis $\theta = \eta$ iff $$\begin{equation}
    \mathbb{E}_{\eta,U} \phi_\eta (X, U) \le
    \alpha,
\end{equation}$$ where the expectation $\mathbb{E}_{\eta,U}$ is with respect to the joint distribution of $X$ and $U$, computed on the assumption that $\theta = \eta$.

Simple null: $\theta = \eta \in \Theta$

Composite null: $\theta \in \Theta_0 \subset \Theta$.

## Duality between tests and confidence sets

The set of all $\eta \in \Theta$ for which the hypothesis $X \sim \mathbb{P}_\eta$ is not rejected at level $\alpha$ is a $1-\alpha$ confidence set for $\theta$:

**Theorem.** (e.g., Lehmann, 2005, Section 3.5)

For each $\eta \in \Theta$, let $\phi_\eta(x, u): (\mathcal{X}, \mathcal{U}) \rightarrow \{0, 1\}$ be the rejection function for a test of the hypothesis $\theta = \eta$ at significance level $\alpha$.

Define $S(X, U) := \{ \eta \in \Theta : \phi_\eta(X, U) = 0 \}$.

Then if the realized value of the data $X$ is $x$ and the realized value of the auxiliary randomness $U$ is $u$, $S(x, u)$ is a $1-\alpha$ confidence set for $\theta$.

**Proof.**\
$$\begin{equation}
    \Pr_{\theta,U} \{ S(X, U) \ni \theta \} =
    \Pr_{\theta, U} \{ \phi_\theta(X, U) < 1 \}
    = 1 - \Pr_{\theta, U} \{ \phi_\theta(X, U) = 1 \}
    \ge 1-\alpha,
\end{equation}$$ where $\Pr_{\theta,U}$ is the joint distribution of $X$ and $U$. $\Box$

Coverage probability follows from the fact that the test of the true null $\eta = \theta$ has level $\alpha$.

The tests for other values of $\eta$ play no role. Important computationally because it implies that a confidence set can use a single set of simulations (i.e., a single realization of $U$) for every $\eta \in \Theta$.

## $P$-values

A random variable $P_{\Theta_0} = P_{\Theta_0}(X, U)$ is a $P$-value for the hypothesis $\theta \in \Theta_0$ iff $$\begin{equation}
  \forall \eta \in \Theta_0, \;\;\; \Pr_{\eta, U} \{ P_{\Theta_0}(X, U) \le p \} \le p, \;\;\; \forall p \in [0, 1],
\end{equation}$$ where the probability $\Pr_{\eta, U}$ is with respect to the joint distribution $X$ and $U$, computed on the assumption that $\theta = \eta$.

If $P_{\Theta_0}$ is a $P$-value for $\Theta_0$, then $\phi_{\Theta_0}(x, u) := \mathbf{1}_{P_{\Theta_0}(x, u) \le \alpha}$ yields a test of the hypothesis $\theta \in \Theta_0$ with significance level $\alpha$.

## Tests based on a test statistic

$T : (\mathcal{X}, \mathcal{U}) \rightarrow \Re$ for which larger values are considered stronger evidence against the null, i.e., the $P$-value decreases monotonically with $T$.

Reject the null $\theta \in \Theta_0$ when $X=x$ and $U=u$ if $T(x, u) > t$, a threshold defined so that

$$\forall \eta \in \Theta_0, \;\; \Pr_{\eta, U} \{T(X, U) > t \} \le \alpha.$$

# Motivating example for permutation/randomization tests: an RCT

11 pairs of rats, each pair from the same litter.

Randomly, independently, and uniformly (e.g., by independent fair coin tosses) put one of each pair into “enriched” environment; other sib gets “normal” environment.

After 65 days, measure cortical mass (mg).

|              |     |     |     |     |     |     |     |     |     |     |     |
|--------------|-----|-----|-----|-----|-----|-----|-----|-----|-----|-----|-----|
| enriched     | 689 | 656 | 668 | 660 | 679 | 663 | 664 | 647 | 694 | 633 | 653 |
| impoverished | 657 | 623 | 652 | 654 | 658 | 646 | 600 | 640 | 605 | 635 | 642 |
| difference   | 32  | 33  | 16  | 6   | 21  | 17  | 64  | 7   | 89  | -2  | 11  |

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

|            |      |      |      |     |      |      |      |     |      |     |      |
|------------|------|------|------|-----|------|------|------|-----|------|-----|------|
| difference | ± 32 | ± 33 | ± 16 | ± 6 | ± 21 | ± 17 | ± 64 | ± 7 | ± 89 | ± 2 | ± 11 |

For example, just as likely to observe original differences as

|            |     |     |     |     |     |     |     |     |     |     |     |
|------------|-----|-----|-----|-----|-----|-----|-----|-----|-----|-----|-----|
| difference | -32 | -33 | -16 | -6  | -21 | -17 | -64 | -7  | -89 | -2  | -11 |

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

print(f'P={sp.stats.ttest_1samp(diffr, 0.0).pvalue:.5f}')  # two-sided one-sample t-test
```

    P=0.00881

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

If there were many more pairs, it would be impractical to enumerate all possible sign combinations, but we can still find a Monte Carlo $P$-value:

- Assign a random sign to each difference, independently across differences, with chance 1/2 of assigning +
- Compute $t$-statistic
- Repeat $N$ times $$\begin{equation*}
    P = \frac{1 + \mbox{number of simulations with $t \ge 3.244$}}{1+N}
  \end{equation*}$$

Will explain later why 1 is added to the numerator and denominator.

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
print(f'{P=:.6f}')
```

    P=0.001000

## Other tests: sign test, Wilcoxon signed-rank test

### Sign test:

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

## Exercise

Give examples of test statistics that are sensitive to a general effect–effects that change location, variability, or any other aspect of the responses.

Can you think of other null hypotheses that let you find the randomization distribution of any test statistic?

# The $k$-sample problem and RCTs

We have a group of $N$ individuals randomized into $K$ groups of sizes $n_1, \ldots, n_K$ with $\sum_{k=1}^K n_k = N$. The groups correspond to different notional *treatments*. Let $\mathcal{T_k}$ denote the labels of individuals assigned to treatment $k$.

## The Neyman potential outcomes model

For each of the $N$ individuals, we measure a quantitative (real-valued) response. Each individual $i$ has $K$ *potential outcomes* $(r_{ik})_{k=1}^K$. The value $r_{ik}$ is the response individual $i$ would have if assigned to treatment $k$. This is the *Neyman potential outcomes model*. (It can be generalized in many ways, for instance, instead of having fixed potential outcomes, to have potential distributions of outcomes.)

The set up assumes individual $i$’s response depends *only* on that individual’s assigned treatment, and not on any other individual’s assignment. This is the assumption of *non-interference*. In some cases, this assumption is reasonable; in others, it is not.

For instance, imagine testing a vaccine for a communicable disease, where $K=2$: an individual is vaccinated or not. The value of $r_{i1}$ is 1 if individual $i$ is not vaccinated and contracts the disease and 0 if not vaccinated and does not get the disease. The value of $r_{i2}$ is 1 if individual $i$ is vaccinated and contracts the disease and 0 if $i$ is vaccinated and does not get the disease.

If you and I have contact, whether you get the disease might depend on whether I am vaccinated—and *vice versa*—since if the vaccine protects me from illness, I won’t infect you. Similarly, suppose we are testing the effectiveness of an advertisement for a product. If you and I are connected and you buy the product, I might be more likely to buy it, even if I don’t see the advertisement.

Conversely, suppose that “treatment” is exposure to a potential carcinogen, and the response is whether the subject contracts cancer. If cancer is not communicable, my exposure and your disease status have no connection.

## Strong and weak null hypotheses

The *strong null hypothesis* is that individual by individual, treatment makes no difference whatsoever: $$\forall i, \;\;\; r_{i1} = \cdots = r_{iK}.$$ Below we consider a variant of this, where potential outcomes are the same across subsets of the treatments but not necessarily across all treatments.

The *weak null hypothesis* is that, on average across the subjects in the study, treatment makes no difference: $$\frac{1}{N} \sum_i r_{i1}  = \cdots = \frac{1}{N} \sum_i r_{iK}.$$ Fisher and Neyman disagreed about which null was the “right” null to test.)

Under the strong null, any differences between statistics computed for the various treatment groups are entirely due to the luck of the draw: which individuals happened to be assigned to which treatment.

We can find the *null distribution* of any statistic computed from the responses of the groups: if the strong null hypothesis is true, we know what individual $i$’s response would have been whatever treatment had been assigned—namely, the observed response.

Consider $K=2$, where the two treatments are a placebo (control) and an active treatment. Suppose we suspect that treatment tends to increase response: in general, $r_{i2} \ge r_{i1}$.

Then we might expect $\bar{r}_1 := \frac{1}{n_1} \sum_{i \in \mathcal{T}_1} r_{i1}$ to be less than $\bar{r}_2 := \frac{1}{n_2} \sum_{i \in \mathcal{T}_2} r_{i2}$.

How large a difference between $\bar{r}_1$ and $\bar{r}_2$ would be evidence that treatment increases the response, beyond what might be expected by chance through the luck of the draw when the strong null is true?

This amounts to asking whether the observed difference in means between the two groups is a high percentile of the distribution of the difference in means, calculated on the assumption that the null hypothesis is true.

Because of how subjects are assigned to treatment or to control, all allocations of $n_1$ subjects to treatment 1, $n_2$ to treatment 2, etc., are equally likely.

## Randomly allocating subjects: algorithms matter

One way to partition $N$ subjects randomly into a groups of sizes $n_1$, $n_2$, $\ldots$, $n_K$ is to permute the $N$ subjects at random uniformly, then take the first $n_1$ to be the first group, the next $n_2$ to be the second group, etc., up to $n_{K-1}$, and the $K$th group to be the $n_K$ that remain. be the in the permuted list to be the control group, and the remaining $n$ to be the treatment group.

In practice that places unnecessary demands on the quality of the PRNG: drawing a random sample is “easier” than forming a random permutation because there are far fewer random samples than random permutations.

Requiring a PRNG to produce a uniform distribution on $N!$ permutations is a stronger demand than that it produce a uniform distribution on $N \choose n_1, \ldots, n_k$ allocations.

# Pseudo-random number generators and pseudorandom sampling

> Anyone who attempts to generate random numbers by deterministic means is, of course, living in a state of sin. –John von Neumann

## Some key properties of PRNGs

- dimension of output
  - commonly 32 bits, but some have more
- number of states
  - dimension of state space in bits
  - sometimes state = output, but better generators generally have output = f(state)
- period
  - maximum over initial states of the number of states visited before repeating
  - period ≤ number of states
  - if state has $s$ bits, period $\le 2^s$
  - for some PRNGs, period is much less than number of states
  - for some seeds for some PRNGs, number of states visited is much less than period
- sensitivity to initial state; burn-in
  - many PRNGs don’t do well if the seed has too many zeros
  - some require many iterations before output behaves well
  - for some seeds, some PRNGs repeat very quickly

## Linear Congruential Generators (LCGs)

$$X_{n+1} = (aX_n +c)\mod m.$$

LCG period is at most $m$.

Obsolete for most purposes.

### RANDU

RANDU is a particularly bad [linear congruential generator](https://en.wikipedia.org/wiki/Linear_congruential_generator) promulgated in the 1960s and widely copied.

RANDU is given by the recursion

$$\begin{equation*}  X_{j+1} = 65539 X_j\mod 2^{31}.\end{equation*}$$

Period is ($2^{29}$); all outputs are odd integers.

Triples of values from RANDU fall on 15 planes in 3-dimensional space, as shown below.

Code

``` python
%matplotlib inline
import math
import numpy as np
import scipy as sp
from scipy.special import comb, factorial
from scipy.optimize import brentq
from scipy.stats import chisquare, norm
import scipy.integrate
from random import Random
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d import Axes3D
```

Code

``` python
# LCG; defaults to RANDU, a particularly bad choice
class lcgRandom: # defaults to RANDU: BEWARE!
    def __init__(self, seed=1234567890, A=0, B=65539, M = 2**31): 
        self.state = seed
        self.A = A
        self.B = B
        self.M = M
        
    def getState(self):
        return self.state, self.A, self.B, self.M
    
    def setState(self,seed=1234567890, A=0, B=65539, M = 2**31):
        self.state = seed
        self.A = A
        self.B = B
        self.M = M

    def nextRandom(self):
        self.state = (self.A + self.B * self.state) % self.M
        return self.state/self.M

    def random(self, size=None):  # vector of rands
        if size==None:
            return self.nextRandom()
        else: 
            return np.reshape(np.array([self.nextRandom() for i in np.arange(np.prod(size))]), size)
    
    def randint(self, low=0, high=None, size=None):  # integer between low (inclusive) and high (exclusive)
        if high==None:  # numpy.random.randint()-like behavior
            high, low = low, 0
        if size==None:
            return low + np.floor(self.nextRandom()*(high-low)) # NOT AN ACCURATE ALGORITHM! See below.
        else:
            return low + np.floor(self.random(size=size)*(high-low))
```

Code

``` python
# generate triples using RANDU
reps = int(10**5)
randu = lcgRandom(12345)
xs = np.transpose(randu.random(size=(reps,3)))
```

Code

``` python
# plot the triples as points in R^3
fig = plt.figure()
ax = fig.add_subplot(111, projection='3d')
ax.scatter(xs[0],xs[1], xs[2])

plt.rcParams['figure.figsize'] = (18.0, 18.0) 

ax.view_init(-100,110)

plt.show()
```

![](notebook_files/figure-html/cell-8-output-1.png)

## Mersenne Twister (MT) Matsumoto & Nishimura (1997)

- state space is 19937 bits
- period $2^{19937}-1$
- standard in many packages:
  - GNU Octave, Maple, MATLAB, Mathematica, Python, R, Stata
  - Apache, CMU Common Lisp, Embeddable Common Lisp, Free Pascal, GLib, PHP, GAUSS, IDL, Julia, Ruby, SageMath, Steel Bank Common Lisp, Scilab, Stata, GNU Scientific Library, GNU Multiple Precision Arithmetic Library, Microsoft Visual C++.
  - SPSS and SAS offer MT, as does C++ (v11 and up)
- generally considered adequate for statistics (but not for cryptography). But it isn’t.
- can take a while to “burn in,” especially for seeds with many zeros
- output for close seed states can be close

## PRNGs based on cryptographic hash functions

Cryptographic hash functions have several basic properties:

1.  produce fixed-length “digest” of an arbitrarily long “message”: $H:\{0, 1\}^* \rightarrow \{0, 1\}^L$.
2.  inexpensive to compute
3.  non-invertible (“one-way,” hard to find pre-image of any hash except by exhaustive enumeration)
4.  collision-resistant (hard to find $M_1 \ne M_2$ such that $H(M_1) = H(M_2)$)
5.  small change to input produces big change to output (“unpredictable,” input and output effectively independent)
6.  equidistributed: bits of the hash are essentially random

Summary: *as if* $H(M)$ is random $L$-bit string is assigned to $M$ in a way that’s essentially unique.

### Simple, hash-based PRNG

Start with a random string $S$ of reasonable length, e.g., 20 digits, as a seed.

$$\begin{equation*}  
   X_i = {\mbox{Hash}}(S+i),
\end{equation*}$$

where $+$ denotes string concatenation, and the resulting string is interpreted as a (long) hexadecimal number.

**“Counter mode.” Hash-based generators of this type have unbounded state spaces.**

Implementation in Python by Ron Rivest: http://people.csail.mit.edu/rivest/sampler.py

Implementation in angular-js by Chris Jerdonek: https://github.com/cjerdonek/quick-sampler

Implementation in JavaScript by Philip Stark: https://www.stat.berkeley.edu/~stark/Java/Html/sha256Rand.htm

#### Variation to take advantage of incremental hashing

$$\begin{equation*}  X_i = {\mbox{Hash}}(S+0*i),
\end{equation*}$$

where $+$ denotes string concatenation and $0*i$ denotes a string of $i$ zeros.

This is the method used in the [`cryptorandom`](https://github.com/statlab/cryptorandom) python package.

## Pigeonhole principle

If you put $N>n$ pigeons in $n$ pigeonholes, then at least one pigeonhole must contain more than one pigeon.

If you put $N<n$ pigeons in $n$ pigeonholes, then at least $n-N$ pigeonholes will be empty.

## Pigeons and pigeonholes

| Expression                        |         value |
|:----------------------------------|--------------:|
| $2^{32}$                          |        4.29e9 |
| $13!$                             |        6.23e9 |
| $2^{64}$                          |       1.84e19 |
| $21!$                             |       5.11e19 |
| $2^{128}$                         |       3.40e38 |
| $35!$                             |       1.03e40 |
| $2^{19937}$                       |     4.32e6001 |
| $2081!$                           |     1.98e6003 |
| ${50 \choose 10}$                 |       1.03e10 |
| ${500 \choose 10}$                |       2.46e20 |
| $\frac{2^{32}}{{50 \choose 10}}$  |         0.418 |
| $\frac{2^{64}}{{500 \choose 10}}$ |         0.075 |
| $\frac{2^{32}}{7000!}$            | $<$ 1e-54,958 |

## $L_1$ bounds

Suppose ${\mathbb P}_0$ and ${\mathbb P}_1$ are probability distributions on a common measurable space.

If there is some set $S$ for which ${\mathbb P}_0(S) = \epsilon$ and ${\mathbb P}_1(S) = 0$, then $\|{\mathbb P}_0 - {\mathbb P}_1 \|_1 \ge 2 \epsilon$.

Thus there is a function $f$ with $|f| \le 1$ such that

$$\begin{equation}
\mathbb{E}_{{\mathbb P}_0}f -  {\mathbb E}_{{\mathbb P}_1}f \ge 2 \epsilon.
\end{equation}$$

- If PRNG has $n$ states and we want to generate $N>n$ equally likely outcomes, at least $N-n$ outcomes will have probability zero instead of $1/N$.

- Thus, $\| \mbox{true} - \mbox{desired} \|_1 \ge 2 \times \frac{N-n}{N}$

## Generating a random integer uniformly distributed on $\{1, \ldots, m\}$

### Textbook method

A standard way to generate a random integer is to start with $X \sim U[0,1)$ and define $Y := 1 + \lfloor mX \rfloor$.

In theory, that’s fine. In practice, $X$ is not really $U[0,1)$ but instead is derived by normalizing a PRN that’s uniform on $w$-bit integers. Unless $m$ is a power of 2, the distribution of $Y$ isn’t uniform on $\{1, \ldots, m\}$. For $m < 2^w$, the ratio of the largest to smallest selection probability is, to first order, $1+ m 2^{-w}$. (See, e.g., Knuth v2 3.4.1.A.)

For $m = 10^9$ and $w=32$, $1 + m 2^{-w} \approx 1.233$. That could easily matter.

For $m > 2^{w}$, at least $m-2^w$ values will have probability 0 instead of probability $1/m$.

If $w=32$, then for $m>2^{32}=4.24e9$, some values will have probability 0. Until relatively recently, R did not support 64-bit integers.

## R random integer generator / sample()

From version 3.5.x and earlier

    if (dn > INT_MAX || k > INT_MAX) {
            PROTECT(y = allocVector(REALSXP, k));
            if (replace) {
            double *ry = REAL(y);
            for (R_xlen_t i = 0; i < k; i++) ry[i] = floor(dn * ru() + 1);
            } else {
    #ifdef LONG_VECTOR_SUPPORT
            R_xlen_t n = (R_xlen_t) dn;
            double *x = (double *)R_alloc(n, sizeof(double));
            double *ry = REAL(y);
            for (R_xlen_t i = 0; i < n; i++) x[i] = (double) i;
            for (R_xlen_t i = 0; i < k; i++) {
                R_xlen_t j = (R_xlen_t)floor(n * ru());
                ry[i] = x[j] + 1;
                x[j] = x[--n];
            }
    #else
            error(_("n >= 2^31, replace = FALSE is only supported on 64-bit platforms"));
    #endif
            }
        } else {
            int n = (int) dn;
            PROTECT(y = allocVector(INTSXP, k));
            int *iy = INTEGER(y);
            /* avoid allocation for a single sample */
            if (replace || k < 2) {
            for (int i = 0; i < k; i++) iy[i] = (int)(dn * unif_rand() + 1);
            } else {
            int *x = (int *)R_alloc(n, sizeof(int));
            for (int i = 0; i < n; i++) x[i] = i;
            for (int i = 0; i < k; i++) {
                int j = (int)(n * unif_rand());
                iy[i] = x[j] + 1;
                x[j] = x[--n];
            }
        }

    /* Our PRNGs have at most 32 bit of precision, and all have at least 25 */

    static R_INLINE double ru()
    {
        double U = 33554432.0;
        return (floor(U*unif_rand()) + unif_rand())/U;
    }

Here is a numerical example in R 3.5.1 (h/t [Duncan Murdoch](https://stat.ethz.ch/pipermail/r-devel/2018-September/076827.html)):

> m \<- (2/5)\*2^32\
> x \<- sample(m, 1000000, replace = TRUE)\
> table(x %% 2)\
> 0 1\
> 399850 600150

See Ottoboni and Stark, [Random Problems with R](https://arxiv.org/abs/1809.06520) and Stark and Ottoboni, [Simple Random Sampling: Practice makes imperfect](https://arxiv.org/abs/1810.10985).

R changed how it generates random integers starting with version 3.6. Here’s corresponding output for R version 4.0:

> m \<- (2/5)\*2^32\
> x \<- sample(m, 1000000, replace = TRUE)\
> table(x %% 2)\
> 0 1\
> 499958 500042

### More accurate method” bit masking

A better way to generate a (pseudo-)random integer on $\{1, \ldots m\}$ from a (pseudo-random) $w$-bit integer in practice is as follows:

1.  Set $\mu = \log_2(m-1)$.
2.  Define a $w$-bit *mask* consisting of $\mu$ bits set to 1 and $(w-\mu)$ bits set to zero.
3.  Generate a random $w$-bit integer $Y$.
4.  Define $y$ to be the bitwise `and` of $Y$ and the mask.
5.  If $y \le m-1$, output $x = y+1$; otherwise, return to step 3.

This is how random integers are generated in numpy by `numpy.random.randint()`. However (at the time I wrote this), `numpy.random.choice()` does something else that’s biased: it finds the closest integer to $mX$.

In `R`, one would generally use the function `sample(1:m, k, replace=FALSE)` to draw pseudo-random integers. Before version 3.6, `sample()` used a variant of the faulty `1 + floor(m*X)` approach.

Of course, the quality of the pseudorandom bits that these methods use is crucial even if they use bit masking.

Using cryptographic hash functions is substantially better than using an LCG or MT, but may still be inadequate for security/privacy applications.

## Random sampling algorithms

Given a good source of randomness, many ways to draw a simple random sample.

One approach is like shuffling a deck of $n$ cards, then dealing the top $k$: permute the population randomly, then take the first $k$ elements of the permutation to be the sample.

### Algorithm `PIKK` (permute indices and keep $k$)

For instance, if we had a way to generate independent, identically distributed (iid) $U[0,1]$ random numbers, we could do it as follows:

**Algorithm `PIKK`**

- assign iid $U[0,1]$ numbers to the $n$ elements of the population

- the sample consists of the $k$ items assigned the smallest random numbers (break ties randomly)

- amounts to generating a random permutation of the population, then taking first $k$.

- if the numbers really are iid, every permutation is equally likely, and it follows that the first $k$ are an SRS

- requires $n$ random numbers (and sorting)

- some “high quality” software uses PIKK (Stata and Matlab, historically)

## Reservoir algorithms

Many random sampling algorithms require $n$ to be known. There are *reservoir* algorithms that do not. The algorithms are suitable for streaming (aka *online*) use: items are examined sequentially and either enter the reservoir then or are never revisited.

## Algorithm `R`, Waterman (per Knuth, 1997)

- Put first $k$ items into the *reservoir*
- when item $k+j$ is examined, either skip it (with probability $j/(k+j)$) or swap for a uniformly selected item in the reservoir (with probability $k/(k+j)$)
- naive version requires generating at most $n-k$ random numbers
- closely related to Fisher-Yates-Knuth-Durstenfeld shuffle

Code

``` python
def R(n: int, k: int, gen=np.random) -> set:  # Waterman's algorithm R
    S = np.arange(1, k+1)  # fill the reservoir
    for t in range(k+1,n+1):
        i = gen.randint(1,t+1)
        if i <= k:
            S[i-1] = t
    return set(S)

R(100,5)
```

    {np.int64(34), np.int64(64), np.int64(67), np.int64(76), np.int64(89)}

## Algorithm Z, Vitter (1985)

Much more efficient than `R`, using random skips: the distribution of the number of items that are skipped before an item is kept is . Works in time essentially linear in $k$.

Note: Vitter proposes using the (inaccurate) $J = \lfloor mU \rfloor$ to generate a random integer between $0$ and $m$ in both algorithm `R` and algorithm `Z`. The issue is pervasive!

This is a few years out of date, but:

| Package/Language | Default PRNG | Other | SRS Algorithm |
|:---|:--:|:--:|:--:|
| SAS 9.2 | MT | 32-bit LCG | Floyd’s ordered hash or Fan’s method |
| SPSS 20.0 | 32-bit LCG | MT1997ar | floor + random indices |
| SPSS ≤ 12.0 | 32-bit LCG |  |  |
| STATA 13 | KISS 32 |  | PIKK |
| STATA 14 | MT |  | PIKK |
| R | MT |  | floor + random indices |
| Python | MT |  | mask + random indices |
| MATLAB | MT |  | floor + PIKK |

## Best Practices

- Use a source of real randomness with a substantial amount of entropy to set the seed, e.g., 20 rolls of 10-sided dice.
- Record the seed so your analysis is reproducible.
- Use a PRNG at least as good as the Mersenne Twister, and preferably a cryptographic quality PRNG. Consider the PCG family. Avoid standard linear congruential generators and the Wichmann-Hill generator.
- Use open-source software, and record the version of the software you use.
- Use a sampling algorithm that does not “waste randomness.” Avoid permuting the entire population to draw a random sample.
- Be aware of discretization issues in the sampling algorithm; many methods assume the PRNG produces $U[0,1]$ random numbers, rather than (an approximation to) numbers that are uniform on $w$-bit binary integers.
- Consider the size of the problem: are your PRNG and sampling algorithm adequate?
- Avoid “tests of representativeness” and procedures that reject some samples. They alter the distribution of the sample.

### Exercise

Consider allocating $N$ items at random uniformly to $K$ groups of sizes $n_k$, $k=1, \ldots, K$. This can be done in at least two different ways: permuting the $N$ at random and taking the first group to be the first $n_1$ items in the permutation, the second group to be the next $n_2$, etc., or drawing $n_1$ items uniformly at random from the $N$, drawing $n_2$ at random from the $N-n_1$ that remain, drawing $n_3$ at random from the $N-n_1-n_2$ that remain, and taking the remaining $n_4$ to be the final group.

The first approach requires selecting a permutation uniformly at random from the $N!$ possible permutations. The second approach requires taking a uniform random sample of size $n_1$ from $N$ items, then a uniform random sample of size $n_2$ from $N-n_1$ items, etc.

- Let $N=100$, $K=4$, and $n_1 = n_2 = n_3 = n_4 = 25$.
  - What is the ratio of $N!$ to $N \choose n_1, n_2, n_3, n_4$?
  - Could a PRNG with a 64-bit state space in principle generate all possible allocations?
- Let $N=5000$, $K=2$, and $n_1 = n_2 = 2500$.
  - Could MT in principle select a permutation uniformly from $N!$? If MT were used with PIKK, it in principle generate all allocations? If MT were used with algorithm R, could it?

# Hypothesis tests based on Monte Carlo

Monte Carlo tests simulate $N$ new data sets $\{Y_j\}_{j=1}^N$ on the assumption that the null hypothesis is true.

They construct a $P$-value from the values of the test statistic for the $N+1$ data sets.

Can think of them as randomized tests in which $U$ represents the Monte Carlo aspect in $\phi(X, U)$.

Rough taxonomy:

- Simulation: generate samples from a known null distribution
- Random permutation: under the null, the distribution of the data is invariant under some group of transformations. Sample transformations.
- Randomization: data arise from assigning units to “treatments” at random. Under the (strong) null, each unit’s outcome would have been the same regardless of which treatment it was assigned.

## Simulation tests

$X \sim \mathbb{P} = \mathbb{P}^*$, a known distribution. Let $\{Y_j\}_{j=1}^N$ be IID $\mathbb{P}^*$.

Then the following is a conservative $P$-value (Barnard, 1963; Birnbaum, 1974; Bolviken, 1996; Foutz, 1980): $$\begin{equation}
    P := \frac{1 + \sum_j 1\{T(Y_j) \ge T(X) \}}{1+N}.
\end{equation}$$

Extends to sampling $\{Y_j\}$ from a known proposal distribution $\mathbb{Q}$ instead of sampling from the null distribution $\mathbb{P}^*$.

## Random permutation tests

Suppose $X \sim \mathbb{P}$ and consider the null hypothesis that $\mathbb{P}$ is invariant under a group $\mathcal{G}$ of transformations on $\mathcal{X}$, i.e., $\forall g \in \mathcal{G}$, $X \sim g(X)$.

Random permutation tests generate $\{Y_j\}$ by applying randomly selected elements of $\mathcal{G}$ to the original data $X$. Elements can be selected with or without replacement, with or without weights, from all of $\mathcal{G}$ or from a subgroup of $\mathcal{G}$; or a randomly selected element of $\mathcal{G}$ can be applied to a fixed subset of $\mathcal{G}$.

1.  Let $\{g_j\}_{j=1}^N$ be a subset of $N$ elements of $\mathcal{G}$, not necessarily a subgroup; $\hat{g}$ drawn uniformly at random from $\mathcal{G}$; and $Y_j := g_j \hat{g}^{-1}(X)$.

$$\begin{equation}
P := \frac{\sum_{j=1}^N 1\{T(Y_j)) \geq T(X) \}}{N}
\end{equation}$$ is a conservative $P$-value (Ramdas et al., 2023).

2.  Suppose $\mathcal{G}$ is a finite group and $\hat{g}$ is selected at random from $\mathcal{G}$ with probability $p(g)$ of selecting $g \in \mathcal{G}$; and $Y_j := g_j \hat{g}^{-1}(X)$.

$$\begin{equation}
P :=  \sum_{j=1}^{|\mathcal{G}|} p(g_j) \cdot
1\{ T(Y_j) \geq T(X) \}
\end{equation}$$ is a conservative $P$-value (Ramdas et al., 2023).

3.  Suppose $\{\hat{g}_i\}_{j=1}^N$ is a uniform random sample (with or without replacement) of size $N$ from $\mathcal{G}$ or a subgroup of $\mathcal{G}$.

Define $Y_j := \hat{g}_j(X)$.

Then $$\begin{equation}
    P := \frac{1 + \sum_{j=1}^N 1\{T(Y_j) \geq T(X)\}}{1 + N}
\end{equation}$$ is a conservative $P$-value (Dwass, 1957; Davison and Hinkley, 1997; Ramdas et al., 2023).

**Sketch proof.** Here’s a proof that justifies adding 1 to the numerator and denominator. Let $\hat{g}_0 := I$, the identity transformation, so that $Y_0 = g_0(X) = X$. Then $$\begin{equation}
    P := \frac{\sum_{j=0}^N 1\{T(Y_j) \geq T(X)\}}{1 + N}.
\end{equation}$$ The event $P \le p$ is the event that $T(X)$ is larger than all but (at most) $(N+1)p$ of the values $\{T(Y_j)\}_{k=0}^N$.

Under the null, $T(X)$ is equally likely to be any of the $N+1$ values. What’s the chance it would fall where it is among the sorted values $\{T(Y_j)\}_{j=0}^N$?

Let $p' := \lfloor (N+1) p \rfloor /(N+1)$.

Then $p' \le p$ and $(N+1)p'$ is an integer.

Sort the values $\{T(Y_j)\}_{j=0}^N$ from largest to smallest, breaking ties arbitrarily.

Consider the $(N+1)p'$th element of the list.

If it is strictly greater than the $(N+1)p'+1$st element of the list, then there are $(N+1)p'$ elements of $\{Y_j\}$ for which $T(Y_j)$ is strictly greater than all but $(N+1)p$ of the values $\{T(Y_j)\}_{j=0}^N$.

If the $(N+1)p'$th element of the list is equal to the $(N+1)p'+1$ element, then there are *fewer* than $(N+1)p'$ such elements.

Thus, the chance that a randomly selected element of the multiset $\{T(Y_j)\}_{j=0}^N$ is strictly greater than all but at most $(N+1)p'$ of the elements is $$\begin{equation}
    \mathbb{P} \{ P \le p \} = \mathbb{P} \{ P \le p' \} \le \frac{(N+1)p'}{N+1} = p' \le p. \Box
\end{equation}$$

**Hence,** $P$ is *itself* a conservative $P$-value for a randomized test.

This argument is also the basis of *conformal prediction* (more later if time permits).

## Randomization tests

$N$ units, each assigned to one of $K$ possible treatments, $k=1, \ldots K$.

A *treatment assignment* $\boldsymbol{\sigma}$ assigns a treatment to each unit: maps $\{1, \ldots, n\}$ to $\Sigma \subset \{1, \ldots, K\}^n$, where $\Sigma$ is the set of treatment assignments the original randomization design might have produced.

Depending on the design, $\Sigma$ will be a different subset of $\{1, \ldots, K\}^n$.

Let $p(\boldsymbol{\sigma})$ be the probability that the original assignment is $\boldsymbol{\sigma}$, for $\boldsymbol{\sigma} \in \Sigma$; $p(\boldsymbol{\sigma})$ might depend on covariates. Let $\boldsymbol{\sigma}_0$ denote the actual treatment assignment. The data $X := (W, \boldsymbol{\sigma}_0)$ comprise the (vector of) responses $W$ and the corresponding treatment assignment $\boldsymbol{\sigma}_0$.

1.  Draw a weighted random sample of $N$ treatment assignments $\boldsymbol{\sigma}_j \in \{1, \ldots, K\}^n$, $j=1, \ldots, N$, with or without replacement, with probability $p(\boldsymbol{\sigma})$ of selecting $\boldsymbol{\sigma} \in \Sigma$ in the first draw (adjusting the selection probabilities appropriately in subsequent draws if the sample is drawn without replacement). Let $Y_j := (W, \boldsymbol{\sigma}_j)$, $j=0, \ldots, N$. Then $$\begin{equation}
    P := \frac{\sum_{j=0}^{N} p(\boldsymbol{\sigma}_j) \cdot
    1\{ T(Y_j) \geq T(X) \}}{\sum_{j=0}^N p(\boldsymbol{\sigma}_j)}
    \end{equation}$$ is a conservative $P$-value.

2.  Let $Y_j := (W, \boldsymbol{\sigma}_j)$. Then $$\begin{equation}
    P := \sum_{j=1}^{|\Sigma|} p(\boldsymbol{\sigma}_j) \cdot
    1\{ T(Y_j) \geq T(X) \}
    \end{equation}$$ is a conservative $P$-value (Hemerik and Goeman, 2021; Kempthorne and Doerfler, 1969; Zhang and Zhao, 2023; Ramdas et al., 2023).

# Case study: Gender Bias in Student Evaluations of Teaching

This example involved randomizing students to four treatments (actually 6, but only 4 matter for the discussion here).

MacNell, Driscoll, and Hunt (2014. [What’s in a Name: Exposing Gender Bias in Student Ratings of Teaching](http://link.springer.com/article/10.1007%2Fs10755-014-9313-4), *Innovative Higher Education*) conducted a controlled, randomized experiment on the effect of students’ perception of instructors’ gender on teaching evaluations in an online course. Students in the class did not know the instructors’ true genders.

MacNell et al. randomized 47 students in an online course into four groups: two taught by a female instructor (12 students with 12 responders and 11 students with 8 responders) and two by a male instructor (11 students with 11 responders and 13 students with 12 responders). One of the groups taught by each instructor was led to believe the instructor was male (‘Adam’); the other was led to believe the instructor was female (‘Lilian’). (The nonresponders were all in the sections where the TA used the female name.) Comparable instructor biographies were given to all students. Instructors treated the groups identically, including returning assignments at the same time.

When students thought the instructor was female, the responding students rated the instructor lower, on average, in every aspect of teaching.

In the actual randomization, all ${{47} \choose {11, 11, 12, 13}} = 5.44e+25$ allocations were (intended to be) equally likely. But there might be real differences between the two instructors. Hence, we’d like to use each of them as their own “control.”

Each student’s potential outcomes are represented by a ticket with 4 numbers:

- the rating the student would assign to instructor A if instructor A is identified as male
- the rating the student would assign to instructor A if instructor A is identified as female
- the rating the student would assign to instructor B if instructor B is identified as male
- the rating the student would assign to instructor B if instructor B is identified as female

The null hypothesis is that the first two numbers are equal and the second two numbers are equal, but the first two numbers might differ from the second two numbers.

This corresponds to the hypohtesis that\
students assigned to a given TA would rate that TA the same whether that TA used the male or female name.

For all students assigned instructor A, we know both of the first two numbers if the hull hypothesis is true; but we know neither of the second two numbers.

Similarly, if the null hypothesis is true, we know both of the second two numbers for all students assigned to instructor B, but we know neither of the first two numbers for those students.

Because of how the randomization was performed, all allocations of students to sections that keep the number of students in each section the same are equally likely, so in particular all allocations that keep the same students assigned to each actual instructor the same are equally likely. This is a subgroup of the full permutation group; because of how the randomization was performed, the allocations were equally likely a priori, and this is also a randomization test.

Hence, all ${23 \choose 12}$ ways of splitting the 23 students assigned to the female instructor into two groups, one with 11 students and one with 12, are equally likely. Similarly, all ${24 \choose 11}$ ways of splitting the 24 students assigned to the male instructor into two groups, one with 13 students and one with 11, are equally likely.

We can thus imagine shuffling the female TA’s students between her sections, and the male TA’s students between his sections, and examine the distribution of the difference between the mean score for the sections where the TA was identified as male is larger than the mean score for the sections where the TA was identified as female. (The 4 nonresponders are also allocated at random between sections of the same instructor; they are not included in the averages for the section where they land.)

If the difference is rarely as large as the observed mean difference, the observed mean difference gives evidence that being identified as female really does lower the scores.

The original analysis used Student’s t-test.

|                |       |                   |            |
|----------------|-------|-------------------|------------|
| Characteristic | M - F | randomization (P) | t-test (P) |
| Overall        | 0.47  | 0.12              | 0.128      |
| Professional   | 0.61  | 0.07              | 0.124      |
| Respectful     | 0.61  | 0.06              | 0.124      |
| Caring         | 0.52  | 0.10              | 0.071      |
| Enthusiastic   | 0.57  | 0.06              | 0.112      |
| Communicate    | 0.57  | 0.07              | NA         |
| Helpful        | 0.46  | 0.17              | 0.049      |
| Feedback       | 0.47  | 0.16              | 0.054      |
| Prompt         | 0.80  | 0.01              | 0.191      |
| Consistent     | 0.46  | 0.21              | 0.045      |
| Fair           | 0.76  | 0.01              | 0.188      |
| Responsive     | 0.22  | 0.48              | 0.013      |
| Praise         | 0.67  | 0.01              | 0.153      |
| Knowledge      | 0.35  | 0.29              | 0.038      |
| Clear          | 0.41  | 0.29              | NA         |

Those results are for a 5-point scale, so a difference of 0.8 (Promptness) is 20% of the entire scale.

We will base a number of exercises on this experiment.

Here is a summary:

Group: \* 3 (12 students) - TA identified as male, true TA gender female \* 4 (11 students) - TA identified as male, true TA gender male \* 5 (11 students, 8 responders) - TA identified as female, true TA gender female \* 6 (13 students, 12 responders) - TA identified as female, true TA gender male

tagender - 1 if TA is actually male, 0 if actually female

taidgender - 1 if TA is identified as male, 0 if identified as female

Code

``` python
# the full MacNell et al. data set

import pandas as pd

ratings = pd.read_csv("data/Macnell-RatingsData.csv")
categories = ratings.columns.values.tolist()[1:15]
print(ratings.describe())
```

               group  professional    respect     caring  enthusiastic  \
    count  47.000000     43.000000  43.000000  43.000000     43.000000   
    mean    4.531915      4.325581   4.325581   3.930233      3.906977   
    std     1.158167      1.062811   1.062811   1.055492      1.019196   
    min     3.000000      1.000000   1.000000   1.000000      1.000000   
    25%     3.500000      4.000000   4.000000   3.500000      4.000000   
    50%     5.000000      5.000000   5.000000   4.000000      4.000000   
    75%     6.000000      5.000000   5.000000   5.000000      4.500000   
    max     6.000000      5.000000   5.000000   5.000000      5.000000   

           communicate    helpful   feedback     prompt  consistent       fair  \
    count    43.000000  43.000000  43.000000  43.000000   43.000000  43.000000   
    mean      3.953488   3.744186   3.953488   3.976744    3.744186   3.906977   
    std       1.068009   1.071115   1.132916   1.079867    1.156617   0.995560   
    min       1.000000   1.000000   1.000000   1.000000    1.000000   1.000000   
    25%       4.000000   3.000000   4.000000   4.000000    3.000000   3.500000   
    50%       4.000000   4.000000   4.000000   4.000000    4.000000   4.000000   
    75%       5.000000   5.000000   5.000000   5.000000    5.000000   5.000000   
    max       5.000000   5.000000   5.000000   5.000000    5.000000   5.000000   

           responsive    praised  knowledgeable      clear    overall     gender  \
    count   43.000000  43.000000      43.000000  43.000000  43.000000  43.000000   
    mean     3.767442   4.209302       4.139535   3.720930   3.953488   1.534884   
    std      0.996116   0.940064       0.989983   1.259735   1.022450   0.504685   
    min      1.000000   1.000000       1.000000   1.000000   1.000000   1.000000   
    25%      3.000000   4.000000       4.000000   3.000000   4.000000   1.000000   
    50%      4.000000   4.000000       4.000000   4.000000   4.000000   2.000000   
    75%      4.500000   5.000000       5.000000   5.000000   5.000000   2.000000   
    max      5.000000   5.000000       5.000000   5.000000   5.000000   2.000000   

                   age   tagender  taidgender  
    count    43.000000  47.000000   47.000000  
    mean   1990.325581   0.510638    0.489362  
    std       4.115713   0.505291    0.505291  
    min    1982.000000   0.000000    0.000000  
    25%    1990.000000   0.000000    0.000000  
    50%    1990.000000   1.000000    0.000000  
    75%    1991.000000   1.000000    1.000000  
    max    2012.000000   1.000000    1.000000  

Code

``` python
ratings.head()
```

|  | group | professional | respect | caring | enthusiastic | communicate | helpful | feedback | prompt | consistent | fair | responsive | praised | knowledgeable | clear | overall | gender | age | tagender | taidgender |
|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|----|
| 0 | 3 | 5.0 | 5.0 | 4.0 | 4.0 | 4.0 | 3.0 | 4.0 | 4.0 | 4.0 | 4.0 | 4.0 | 4.0 | 3.0 | 5.0 | 4.0 | 2.0 | 1990.0 | 0 | 1 |
| 1 | 3 | 4.0 | 4.0 | 4.0 | 4.0 | 5.0 | 5.0 | 5.0 | 5.0 | 3.0 | 4.0 | 5.0 | 5.0 | 5.0 | 5.0 | 4.0 | 1.0 | 1992.0 | 0 | 1 |
| 2 | 3 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 2.0 | 1991.0 | 0 | 1 |
| 3 | 3 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 3.0 | 5.0 | 5.0 | 5.0 | 5.0 | 3.0 | 5.0 | 5.0 | 5.0 | 5.0 | 2.0 | 1991.0 | 0 | 1 |
| 4 | 3 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 3.0 | 4.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 5.0 | 2.0 | 1992.0 | 0 | 1 |

Code

``` python
ratings[ratings.group==3][['overall']]
```

|     | overall |
|-----|---------|
| 0   | 4.0     |
| 1   | 4.0     |
| 2   | 5.0     |
| 3   | 5.0     |
| 4   | 5.0     |
| 5   | 4.0     |
| 6   | 4.0     |
| 7   | 5.0     |
| 8   | 4.0     |
| 9   | 3.0     |
| 10  | 5.0     |
| 11  | 4.0     |

## Exercise

Implement a randomization test for the null hypothesis that the female instructor’s “overall” ratings do not depend on the name she used. Use the difference in sample means between the two sections taught by the female instructor as the test statistic.

In performing the randomization test, use a method for allocating at random that does not involve generating a random permutation but instead directly draws a random sample. Base the test on 1,000 pseudorandom reallocations.

Hint: the ratings for “overall” when she used the female identity are (in the pandas dataframe)

`ratings[ratings.group==3][['overall']]`

and the ratings for “overall” when she used the male identity are

`ratings[ratings.group==5][['overall']]`

# Combining tests

## Intersection-Union Hypotheses

In many situations, a null hypothesis of interest can be represented as the intersection of simpler hypotheses. For instance, the hypothesis that a university does not discriminate in its graduate admissions might be represented as

(does not discriminate in arts and humanities) $\wedge$ (does not discriminate in sciences) $\wedge$ (does not discriminate in engineering) $\wedge$ (does not discriminate in professional schools).

In this example, the alternative hypothesis is a *union*, viz.,

(discriminates in arts and humanities) $\vee$ (discriminates in sciences) $\vee$ (discriminates in engineering) $\vee$ (discriminates in professional schools).

Framing a test this way leads to an *intersection-union test*. The null hypothesis is the intersection

$$\begin{equation*}
   H_0 := \wedge_{j=1}^n H_{0j}
\end{equation*}$$

and the alternative is the union

$$\begin{equation*}
   H_1 := \vee_{j=1}^n H_{0j}^c.
\end{equation*}$$

There can be good reasons for representating a null hypothesis as such an intersection. In the example just mentioned, the applicant pool might be quite different across disciplines, making it hard to judge at the aggregate level whether there is discrimination, while testing within each discipline is more straightforward (that is, *Simpson’s Paradox* can be an issue).

Some hypotheses about multivariate distributions can be expressed as the intersection of hypotheses about each dimension separately. For instance, the hypothesis that a $n$-dimensional distribution has zero mean could be represented as

(1st component has zero mean) $\wedge$ (2nd component has zero mean) $\wedge$ $\cdots$ $\wedge$ ($n$th component has zero mean)

The alternative is again a union:

(1st component has nonzero mean) $\vee$ (2nd component has nonzero mean) $\vee$ $\cdots$ $\vee$ ($n$th component has nonzero mean)

## Combinations of experiments, stratified/blocked experiments

The same kind of issue arises when combining information from different experiments. For instance, imagine testing whether a drug is effective. We might have several randomized, controlled trials in different places, or a large experiment involving a number of centers, each of which performs its own randomization (i.e., the randomization is stratified).

How can we combine the information from the separate (independent) experiments to test the null hypothesis that the drug is ineffective?

Again, the overall null hypothesis is “the drug doesn’t help,” which can be written as an intersection of hypotheses

(drug doesn’t help in experiment 1) $\wedge$ (drug doesn’t help in experiment 2) $\wedge$ $\cdots$ $\wedge$ (drug doesn’t help in experiment $n$),

and the alternative can be written as

(drug helps in experiment 1) $\vee$ (drug helps in experiment 2) $\vee$ $\cdots$ $\vee$ (drug helps in experiment $n$),

a union.

## Combining evidence

Suppose we have a test of each “partial” null hypothesis $H_{0j}$. Clearly, if the $P$-value for one of those tests is sufficiently small, that’s evidence that the overall null $H_0$ is false. (For instance, we could use Bonferroni’s inequality, aka the union bound.)

But we will not know in advance whether any individual $P$-value will turn out to be small. Perhaps none of the individual $P$-values turns out to be small, but many are “not large.” Is there a way to combine $P$-values across tests to get stronger evidence about $H_0$? (Our procedure for combining $P$-values should be specified *before* we look at the data, or we are committing *selective inference*, which requires special methods. There are other approaches to combining evidence; in particular, see [E-values and betting scores](evalues.llms.md).

## $P$-value Combining functions

Let $\lambda$ be a $n$-vector of statistics such that the distribution of $\lambda_j$ if hypothesis $H_{0j}$ is true is known. We assume that smaller values of $\lambda_j$ are stronger evidence against $H_{0j}$. For instance, $\lambda_j$ might be the $P$-value of $H_{0j}$ for some test.

Consider a function

$$\begin{equation*}  \phi: [0, 1]^n \rightarrow \Re; \lambda = (\lambda_1, \ldots, \lambda_n) \mapsto \phi(\lambda)
\end{equation*}$$ with the properties:

- $\phi$ is non-increasing in every argument, i.e., $\phi( \ldots, \lambda_j, \ldots) \ge \phi(( \ldots, \lambda_j', \ldots)$ if $\lambda_j \le \lambda_j'$, $j = 1, \ldots, n$.

- $\phi$ attains its maximum if any of its arguments equals 0.

- $\phi$ attains its minimum if all of its arguments equal 1.

- for all $\alpha > 0$, there exist finite functions $\phi_-(\alpha)$, $\phi_+(\alpha)$ such that if every partial null hypothesis $\{H_{0j}\}$ is true, $$\begin{equation*} \mathbb{P} \{\phi_-(\alpha) \le \phi(\lambda) \le \phi_+(\alpha) \} \ge 1-\alpha\end{equation*}$$ and $[\phi_-(\alpha), \phi_+(\alpha)] \subset [\phi_-(\alpha'), \phi_+(\alpha')]$ if $\alpha \ge \alpha'$.

Then we can use $\phi(\lambda)$ as the basis of a test of $H_0 = \wedge_{j=1}^n H_{0j}$.

### Fisher’s combining function

$$\begin{equation*}  \phi_F(\lambda) := -2 \sum_{j=1}^n \ln(\lambda_j).\end{equation*}$$

### Liptak’s combining function

$$\begin{equation*}  \phi_L(\lambda) := \sum_{j=1}^n \Phi^{-1}(1-\lambda_j),\end{equation*}$$

where $\Phi^{-1}$ is the inverse standard normal CDF.

### Tippet’s combining function

$$\begin{equation*}  \phi_T(\lambda) := \max_{j=1}^n (1-\lambda_j).\end{equation*}$$

### Direct combination of test statistics

$$\begin{equation*}  \phi_D := \sum_{j=1}^n f_j(\lambda_j), \end{equation*}$$

where $\{ f_j \}$ are suitable decreasing functions. For instance, if $\lambda_j$ is the $P$-value for $H_{0j}$ corresponding to some test statistic $T_j$ for which larger values are stronger evidence against $H_{0j}$, we could use $\phi_D = \sum_j T_j$.

### Combining $E$-values

$E$-values are generally much easier to combine than $P$-values, but a combined $E$-value can be turned into a $P$-value. See [E-values and betting scores](evalues.llms.md).

## Fisher’s combining function for independent $P$-values

Suppose $H_0$ is true, that $\lambda_j$ is the $P$-value of $H_{0j}$ for some pre-specified test, that the distribution of $\lambda_j$ is continuous under $H_{0j}$, and that $\{ \lambda_j \}$ are independent if $H_0$ is true.

Then, if $H_0$ is true, $\{ \lambda_j \}$ are IID $U[0,1]$.

Under $H_{0j}$, the distribution of $-\ln \lambda_j$ is exponential(1):

$$\begin{equation*}
   \mathbb{P} \{ -\ln \lambda_j \le x \} = \mathbb{P} \{ \ln \lambda_j \ge -x \} = \mathbb{P} \{ \lambda_j \ge e^{-x} \} = 1 - e^{-x}.
\end{equation*}$$

The distribution of 2 times an exponential is $\chi_2^2$: the pdf of a chi-square with $k$ degrees of freedom is

$$\begin{equation*}
   \frac{1}{2^{k/2}\Gamma(k/2)} x^{k/2-1} e^{-x/2}.
\end{equation*}$$

For $k=2$, this simplifies to $e^{-x/2}/2$, the exponential density scaled by a factor of 2.

Thus, under $H_0$, $\phi_F(\lambda)$ is the sum of $n$ independent $\chi_2^2$ random variables. The distribution of a sum of independent chi-square random variables is a chi-square random variable with degrees of freedom equal to the sum of the degrees of freedom of the variables that were added.

Hence, under $H_0$,

$$\begin{equation*}
  \phi_F(\lambda) \sim \chi_{2n}^2,
\end{equation*}$$

the chi-square distribution with $2n$ degrees of freedom.

Let $\chi_{k}^2(\alpha)$ denote the $1-\alpha$ quantile of the chi-square distribution with $k$ degrees of freedom. If we reject $H_0$ when

$$\begin{equation*}
   \phi_F(\lambda) \ge \chi_{2n}^2(\alpha),
\end{equation*}$$

that yields a significance level $\alpha$ test of $H_0$.

The slider below compares a simulated null distribution of Fisher’s combining function with its theoretical $\chi^2_{2n}$ density. The plot is generated in the browser, so it remains interactive on a static website. Blue bars show the simulation; the red curve is the theoretical density.

Code

``` js
viewof n = Inputs.range([1, 200], {value: 5, step: 1, label: "Number of tests (n)"})

reps = 10000

fisherNullValues = {
  const values = new Array(reps)
  for (let i = 0; i < reps; i++) {
    let statistic = 0
    for (let j = 0; j < n; j++) statistic += -2 * Math.log(Math.random())
    values[i] = {statistic}
  }
  return values
}

fisherPdf = (x, shape) => {
  if (x === 0) return shape === 1 ? 0.5 : 0
  let logGamma = 0
  for (let i = 1; i < shape; i++) logGamma += Math.log(i)
  return Math.exp((shape - 1) * Math.log(x) - x / 2 - shape * Math.log(2) - logGamma)
}

fisherMax = fisherNullValues.reduce((max, value) => Math.max(max, value.statistic), 0)

fisherHistogram = {
  const binCount = Math.max(Math.floor(reps / 40), 5)
  const binWidth = fisherMax / binCount
  const counts = new Array(binCount).fill(0)
  for (const value of fisherNullValues) {
    const bin = Math.min(Math.floor(value.statistic / binWidth), binCount - 1)
    counts[bin]++
  }
  return counts.map((count, i) => ({
    x0: i * binWidth,
    x1: (i + 1) * binWidth,
    density: count / (reps * binWidth)
  }))
}

fisherTheory = Array.from({length: 301}, (_, i) => {
  const statistic = fisherMax * i / 300
  return {statistic, density: fisherPdf(statistic, n)}
})

Plot.plot({
  title: `Fisher's combining function under the null (n = ${n})`,
  x: {label: "Fisher statistic"},
  y: {label: "Density", grid: true},
  marks: [
    Plot.rectY(fisherHistogram, {x1: "x0", x2: "x1", y: "density", fill: "#5b8db8"}),
    Plot.line(fisherTheory, {x: "statistic", y: "density", stroke: "#c23b3b", strokeWidth: 2})
  ]
})
```

## When $P$-values have atoms

A real random variable $X$ is first-order stochastically larger than a real random variable $Y$ if for all $x \in \Re$,

$$\begin{equation*}
   \mathbb{P} \{ X \ge x \} \ge \mathbb{P} \{ Y \ge x \},
\end{equation*}$$ with strict inequality for some $x \in \Re$.

Suppose $\{\lambda_j \}$ for $\{ H_{0j}\}$ satisfy

$$\begin{equation*}
   \mathbb{P} \{ \lambda_j \le p  || H_{0j} \} \le p.
\end{equation*}$$

This takes into account the possibility that $\lambda_j$ does not have a continuous distribution under $H_{0j}$, ensuring that $\lambda_j$ is still a *conservative* $P$-value.

Since $\ln$ is monotone, it follows that for all $x \in \Re$

$$\begin{equation*}
   \mathbb{P} \{ -2 \ln \lambda_j \ge x \} \le \mathbb{P} \{ -2 \ln U \ge x \}.
\end{equation*}$$

That is, if $\lambda_j$ does not have a continuous distribution, the a $\chi_2^2$ variable is stochastically larger than the distribution of $-2\ln \lambda_j$.

It turns out that $X$ is stochastically larger than $Y$ if and only if there is some probability space on which there exist two random variables, $\tilde{X}$ and $\tilde{Y}$ such that $\tilde{X} \sim X$, $\tilde{Y} \sim Y$, and $\mathbb{P} \{\tilde{X} \ge \tilde{Y} \} = 1$. (See, e.g., Grimmett and Stirzaker,*Probability and Random Processes*, 3rd edition, Theorem 4.12.3.)

Let $\{X_j\}_{j=1}^n$ be IID $\chi_2^2$ random variables, and let $Y_j := - 2 \ln \lambda_j$, $j=1, \ldots, n$.

Then there is some probability space for which we can define $\{\tilde{Y_j}\}$ and $\{\tilde{X_j}\}$ such that

- $(\tilde{Y_j})$ has the same joint distribution as $(Y_j)$

- $(\tilde{X_j})$ has the same joint distribution as $(X_j)$

- $\tilde{X_j} \ge \tilde{Y_j}$ for all $j$ with probability one.

Then

- $\sum_j \tilde{Y_j}$ has the same distribution as $\sum_j Y_j = -2 \sum_j \ln \lambda_j$,

- $\sum_j \tilde{X_j}$ has the same distribution as $\sum_j X_j$ (namely, chi-square with $2n$ degrees of freedom),

- $\sum_j \tilde X_j  \ge \sum_j \tilde{Y_j}$.

That is,

$$\begin{equation*}
  \mathbb{P} \left \{-2 \sum_j \ln \lambda_j \ge \chi_{2n}^2(\alpha) \right \} \le \alpha.
\end{equation*}$$

Thus, we still get a conservative hypothesis test if one or more of the $p$-values for the partial tests have atoms under their respective null hypotheses $\{H_{0j}\}$.

## Exercise

Using the code you wrote before for testing whether the female instructor’s “overall” ratings are blind to the name she used, test the same hypothesis for the male instructor, also using 1,000 pseudorandom reallocations.

Because the randomizations involved are independent for the two instructors (students are shuffled within each instructor’s sections independently across the instructors), we can use Fisher’s combining function to get a $P$-value for the intersection hypothesis that both instructors’ ratings are blind to the name that they used.

Find a $P$-value for that intersection hypothesis using Fisher’s combining function.

# Nonparametric combination of tests (NPC): combining dependent tests

If $\{ \lambda_j \}_{j=1}^n$ are dependent, the distribution of $\phi_F(\lambda)$ is no longer chi-square when the null hypotheses are true. Nonetheless, one can calibrate a test based on Fisher’s combining function (or any other combining function) by simulation. This is commonly used in multivariate permutation tests involving dependent partial tests using “lockstep” permutations.

See, e.g., Pesarin, F. and L. Salmaso, 2010. *Permutation Tests for Complex Data: Theory, Applications and Software*, Wiley, 978-0-470-51641-6.

We shall illustrate how the approach can be used to construct nonparametric multivariate tests from univariate tests to address the “omnibus” hypothesis that a given instructor’s ratings on all dimensions of teaching do not depend on the name the instructor used in the section.

There are $N$ students assigned to a given actual TA, of whom $N_t$ are in the section that used the male name and $N_c$ are in the section that used the female name.

Each subject has a vector of $n=15$ responses (the ratings for professional, respect, caring, enthusiastic, communicate, helpful, feedback, prompt, consistent, fair, responsive, praised, knowledgeable, clear, and overall).

For each of these $n$ “dimensions” we have a test statistic $T_j(\cdot, \cdot)$ (for instance, the difference in means, but we could use something else, and we don’t have to use the same test statistic for every dimension).

Each $T_j$ takes the responses on dimension $j$ and yields a number. We will assume that larger values of $T_j$ are stronger evidence against the null hypothesis that for dimension $j$ the name doesn’t make any difference.

Let $T$ denote the whole $n$-vector of test statistics. Let $t(0)$ denote the observed value of the $n$-vector of test statistics for the original data.

Now consider randomly re-labelling $N_t$ of the $N$ subjects as being in the section with the male name and the remaining $N_c$ as being in the section that used the female name by simple random sampling, so that all subsets of size $N_t$ are equally likely to be assigned to the section that used the male name. Each re-labelling carries the student’s entire $n$-vector of responses with it: the dimensions are randomized “in lockstep.”

Let $t(k)$ denote the observed $n$-vector of test statistics for the $k$th random allocation. We randomize the data $K$ times in all, each yielding a $n$-vector $t(k)$ of observed values of the test statistics. This gives $K+1$ permutations in all, including the original data (the zeroth random allocation), for which the vector is $t(0)$. Let $t_j(k)$ denote the test statistic for dimension $j$ for the $k$th permutation.

We now transform the $n$ by $(K+1)$ matrix $[t_j(k)]_{j=1}^n{}_{k=0}^K$ to a corresponding matrix of $P$-values for the univariate permutation tests: For $j=1, \ldots , n$ and $k = 0, \ldots , K$, define $$\begin{equation*}
   P_j(k) := \frac{\#\{ \ell \in \{0, \ldots, K \} : t_j(\ell) \ge t_j(k) \}}{K+1}.  
\end{equation*}$$ This is the simulated upper tail probability of the $k$th observed value of the $j$th test statistic under the null hypothesis.

Think of the values of $P_j(k)$ as a matrix. Each column corresponds to a random reallocation of the original data (the 0th column corresponds to the original data); each row corresponds to a dimension of measurement; each entry is a number between $1/(K+1)$ and 1.

Now apply Fisher’s combining function $\phi_F$ (or Tippett’s, or Stouffer’s, or anything else) to each column of $n$ numbers. That gives $K+1$ values $\{f(k): k=0, \ldots , K\}$, one for each permutation of the data.

The overall “Non-Parametric Combination of tests” (NPC) $P$-value is $$\begin{equation*}
P_{\mbox{NPC}} := \frac{\#\{ k \in \{0, \ldots, K\} : f(k) \ge f(0) \}}{K+1}.
\end{equation*}$$ This is the simulated lower tail probability of the observed value of the combining function applied to the partial tests under the randomization.

Ultimately, this whole thing is just a univariate permutation test that uses a complicated test statistic that assigns one number to each random reallocation of the multivariate data.

Also see [the permute Python package](http://statlab.github.io/permute/), and in particular, [the npc function](https://github.com/statlab/permute/blob/main/permute/npc.py).

## Exercise

- Write code that follows the process above to find a combined $P$-value for the hypothesis that, for a single TA, all 15 dimensions of the ratings are blind to the name the TA used.

- Run the code on each of the TA’s ratings to obtain a $P$-value for each. Base the test on 1,000 pseudorandom reallocations.

- Use Fisher’s combining function to combine those two (independent) $P$-values to obtain a test of the omnibus hypothesis that the name a TA doesn’t matter for any of the ratings.

- How does that $P$-value compare to the $P$-values published in the original paper?

Pesarin and Salmaso (2010) give conditions under which nonparametric combinations of tests (NPC) yield consistent tests (tests that reject with probability approaching 1 as the sample size increases or as the number of dimensions increases, if the null is false). They show how to adjust NPC for multiple comparisons and how to use NPC with categorical data, repeated measurements, survival data (with censoring), shape data, propensity scores, etc., and how to use NPC to to test against alternatives like stochastic ordering.

Here are some ways NPC can be used:

- Construct two-sided tests by combining one-sided tests
- Construct multivariate tests by combining univariate tests
- Construct union-intersection tests
- Construct multi-aspect tests from univariate tests, e.g., combining a test for a difference in means with a test for a difference in variances
- Testing for non-inferiority (“bioequivalence”)

# Permutation tests in greater generality

We observe $\{X_j \}_{j=1}^n$ IID $\mathbb{P}$, where $\mathbb{P}$ is a distribution on an abstract sample space $\mathcal{X}$. The distribution $\mathbb{P} \in \mathcal{P}$, where $\mathcal{P}$ is a known collection of distributions on $\mathcal{X}$. The null hypothesis is that $\mathbb{P} \in \mathcal{P}_0 \subset \mathcal{P}$. We assume that $\mathcal{P}_0$ can be characterized as a set of distributions that are invariant under a transformation $\tau$ on $\mathcal{P}$: let $\tau: \mathcal{P} \rightarrow \mathcal{P}_0$; we assume that $\tau(\mathbb{P}) = \mathbb{P}$ for all $\mathbb{P} \in \mathcal{P}_0$.

## Abstract tests based on group invariance

Suppose $\mathcal G$ is a finite group of transformations from $\mathcal X$ to $\mathcal X$. Let $\# \mathcal G := G$ be the number of elements in the group.

Want to test null hypothesis $H_0: \mathbb{\mathbb{P}} \in \mathcal{P}_0$.

Suppose that $H_0$ implies that $\mathbb{\mathbb{P}}$ is invariant under $\mathcal G$: $$\begin{equation*}
   \forall g \in \mathcal{G}, \;\; X \sim gX.
\end{equation*}$$ That is, if $\mathbb{P} \in \mathcal{P}_0$, the distribution of $X$ is the same as the distribution of $gX$ for every $g \in \mathcal{G}$.

The *orbit of* $x$ (under $\mathcal G$) is $\{ gx : g \in \mathcal G \}$. (Does the orbit of $x$ always contain $G$ points?)

### Test statistic $T$

Let $T: \mathcal{X} \rightarrow \mathbb{R}$ be a test statistic.

We want to test $H_0$ at significance level $\alpha$.

For each fixed $x$, let $T^{(k)}(x)$ be the $k$th smallest element of the multiset $$\begin{equation*}
    \{ T(gx): g \in \mathcal G \}.
\end{equation*}$$ These are the $G$ (not necessarily distinct) values $T$ takes on the orbit of $x$.

### Finding the rejection region

Let $$\begin{equation*}
     r := G - \lfloor \alpha G \rfloor.
\end{equation*}$$

Define $$\begin{equation*}
     G^+(x) := \# \{ g \in \mathcal{G}: T(gx) > T^{(r)}(x) \}
\end{equation*}$$ and $$\begin{equation*}
     G^r(x) := \# \{ g \in \mathcal{G}: T(gx) = T^{(r)}(x) \}
\end{equation*}$$

Let $$\begin{equation*}
      a(x) := \frac{\alpha G - G^+(x)}{G^r(x)}.
\end{equation*}$$

Define $$\begin{equation*}
   T(x) :=
        \left \{
            \begin{array}{ll}
                 1,      &  T(x) > T^{(r)}(x), \cr
                a(x),   &  T(x) = T^{(r)}(x), \cr
                 0,      &  T(x) < T^{(r)}(x)
            \end{array}
         \right .
\end{equation*}$$

To test the hypothesis, generate $U \sim U[0, 1]$ independent of $X$.

Reject $H_0$ if $T(X) \ge U$. (This is a randomized test.)

### Test has level $\alpha$ unconditionally

For each $x \in \mathcal{X}$,

$$\begin{equation*}
    \sum_{g \in \mathcal{G}} T(gx) = G^+(x) + a(x) G^r(x) = \alpha G.
\end{equation*}$$

So if $X \sim gX \sim \mathbb{P}$ for all $g \in \mathcal G$, $$\begin{equation*}
\alpha  =  \mathbb{E}_\mathbb{P} \frac{1}{G}\sum_{g \in \mathcal {G}} T(gX)
\end{equation*}$$ $$\begin{equation*}
=  \frac{1}{G}\sum_{g \in \mathcal{G}} \mathbb{E}_\mathbb{P} T(X)
\end{equation*}$$ $$\begin{equation*}
=  \mathbb{E}_\mathbb{P} T(X).
\end{equation*}$$ The unconditional chance of a Type I error is exactly $\alpha$.

### Reflection group

Let $\mathcal{G}_\mu$ be the group of reflections of the coordinates of a point in $\mathbb{R}^n$ about the point $\mu \in \mathbb{R}^n$. Let $x \in \mathbb{R}^n$. Each $g \in \mathcal{G}_\mu$ is of the form $$\begin{equation*}
g(x) = (\mu + (-1)^{\gamma_j}(x_j - \mu))_{j=1}^n
\end{equation*}$$ for some $\boldsymbol{\gamma} = (\gamma_j)_{j=1}^n \in \{0, 1\}^n$.

To perform the test, we will use the test statistic: $$\begin{equation*}
   T(x) = | \bar{x} - \mu_0 | = \left | \frac{1}{n} \sum_{j=1}^n x_j - \mu_0 \right |.
\end{equation*}$$ If $\mathbb{E} X_j = \mu_0$, $T(X)$ is expected to be small—but how large a value would be surprising? If $\mathbb{P}$ is symmetric around $\mu$ (i.e., if $H_0$ is true), the $2^n$ potential data $$\begin{equation*}
   \{ gX : g \in \mathcal{G}_\mu \}
\end{equation*}$$ in the orbit of $X$ under $\mathcal{G}$ are equally likely. Hence, the values in the multiset $$\begin{equation*}
   \{ T(gx) : g \in \mathcal{G}_\mu \}
\end{equation*}$$ are equally likely, conditional on the event that $X$ is in the orbit of $x$.

## Abstract setting using the distance between the empirical and the null

See: + Romano, J.P., 1988. A bootstrap revival of some nonparametric distance tests, *J. Amer. Stat. Assoc., 83*, 698–708 + Romano, J.P., 1989. Bootstrap and randomization tests of some nonparametric hypotheses, *Ann. Stat., 17*, 141–159

The distribution $\mathbb{P} \in \mathcal{P}$, where $\mathcal{P}$ is a known set of distributions on the measurable space $\mathcal{X}$. The null hypothesis is that $\mathbb{P} \in \mathcal{P}_0 \subset \mathcal{P}$. We assume that $\mathcal{P}_0$ can be characterized as a set of distributions that are invariant under a transformation on $\mathcal{P}$: let $\tau: \mathcal{P} \rightarrow \mathcal{P}_0$; we assume that $\tau(\mathbb{P}) = \mathbb{P}$ for all $\mathbb{P} \in \mathcal{P}_0$.

Let $\mathcal{V}$ be a collection of subsets of a set $\mathcal{X}$. For a finite set $D \subset \mathcal{X}$, let $\Delta^\mathcal{V}(D)$ be the number of distinct sets $\{ V \cap D: V \in \mathcal{V} \}$. For positive integers $n$, let $$\begin{equation*}
    m^\mathcal{V}(n) := \max_{D \subset \mathcal{X}: \#D = n } \Delta^\mathcal{V}(D).
\end{equation*}$$

Let $$\begin{equation*}
    c(\mathcal{V}) := \inf \{ n : m^\mathcal{V}(n) < 2^n \}.
\end{equation*}$$

If $c(\mathcal{V}) < \infty$, $\mathcal{V}$ is a Vapnik-Cervonenkis (V-C) class. That is, $\mathcal{V}$ is a V-C class if the maximum number of distinct intersections of sets in $\mathcal{V}$ with sets containing $n$ points grows sub-exponentially with $n$. Intersections, finite unions, and Cartesian products of V-C classes are V-C classes. In $\mathbb{R}^n$, the set of all ellipsoids, the set of all half-spaces, the set of all lower-left quadrants, and the set of all convex sets with at most $p$ extreme points are all V-C classes.

An alternative, equivalent definition of a V-C class is based on the following definition:

Suppose $\mathcal{V}$ is a collection of subsets of a set $\mathcal{X}$, and that $D$ is a finite subset of $\mathcal{X}$. We say $D$ is *shattered* by $\mathcal{V}$ if for every subset $d \subset D$, $d = V \cap D$ for some $V \in \mathcal{V}$.

Suppose $D$ has $n$ elements. Because there are $2^n$ subsets of a set with $n$ elements, this is equivalent to saying that there are $2^n$ different subsets of the form $D \cap V$ as $V$ ranges over $\mathcal{V}$.

A collection $\mathcal{V}$ is a V-C class if for some finite integer $n$, there exists a set $D \subset \mathcal{X}$ with $n$ elements that is not shattered by $\mathcal{V}$.

**Example**. Half lines on $\mathbb{R}$. Consider a set $D = \{x_j\}_{j=1}^n$ of points on the real line. Let $\mathcal{V} = \{ (-\infty, y] : y \in \mathbb{R} \}$. How many sets are there of the form $V \cap D$, for $V \in \mathcal{V}$? Just $n+1$. Suppose the points are in increasing order, so that $x_1 < x_2 < \cdots < x_n$. Then the possibilities for $V \cap D$ are $\{ \}$, $\{ x_1 \}$, $\{ x_1, x_2 \}$, $\ldots$, $\{x_j \}_{j=1}^n$. Thus $m^{\mathcal{V}}(n) = n+1$, and $c(\mathcal{V}) := \inf \{ n : m^\mathcal{V}(n) < 2^n \} = 2$ (for $n=0$, $m^\mathcal{V}(n) = n+1 = 1 = 2^0$, and for $n=1$, we have $m^\mathcal{V}(n) = 1+1 = 2^1$, but for $n=2$, we have $m^\mathcal{V}(n) = 2+1 < 2^2$).

**Example**. Closed intervals $\{[y, z]$: $y < z\}$ on $\mathbb{R}$. For finite sets $D$ as discussed above, the possibilities for $V \cap D$ include all sets of adjacent values, such as $\{x_1\}$, $\{x_2\}$, $\{x_3\}$, $\{x_1, x_2\}$, $\{x_2, x_3\}$, and $\{x_1, x_2, x_3\}$, but not, for example, $\{ x_1, x_3 \}$. Clearly, $m^{\mathcal{V}}(2) = 4 = 2^2$ but $m^{\mathcal{V}}(3) = 7 < 2^3$, so $c(\mathcal{V}) = 3$. (The general rule is $m^{\mathcal{V}}(n) = 1 + n + {{n}\choose{2}}$. Why?)

Suppose that $\mathcal{V}$ and $\mathcal{W}$ are V-C classes on a common set $\mathcal{X}$. Then $\mathcal{V} \cup \mathcal{W}$ is also a V-C class, as is $\mathcal{V} \cap \mathcal{W}$.

Let $\mathcal{V}$ be a VC class of subsets of $\mathcal{S}$. Define the pseudo-metric $$\begin{equation*}
\delta: \mathcal{P} \times \mathcal{P} \rightarrow \mathbb{R}^+
\end{equation*}$$ $$\begin{equation*}
(\mathbb{P}, \mathbb{Q})  \rightarrow  \sup_{V \in \mathcal{V}} | \mathbb{P}(V) - \mathbb{Q}(V) | .
\end{equation*}$$

This is a generalization of the Kolmogorov-Smirnov (K-S) distance to sample spaces other than the real line. For the K-S distance, the sets in $\mathcal{V}$ are the half-lines $\{(-\infty, y] : y \in \mathbb{R}\}$ (which comprise a V-C class).

Assume that $\mathcal{V}$ and $\tau$ have been selected such that $\delta(\mathbb{P}, \tau \mathbb{P}) = 0$ iff $\mathbb{P} \in \mathcal{P}_0$. Romano proposes using the test statistic $$\begin{equation*}
    T_n = n^{1/2} \delta(\hat{\mathbb{P}}_n, \tau \hat{\mathbb{P}}_n ),
\end{equation*}$$ where $\hat{\mathbb{P}}_n$ is the empirical measure of $\{X_j \}_{j=1}^n$. One rejects the hypothesis when $\tau\hat{\mathbb{P}}_n$ is far from $\hat{\mathbb{P}}_n$; i.e., when $T_n$ is sufficiently large.

How large? One way to obtain a critical value for the test is with the bootstrap: resample from $\tau(\hat{\mathbb{P}}_n)$, tabulate the distribution of the distance between the empirical distribution of the bootstrap samples and $\tau$ applied to them, use the $1-\alpha$ quantile of that distribution as the critical value for an approximate level $\alpha$ test. (We have to resample from $\tau(\hat{\mathbb{P}}_n)$ rather than $\hat{\mathbb{P}}_n$ because the significance level is computed under the assumption that the null hypothesis is *true*. The null hypothesis is true for $\tau(\hat{\mathbb{P}}_n)$ but not necessarily for $\hat{\mathbb{P}}_n$.)

Suppose that there is a (known) group $\mathcal{G}_n$ of transformations of the sample space $\mathcal{S}_n$ such that under the null hypothesis, $\mathbb{P}$ is invariant under $\mathcal{G}_n$. Then we can also construct a *permutation test* of the hypothesis $H_0$. For simplicity, suppose $\mathcal{G}_n$ is finite, with $M_n$ elements $\{ g_{nj} \}_{j=1}^{M_n}$. Under the null hypothesis, conditional on $X = x$, the values $\{ g_{nj}x \}_{j=1}^{M_n}$ are equally likely. (The *orbit* of an point $x$ in a space $S$ acted on by a group $\mathcal{G}$ is the set of all elements of $S$ that can be obtained by applying elements of $\mathcal{G}$ to $x$. That is, it is the set $\{ g(x): g \in \mathcal{G}\}$. For example, consider points in the plane and the group of rotations about the origin. Then the orbit of a point $x$ is the circle with radius $\|x\|$.)

Compute the test statistic for each \$ g\_{nj}x\$ in the orbit of $x$. Reject the null hypothesis if the statistic for $x$ exceeds the $1-\alpha$ quantile of the test statistic for the set of values obtained from the orbit; do not reject if it is less; reject with a given probability if the statistic equals the $1-\alpha$ quantile, in such a way as to get a level $\alpha$ test. This is a permutation test. Because the level of the permutation test is $\alpha$, conditional on the data, integrating over the distribution of the data shows that it is $\alpha$ unconditionally.

### Examples of hypotheses and functions $\tau$

Examples Romano gives include testing for independence of the components of each $X_j$, testing for exchangeability of the components of each $X_j$, testing for spherical symmetry of the distribution of $X_j$, testing for homogeneity among the $X_j$, and testing for a change point.

In the example of testing for independence, the mapping $\tau$ takes the marginal distributions of the joint distribution, then constructs a joint distribution that is the product of the marginals. For distributions with independent components, this is the identity; otherwise, it maps a distribution into one with the same marginals, but whose components are independent. For testing for spherical symmetry, $\tau$ maps a distribution into one with the same mass at every distance from the origin, but that is uniform on spherical shells. For testing for exchangability, Romano proposes looking at the largest difference between $\mathbb{P}$ and a permutation of the coordinates of $\mathbb{P}$, over all permutations of the coordinates. See his paper for more details.

Romano shows that these tests are consistent against all alternatives, and that the critical values given by the bootstrap and by permutation are asymptotically equal with probability one.\
Because the permutation tests are exact level-$\alpha$ tests, they might be preferred.\
Romano also briefly discusses how to implement the tests computationally.

Let’s consider the implementation in more detail, for independence of the components of a $k$-variate distribution.

### Independence

Observe $\{X_j\}_{j=1}^n$ IID $\mathbb{P}$, where each $X_j = (X_{ij})_{i=1}^k$ takes values in $\mathbb{R}^k$. Under the null hypothesis, $\mathbb{P}$ is invariant under the mapping $\tau$ that takes the $k$ marginal distributions of $\mathbb{P}$ and multiplies them to give a probability on $\mathbb{R}^k$ with independent components.

Let $\hat{\mathbb{P}}_n$ be the empirical measure; let the V-C class $\mathcal{V}$ be the set of lower left quadrants $\{ Q(x) : x \in \mathbb{R}^k \}$ where $$\begin{equation*}
    Q(x) := \{ y \in \mathbb{R}^k : y_i \le x_i, \;\; i = 1, \ldots, k\}.
\end{equation*}$$ Then $$\begin{equation*}
    \hat{\mathbb{P}}_n(Q(x)) = \frac{1}{n} \# \{ X_j : X_{ij} \le x_i, \;\; i = 1, \ldots, k \},
\end{equation*}$$ and $$\begin{equation*}
    \tau \hat{\mathbb{P}}_n (Q(x)) = \prod_{i=1}^k \frac{1}{n} \# \{ X_j : X_{ij} \le x_i \}.
\end{equation*}$$ The maximum difference in the probability of a lower left quadrant $Q(x)$ occurs when $x$ is one of the points of support of $\tau \hat{\mathbb{P}}_n$: $$\begin{equation*}
\sup_{V \in \mathcal{V}} | \hat{\mathbb{P}}_n (V) - \tau \hat{\mathbb{P}}_n(V) |
= \sup_{x \in \mathbb{R}^k} | \hat{\mathbb{P}}_n (Q(x)) - \tau \hat{\mathbb{P}}_n(Q(x)) |
\end{equation*}$$ $$\begin{equation*}
= \max_{x \in \mathbb{R}^k : x_i \in \{X_{ij}\}_{j=1}^n, \;\; i = 1, \ldots, k }
| \hat{\mathbb{P}}_n (Q(x)) - \tau \hat{\mathbb{P}}_n(Q(x)) |.
\end{equation*}$$

To test the null hypothesis of independence, we could use the test statistic $$\begin{equation*}
    T(X) = \max_{x \in \mathbb{R}^k : x_i \in \{X_{ij}\}_{j=1}^n, \;\; i = 1, \ldots, k }
    | \hat{\mathbb{P}}_n (Q(x)) - \tau \hat{\mathbb{P}}_n(Q(x)) |.
\end{equation*}$$

To calibrate the test, we can repeatedly draw IID samples $X^*$ of size $n$ from $\tau \hat{\mathbb{P}}_n$, computing $$\begin{equation*}
    T(X^*) = \max_{x \in \mathbb{R}^k : x_i \in \{X_{ij}^*\}_{j=1}^n, \;\; i = 1, \ldots, k }
    | \hat{\mathbb{P}}_n^* (Q(x)) - \tau \hat{\mathbb{P}}_n^*(Q(x)) |
\end{equation*}$$ for each. We reject the null hypothesis that the components of $\mathbb{P}$ are independent (at approximate significance level $\alpha$) if $T(X)$ exceeds the $1-\alpha$ quantile of the simulated distribution of $T(X^*)$.

## References

Caughey, D., Dafoe, A., Li, X., and Miratrix, L. (2023), “Randomisation Inference Beyond the Sharp Null: Bounded Null Hypotheses and Quantiles of Individual Treatment Effects,” Journal of the Royal Statistical Society, Series B, 85, 1471–149

Dwass, M. (1957), “Modified Randomization Tests for Nonparamet-ric Hypotheses,” The Annals of Mathematical Statistics, 28, 181–187.

Fisher, R.A. (1935) The Design of Experiments.

Glazer and Stark, (2026), “Fast Conservative Monte Carlo Confidence Sets,” Journal of Computational and Graphical Statistics, 35. https://www.tandfonline.com/doi/full/10.1080/10618600.2025.2526416

Ottoboni, K. and P.B. Stark (2018), “Random problems with R,” https://arxiv.org/abs/1809.06520

Pesarin, F., and Salmaso, L. (2010), “Permutation Tests for Complex Data: Theory, Applications and Software,” Chichester, UK: Wiley.

Pitman, E. (1937), “Signicance Tests Which May Be Applied to Samples from Any Populations,” Supplement to the Journal of the Royal Statistical Society, 4, 119–130.

Ramdas, A., Barber, R., Candès, E., and Tibshirani, R. (2023), “Permutation Tests Using Arbitrary Permutation Distributions,” Sankhya A, 85,1–22.

Stark, P., and Ottoboni, K. (2018), “Random Sampling: Practice Makes Imperfect,” arXiv:1810.10985

Wu, J., and P. Ding (2021). “Randomization Tests for Weak Null Hypotheses in Randomized Experiments,” Journal of the American Statistical Association, 116(536), 1898–1913. https://doi.org/10.1080/01621459.2020.1750415

https://github.com/statlab/permute

https://github.com/statlab/cryptorandom

Back to top
