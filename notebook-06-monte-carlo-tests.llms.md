Author

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Presented on

10 December 2026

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

**Sketch proof.** Here’s a proof that justifies adding 1 to the numerator and denominator. Let $\hat{g}_0 := I$, the identity transformation, so that $Y_0 = \hat{g}_0(X) = X$. Then $$\begin{equation}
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

Back to top
