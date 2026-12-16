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
Suppose that $X$ has a density $f_X$ that is continuous at $a,b in RR$\ And that $f_X (a) > f_X (b)$. Then there exists $delta > 0$ such that for every $0 < epsilon < delta$
$
  PP(abs(X-a)<epsilon) > PP(abs(X-b) < epsilon)
$
== Answer 1
== Section A
True!\
We'll take the following example we've seen in class\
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
False!\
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
== Section C
True!\
Let $X$ be a continuous random variable with density function $f_X$ which is continuous at $a,b in RR$ such that $f_X (a) > f_X (b)$\
Since $f_X$ is continuous at both $a,b$, setting $epsilon' = (f_X (a) - f_X (b))/2$ we get that there exists $delta_a>0$ such that
$
  forall x in RR. abs(x-a)<delta_a==>abs(f_X (x) - f_X (a))<epsilon' ==> f_X (x) > f_X (a) - epsilon'
  \
  ==> f_X (x) > f_X (a) - (f_X (a) - f_X (b))/2 = (f_X (a) + f_X (b))/2
$
and a matching $delta_b$ such that
$
  forall x in RR. abs(x-b) < delta_b ==> f_X (x) < (f_X (a)+ f_X (b))/2
$
We'll denote $M=(f_X (a)+ f_X (b))/2$ and $delta = min{delta_a,delta_b}$.\
Let $epsilon in (0, delta)$, since $epsilon<delta$, $forall x in (a-epsilon,a+epsilon)$ we have $f_X (x) > M$, therefore
$
  PP(abs(X-a)<epsilon) = F_X (a+epsilon) - F_X (a-epsilon) = integral_(-infinity)^(a+epsilon) f_X (t) dif t - integral^(a-epsilon)_(-oo) f_X (t) dif t\ = integral_(a-epsilon)^(a+epsilon) f_X (t) dif t > integral_(a-epsilon)^(a+epsilon) M d t = 2epsilon M
$
And similarly $forall x in(b-epsilon, b+epsilon). f_X (x)<M$ and such
$
  PP(abs(X-b)<epsilon) = integral_(b-epsilon)^(b+epsilon) f_X (t) dif t < integral_(b-epsilon)^(b + epsilon) M dif t = 2 epsilon M
$
We got that
$
  PP(abs(X - a) < epsilon) > 2 epsilon M > PP(abs(X-b)<epsilon)
$
#pagebreak()
= Question 2 - The Memoryless Property
Let $X$ be a nonnegative random variable such that $PP(X>t)>0$ for every $t>= 0$.\
We say that $X$ is *memoryless* if for every $s,t>=0$
$
  PP(X>s+t mid(|) X>s) = PP(X>t)
$
== Section A
Prove that if $X tilde "Exp"(lambda)$ for some $lambda >0$, then $X$ is memoryless.
== Section B
Prove the converse: if $X$ is memoryless, then there exists $lambda > 0$ such that $X tilde "Exp"(lambda)$
= Answer 2
== Section A
Let $lambda>0$ and let $X tilde "Exp" (lambda)$. By definition of an exponential random variable
$
  PP(X > t) = 1-F_X (t) = e^(-lambda t)
$
Let $t,s in RR$
$
  PP(X > s+t mid(|) X>s) = PP(X>s+t inter X>s)/PP(X>s) = PP(X>s + t) / PP(X>s) \
  = e^(-lambda (s+t)) / e^(-lambda s) = e^(-lambda s + (-lambda t)) / e^(-lambda s) = e^(-lambda t) = PP(X>t)
$
$PP(X>s+t mid(|) X>s) = PP(X>t)$ and therefore, by definition $X$ is memoryless\
$qed$
== Section B
Let $X$ be a memoryless random variable.\
We'll define $f(t) = PP(X>t)$, since $X$ is memoryless
$
  a(t) PP(X>t) = (PP(X>s+t inter X>s))/(PP(X>s)) = PP(X>s+t)/PP(X>s) = (a(s+t))/(a(s))\
  ==> a(t)a(s) = a(s+t)
$
Which is a property of exponantiation, but I have no idea how to continue.
#pagebreak()
= Question 3 - Generating Random Variables with a Prescribed Distribution
Suppose that we have access to a random number generator that produces a random variable $U tilde "Uni"[0,1]$. We would like to use this generator to generate random variables with arbitrary prescribed distributions.\
Let $F:RR->[0,1]$ be an arbitrary cummulative distribution function. For every $0<u<1$, define
$
  h(u) = "inf"{x in RR : F(x) >= u}
$
The value of $h$ at $0$ and $1$ may be chosen arbitrarily.
== Section A
Explain why $h(u)$ is well defined for every $0<u< 1$, and prove that for every $x in RR$ and $0<u<1$
$
  h(u) <= x <==> u <= F(x)
$
== Section B
Define the random variable $X = H(U)$. Prove that $F_X = F$
= Answer 3
== Section A
Let $u in (0,1)$, we'll denote $H_u = {x in RR: F(x) >= u}$.\
Recall the following CDF properties
$
  lim_(t->oo) F(t) = 1, lim_(t->-oo) F(t) = 0
$
From which follows
$
  u>0 ==> exists m in RR ,forall x in RR. x < m ==> F(x) < u ==> H_u" is bounded from below"\
  u < 1 ==> exists M in RR, forall x in RR. x > M ==> F(x) >= u ==> H_u != emptyset
$
From the completeness axiom, we know that $h(u) = inf(H_u)$ exists and thus $h(u)$ is well defined.\
Now, let $x in RR$, we'll prove the two directions of the if-and-only-if statement.
=== $==>$
We'll assume that $h(u) <= x$, therefore $x >= inf{x in RR: F(x) >= u}$.\
Let $epsilon > 0$, from the infimum lemma, there exists $a in H_u$ such that $h(u) + epsilon > a$, therefore $x+epsilon > a$.\
Since $a in H_u$ and the fact that a CDF function is non-decreasing we get $u <= F(a) <= F(x+epsilon)$\
Since this is true for all $epsilon>0$ we can take the limit from the right $epsilon -> 0^+$, from right-continuity we get
$
  u <= lim_(epsilon -> 0^+) F(x+epsilon) = F(x) ==> u <= F(x)
$
=== $<==$
Assume that $u <= F(x)$, therefore $x in H_u$, since $h(u) = inf(H_u)$ we get that $h(u) <= x$\
$qed$
== Section B
By definition
$
  X=h(U) ==> F_X (x) = PP(X<= x) = PP(h(U) <= x) = PP(U<= F(x))
$
Since $U tilde "Uni"[0,1]$, we have $PP(U <= t)=t$ for every $t in [0,1]$ and since $F(x) in [0,1]$ we can write
$
  F_X (x) = PP(U<= F(x)) = F(x)
$
$qed$
#pagebreak()
= Corny Joke
One can model the time at which a student will submit their homework assignment using $X tilde "Uni"$[#datetime(hour: 23, minute: 30, second: 00).display(),#datetime(hour: 23, minute: 59, second: 59).display()]
