#import "@preview/catppuccin:1.1.0": catppuccin, flavors
#import "@preview/showybox:2.0.4": showybox
#show link: it => underline(text(fill: blue, it))
#import "@preview/cetz:0.5.3"
#show: catppuccin.with(flavors.mocha)
#set page(margin: 1.50in, footer: context {
  let page_num = counter(page).get().first()
  if page_num > 1 {
    set text(size: 10pt)
    "214269565"
    h(40%)
    counter(page).display()
  }
})
#set par(leading: 0.55em, spacing: 0.55em, first-line-indent: 1.8em, justify: true)
#let Var = math.op("Var")
#let Exp = math.op("Exp")
#import "@preview/ouset:0.2.0": underset
#align(center + horizon)[
  #set text(font: "New Computer Modern")

  #text(size: 22pt, weight: "bold")[ Probability Theory - 01040222 ] \
  #v(0.5em)
  #text(size: 18pt)[Homework Assignment 6]
  #v(0.5em)
  #text(size: 12pt)[Expectation and Variance]
  #v(1cm)
  #text(size: 14pt)[Yonatan Avidor - 214269565]
]
#pagebreak()
= Question 1 - Prove or Disprove
== Section A
If $X$ is a non-negative random variable and $EE X = 0$, then $PP(X=0)=1$
== Section B
If $Var(X^2) = 0$, then $"Var"(X)=0$
== Section C
For every random variable $X$ with finite variance
$
  Var(abs(X)) <= "Var"(X)
$
== Section D
For every $epsilon > 0$, there exists $delta > 0$ such that for every random variable $X$ with finite variance, if $Var(X)<delta$, then
$
  PP(abs(X-EE X)<epsilon) > 1/2
$
= Answer 1
== Section A
True!\
Let $n in NN$. Since $EE X = 0$, then by the tail formula
$
  0 = EE X = integral_0^oo PP(X>t) dif t
$
Since $1/n in RR >0$ and the $PP(X>t)$ is non-negative for all $t$
$
  integral_0^oo PP(X>t) dif t >= integral_0^(1/n) PP(X>t) dif t
$
Note that for all$t in [0, 1/n]$, $t <= 1/n$ and therefore ${X > 1/n} subset.eq {X>t}$.\ From monotonicity of the probability measure ${X > 1/n} subset.eq {X>t} ==> PP(X> 1/n) <= PP(X> t)$, therefore
$
  integral_0^(1/n) PP(X>t) dif t >= integral_0^(1/n) PP(X> 1/n) dif t = 1/n PP(X> 1/n)
$
We got that $forall n in NN. PP(X> 1/n) = 0$. Therefore
From the definition of $F_X$, and since it's right-continuous $PP(X > 1/n) = 0 ==>PP(X<= 1/n)=1-PP(X>1/n)= 1==> F_X (1/n) = 1$
Therefore,
$
  lim_(n-> oo) F_X (1/n) = 1 ==> F_X (0) = 1 ==> PP(X <= 0) = 1
$
Since $X$ is non-negative, $X <= 0 ==> X = 0$, therefore
$
  PP(X=0)=1
$
$qed$
== Section B
False!\
Let $([0,1], cal(B),underbrace(PP, "uniform"))$ With the following random variable
$
  X: [0,1]-> RR\
  x mapsto cases(-1 quad & x<=1/4, 1 quad & x>1/4)
$
Now we'll calculate $Var(X), Var(X^2)$, and everything we need for those calculations
$
  EE X= -1 dot.c 1/4 + 1 dot.c 3/4 = 1/2\
  EE X^2 = 1 dot.c 1/4 + 1 dot.c 3/4 = 1\
  EE X^4 = 1 dot.c 1/4 + 1 dot.c 3/4 = 1 \
  Var(X) = EE X^2 - (EE X)^2 = 1 - 1/4 = 3/4\
  Var(X^2) = EE[(X^2)^2] - (EE X^2)^2= EE[X^4] - 1^2 = 1 - 1 = 0
$
We got that $Var(X^2) = 0$ but $Var(X) != 0$
== Section C
By definition of variance
$
  Var(abs(X)) = EE[abs(X)^2] - (EE[abs(X)])^2
$
Since $abs(X)^2 = X^2$
$
  Var(abs(X)) = EE[X^2] - (EE[abs(X)])^2
$
Now we'll want to prove that
$
  (EE[abs(X)])^2 >= (EE X)^2
$
Recall the following property:\ For two functions $h_1, h_2 : RR ->RR$ such that $h_1 >= h_2$, $EE[h_1 (X)] >= EE[h_2 (X)]$\
Apply this property with $h_1 (x) = abs(x), h_2 (x) = x$ and get that
$
  EE[abs(X)] >= EE X
$
Now with $h_1 (x) = x, h_2 (x) = -abs(x)$ we get that
$
  EE X >= EE [-abs(X)]
$
We put the two together and get
$
  EE [abs(X)] >= EE X >= EE [-abs(X)] = -EE[abs(X)]
$
By the definition of absolute value we get that
$
  abs(EE X) <= EE[abs(X)]
$
If we square both sides we get that
$
  (EE(X))^2 <= (EE[abs(X)])^2
$
Therefore
$
  EE[X^2] - (EE[abs(X)])^2 <= EE[X^2] - (EE X)^2 ==> Var(abs(X)) <= Var(X)
$
== Section D
True!\
Let $epsilon > 0$, we'll pick $delta = epsilon^2/2$, and let $X$ be a random variable such that $Var(X)<delta$.\
By Chebyshev inequality
$
  PP(abs(X- EE X) >= epsilon) <= (Var X)/epsilon^2 < delta/epsilon^2 = (epsilon^2/2)/epsilon^2 = 1/2
$
Since ${abs(X - EE X) < epsilon} = {abs(X - EE X)>= epsilon}^c$ we have
$
  PP(abs(X - EE X)<epsilon) = 1- PP(abs(X - EE X)>= epsilon) > 1/2
$
$qed$
#pagebreak()
= Question 2 - Tutorial group sizes
Consider a course with $m$ tutorial groups of sizes $a_1,...,a_m$, where $a_i$ is a positive integer for every $i$.\
We define two random variables
- Choose a tutorial group uniformly at random, and let $X$ be its size.\ That is, $X = a_(tilde(X))$ where $tilde(X)$ is uniform on ${1,...,m}$.\
- Choose a student uniformly at random from all the students in the course, and let $Y$ be the size of that student's tutorial group. That is, $Y = a_(tilde(Y))$, where
$
  PP(tilde(Y) = i) = (a_i)/(sum_(j=1)^m a_j), quad i = 1,...,m
$
== Section B
Prove that for every positive integer $k$
$
  PP(Y=k) = (k PP(X=k))/(EE X)
$
== Section C
Prove that
$
  EE Y = EE X + (Var(X))/(EE X)
$
Deduce that $EE Y >= EE X$ and characterize when equality holds in terms of $a_1,...,a_m$
= Answer 2
== Section B
Let $k in ZZ_(> 0)$\
We'll define $I_k$ to be set of all $i in {1,...,m}$ such that $a_i = k$, and then
$
  PP(X=k) = abs(I_k) / m ==> abs(I_k) = m dot.c PP(X=k)
$
We want to calculate $PP(Y=k)$, that is, the probability that a chosen student is in group of size $k$. Equivalently we want it's the same as $PP(tilde(Y) in I_k)$
$
  PP (tilde(Y) in I_k) = sum_(i in I_k) (a_i)/(sum_(j=1)^m a_j) = 1/(sum_(j=1)^m a_j) sum_(i in I_k) a_i \
  = 1/(sum_(j=1)^m a_j) sum_(i in I_k) k = (k dot.c abs(I_k))/(sum_(j=1)^m a_j) \
  = (k dot.c m dot.c PP(X=k))/(sum_(j=1)^m a_j) = (k dot.c PP(X=k))/(sum_(j=1)^m a_j dot.c 1/m)
$
Note that $EE X = EE [a_tilde(X)]$, therefore by the expectation of a function of a random variable we get
$
  EE X = EE [a_tilde(X)] = sum_(j=1)^m a_j dot.c p_tilde(X) (j) = sum_(j=1)^m a_j dot.c 1/m
$
Therefore
$
  PP(tilde(Y) in I_k) = PP(Y = k)= (k dot.c PP(X = k))/(EE X)
$
$qed$
== Section C
We'll look at $EE Y$
$
  EE Y = sum_(k) k dot.c PP(Y = k) underset(=, "Section B") sum_(k) k dot.c (k dot.c PP(X=k))/( EE X) = 1/(EE X) sum_(k) k^2 dot.c PP(X=k)
$
And by the expectation of a function of a random variable (with $h(x) = x^2$) we get
$
  sum_(k) k^2 PP(X=k) = EE [X^2] = Var(X) + (EE X)^2
$
Therefore
$
  EE Y = (Var(X) + (EE X)^2)/(EE X) = (Var(X))/(EE X) + (EE X)^2/(EE X) = Var(X)/(EE X) + EE X
$
Note that by definition $Var(X)>=0$, and since every tutorial group is of positive size $EE X > 0$, therefore $Var(X)/(EE X)>= 0$, adding $EE X$ to both sides gets us
$
  (Var(X))/(EE X) + EE X = EE Y >= EE X
$
Equality is attained when $Var(X)/(EE X) = 0$, so when $Var(X) = 0$. This happens if and only if $X$ is a constant function, which means that $a_1 = a_2 = dots = a_m$\
$qed$
#pagebreak()
= Question 3 - Upper and lower bounds on variance
== Section A
Let $a,b in RR$, where $a<b$, and let $X$ be a random variable satisfying $PP(a<=X<=b)=1$.\
Prove that
$
  Var(X) <= (b-a)^2/4
$
== Section B
Let $a in RR$ and $b>0$. Suppose that $X$ is a random variable with finite variance satisfying $EE X = a$, and that
$
  F_X (x) = F_X (y)
$
for every $x,y in RR$ satisfying $abs(x-a) < b$ and $abs(y-a) < b$. Prove that
$
  Var(X) >= b^2
$
== Section C
In each of the previous parts, characterize all the distributions of $X$ for which equality holds.
= Answer 3
== Section A
We've shown in class that $EE [(X- c)^2]$ is minimized by $EE X$, or in other words
$
  forall c in RR. Var(X) <= EE[(X-c)^2]
$
In particular, this holds for $c= (a+b)/2$
$
  Var(X) <= EE[(X- (a+b)/2 )^2]
$
Note that
$
  PP(a <= X <= b) = 1 ==> PP(a- c <= X -c <= b - c) = 1\
  PP (-(b-a)/2 <= X - (a+b)/2 <= (b-a)/2) = 1 ==> PP(abs(X-(a+b)/2) <= (b-a)/2) = 1
$
We can square both sides and get
$
  (X-(a+b)/2)^2 <= (b-a)^2/4
$
With probability $1$.\
If we take the expectation of both sides we'll get
$
  EE[(X-(a+b)/2)^2] <= (b-a)^2/4
$
And form the inequality we got earlier we have
$
  Var(X) <= EE[(X- (a+b)/2 )^2] <= (b-a)^2/4
$
$qed$
== Section B
We know that inside the $b$-neighborhood of $a$, $F_X$ is constant.\
In other words $forall x<y in (a-b,a+b). F_X (y) - F_X (x) = 0$, so $PP(x<X<=y)=0$, taking the limit to $x-> a-b, y->a+b$ gets us
$
  PP(a-b<X<a+b) = 0 ==> PP(abs(X-a) < b) = 0\
  ==> PP(abs(X-a)>= b) =1 ==> PP((X-a)^2 >= b^2)=1
$
Since events with probability $0$ contribute nothing to the expectation, we can take the expectation of both sides of $(X-a)^2 >= b^2$
$
  EE[(X-a)^2] >= EE[b^2] = b^2
$
Since $EE X = a, EE [(X-a)^2] = EE[(X - EE X)^2] = Var(X)$, therefore
$
  Var(X) >= b^2
$
$qed$
#pagebreak()
= Question 4 - Waiting for the first arrival
Let $T_1,...,T_n$ be independent random variables distributed according to $Exp(lambda)$, where $lambda>0$.\
These random variables represent the arrival times of $n$ people.\
Let
$
  A = min{T_1,...,T_n}
$
be the time of the first arrival.
== Seciton A
Find the distribution of $A$, that is, calculate $F_A (x)$ for every $x in RR$.
== Section B
Use the tail integral formula to calculate $EE A$
= Answer 4
#pagebreak()
= Corny Joke
One can model the time at which a student will submit their homework assignment using $X tilde "Uni"$[#datetime(hour: 23, minute: 30, second: 00).display(),#datetime(hour: 23, minute: 59, second: 59).display()]
