Author

Affiliation

Philip B. Stark [](mailto:stark@stat.berkeley.edu) [![](data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAA2ZpVFh0WE1MOmNvbS5hZG9iZS54bXAAAAAAADw/eHBhY2tldCBiZWdpbj0i77u/IiBpZD0iVzVNME1wQ2VoaUh6cmVTek5UY3prYzlkIj8+IDx4OnhtcG1ldGEgeG1sbnM6eD0iYWRvYmU6bnM6bWV0YS8iIHg6eG1wdGs9IkFkb2JlIFhNUCBDb3JlIDUuMC1jMDYwIDYxLjEzNDc3NywgMjAxMC8wMi8xMi0xNzozMjowMCAgICAgICAgIj4gPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4gPHJkZjpEZXNjcmlwdGlvbiByZGY6YWJvdXQ9IiIgeG1sbnM6eG1wTU09Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9tbS8iIHhtbG5zOnN0UmVmPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvc1R5cGUvUmVzb3VyY2VSZWYjIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDo1N0NEMjA4MDI1MjA2ODExOTk0QzkzNTEzRjZEQTg1NyIgeG1wTU06RG9jdW1lbnRJRD0ieG1wLmRpZDozM0NDOEJGNEZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDozM0NDOEJGM0ZGNTcxMUUxODdBOEVCODg2RjdCQ0QwOSIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ1M1IE1hY2ludG9zaCI+IDx4bXBNTTpEZXJpdmVkRnJvbSBzdFJlZjppbnN0YW5jZUlEPSJ4bXAuaWlkOkZDN0YxMTc0MDcyMDY4MTE5NUZFRDc5MUM2MUUwNEREIiBzdFJlZjpkb2N1bWVudElEPSJ4bXAuZGlkOjU3Q0QyMDgwMjUyMDY4MTE5OTRDOTM1MTNGNkRBODU3Ii8+IDwvcmRmOkRlc2NyaXB0aW9uPiA8L3JkZjpSREY+IDwveDp4bXBtZXRhPiA8P3hwYWNrZXQgZW5kPSJyIj8+84NovQAAAR1JREFUeNpiZEADy85ZJgCpeCB2QJM6AMQLo4yOL0AWZETSqACk1gOxAQN+cAGIA4EGPQBxmJA0nwdpjjQ8xqArmczw5tMHXAaALDgP1QMxAGqzAAPxQACqh4ER6uf5MBlkm0X4EGayMfMw/Pr7Bd2gRBZogMFBrv01hisv5jLsv9nLAPIOMnjy8RDDyYctyAbFM2EJbRQw+aAWw/LzVgx7b+cwCHKqMhjJFCBLOzAR6+lXX84xnHjYyqAo5IUizkRCwIENQQckGSDGY4TVgAPEaraQr2a4/24bSuoExcJCfAEJihXkWDj3ZAKy9EJGaEo8T0QSxkjSwORsCAuDQCD+QILmD1A9kECEZgxDaEZhICIzGcIyEyOl2RkgwAAhkmC+eAm0TAAAAABJRU5ErkJggg==)](https://orcid.org/0000-0002-3771-9604)

University of California, Berkeley

Presented on

10 December 2026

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

| Characteristic | M - F | Randomization $P$ | t-test $P$ |
|:---------------|------:|------------------:|-----------:|
| Overall        |  0.47 |              0.12 |      0.128 |
| Professional   |  0.61 |              0.07 |      0.124 |
| Respectful     |  0.61 |              0.06 |      0.124 |
| Caring         |  0.52 |              0.10 |      0.071 |
| Enthusiastic   |  0.57 |              0.06 |      0.112 |
| Communicate    |  0.57 |              0.07 |         NA |
| Helpful        |  0.46 |              0.17 |      0.049 |
| Feedback       |  0.47 |              0.16 |      0.054 |
| Prompt         |  0.80 |              0.01 |      0.191 |
| Consistent     |  0.46 |              0.21 |      0.045 |
| Fair           |  0.76 |              0.01 |      0.188 |
| Responsive     |  0.22 |              0.48 |      0.013 |
| Praise         |  0.67 |              0.01 |      0.153 |
| Knowledge      |  0.35 |              0.29 |      0.038 |
| Clear          |  0.41 |              0.29 |         NA |

Table 1: Student evaluation results

Those results are for a 5-point scale, so a difference of 0.8 (Promptness) is 20% of the entire scale.

We will base a number of exercises on this experiment.

Here is a summary:

`group`:

- 3 (12 students) – TA identified as male, true TA gender female
- 4 (11 students) – TA identified as male, true TA gender male
- 5 (11 students, 8 responders) – TA identified as female, true TA gender female
- 6 (13 students, 12 responders) – TA identified as female, true TA gender male

`tagender` – 1 if TA is actually male, 0 if actually female

`taidgender` – 1 if TA is identified as male, 0 if identified as female

## Python

Code

``` python
# the full MacNell et al. data set

import pandas as pd

ratings = pd.read_csv("data/Macnell-RatingsData.csv")
categories = ratings.columns.values.tolist()[1:15]
print(ratings.describe())
```

               group  professional  ...   tagender  taidgender
    count  47.000000     43.000000  ...  47.000000   47.000000
    mean    4.531915      4.325581  ...   0.510638    0.489362
    std     1.158167      1.062811  ...   0.505291    0.505291
    min     3.000000      1.000000  ...   0.000000    0.000000
    25%     3.500000      4.000000  ...   0.000000    0.000000
    50%     5.000000      5.000000  ...   1.000000    0.000000
    75%     6.000000      5.000000  ...   1.000000    1.000000
    max     6.000000      5.000000  ...   1.000000    1.000000

    [8 rows x 20 columns]

## R

Code

``` r
# the full MacNell et al. data set
ratings <- read.csv("data/Macnell-RatingsData.csv")
categories <- names(ratings)[2:15]
numeric_ratings <- ratings[vapply(ratings, is.numeric, logical(1))]
sapply(numeric_ratings, function(x) {
  c(count = sum(!is.na(x)),
    mean = mean(x, na.rm = TRUE),
    sd   =   sd(x, na.rm = TRUE),
    min  =  min(x, na.rm = TRUE),
    quantile(x, c(0.25, 0.5, 0.75), na.rm = TRUE),
    max  =  max(x, na.rm = TRUE))
})
```

              group professional   respect    caring enthusiastic communicate
    count 47.000000    43.000000 43.000000 43.000000    43.000000   43.000000
    mean   4.531915     4.325581  4.325581  3.930233     3.906977    3.953488
    sd     1.158167     1.062811  1.062811  1.055492     1.019196    1.068009
    min    3.000000     1.000000  1.000000  1.000000     1.000000    1.000000
    25%    3.500000     4.000000  4.000000  3.500000     4.000000    4.000000
    50%    5.000000     5.000000  5.000000  4.000000     4.000000    4.000000
    75%    6.000000     5.000000  5.000000  5.000000     4.500000    5.000000
    max    6.000000     5.000000  5.000000  5.000000     5.000000    5.000000
            helpful  feedback    prompt consistent       fair responsive    praised
    count 43.000000 43.000000 43.000000  43.000000 43.0000000 43.0000000 43.0000000
    mean   3.744186  3.953488  3.976744   3.744186  3.9069767  3.7674419  4.2093023
    sd     1.071115  1.132916  1.079867   1.156617  0.9955605  0.9961165  0.9400643
    min    1.000000  1.000000  1.000000   1.000000  1.0000000  1.0000000  1.0000000
    25%    3.000000  4.000000  4.000000   3.000000  3.5000000  3.0000000  4.0000000
    50%    4.000000  4.000000  4.000000   4.000000  4.0000000  4.0000000  4.0000000
    75%    5.000000  5.000000  5.000000   5.000000  5.0000000  4.5000000  5.0000000
    max    5.000000  5.000000  5.000000   5.000000  5.0000000  5.0000000  5.0000000
          knowledgeable     clear   overall     gender         age   tagender
    count    43.0000000 43.000000 43.000000 43.0000000   43.000000 47.0000000
    mean      4.1395349  3.720930  3.953488  1.5348837 1990.325581  0.5106383
    sd        0.9899831  1.259735  1.022450  0.5046846    4.115713  0.5052912
    min       1.0000000  1.000000  1.000000  1.0000000 1982.000000  0.0000000
    25%       4.0000000  3.000000  4.000000  1.0000000 1990.000000  0.0000000
    50%       4.0000000  4.000000  4.000000  2.0000000 1990.000000  1.0000000
    75%       5.0000000  5.000000  5.000000  2.0000000 1991.000000  1.0000000
    max       5.0000000  5.000000  5.000000  2.0000000 2012.000000  1.0000000
          taidgender
    count 47.0000000
    mean   0.4893617
    sd     0.5052912
    min    0.0000000
    25%    0.0000000
    50%    0.0000000
    75%    1.0000000
    max    1.0000000

## Python

Code

``` python
ratings.head()
```

       group  professional  respect  ...     age  tagender  taidgender
    0      3           5.0      5.0  ...  1990.0         0           1
    1      3           4.0      4.0  ...  1992.0         0           1
    2      3           5.0      5.0  ...  1991.0         0           1
    3      3           5.0      5.0  ...  1991.0         0           1
    4      3           5.0      5.0  ...  1992.0         0           1

    [5 rows x 20 columns]

## R

Code

``` r
head(ratings)
```

## Python

Code

``` python
ratings[ratings.group==3][['overall']]
```

        overall
    0       4.0
    1       4.0
    2       5.0
    3       5.0
    4       5.0
    5       4.0
    6       4.0
    7       5.0
    8       4.0
    9       3.0
    10      5.0
    11      4.0

## R

Code

``` r
ratings[ratings$group == 3, "overall", drop = FALSE]
```

> **TIP:**
>
> Implement a randomization test for the null hypothesis that the female instructor’s “overall” ratings do not depend on the name she used. Use the difference in sample means between the two sections taught by the female instructor as the test statistic.
>
> In performing the randomization test, use a method for allocating at random that does not involve generating a random permutation but instead directly draws a random sample. Base the test on 1,000 pseudorandom reallocations.
>
> Hint: the ratings for “overall” when she used the female identity are (in the pandas dataframe)
>
> `ratings[ratings.group==3][['overall']]`
>
> and the ratings for “overall” when she used the male identity are
>
> `ratings[ratings.group==5][['overall']]`

Back to top
