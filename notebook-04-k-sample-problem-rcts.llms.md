Author

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Presented on

10 December 2026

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

Back to top
