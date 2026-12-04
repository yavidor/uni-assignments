#import "@preview/catppuccin:1.1.0": catppuccin, flavors
#import "@preview/showybox:2.0.4": showybox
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
  #text(size: 18pt)[Homework Assignment 3]

  #v(1cm)
  #text(size: 14pt)[Yonatan Avidor - 214269565]
]
#pagebreak()
= Question 1 - Prove or Disprove
== Section A
If $F_x (q) = F_Y (q)$ for every $q in QQ$, then $F_X = F_Y$
== Section B
If $PP(X= a) = PP(Y=a)$ for every $a in RR$, then $F_X = F_Y$
== Section C
Suppose that $F_X$ is continuous on $RR$ and that there exists a countable set $A subset.eq RR$ such that
$
  PP(Y in A)=1
$
Then $PP(X=Y)=0$
== Section D
The function $G:RR->[0,1]$ defined by
$
  G(t) = max{F_X (t), F_Y (t)}
$
is necessarily the cumulative distribution function of some random variable.
== Section E
Let $X_1,X_2,...$ be a sequence of random variables, and suppose that for every $t in RR$ the limit
$
  G(t) = lim_(n->oo) F_X_n (t)
$
exists. Then $G$ is necessarily the cumulative distribution function of some random variable.
= Answer 1
== Section A
True!\
For each $r in RR$ we know from Calculus I (density of the rationals in the real numbers) that there exists $(r_n)^oo_(n=1)$ a monotnically strictly decreasing sequence made out of rationals such that $lim_(n->oo) r_n = r$.\
Since CDFs are continuous from the right, Heine's definition of a one-sided function limit gives us
$
  F_X (r) = lim_(x-> r^+) F_X (x) = lim_(n-> oo) F_X (r_n)\
  F_Y (r) = lim_(x-> r^+) F_Y (x) = lim_(n-> oo) F_Y (r_n)
$
Note that since $forall n in NN. r_n in QQ$, $F_X (r_n) = F_Y (r_n)$ for all $n$ as well. Therefore
$
  F_X (r) = lim_(n-> oo) F_X (r_n) = lim_(n-> oo) F_Y (r_n) = F_Y (r)
$
Since $r in RR$ was arbitrary, it follows that $F_X = F_Y$.
== Section B
False!\
We'll take $X tilde.op U n i[0,1]$ and $Y tilde.op U n i [0,2]$.\
$X,Y$ are continuous random variables, therefore $forall a in RR. PP(X =a) =0 = PP(Y=a)$\
We'll observe $F_Y, F_X$
$
  F_Y (t) = cases(0 quad & t < 0, t/2 quad &t in [0,2], 1 quad&t>2)\
  F_X (t) = cases(0 quad & t < 0, t quad &t in [0,1], 1 quad&t>1)
$
If we plug for example $t = 3/2$ we get $F_Y (3/2) = 3/4 != 1 = F_X (3/2)$, therefore $F_Y != F_X$.
== Section C
True!\
Let's calculate $PP(X=Y)$.\
Since $PP(Y in A) = 1$ we can write $PP(X=Y) = PP(X=Y and Y in A)$.\
Note that ${X = Y and Y in A} = union.big_(a in A) {X = a and Y = a}$, Since $A$ is countable, by sub-additivity and monotonicity we have
$
  PP(X = Y) <= sum_(a in A) PP(X =a and Y = a) <= sum_(a in A) PP(X = a)
$
Since it is given that $F_X$ is continuous, we know that $forall a in A subset.eq RR. PP(X=a) = 0$
Therefore $0 <= PP (X = Y) <= 0 ==> PP(X = Y) = 0$
== Section D
True!\
As we've seen in class, every CDF has a random variable that matches it, we'll prove that $G$ is a CDF, by showing it has the four properties of a CDF.\
=== Non-decreasing
Let $a<b in RR$. We'll show that $G(a) <= G(b)$.\
$
  F_X (b) >= F_X (a) and F_Y (b) >= F_X (b) ==> max{F_X (b), F_Y (b)} >= {F_X (a), F_Y (a)} ==> G(b) >= G(a)
$
=== $display(lim_(t-> oo) G (t))=1$
As $t -> oo$ $F_X (t) -> 1. F_Y (t) -> 1$, therefore (from Calc I) $ max{F_X (t), F_Y (t)} stretch(-->)^(t-> oo) 1 $
=== $display(lim_(t-> -oo) G (t))=0$
As $t -> -oo$ $F_X (t) -> 0. F_Y (t) -> 0$, therefore (from Calc I) $ max{F_X (t), F_Y (t)} stretch(-->)^(t-> -oo) 0 $
=== $G$ is continuous from the right
Let $t in RR$, W.L.O.G we'll assume that $F_X (t) >= F_Y (t)$, therefore (from right-side continuous) there's a right-side neighborhood of $t$ where $F_X >= F_Y$. Therefore $G = F_X$ in this neighborhood,and since $F_X$ is right-side continuous so is $G$
Since $G$ has the four properties of a CDF, it is a CDF. And therefore there is a corresponding random variable.
== Section E
False!\
We'll take $X_n = n$, so $F_X_n (t) = cases(0 quad& t<n, 1 quad& t>=n)$.\
And therefore $G(t) = lim_(n-> oo) F_X_n (t) equiv 0$.\
Since $G equiv 0$, it does not hold that $lim_(t -> oo) G(t) = 1$\
Therefore $G$ is not a CDF for any variable
#pagebreak()
= Question 2 - Manufacturing a Random Rectangle
A machine manufactures rectangular sheets whose two side lengths are chosen independently and uniformly from the interval $[0,1]$. We model this using the uniform probability space on $[0,1]^2$. An outcome $(u,v) in Omega$ represents a rectangle with side lengths $u$ and $v$.\
Define the random variable $X: Omega -> RR$ to be the area of the manufactured rectangle, that is,
$
  X(u,v) = u v
$
== Section A
Find the cumulative distribution function
$
  F_X (t) = PP(X <= t)
$
For every $t in RR$.
== Section B
Given that the area of the rectangle is at most $1/4$, what is the probability that both of its side lengths are at most $1/2$?
= Answer 2
== Section A
We want to find $F_X (t)$.\
$
  F_X (t) = PP(X<= t) = PP({(u,v) in [0,1]^2: u dot.c v = t})
$
Note that for all $t<0$ we have $F_X (t) = 0$ since the product of two positive numbers cannot be negative, and for all $t>1$ we have $F_X (t) = 1$ since the product of two positive numbers lesser than $1$ will always be lesser or equal to $1$. Therefore
$
  F_X (t) = cases(0quad&t<0, ?quad&t in [0,1], 1 quad&t>1)
$
Now there's only $t in [0,1]$.\
For all $t in [0,1]$, if we fix $u in [0,1]$, there is a single $v in [0,1]$ such that $u dot.c v <= t$.\
So first we can take any $v <t$, and regardless of $u$'s value we have $u dot.c v <= t$.\
For $v >= t$ we need $u dot.c v <= t ==> u <= t/v$\
So we can define the function
$
  f_t: [t,1] -> [t,1]\
  x mapsto t/x
$
And then, since the probability is uniform, $F_X (t)$ is the area of the rectangle with width $t$ and height $1$ added to the area of the region under the graph of $f_t$. So
$
  F_X (t) = t dot.c 1+ integral_t^1 t/x dif x = t + t dot.c integral^1_t 1/x dif x = t + t dot.c - ln t = t(1- ln t)
$
Therefore
$
  F_X (t) = cases(0quad&t<0, t (1 - ln t)quad&t in [0,1], 1 quad&t>1)
$

== Section B
We'll calculate $PP(X <= 1/4 mid(|) X <= 1/2)$\
By definition of conditional probability
$
  PP(u <= 1/2 inter v <= 1/2 mid(|) X <= 1/2) = PP((u <= 1/2 inter v <= 1/2) inter X <= 1/4)/PP(X <= 1/4)
$
Note that If $u<= 1/2$ and $v <= 1/2$ then necessarily $u dot.c v <= 1/4$.\
Ttherefore $u <= 1/2 inter v<= 1/2 subset.eq X <= 1/4$ and such $ PP((u <= 1/2 inter v <= 1/2) inter X <= 1/4) = PP(u <= 1/2 inter v <= 1/2) $
Since $u$ and $v$ are independent, and since the probability is uniform, we have
$
  PP(u<= 1/2inter v<= 1/2))= PP(u<= 1/2) = PP(v <= 1/2) = 1/2 dot.c 1/2 = 1/4
$
$
  PP((u <= 1/2 inter v <= 1/2) inter X <= 1/4)/PP(X <= 1/4) = (1/4)/(F_x (1/4)) = (1/4)/(1/4(1- ln 1/4)) = 1/(1- (ln 1 - ln 4)) \
  = 1/(1+ln 4) = 1/(1+ 2ln 2)
$
#pagebreak()
= Question 3 - Equality in Distribution and Ordering
Let $(Omega, cal(F), PP)$ be a probability space, and let $X,Y: Omega -> RR$ be two random variables such that $F_X = F_Y$.
== Section A
Prove that for every $t in RR$
$
  PP(X<= t<Y) = PP(Y<=t<X)
$
== Section B
Prove that if
$
  PP(X<=Y) = 1
$
Then
$
  PP(X=Y)=1
$
== Section C
Prove that for every $epsilon >0$, there exists a probability space $(Omega, cal(F), PP)$ and two random variables $X,Y: Omega -> RR$ satisying $F_x = F_Y$, but satisying
$
  PP(X<Y)> 1-epsilon
$
= Answer 3
== Section A
Let $t in RR$\
We'll partition the event ${X <= t}$ event into two disjoint events
$
  {X <= t} = {X<=t, Y<=t} union {X <=t, t<Y}
$
And now
$
  PP(X<=t) = PP(X<=t, Y<=t) + PP(X <= t <Y)
$
We can do the same for ${Y <= t}$
$
  {Y <= t} = {Y<=t, X<=t} union {Y <=t, t<X}
$
And now
$
  PP(Y<=t) = PP(Y<=t, X<=t) + PP(Y<=t<X)
$
Since $F_X = F_Y$ we have $PP(X<=t) = PP(Y<=t)$, and if we plug in what we've shown
$
  PP(Y<=t, X<=t) + PP(Y <=t <X) = PP(Y<=t, X<=t) + PP(X<=t<Y)\
  ==> PP(Y<= t<X) = PP(X<=t<Y)
$
== Section B
Assume that $PP(X <= Y) = 1$
$
  1 = PP(X <= Y) ==> PP(Y<X)= 1-PP(X<=Y) = 0
$
From the density of $QQ$ in $RR$, For all $omega in Omega$ such that $X(omega) < Y(omega)$, there exists $q in QQ$ such that $X(omega) <= q < Y(omega)$.\
Therefore
$
  {X < Y} = union.big_(q in QQ) {X <= q < Y}
$
From section A we have that for all $q in QQ$
$
  PP(X <= q< Y) = PP(Y<=q<X)
$
Note that for all $q in QQ$, ${Y<= q< X} subset.eq {Y < X}$ and since we've shown that  $PP(Y <X) = 0$ and from the equality above we have $PP(X<=q<Y) = 0$\
Since $QQ$ is countable, we can use it for sub-additivity
$
  0<= PP(X <Y) <= sum_(q in QQ)PP(X<= q < Y) = sum_(q in QQ) 0 = 0\
  ==> 0 <= PP(X <Y) <= 0 ==> PP(X<Y) = 0
$
Therefore
$
  PP(X=Y) = PP(X<=Y) - PP(X < Y) = 1 - 0 = 1
$
== Section C
Let $epsilon > 0$, define $N := 1+ceil(1/epsilon), Omega = {1,2,...,N}$ and the two random variables
$
  X : Omega -> RR\
  X(omega) = omega\
  Y : Omega ->RR\
  Y = cases(omega + 1quad&omega<N, 1quad&omega=N)
$
We'll calculate the CDF.\
By being discrete random variables, $F_X, F_Y$, they have "jumps" of $1/N$ at every natural number up to $N$.
$
  F_X (t) = t/N = F_Y (t)
$
We'll calculate $PP(X<Y)$. Since for all $omega in {1,2,...,N-1}$ we have $X(omega) < Y(omega)$
Therefore
$
  PP(X<Y) = PP({1,2,...,N-1}) = abs({1,2,...,N-1})/abs(Omega) = (N-1)/N = 1- 1/N underset(<, N>1/epsilon) 1- epsilon
$
#pagebreak()
= Corny Joke
#figure(image("./meme.jpg"))
