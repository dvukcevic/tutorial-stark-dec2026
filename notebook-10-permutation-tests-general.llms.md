Author

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Presented on

10 December 2026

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

Back to top
