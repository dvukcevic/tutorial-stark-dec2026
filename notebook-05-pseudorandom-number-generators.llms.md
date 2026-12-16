Author

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Presented on

10 December 2026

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

## Python

Code

``` python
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

## R

Code

``` r
# The following example uses base R only.
```

## Python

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

## R

Code

``` r
# LCG; defaults to RANDU, a particularly bad choice
lcgRandom <- function(seed = 1234567890, A = 0, B = 65539, M = 2^31) {
  generator <- new.env(parent = emptyenv())
  generator$state <- seed
  generator$A <- A
  generator$B <- B
  generator$M <- M
  nextRandom <- function() {
    generator$state <- (generator$A + generator$B * generator$state) %%
      generator$M
    generator$state / generator$M
  }
  random <- function(size = NULL) {
    if (is.null(size)) return(nextRandom())
    values <- vapply(seq_len(prod(size)), function(i) nextRandom(), numeric(1))
    if (length(size) == 1) return(array(values, dim = size))
    aperm(array(values, dim = rev(size)), rev(seq_along(size)))
  }
  randint <- function(low = 0, high = NULL, size = NULL) {
    if (is.null(high)) {
      high <- low
      low <- 0
    }
    if (is.null(size)) {
      return(low + floor(nextRandom() * (high - low)))
    }
    low + floor(random(size) * (high - low))
  }
  getState <- function() {
    list(state = generator$state, A = generator$A,
         B = generator$B, M = generator$M)
  }
  setState <- function(seed = 1234567890, A = 0, B = 65539, M = 2^31) {
    generator$state <- seed
    generator$A <- A
    generator$B <- B
    generator$M <- M
  }
  list(getState = getState, setState = setState, nextRandom = nextRandom,
       random = random, randint = randint)
}
```

## Python

Code

``` python
# generate triples using RANDU
reps = int(10**5)
randu = lcgRandom(12345)
xs = np.transpose(randu.random(size=(reps,3)))
```

## R

Code

``` r
reps <- as.integer(10^5)
randu <- lcgRandom(12345)
xs <- t(randu$random(c(reps, 3)))
```

## Python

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

![](notebook-05-pseudorandom-number-generators_files/figure-html/unnamed-chunk-7-1.png)

## R

Code

``` r
# Base-R oblique projection of the 3D triples onto a 2D plotting plane.
x_projected <- xs[1, ] + 0.5 * xs[3, ]
y_projected <- xs[2, ] + 0.5 * xs[3, ]
plot(x_projected, y_projected, pch = 16, cex = 0.25,
     xlab = "Projected x", ylab = "Projected y",
     main = "RANDU triples (oblique 3D projection)")
```

![](notebook-05-pseudorandom-number-generators_files/figure-html/unnamed-chunk-8-3.png)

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

Implementation in Python by Ron Rivest: <https://github.com/ron-rivest/consistent_sampler>

Implementation in angular-js by Chris Jerdonek: <https://github.com/cjerdonek/quick-sampler>

Implementation in JavaScript by Philip Stark: <https://www.stat.berkeley.edu/~stark/Java/Html/sha256Rand.htm>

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

Code

``` c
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
```

Code

``` c
/* Our PRNGs have at most 32 bit of precision, and all have at least 25 */

static R_INLINE double ru()
{
    double U = 33554432.0;
    return (floor(U*unif_rand()) + unif_rand())/U;
}
```

Here is a numerical example in R 3.5.1 (h/t [Duncan Murdoch](https://stat.ethz.ch/pipermail/r-devel/2018-September/076827.html)):

``` r
m <- (2/5)*2^32
x <- sample(m, 1000000, replace = TRUE)
table(x %% 2)
     0      1
399850 600150
```

See Ottoboni and Stark, [Random Problems with R](https://arxiv.org/abs/1809.06520) and Stark and Ottoboni, [Simple Random Sampling: Practice makes imperfect](https://arxiv.org/abs/1810.10985).

R changed how it generates random integers starting with version 3.6. Here’s corresponding output for R version 4.0:

``` r
m <- (2/5)*2^32
x <- sample(m, 1000000, replace = TRUE)
table(x %% 2)
     0      1
499958 500042
```

### More accurate method: bit masking

A better way to generate a (pseudo-)random integer on $\{1, \ldots m\}$ from a (pseudo-random) $w$-bit integer in practice is as follows:

1.  Set $\mu = \log_2(m-1)$.
2.  Define a $w$-bit *mask* consisting of $\mu$ bits set to 1 and $(w-\mu)$ bits set to zero.
3.  Generate a random $w$-bit integer $Y$.
4.  Define $y$ to be the bitwise `and` of $Y$ and the mask.
5.  If $y \le m-1$, output $x = y+1$; otherwise, return to step 3.

This is how random integers are generated in numpy by `numpy.random.randint()`. However (at the time I wrote this), `numpy.random.choice()` does something else that’s biased: it finds the closest integer to $mX$.

In R, one would generally use the function `sample(1:m, k, replace = FALSE)` to draw pseudo-random integers. Before version 3.6, `sample()` used a variant of the faulty `1 + floor(m * X)` approach.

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

## Python

Code

``` python
def R(n: int, k: int, gen=np.random) -> set:  # Waterman's algorithm R
    S = np.arange(1, k+1)  # fill the reservoir
    for t in range(k+1,n+1):
        i = gen.randint(1,t+1)
        if i <= k:
            S[i-1] = t
    return set(S.tolist())

R(100,5)
```

    {68, 41, 76, 83, 25}

## R

Code

``` r
R <- function(n, k) {
  S <- seq_len(k)
  if (k < n) {
    for (t in seq.int(k + 1, n)) {
      i <- sample.int(t, 1)
      if (i <= k)
        S[i] <- t
    }
  }
  sort(S)
}

R(100, 5)
```

    [1] 16 21 51 62 69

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

> **TIP:**
>
> Consider allocating $N$ items at random uniformly to $K$ groups of sizes $n_k$, $k=1, \ldots, K$. This can be done in at least two different ways: permuting the $N$ at random and taking the first group to be the first $n_1$ items in the permutation, the second group to be the next $n_2$, etc., or drawing $n_1$ items uniformly at random from the $N$, drawing $n_2$ at random from the $N-n_1$ that remain, drawing $n_3$ at random from the $N-n_1-n_2$ that remain, and taking the remaining $n_4$ to be the final group.
>
> The first approach requires selecting a permutation uniformly at random from the $N!$ possible permutations. The second approach requires taking a uniform random sample of size $n_1$ from $N$ items, then a uniform random sample of size $n_2$ from $N-n_1$ items, etc.
>
> - Let $N=100$, $K=4$, and $n_1 = n_2 = n_3 = n_4 = 25$.
>   - What is the ratio of $N!$ to $N \choose n_1, n_2, n_3, n_4$?
>   - Could a PRNG with a 64-bit state space in principle generate all possible allocations?
> - Let $N=5000$, $K=2$, and $n_1 = n_2 = 2500$.
>   - Could MT in principle select a permutation uniformly from $N!$? If MT were used with PIKK, it in principle generate all allocations? If MT were used with algorithm R, could it?

Back to top
