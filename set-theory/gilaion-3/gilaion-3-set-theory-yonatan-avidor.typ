#import "@preview/catppuccin:1.1.0": catppuccin, flavors
#import "@preview/iridis:0.2.0"
#import "@preview/showybox:2.0.4": showybox
#show link: it => underline(text(fill: blue, it))
#show: catppuccin.with(flavors.mocha)
#set text(lang: "he", font: "David CLM", region: "il")
#set page(margin: 1.75in, footer: context {
  let page_num = counter(page).get().first()
  if page_num > 1 {
    set text(size: 10pt)
    "214269565"
    h(40%)
    counter(page).display()
  }
})
#show ref: it => {
  if it.element != none and it.element.numbering == none {
    link(it.target, it.element.body)
  } else {
    it
  }
}
#set par(leading: 0.55em, spacing: 0.55em, first-line-indent: 1.8em, justify: true)
#import "@preview/ouset:0.2.0": underset
#let english(content) = {
  set text(lang: "en")
  set align(center)
  block(content)
}
#let heb(content) = {
  set text(lang: "he")
  set align(center)
  block(content)
}
#align(center + horizon)[
  #set text(font: "Hadasim CLM")

  #text(size: 22pt, weight: "bold")[תורת הקבוצות - 104293] \
  #v(0.5em)
  #text(size: 18pt)[גיליון 3]

  #v(1cm)
  #text(size: 14pt)[יונתן אבידור - 214269565]
]
#outline()
#pagebreak()
= שאלה 1 <q1>
תהי $F:A->B$ פונקציה. לכל $Y subset.eq B$ נסמן $F^(-1)[Y]={a in A : F(a) in Y}$.
== סעיף א'
הוכיחו שלכל $Y,Z subset.eq B$ מתקיים
$
  F^(-1)[Y inter B] = F^(-1) [Y] inter F^(-1) [Z] quad quad F^(-1)[B without Y] = A without F^(-1)[Y]
$
== סעיף ב'
הוכיחו שלכל $X subset.eq A$ ולכל $Y subset.eq B$ מתקיים
$
  X subset.eq F^(-1)[F[X]] quad quad F[F^(-1)[Y]] subset.eq Y
$
לכל אחת משתי ההכלות, תנו דוגמה בה לא מתקיים שוויון
= פתרון 1
== סעיף א'
=== חיתוך
==== $F^(-1)[Y inter Z] subset.eq F^(-1)[Y] inter F^(-1)[Z]$
יהי $x in F^(-1)[Y inter Z]$ מהגדרת המקור מתקיים כי $x in A$, ו-$F(x) in Y inter Z$\
מהגדרת חיתוך מקבלים כי $F(x) in Y and F(x) in Z$, מהגדרת המקור שוב נקבל כי זה אומר ש $x in F^(-1)[Y] and x in F^(-1)[Z]$.\ מהגדרת חיתוך נקבל כי $x in F^(-1)[Y] inter F^(-1)[Z]$\
==== $F^(-1)[Y] inter F^(-1)[Z] subset.eq F^(-1)[Y inter Z]$
יהי $x in F^(-1)[Y] inter F^(-1)[Z]$
$
  x in {a in A: F(a) in Z} inter {a in A: F(a) in Z}
  \ ={a in A: F(a) in Y and F(a) in Z} =F^(-1)[Y inter Z]
$
=== הפרש
==== $F^(-1)[B without Y] subset.eq A without F^(-1)[Y]$
יהי $x in F^(-1)[B without Y]$, מהגדרת המקור זה אומר ש $F(x) in B without Y$\
כלומר $x in.not F^(-1)[Y]$, מהגדרת המקור נקבל גם כי $x in A$, וכי $F^(-1)[Y] subset.eq A$
$
  x in A and x in.not F^(-1)[Y] subset.eq A ==> x in A without F^(-1)[Y]
$
==== $A without F^(-1)[Y] subset.eq F^(-1)[B without Y]$
יהי $x in A without F^(-1)[Y]$, כלומר $F(x) in.not Y subset.eq B ==> F(x) in B without Y$, מהגדרת המקור זה אומר ש $x in F^(-1)[B without Y]$
= סעיף ב'
יהיו $X subset.eq A quad Y subset.eq B$
=== $X subset.eq F^(-1)[F[X]]$
יהי $x in X$\
נתבונן ב-$F[X]$\
$
  F[X] = {F(a): a in X}
$
לכן $F(x) in F[X]$, כלומר $x in F^(-1)[F[X]]$.\
==== דוגמה נגדית
בעיקרון ניתן להשתמש בכל פונקציה שאינה חח"ע\
$
  A = {1,2}\
  B = {3,4}\
  X= {1}\
  F = {(1,4),(2,4)}\
  F[X] = 4\
  F^(-1)[4] = {1,2}\
  X subset.neq F^(-1)[F[X]]
$
=== $F[F^(-1)[Y]] subset.eq Y$
יהי $y in F[F^(-1)[Y]]$
$
  y in F[F^(-1)[Y]] ==> exists z in F^(-1)[Y]. Y in.rev F(z) = y ==> y in Y
$
==== דוגמה נגדית
בעיקרון ניתן להשתמש בכל פונקצי שאינה על\
$
  A = {1} \
  B = {2,3} \
  F = {(1,2)} \
  Y= {2,3}\
  F^(-1)[Y] = {1}\
  F[F^(-1)[Y]] = {2}\
  F[F^(-1)[Y]] subset.neq Y
$
#pagebreak()
= שאלה 2
יהיו $A,B$ קבוצות, ונסמן
$
  cal(H) = {F in cal(P)(A times cal(P)(B)) mid(|) F : A -> cal(P)(B)}
$
== סעיף א'
נמקו מדוע $cal(H)$ היא קבוצה.\
לכל $R subset.eq A times B$ ולכל $a in A$ נגדיר
$
  R_a = {b in B : (a,b) in R}
$
הראו שהכלל $F_R (a)=R_a$ מגדיר פונקציה $F_R: A -> cal(P)(B)$, ונמקו את קיומה באמצעות האקסיומות.
== סעיף ב'
הוכיחו שהכלל
$
  Psi:cal(P)(A times B) -> cal(H), quad quad Psi(R) = F_R
$
מגדיר פונקציה חד-חד-ערכית ועל. נמקו גם את קיומה של $Psi$ כקבוצה.
== סעיף ג'
הוכיחו כי $R subset.eq A times B$ היא פונקציה מ-$A$ ל-$B$ אם ורק אם לכל $a in A$, הקבוצה $F_R(a)$ מכילה בדיוק איבר אחד.\
= פתרון 2
== סעיף א'
נגדיר פסוק
$
  phi(x) = forall a in A,exists!b in cal(P)(B). (a,b) in x
$
וכעת מאקסיומת ההפרדה ניתן לקבל לבנות את $cal(H)$ בהפרדה מ-$cal(P)(A times cal(P)(B))$
$
  cal(H) = {F in cal(P)(A times cal(P)(B)): phi(F)}
$
יצרנו פסוק המתאר את תנאי הקיום והיחידות, לכן פסוק זה מתאר קבוצות פונקציות, מאקסיומת ההפרדה קיבלנו כי $cal(H)$ היא אכן קבוצה.\
יהי $R subset.eq A times B$, נוכיח כי $F_R$ היא פונקציה
=== קיום
יהי $a in A$, נגדיר את הפסוק
$
  psi_a (x) = (a,x) in R
$
וכעת בהפרדה מ-$B$ ניתן  להגדיר את הקבוצה
$
  R_a = {b in B: psi_a (b)}
$
מאקסיומת ההפרדה זו קבוצה, והיא $F_R (a)$
=== יחידות
יהיו $a in A$ $R_a,R'_a in cal(P)(B)$ כך ש$(a,R_a) in F_R$ וגם $(a, R'_a) in F_R$.\
מהגדרת $F$, מתקיים $R_a = {b in B: (a,b) in R}$, כלומר $R_a$ היא תת-קבוצה של $B$ ב-$R$ של כל הזוגות שהאיבר הראשון בהם הוא $a$, ואותו דבר נכון גם לגבי $R'_a$.\
לכן
$
  forall b in B.b in R_a <==> (a,b) in F_R <==> b in R'_a
$
לכן $forall b in B.b in R_a <==> b in R'_a$, לכן $R_a=R'_a$
עכשיו לאחר שהוכחנו ש-$F_R$ היא פונקציה, נוכיח שהיא קבוצה, סדר מוזר אך כך נכתב בהוראות
=== קיום $F_R$
נגדיר את הפסוק הבא
$
  phi.alt(x) = exists a in A, exists Y in cal(P)(B).(((a,Y) = x) and (forall b in B.b in Y <==> (a,b) in R))
$
וכעת ניתן להפריד מ-$cal(A times cal(P)(B))$ ולקבל
$
  F_R = {X in A times cal(P)(B): phi.alt(X)}
$
== סעיף ב'
=== $Psi$ פונקציה
==== קיום
יהי $R in cal(P)(A times B)$, בסעיף א' הראינו כי קיימת $F_R:A -> cal(P)(B)$, לכן מהגדרת $cal(H)$, $F_R in cal(H)$, ולכן $(R,F_R) in Psi$.
==== יחידות
יהי $R in cal(P)(A times B)$,  נניח כי קיימים $F'_R , F_R in cal(H)$ כך ש-$ (R,F_R) in Psi and (R,F'_R) in Psi $
יהי $p in F_R$, מכיוון ש-$F_R in cal(H)$ קיימים $a in A, Y in cal(P)(B)$ כך ש-$p=(a,Y)$.\
מכיוון ש-$(R, F_R) in Psi$, נקבל כי $forall b in B. b in Y <==> (a,b) in R$. מכיוון שגם $F'_R in cal(H)$, עבור $a$ קיים $Y' in cal(P)(B)$ כך ש-$p'=(a,Y') in F'_R$\
ומכיוון שגם $(R,F'_R) in Psi$ מתקבל כי גם $forall b in B. b in Y' <==> (a,b) in R$.
קיבלנו כי $forall b in B. b in Y <==> b in Y'$, מכיוון ש $Y,Y' subset.eq B$ זה אומר ש-$Y=Y'$ (מאקסיומת ההיקף).\
לכן $p=(a,Y)=(a',Y)=p'$, מכאן ש-$p in F'_R$ וגם $p' in F_R$, לכן שוב מאקסיומת ההיקף $F_R = F'_R$.\
הראינו כי $Psi$ היא פונקציה, נראה כי היא חח"ע ועל
=== חד-חד-ערכיות
יהיו $R_1,R_2 in cal(P)(A times B)$ כך ש-$F_R_1 = Psi(R_1) = Psi(R_2)=F_R_2$.\
יהי $(a,b) in A times B$
$
(a,b) in R_1 <==> a in A and b in (R_1)_(a) <==> F_R_1 (a) = b\
 <==> F_R_2 (a) = b <==> a in A and b in (R_2)_a <==> (a,b) in R_2
$
קיבלנו כי לכל $(a,b) in A times B$ מתקיים
$
(a,b) in R_1 <==> (a,b) in R_2
$
ולכן $R_1=R_2$ מאקסיומת ההיקף
=== על
יהי $F in cal(H)$, נחפש $R in cal(P)(A times B)$ כך ש-$F = F_R$, נגדיר פסוק
$
phi(x) = exists a in A, exists b in B. ((a,b) = x and b in F(a))
$
וכעת מאקסיומת ההפרדה מ-$A times B$ נוכל לקבל את 
$
R = {p in A times B: phi(p)} subset.eq A times B
$
מאקסיומת קבוצה החזקה נקבל כי $R in cal(P)(A times B)$\
נראה כי $Psi(R) = F_R =F$\
לכל $a in A$ נשווה בין $F_R (a)$ לבין $F(a)$\
יהי $b in B$
$
b in F_R (a) <==> b in R_a <==> (a,b) in R <==> b in F (a)
$
מאקסיומת ההיקף נקבל כי $F_R = F$
=== $Psi$ היא קבוצה
נגדיר פסוק $psi(x)$
$
psi(x) = exists R in cal(P)(A times B),exists F in cal(H). ((R,F) = x \
and (forall a in A, forall Y in cal(P)(B). (a,Y) in F ==> forall b in B. b in Y <==> (a,b) in R))
$
ואז בהפרדה מ-$cal(P)(A times B) times cal(H)$ ניצור את $Psi$
$
Psi = {p in cal(P)(A times B) times cal(H): psi(p)}
$
== סעיף ג'
=== $<==$
נניח כי $R$ היא פונקציה מ-$A$ ל-$B$.\
אזי לכל $a in A$ קיים ויחיד $b' in B$ כך ש $(a,b') in R$, לכן
$
R_a = {b in B: (a,b) in R} = {b'}
$
=== $==>$
יהי $a in A$ נניח כי קיים $b in B$ כך ש-$R_a = {b}$. לכן $R$ מגדיר ביחידות איבר ב-$cal(P)(B)$ שעומד כשני בזוג סדור עם $a$ ב-$R$. מכאן ש-$R$ היא פונקציה.
#pagebreak()
= שאלה 3
יהיו $A,B$ קבוצות. לכל $U subset.eq A union B$ \
$
  Phi(U) = (U inter A, U inter B)
$
== סעיף א'
הראו שהכלל מגדיר פונקציה $Phi: cal(P)(A union B)->cal(P)(A)times cal(P)(B)$
נמקו את קיומה באמצעות האקסיומות והוכיחו שהיא חד-חד-ערכית
== סעיף ב'
הוכיחו ש-$Phi$ על אם-ורק-אם $A inter B = emptyset$
== סעיף ג'
יהיו $X subset.eq A$ ו-$Y subset.eq B$, ללא הנחה ש-$A,B$ זרות. הוכיחו שקיימת $U subset.eq A union B$ שעבורה $U inter A = X$ ו-$U inter B = Y$ אם ורק אם
$
X inter B = Y inter A
$
כאשר קבוצה כזו קיימת, מצאו אותה והסבירו מדוע היא יחידה.
= פתרון 3
== סעיף א'
=== $Phi$ היא פונקציה
ראשית נראה כי $Phi$ קבוצה (הפעם מראים את זה קודם, כי זה הסדר שבו נשאלנו).\
מאקסיומת קבוצת החזקה ומהגדרת מכפפלה קרטזית נקבל כי $ cal(P)(A) times cal(P)(B) $ מאקסיומות הזיווג, האיחוד וקבוצת החזקה נקבל כי $cal(P)(A union B)$ היא קבוצה.\
מהגדרת מכפלה קרטזית נקבל כי
$cal(P)(A union B) times (cal(P)(A) times cal(P)(B))$ היא קבוצה.\
נגדיר את הפסוק הבא
$
phi(x) = exists U in cal(P)(A union B),exists X in cal(P)(A) , exists Y in cal(P)(B).\
x = (U,(X,Y)) \
and  forall a in A. a in X <==> a in U \
and forall b in B. b in Y  <==> b in U
$
וכעת מאקסיומת ההפרדה
$
Phi = {p in cal(P)(A union B) times (cal(P)(A) times cal(P)(B)) : phi(p)}
$
==== קיום
יהי $U subset.eq A union B$. מהגדרת האיחוד דרך אקסיומות הזיווג והאיחוד, $U$ קבוצה. לכן קיימת קבוצה (אולי ריקה) $U_A = U inter A$, וגם $U_B = U inter B$, קיומן מובטח לנו מהגדרת החיתוך דרך אקסיומת ההפרדה. כפי שהראינו בגליון הקודם, ניתן להגדיר עבור $U_A, U_B$  את הזוג הסדור $(U_A, U_B)$. מכיוון ש-$U_A subset.eq A, U_B subset.eq B$ נקבל כי $(U_A,U_B) in cal(P)(A) times cal(P)(B)$
==== יחידות
יהיו $(U,(X_1,Y_1)) in Phi$ ו-$(U,(X_2,Y_2))in Phi$. מהגדרת $Phi$ נקבל
$
X_1 = U inter A, X_2 = U inter A\
Y_1 = U inter B, Y_2 = U inter B
$
מאקסיומת ההיקף נקבל כי $X_1 = X_2 and Y_1 = Y_2$\
בגליון הקודם הראינו כי $(a,b) = (c,d) <==> a = c and b = d$, לכן $ (X_1,Y_1) = (X_2,Y_2 ) $
=== חד-חד-ערכית
יהיו $U_1,U_2 in cal(P)(A union B)$ כך ש-$Phi(U_1) = Phi(U_2)$.\
יהי $x in U_1$
מכיוון ש-$U_1 subset.eq A union B$, או ש- $x in A$ או ש-$x in B$ (וכמובן אפשר גם וגם).\
אם $x in A$ אזי $x in U_1 inter A = U_2 inter A subset.eq U_2 ==> x in U_2$\
אם $x in B$ אזי $x in U_1 inter B = U_2 inter B subset.eq U_2 ==> x in U_2$
לכן  $U_1 subset.eq U_2$, בדיוק באותה דרך ניתן להראות כי $U_2 subset.eq U_1$ ולכן שוויון.
== סעיף ב'
=== $<==$
נניח כי $Phi$ על. נניח בשלילה כי $A inter B != emptyset$, לכן קיים $z in A inter B$.\
$z in A ==> {z} subset.eq A ==> {z} in cal(P)(A)$, ומאקסיומת קבוצת החזקה $emptyset in cal(P)(B)$ץ\
לכן $({z},emptyset) in cal(P)(A) times cal(P)(B)$. מכיוון ש-$Phi$ על, קיים $U in cal(P)(A union B)$ כך ש-$Phi(U) = ({z},emptyset)$, מהגדרת $Phi$ זה אומר ש
$
U inter A = {z} and U inter B = emptyset
$
מהשוויון הנכון נקבל ש-$z in {z} = U inter A ==> z in U$, אבל
$
z in A inter B ==> z in B ==> z in U inter B = emptyset\
 arrow.zigzag
$
=== $==>$
נניח כי $A inter B = emptyset$. יהי $(X,Y) in cal(P)(A) times cal(P)(B)$. נגדיר $U = X union Y$, מכיוון ש-$X subset.eq A, Y subset.eq B$ נקבל כי $A subset.eq A union B$, לכן $U in cal(P)(A union B)$. נחשב את $Phi(U)$
$
Phi(U) = ((X union Y) inter A, (X union Y) inter B) = (X union emptyset, Y union emptyset) = (X,Y)
$
מצאנו מקור ל-$(X,Y)$
== סעיף ג'
=== $<==$

נניח כי קיימת $U subset.eq A union B$ כך ש $U inter A = X, U inter B = Y$ מאסוציאטיביות וקומטטיביות של חיתוך נקבל כי
$
X inter B = (U inter A) inter B = (U inter B) inter A= Y inter A
$
=== $==>$
נניח כי $X inter B = Y inter A$. נגדיר $U := X union Y$
==== $U inter A = X$
$
U inter A = (X union Y) inter A = (X inter A) union (X inter A) = X union (X inter B) = X
$
$
U inter B = (X union Y) inter B = (X inter B) union (Y inter B) = (Y inter A) union Y = Y
$
=== מציאת הקבוצה
כפי שהראינו $U = X union Y$
=== יחידות הקבוצה
מכיוון ש- $U inter A = X, U inter B = Y$ נקבל כי
$
Phi(U) = (U inter A, U inter B) = (X,Y)
$
מחד-חד-ערכיות $Phi$, אין $U$ אחרת המקיימת את הדרוש.