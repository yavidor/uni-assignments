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
#import "@preview/ouset:0.2.0": underset
#align(center + horizon)[
  #set text(font: "New Computer Modern")

  #text(size: 22pt, weight: "bold")[ Probability Theory - 01040222 ] \
  #v(0.5em)
  #text(size: 18pt)[Homework Assignment 6]
  #v(0.5em)
  #text(size: 12pt)[Discrete Random Variables]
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
= Corny Joke
One can model the time at which a student will submit their homework assignment using $X tilde "Uni"$[#datetime(hour: 23, minute: 30, second: 00).display(),#datetime(hour: 23, minute: 59, second: 59).display()]
