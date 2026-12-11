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
  #text(size: 18pt)[Homework Assignment 4]
  #v(0.5em)
  #text(size: 12pt)[Discrete Random Variables]
  #v(1cm)
  #text(size: 14pt)[Yonatan Avidor - 214269565]
]
#pagebreak()
= Question 1 - Prove or Disprove
For each of the following claims, prove it provides a counterexample.
== Section A
If $X: Omega -> RR$ is a discrete random variable, then its image
$
  X(Omega) = {X(omega):omega in Omega}
$
Is finite or countable
== Section B
Let $X$ be a discrete random variable and let $Y$ be an arbitrary random variable. If
$
  PP(X = x) = PP(Y = x)
$
for every $x in RR$, then $Y$ is discrete and $P_X = P_Y$, meaning that
$
  PP(X in A) = PP(Y in A)
$
for every Borel set $A subset.eq RR$
== Section C
If $X$ is a discrete random variable, then there exists a non-empty open interval on which its cummulative distribution function $F_X$ is constant.
= Answer 1
== Section A <q1sctA>
False!\
Consider the following space:
$
  (RR, cal(B), PP)
$
For the $PP$ function, recall that since $QQ$ is countable, there exists a sequence $(q_n)^oo_(n=1)$  such that for all $ forall q in QQ exists n in NN. q_n = q $\
And now we set $PP$ as follows
$
  PP: cal(B) -> [0,1]\
  cal(B) in.rev A mapsto sum_{n in NN: q_n in A} 1/2^n
$
Therefore $PP(Omega) = sum_(n=1)^oo 1/2^n$, and as we know calc II $sum_(n=1)^oo 1/2^n = 1$, therefore $PP$ is a valid probability function.\
We'll define the random variable $X = I: Omega-> RR$ the identity function on $RR$\
Note that $QQ$ is a countably infinite and $PP(X in QQ) = 1$, Therefore $X$ is a discrete random variable.
HOWEVER!!!
$
  X(Omega) = {X (omega): omega in Omega} = {omega: omega in Omega} = Omega
$
And $Omega$ is not finite nor is it countably infinite.
== Section B
=== $Y$ is discrete
Since $X$ is discrete, there exists a countable $S subset.eq RR$ such that
$
  PP(X in S) = 1
$
Since $S$ is countable, we can write
$
  S = union.big.sq_(a in S) {a}
$
Which is a disjoint union, and from that and since $forall x in RR. PP(X = x) = PP(Y = x)$
$
  PP(Y in S) = PP(union.big.sq_(a in S) {Y = a}) = sum_(a in S) PP(Y = a) \
  = sum_(a in S) PP(X = a) = PP(union.big.sq_(a in S) {X = a}) = PP(X in S) = 1
$
So we got that there exists a countable set (namely, $S$) such that $PP(Y in S)=1$
=== $PP_X = PP_Y$
True!\
Let $A subset.eq RR$ be a Borel set.\
We can write $A$ as the following disjoint union
$
  A = (A inter S) union.sq (A inter S^c)
$
And note that
$
  PP(X in S^c) = 1 - PP(X in S) = 1-1 =0
$
And the same for $PP(Y in S^c)$, therefore\
$
  PP(X in A) = PP(X in (A inter S) union.sq X in (A inter S^c)) = PP(X in A inter S) + PP(X in A inter S^c)
$
And since $A inter S^c subset.eq S^c$ and $PP(X in S^c) = 0$ we get
$
  PP(X in A inter S) + PP(X in A inter S^c) = PP(X in A inter S) + 0 = PP(X in A inter S)
$
Since $A inter S$ is a countable set, it can be written as $ A inter S = union.big.sq_(a in A inter S) {a} $
And such
$
  PP(X in A) = PP(X in A inter S) = PP(union.big.sq_(a in A inter S) {X = a}) = PP(sum_(a in A inter S) {X = a})\
  underset(=, PP(X = x) = PP(Y = x)) PP(sum_(a in A inter S) {Y = a}) = PP(union.big.sq_(a in A inter S) {Y = a}) = PP(Y in S)
$
Since $A subset.eq RR, A in cal(B)$ was arbitrary we get that
$
  forall A subset.eq RR. A in cal(B) ==> PP(X in A) = PP(Y in A)
$
== Section C
False!
No, once again we meet our special probability space from #link(<q1sctA>)[section A]
$
  (RR, cal(B), PP)\
  PP: RR -> [0,1]\
  PP(A) = sum_{n in NN: q_n in A} 1/2^n
$
Let $(a,b) in RR$. From the density of the rationals in the reals, there exists $q in QQ$ such that $a<q<b$, therefore $q in (a,b)$, and recall from section A that there exists $k in NN$ such that $q_k = q$ with $q_k$ being the $k$'th index of the rational's sequence\
Now consider the point $c = (q_k+a)/2 in (a,b)$, note that $a < c < q_k < b$\
And now
$
  F_X (q_k) - F_X (c) = PP(X <= q_k) - PP(X <= c) = PP(c < X <= q_k)
$
And from the monotonicity of $PP$, and since ${q_k} subset.eq (c,q_k]$ we have
$
  PP(c < X <= q_k) >= PP(X = q_k) = PP({q_k}) = 1/2^k > 0
$
So we got that inside an arbitrary open interval $(a,b)$ there exists at least two points with different values under $F_X$, therefore, $F_X$ is not constant under any open interval.
#pagebreak()
= Question 2 - Simulating a Fair Coin
We have a coin whose probability of obtaining heads is an unknown number\
$0 < q < 1$.\
All tosses of the coin are independent.\
We would like to use this coin to simulate a fair coin. Consider the following algorithm:
1. Toss the coin twice.
2. If the result is $H T$, return $1$ and terminate.
3. If the result is $T H$, return $0$ and terminate.
4. If the result is $H H$ or $T T$, return to step $1$.
== Section A
Prove that with probability one, the algorithm eventually terminates and returns either $0$ or $1$.
== Section B
Let $Z$ denote the output of the algorithm. Prove that
$
  PP(Z = 0) = PP(Z=1) = 1/2
$
In particular, the algorithm simulates a fair coin without knowing the value of $q$.
= Answer 2
== Section A
First, we'll define our space.\
Take
$
  ((Omega_n,p_n))_(n=1)^oo
$
Where
$
  Omega_n = {H,T}^2\
  p_n (omega) = cases(q^2 quad& H H, q-q^2 quad & T H, q-q^2 quad & H T, 1- 2q + q^2 quad & T T)
$
Our probability space will be $Omega^oo = Omega_1 times Omega_2 times dots$ and $PP$ will be the product probability on $Omega^oo$\
We'll define $R_n$ to be the event that the algorithm has not terminated after $n$ rounds
$
  R_n = {H H,T T}^n times Omega_(n+1) times Omega_(n+2) times dots
$
Since ${H H,T T} = {H H} union.sq {T T}$ we can easily calculate $PP(R_n)$
$
  PP(R_n) = product_(i=1)^n (q^2 + (1- 2q+q^2))= product_(i=1)^n (1 - 2q(1 - q)) = (1-2q(1-q))^n
$
Note that since $0<q<1$ we have $1/2<=1-2q (1-q)< 1$\
Now, define $R$ to be the event that the algorithm never terminates, so $ R = inter.big_(n=1)^oo R_n $
And from the continuity of measure, since $R_1 supset.eq R_2 supset.eq R_3 supset.eq dots$ we get
$
  PP(R) = PP(inter.big_(n=1)^oo R_n) = lim_(n-> oo) PP(R_n) = lim_(n->oo) (1-2q(1-q))^n = 0
$
And thus, the probability that the algorithm never terminates is $0$, and since it can terminate only on steps $2$ and $3$, it returns either $0$ or $1$.\
$qed$
== Section B
Let $T_n$ be the event that the algorithm terminated on the $n$th round and returned $1$
Note that ${Z=1} = union.sq.big_(n=1)^oo T_n$, we'll observe $T_n$
$
  T_n = {H H,T T}^(n-1) times {H T} times Omega_(n+1) times Omega_(n+2) times dots \ ==> PP(T_n) = (1-2q(1-q))^(n-1) dot.c p_n(h T) =(1-2q(1-q))^(n-1) dot.c q(1-q)
$
This is a geometric series with the ratio being $1-2q(1-q)$ and the first term being $q(1-q)$, therefore
$
  PP({Z=1}) = sum_(n=1)^oo PP(T_n) = sum_(n=1)^oo (1-2q(1-q))^(n-1) dot.c q(1-q) = (q(1-q))/(1-(1-2q(1-q)))\
  = (q(1-q))/(2q(1-q)) = 1/2
$
And since from section A we know that the algorithm terminates eventually, therefore $PP({Z=0}) = 1- PP({Z=1}) = 1 - 1/2 = 1/2$.\
We got that
$
  PP({Z=1}) = 1/2 = PP({Z=0})
$
$qed$
#pagebreak()
= Question 3 - Use of The Poisson Distribution
There are $n$ letters addressed to $n$ different people. A confused mail carrier distributes the letters uniformly at random, giving exactly one letter to each person. That is, each of the $n!$ possible permutation of the letters is equally likely.\
Let $X_n$ denote the number of people who recieve the correct letter. Or in other words, the number of fixed points in the permutation.
== Section A
For every $1<= i<=n$, let $A_i$ denote the event that person $i$ recieves the correct letter.\
Compute
$
  PP(A_i) quad PP(A_i inter A_j)
$
for $i != j$. Are the events $A_i$ and $A_j$ independent?
== Section B
Prove that
$
  PP(X_n = 0) = sum_(j=0)^n ((-1)^j)/j!
$
Conclude that
$
  lim_(n-> oo) PP(X_n = 0) = 1/e
$
== Section C
Prove that for every $0 <= k <= n$
$
  PP(X_n = k) = 1/(k!) sum^(n-k)_(j=0) ((-1)^j)/(j!)
$
Let $X tilde "Poi"(1)$. Conclude that for every nonnegative integer $k$,
$
  lim_(n-> oo) PP(X_n = k) = PP(X = k)
$
Explain the difference between this result and the Poisson approximation of the
binomial distribution proved in the lecture.
= Solution 3
== Section A
Let $i!=j in [n]$\
Let $Omega = S_n$ and $PP$ be uniform.
=== $ PP(A_i) $
Since there are $(n-1)!$ ways to distribute the letters for the $n-1$ people who aren't person $i$ (or in other words $abs(A_i) = abs({sigma in S_n: sigma(i) = i}) = n-1$), We get that $ PP(A_i) = (n-1)!/n! = 1/n $
=== $ PP(A_i inter A_j) $
One again, from uniformity
$
  PP(A_i inter A_j) = abs(A_i inter A_j)/abs(Omega) = abs({sigma in S_n: sigma(i) = i} inter {sigma in S_n: sigma(j) = j})/n! \
  = abs({sigma in S_n: sigma(i) = i and sigma(j) = j})/n!
$
And like before, to fixate two points in a permutation leaves $(n-2)!$ options, therefore
$
  abs({sigma in S_n: sigma(i) = i and sigma(j) = j}) = (n-2)! ==> PP(A_i inter A_j) = (n-2)!/n! = 1/(n(n-1))
$
=== Independence
$A_i$ and $A_j$ are not independent, since
$
  PP(A_i inter A_j) = 1/(n(n-1)) != 1/n^2 = PP(A_i) dot.c PP(A_j)
$
== Section B
Note that ${X_n = 0} = inter.big_(k=1)^n A_k^c$, and from De Morgan's we get $ {X_n = 0} = (union.big_(k=1)^n A_k)^c $
So $PP(X_n = 0) = 1- PP(union.big_(k=1)^n A_k)$, and since the probability is uniform we get $PP(union.big_(k=1)^n A_k) = abs(union.big_(k=1)^n A_k)/n!$.\
Now we'll calculate $abs(union.big_(k=1)^n A_k)$ using the principle of inclusion and exclusion
$
  abs(union.big_(k=1)^n A_k) = sum_(cal(I) in (cal(P)([n])without {emptyset})) (-1)^(abs(cal(I))-1) abs(inter.big_(k in cal(I)) A_k)
$
And as we've seen in section $A$, for $cal(I) in (cal(P)([n])without {emptyset})$ such that $abs(cal(I)) = m$ (for some $m in NN$) we have $abs(inter.big_(k in cal(I)) A_k) =(n-m)!$, and there are $binom(n, k)$ such sets $cal(I)$.
Therefore, if we group the sets $cal(I)$ by their cardinality we'll get that
$
  abs(union.big_(k=1)^n A_k) = sum_(m=1)^n (-1)^(m-1) binom(n, m) (n-m)! = sum_(m=1)^n (-1)^(m-1) n!/((n-m)!m!) (n-m)! \
  = n! sum_(m=1)^n (-1)^(m-1)/(m!)
$
And with what we've shown ealier
$
  PP(union.big_(k=1)^n A_k) = (n! sum_(m=1)^n (-1)^(m-1)/m!)/n! = sum_(m=1)^n (-1)^(m-1)/m!
$
And now
$
  PP(X_n = 0) = 1- PP(union.big_(k=1)^n A_k)= 1- sum_(m=1)^n (-1)^(m-1)/m! = 1 + sum_(m=1)^n (-1)^m/m! \
  = sum_(m=0)^n (-1)^m/m!
$
Recall the taylor series expansion for $e^x$
$
  e^x = lim_(n->oo) sum_(m=0)^n x^m/m!
$
And use it at $x=-1$
$
  e^(-1) = 1/e = lim_(n-> oo ) sum_(m=0)^n (-1)^m/m! = lim_(n->oo) PP(X_n = 0)
$
$qed$
== Section C
Since for all $k in [n]$ there are $binom(n, k)$ ways to choose the $k$ people who will get their letters, and for the rest who will not get their letters $PP(X_(n-k) = 0) = (n-k)! sum_(n-k)_(m=0) (-1)^m/m!$ we get that
$
  PP_(X_n = k) = (binom(n, k) dot.c (n-k)! sum_(m=0)^(n-k) (-1)^m/m!)/n! = ((n!/(n-k)!k!) dot.c (n-k)! sum_(m=0)^(n-k) (-1)^m/m!)/n! \
  = 1/k! sum_(m=0)^(n-k) (-1)^m/m!
$
Now let $X tilde P o i (1)$
$
  lim_(n-> oo) PP_(X_n = k) = lim_(n->oo) 1/k! sum_(m=0)^(n-k) (-1)^m/m! = 1/k! lim_(n->oo)sum_(m=0)^(n-k) (-1)^m/m!= 1/k! dot.c sum_(m=0)^oo (-1)^m/m! \
  = e^(-1)/k! = PP(X = k)
$
Note that this is different from the conclusion we came to about Poisson in the lecture (namely $P o i (lambda) = lim_(n->oo) B i n (n, lambda/n)$)\
This is because binomial distribution relies on independent trials, while in this scenario different events are not independent (as shown in seciton A)
#pagebreak()
= Corny Joke
While solving this assignment I've discovered a new type of distribution $T r a i n (✡)$\
We say that a random variable $X$ follows the $T r a i n$ distribution if it can find me a normal sit in a sunday morning train in Israel without getting squished by soldier's bags and children on their way to the Festigal.\
Namely $forall omega in Omega. X(omega) = 0$
