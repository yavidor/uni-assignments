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
#import "@preview/ouset:0.2.0": underset
#align(center + horizon)[
  #set text(font: "New Computer Modern")

  #text(size: 22pt, weight: "bold")[ Probability Theory - 01040222 ] \
  #v(0.5em)
  #text(size: 18pt)[Homework Assignment 5]
  #v(0.5em)
  #text(size: 12pt)[Discrete Random Variables]
  #v(1cm)
  #text(size: 14pt)[Yonatan Avidor - 214269565]
]
#pagebreak()
= Question 1 - Prove or Disprove
== Section A
If the cummulative distribution function $F_X$ of a random variable $X$ is continuous, then $X$ is a continuous random variable.
== Section B
If $X$ is a continuous random variable and $h: RR -> RR$ is a continuous and nonconstant function, then $h(X)$ cannot be a discrete random variable.
== Section C
Sauppose that $X$ has a density $f_X$ that is continuous at $a,b in RR$\ And that $f_X (a) > f_X (b)$. Then there exists $delta > 0$ such that for every $0 < epsilon < delta$
$
  PP(abs(X-a)<epsilon) > PP(abs(X-B) < epsilon)
$
== Answer 1
== Section A
True, we'll take the following example we've seen in class\
Let $Omega = {0,1}$ with the uniform probability\
For our example we'll take
$
  Omega^infinity = {(omega_1,omega_2,...):omega_i in {0,1}}
$
With the random variable
$
  X:Omega^oo -> RR\
  X(omega_1,omega_2,...) = sum_(n=1)^oo (2 omega_n)/3^n
$
Note that the digit $1$ never occures, therefore $PP(X in C) = 1$ where $C$ is the cantor set.\
Since $C$ contains no interval, therefore $X$ has no density function $f_X$, and such $X$ is not a continuous random variable.\
However $F_X$ is (somehow) continuous.
== Section B
Let $X tilde "Uni"[0,pi/2]$ and $h$ be as follows
$
  h: RR -> RR\
  h(x) = cases(cos x quad& x<= 0, 1 quad & 0<=x<=pi/2, sin x quad & x>= pi/2)
$
Note that
$
  h(X) = 1
$
Therefore there exists $A = {1} subset.eq RR$ such that $PP(h(X) in A)=1$, and therefore $h$ is a discrete random variable.
#pagebreak()
= Question 2 - The Memoryless Property
Let $X$ be a nonnegative random variable such that $PP(X>t)>0$ for every $t>= 0$.\
We say that $X$ is *memoryless* if for every $s,t>=0$
$
  PP(X>s+t: X>s) = PP(X>t)
$
== Section A
Prove that if $X tilde "Exp"(lambda)$ for some $lambda >0$, then $X$ is memoryless.
== Section B
Prove the converse: if $X$ is memoryless, then there exists $lambda > 0$ such that $X tilde "Exp"(lambda)$
= Answer 2
== Section A
== Section B
#pagebreak()
= Question 3 - Generating Random Variables with a Prescribed Distribution
Suppose that we have access to a random number generator that produces a random variable $U tilde "Uni"[0,1]$. We would like to use this generator to generate random variables with arbitrary prescribed distributions.\
Let $F:RR->[0,1]$ be an arbitrary cummulative distribution function. For every $0<u<1$, define
$
  h(u) = "inf"{x in RR : F(x) >= u}
$
The value of $h$ at $0$ and $1$ may be
#pagebreak()
= Corny Joke
While solving this assignment I've discovered a new type of distribution $T r a i n (✡)$\
We say that a random variable $X$ follows the $T r a i n$ distribution if it can find me a normal sit in a sunday morning train in Israel without getting squished by soldier's bags and children on their way to the Festigal.\
Namely $forall omega in Omega. X(omega) = 0$
