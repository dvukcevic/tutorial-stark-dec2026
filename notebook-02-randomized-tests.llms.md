Author

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Presented on

10 December 2026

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

Back to top
