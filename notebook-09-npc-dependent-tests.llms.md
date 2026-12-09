Author

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Presented on

10 December 2026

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

> **TIP:**
>
> - Write code that follows the process above to find a combined $P$-value for the hypothesis that, for a single TA, all 15 dimensions of the ratings are blind to the name the TA used.
>
> - Run the code on each of the TA’s ratings to obtain a $P$-value for each. Base the test on 1,000 pseudorandom reallocations.
>
> - Use Fisher’s combining function to combine those two (independent) $P$-values to obtain a test of the omnibus hypothesis that the name a TA doesn’t matter for any of the ratings.
>
> - How does that $P$-value compare to the $P$-values published in the original paper?
>
> Pesarin and Salmaso (2010) give conditions under which nonparametric combinations of tests (NPC) yield consistent tests (tests that reject with probability approaching 1 as the sample size increases or as the number of dimensions increases, if the null is false). They show how to adjust NPC for multiple comparisons and how to use NPC with categorical data, repeated measurements, survival data (with censoring), shape data, propensity scores, etc., and how to use NPC to to test against alternatives like stochastic ordering.
>
> Here are some ways NPC can be used:
>
> - Construct two-sided tests by combining one-sided tests
> - Construct multivariate tests by combining univariate tests
> - Construct union-intersection tests
> - Construct multi-aspect tests from univariate tests, e.g., combining a test for a difference in means with a test for a difference in variances
> - Testing for non-inferiority (“bioequivalence”)

Back to top
