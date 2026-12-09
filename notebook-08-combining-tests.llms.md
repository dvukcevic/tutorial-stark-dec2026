Author

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Presented on

10 December 2026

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

> **TIP:**
>
> Using the code you wrote before for testing whether the female instructor’s “overall” ratings are blind to the name she used, test the same hypothesis for the male instructor, also using 1,000 pseudorandom reallocations.
>
> Because the randomizations involved are independent for the two instructors (students are shuffled within each instructor’s sections independently across the instructors), we can use Fisher’s combining function to get a $P$-value for the intersection hypothesis that both instructors’ ratings are blind to the name that they used.
>
> Find a $P$-value for that intersection hypothesis using Fisher’s combining function.

Back to top
