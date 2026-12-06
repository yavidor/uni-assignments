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
  #text(size: 18pt)[גיליון 4]

  #v(1cm)
  #text(size: 14pt)[יונתן אבידור - 214269565]
]
#pagebreak()
#outline()
#pagebreak()
= שאלה 1 <q1>
בתרגול הגדרנו את החיבור באמצעות משפט הרקורסיה, כך שלכל $u,v in omega$ מתקיים
$
  u+0 = u, quad u + (v+1) = (u+v)+1
$
הוכחנו שהחיבור הסוציאטיבי, ושפעולת העוקב חד-חד-ערכית. בכל סעיף ניתן להשתמש בסעיפים הקודמים, אך אין להניח קומוטטיביות לפני סעיף ג.
== סעיף א'
הראו ש-$0$ הוא איבר ניטרלי לחיבור שוהוא האיבר הניטרלי היחיד.
== סעיף ב'
הוכיחו כי לכל $u,v in omega$ מתקיים $(u+1)+v=(u+v)+1$
== סעיף ג'
הוכיחו כי לכל $u, v in omega$
מתקיים $u+v=v+u$
== סעיף ד'
הוכיחו את חוק הצמצום: לכל $u,v,w in omega$, אם $v+w = u+w$ אז $u=v$
= פתרון 1
נסמן ב-$(i)$ את התכונה $u+0=$ וב-$(i i)$ את התכונה $u+(v+1)=(u+v)+1$
== סעיף א'
=== $0$ הוא אדיש חיבורי
נגדיר קבוצה
$
  I= {n in omega: n+0=n and 0+n =n}
$
$I$ היא קבוצה בהפרדה מ-$omega$ (ולכן גם $I subset.eq omega$), אם נראה כי היא אינדוקטיבית, אז ממינימליות $omega$ להכלה מבין הקבוצות האינדוקטיביות נקבל כי $omega subset.eq I$ ומכאן ש-$I = omega$.\
==== $0 in I$
$0in omega$, ובנוסף $0+0=0=0+0$ מ-$(i)$, לכן $0 in I$
==== $n in I ==> (n+1) in I$
נניח כי $n in I$
את התנאי הראשון נקבל מיד מ-$(i)$, נראה את התנאי השני
$
  0+(n+1) underset(=, "אסוצ.") (0+n)+1 underset(=, n in I) n+1
$
הראינו כי $I$ היא קבוצה אינדוקטיבית המוכלת ב-$omega$, ולכן $I=omega$.\
לכן לכל $n in omega$ מתקיים $0+n=n+0=n$, ו-$0$ הוא אכן איבר אדיש חיבורי.
=== אין עוד איברים אדישים מהתכונה הראשונה של החיבור
יהי $z in omega$ איבר אדיש חיבורי.\
לכן עבור $0 in omega$ מתקיים
$
  0 +z = 0
$
אבל מכיוון שגם $0$ הוא איבר אדיש חיבורי
$
  0+z = z
$
ומטרנזיטיביות יחס השוויון נקבל
$
  0 = 0+z = z ==> 0 =z
$
קיבלנו כי כל איבר אדיש חיבורי ב-$omega$ הוא בעצם $0$\
$qed$
== סעיף ב'
יהי $u in omega$, נגדיר קבוצה
$
  I = {v in omega : (u+1) + v = (u+v)+1}
$
וכמו בסעיף א', נראה כי $I$ אינדוקטיבית.\
=== $0 in I$
$0in omega$, ובנוסף $(u+1)+0=u+1=(u+0)+1$ לכן $0 in I$
=== $v in I ==> (v+1) in I$
נניח כי $v in I$, נתבונן ב-$v+1$
$
  (u+1)+(v+1) underset(=, (i i)) ((u+1)+v)+1 underset(=, v in I) ((u+v)+1)+1\
  underset(=, (i i)) (u+(v+1))+1 underset(==>, I"הגדרת ") (v+1) in I
$
הראינו כי הקבוצה $I subset.eq omega$ אכן אינדוקטיבית, ולכן $$ $omega subset.eq I$, מכאן ש-$I = omega$.\
לכן מתקיים
$
  forall v in omega. (u+1)+v = (u+v)+1
$
כנדרש\
$qed$
== סעיף ג'
יהי $u in omega$, נגדיר קבוצה
$
  I = {v in omega: u+v=v+u}
$
וגם כאן, נראה כי $I$ אינדוקטיבית.\
=== $0 in I$
כפי שהראינו בסעיף א'
$
  u+0=0+u=u
$
לכן $0 in I$
=== $v in I ==> (v+1) in I$
נניח כי $v in I$, נתבונן ב-$v+1$
$
  u+(v+1) underset(=, (i i)) (u+v) +1 underset(=, v in I) (v+u) +1 underset(=, "סעיף ב'")(v+1)+u ==> v in I
$
== סעיף ד'
נגדיר את הקבוצה הבאה
$
  I={w in omega: forall u, v in omega. (u+w=v+w==>v=u)}
$
=== $0 in I$
יהיו $u,v in omega$ כך ש-$u+0=v+0$. כפי שהראינו בסעיף א' $u+0=u, v+0=v$, לכן $u=u+0=v+0=v$, מכאן ש-$u=v$ ו-$0 in I$
=== $w in I ==> (w+1) in I$
יהי $w in I$ ויהיו $u,v in omega$ כך ש $u+(w+1)=v+(w+1)$
$
  u+(w+1) = v+(w+1) underset(==>, (i i)) (u+w)+1=(v+w)+1\
  underset(==>, "הגדתר פעולת העוקב") S(u+w) = S(v+w) underset(==>, "חחע" S) u+w = v+w\
  underset(==>, w in I) u = v ==> (w+1) in I
$
#pagebreak()
= שאלה 2
== סעיף א'
הוכיחו באמצעות עקרון האינדוקציה השלמה שלכל קבוצה לא ריקה $B subset.eq omega$ קיים $n in B$ כך ש-$n inter B = emptyset$. כלומר ל-$B$ יש איבר קטן ביותר.
== סעיף ב'
הסיקו שלא קיימת פונקציה $f:omega->omega$ המקיימת
$
  forall n in omega. f(n+1) in f(n)
$
= פתרון 2
== סעיף א'
יהי $emptyset != B subset.eq omega$, נניח בשלילה כי ל-$B$ _אין_ איבר מינימלי ונגיע לסתירה.\
נגדיר את הקבוצה הבאה
$
  I = {n in omega: n in.not B} = omega without B
$
$I subset.eq omega$ היא קבוצה מאקסיומת ההפרדה. נראה כי היא אינדוקטיבית באמצעות אינדוקציה שלמה.\
יהי $n in omega$ כך ש-$n subset.eq I$, מהגדרת $I$ בתור $omega without B$ נקבל כי $n inter B = emptyset$.  מההנחה כי אין איבר מינימלי ל-$B$, לא קיים $v in B$ כך ש-$v inter B = emptyset$.\
מכיוון ש-$n inter B = emptyset$, לא יתכן כי $n in B$, לכן $n in omega without B = I$.\
הראינו כי $forall n in omega. n subset.eq I ==> n in I$, לכן מעיקרון האינדוקציה השלמה שהוכחנו בתרגול נובע כי  $I=omega$.\
הראינו כי $omega without B = omega$, מכך ומכיוון ש-$B subset.eq omega$ נקבל כי $B = emptyset$, סתירה!\
לכן בהכרח קיים איבר מינמלי ב-$B$
== סעיף ב'
נניח בשלילה כי קיימת $f:omega->omega$ שכזו. ונגדיר $B:= f[omega]$ (כלומר התמונה של $f$).\
מהגדרת $f$ נקבל כי $B != emptyset subset.eq omega$ (לא ריקה מתכונת הקיום של הפונקציה, למשל $f(0) in B$).\
מסעיף א', קיים $n$ מינימלי ב-$B$, כלומר
$exists n in B. n inter B = emptyset$
מהגדרת $B$ נקבל כי $ exists k in omega. f(k) = n\ $
מהגדרת $f$, נקבל כי $f(k+1) in f(k)$. נסמן $m:=f(k+1)$, ונשים לב כי $ m in n and m in B $
מכך נקבל כי
$
  m in n inter B
$
בסתירה לכך ש-$n$ הוא האיבר המינמלי ב-$B$.\
לכן לא תיתכן פונקציה $f$ שכזו
#pagebreak()
= שאלה 3
תהי $A$ קבוצה ויהי $R subset.eq A times A$ יחס. נסמן
$
  Delta_A = {(a,a): a in A}, quad R^(-1) = {(b,a):(a,b) in R}
$
לכל יחס $S subset.eq A times A$, הרכבתו עם עצמו מוגדרת על ידי
$
  S circle.tiny S = {(x,z) in A times A: exists y in A.(x,y) in S and (y,z) in S}
$
== סעיף א'
הוכיחו באמצעות משפט הרקורסיה שקיימת פונקציה יחידה $G: omega -> cal(P)(A times A)$ המקיימת
$
  G(0) = Delta_A union R union R^(-1) quad G(n+1) = G(n) union (G(n) circle.tiny G(n))
$
ציינו את קבוצת הערכים, הערך ההתחלתי ופונקציית המעבר, ונמקו את קיומה של פונקציית המעבר כקבוצה. בהמשך נסמן $R_n = G(n)$
== סעיף ב'
הוכיחו שלכל $n in omega$ היחס $R_n$ רפלקסיבי וסימטרי, ושלכל $n, m in omega$ עם $n<=m$ מתקיים $R_n subset.eq R_m$.
== סעיף ג'
נגדיר $E=union.big G[omega]$. נמקו מדוע $E$ היא קבוצה, והוכיחו שהיא יחס שקילות על $A$ המכיל את $R$.
== סעיף ד'
הוכיחו שלכל יחס שקילות $Q$ על $A$ המכיל את $R$ מתקיים $E subset.eq Q$. כלומר, $E$ הוא יחס השקילות הקטן ביותר על $A$ המכיל את $R$.
= פתרון 3
== סעיף א'
=== קבוצת הערכים
קבוצת הערכים של $G$ היא $B = cal(P)(A times A)$\
קבוצת תתי-הקבוצות של המכפלה הקרטזית של $A$ עם עצמה.\ במקרה הזה נתייחס לזה בתור קבוצת היחסים על $A$.
=== הערך ההתחלתי
נגדיר את $b_0$ כך:
$
  B in.rev b_0 = Delta_A union R union R^(-1)
$
=== פונקיית המעבר
את פונקציית המעבר נגדיר בצורה הבאה:
$
  T: B ->B \
  T(X) = X union (X circle.tiny X)
$
=== מדוע פונקצית המעבר היא קבוצה
נבנה את הפונקציה $T$ בהפרדה מ-$B times B$
$
  T = {(X,Y)in B times B: Y = X union (X circle.tiny X)}
$
=== הוכחה ל-$G$
ממשפט הרקורסיה, קיימת ויחידה $G: omega -> B$ כך ש
$
  G(0) = b_0 = Delta_A union R union R^(-1)\
  G(n+1) = T(G(n)) = G(n) union (G(n) circle.tiny G(n))
$
== סעיף ב'
=== $n<=m ==> R_n subset.eq R_m$
יהי $n in omega$
נגדיר קבוצה בהפרדה מ-$omega$
$
  I ={m in omega: n <= m ==> R_n subset.eq R_m}
$
נוכיח כי $I$ אינדוקטיבית.\
==== $0 in I$
אם $n=0$ אזי אכן $0 >= 0$ וגם $R_0 subset.eq R_0$, לכן $0 in I$, אחרת, לא מתקים $n<= 0$ ואז הטענה מתקיימת באופן ריק ו-$0 in I$.\
==== $m in I ==> (m+1) in I$
יהי $m in I$. גם כאן, אם $n lt.eq.not (m+1)$ אז התנאי מתקיים באופן ריק, לכן נניח $n <= (m+1)$.\
נזכר כי ההגדרה של $<=$ כיחס על $omega$ פשוט אומר $n subset.eq (m+1)$ בהקשר זה. לכן או ש-$n=m+1$ או ש-$n subset.eq m$, אם $n != m+1$ אז מכיוון ש-$m in I$ מתקבל כי $R_n subset.eq R_m$ ומהגדרת $R_(m+1)= R_m union (R_m circle.tiny R_m)$ ולכן $R_m subset.eq R_(m+1)$\ ולכן מטרנזיטיביות יחס ההכלה $R_n subset.eq R_m subset.eq R_(m+1) ==> R_n subset.eq R_(m+1)$ ומכאן $(m+1) in I$.\
כעת נסתכל על מצב שבו $n=m+1$, בהכרח מתקיים $R_n = R_(m+1) subset.eq R_(m+1)$ ולכן $(m+1) in I$\
הראינו ש-$I$ קבוצה אינדוקטיבית מוכלת ב-$omega$, לכן $omega=I$.\
מכאן שלכל $n<=m$ מתקיים $R_n subset.eq R_m$.
=== $R_n$ רפלקסיבית
מהמונוטוניות שהראינו ומכיוון שלכל $n in omega$ מתקיים $0 <= n$, מתקיים $R_0 subset.eq R_n$.\
לכן מכיוון ש-$Delta_A = {(a,a):a in A} subset.eq R_0$, כל הזוגות הסדורים הרפלקסיביים מוכלים בכל $R_n$, לכן כל $R_n$ הוא יחס רפלקסיבי
=== $R_n$ סימטרית
נגדיר את הקבוצה הבאה
$
  J = {n in omega: R_n^(-1) = R_n}
$
ונראה כי $J$ אינדוקטיבית\
==== $0 in J$
יהי $(x,y) in R_0$, נחלק למקרים לפי החלק באיחוד שמגדיר את $R_0$ שממנו $(x,y)$
===== $(x,y) in Delta_A$
$
  (x,y) in Delta_A subset.eq R_0 ==> exists a in A. x = a and y = a ==> (y,x) in Delta_A subset.eq R_0 ==> (y,x) in R_0
$
===== $(x,y) in R$
$
  (x,y) in R subset.eq R_0 ==> (y,x) in R^(-1) subset.eq R_0 ==> (y,x) in R_0
$
===== $(x,y) in R^(-1)$
$
  (x,y) in R^(-1) subset.eq R_0 ==> (y,x) in R subset.eq R_0 ==> (y,x) in R_0
$
הראינו כי לכל $(x,y) in R_0$ מתקיים $(y,x) in R_0$, לכן מהגדרת ההופכי
$
  (y,x) in R_0 <==> (x,y) in R_0 <==> (y,x) in R_0^(-1)
$
ומאקסיומת ההיקף נקבל כי $R_0 = R^(-1)_0$ ומכאן ש-$0 in J$
==== $n in J ==> (n+1) in J$
יהי $n in J$ ויהיו $(x,y) in R_(n+1) = R_(n) union (R_n circle.tiny R_n)$, גם כאן נחלק למקרים
===== $(x,y) in R_n$
אם $(x,y) in R_n$, אז מכיוון ש-$n in J$ מתקיים $(y,x) in R_n subset.eq R_(n+1)$ ולכן $(y,x) in R_(n+1)$
===== $(x,y) in R_n circle.tiny R_n$
מהגדרת הרכבת יחסים, קיים $z in A$ כך ש-$(x,z) in R_n and (z,y) in R_n$, מהנחת האינדוקציה גם $(y,z) in R_n$ ו-$(z,x) in R_n$, ולכן מהגדרת הרכבת היחס נקבל
$
  (y,z) in R_n and (z,x) in R_n ==> (y,x) in R_n circle.tiny R_n subset.eq R_(n+1) ==> (y,x) in R_(n+1)
$
גם כאן הראינו כי $forall (x,y) in R_(n+1). (y,x) in R_(n+1)$ ולכן מהגדרת ההופכי
$
  (y,x) in R_(n+1) <==> (x,y) in R_(n+1) <==> (y,x) in R_(n+1)^(-1)
$
ומאקסיומת ההיקף נקבל כי $R_(n+1) = R^(-1)_(n+1)$ ומכאן ש-$(n+1) in J$
הראינו כי $J$ היא קבוצה אינדוקטיבית ולכן לכל $n in omega$ מתקיים ש-$R_n$ סימטרי.
== סעיף ג'

=== $E$ קבוצה
מאקסיומת ההחלפה, ומכיוון ש-$G$ היא פונקציה
$
  G[omega] = {G(n): n in omega}
$
היא קבוצה. מאקסיומת האיחוד $E=union.big G[omega]$ היא קבוצה
=== $E$ יחס שקילות על $A$
==== $E$ יחס על $A$
$E = union.big {G(n): n in omega}$, לכן $E$ הוא איחוד על קבוצה המורכבת מתאיברים ב-$cal(P)(A times A)$, לכן כל איברי $E$ הם איברים ב-$A times A$, כלומר $E in cal(P)(A times A)$, ומכאן יחס על $A$.
==== $E$ יחס שקילות
===== רפלקסיביות
הראינו בסעיף הקודם כי $Delta_A subset.eq R_0$, ומהגדרת $E$ נקבל כי $R_0 subset.eq E$, לכן $Delta_A subset.eq E$, כלומר כל הזוגות הרפלקסיביים נמצאים ב-$E$, מכאן ש-$E$ הוא יחס רפלקסיבי
===== סימטריות
יהי $(x,y) in E$. מההגדרה, קיים $n in omega$ כך ש-$(x,y) in R_n$, מכיוון ש-$R_n$ סימטרי גם $(y,x) in R_n subset.eq E$, לכן $(y,x) in E$.\
הראינו שלכל $(x,y) in E$ גם $(y,x) in E$, לכן $E$ יחס סימטרי.
===== טרנזיטיביות
יהיו $(x,z),(z,y) in E$. מאקסיומת האיחוד קיימים $n,m in omega$ כך ש-$(x,z) in R_n, (z,y) in R_m$.\
נגדיר $k = max(n, m)$, מהמונוטוניות שהראינו בסעיף ב' מתקיים $R_n subset.eq R_k, R_m subset.eq R_k$, לכן $(x,z) in R_k, (z,y) in R_k$. מהגדרת הרכבת יחסים נקבל כי
$
  (x,z) in R_k and (z,y) in R_k ==> (x,y) in R_(k+1) subset.eq E
$
הראינו כי לכל $(x,z),(z,y)in E$ מתקיים גם $(x,y) in E$, לכן $E$ טרנזיטיבית
=== $R subset.eq E$
מכיוון ש-$R_0=G(0) = Delta_A union R union R^(-1) in G[omega]$, מאקסיומת האיחוד נקבל כי $R subset.eq R_0 subset.eq union.big G[omega]$
== סעיף ד'
יהי $Q subset.eq A times A$ יחס שקילות כך ש-$R subset.eq Q$. נראה כי $E = union.big G[omega] subset.eq Q$ בכך שנראה שלכל $n in omega$, $R_n subset.eq Q$. את זה נעשה באמצעות אינדוקציה.\
נגדיר קבוצה
$
  I = {n in omega: R_n subset.eq Q}
$
=== $0 in I$
נראה כי $R_0 subset.eq Q$
==== $Delta_A subset.eq Q$
$Q$ הוא יחס שקילות ובפרט רפלקסיבי, לכן לכל $a in A$, $(a,a) in Q$.\
כלומר $Delta_A = {(a,a): a in A} subset.eq Q$
==== $R subset.eq Q$
מההגדרה של $Q$, $R subset.eq Q$
==== $R^(-1) subset.eq Q$
מהגדרת יחס הופכי, לכל $(y,x) in R^(-1)$ מתקיים ש-$(x,y) in R subset.eq Q$, ומכיוון ש-$Q$ סימטרי גם $(y,x) in Q$
כל חלקי האיחוד שמרכיבים את $R_0$ מוכלים ב-$Q$, לכן $R_0 subset.eq Q$ ומכאן ש-$0 in I$
=== $n in I ==> (n+1) in I$
יהי $n in I$, ויהי $(x,y) in R_(n+1)= R_n union (R_n circle.tiny R_n)$, נחלק למקרים לפי האיחוד המגדיר את $R_(n+1)$
==== $(x,y) in R_(n)$
$n in I$ ולכן $R_n subset.eq Q$
==== $(x,y) in R_(n) circle.tiny R_n$
מהגדרת הרכבת יחסים, קיים $z in A$ כך ש-$(x,z),(z,y) in R_n subset.eq Q$.\
$Q$ יחס שקילות ובפרט טרנזיטיבי לכן $(x,z) in Q and (z,y) in Q ==> (x,y) in Q$, ולכן $(x,y) in Q$
הראינו שלכל $(x,y) in R_(n+1)$ מתקיים $(x,y) in Q$ ולכן $R_(n+1) subset.eq Q$ ומכאן ש-$(n+1) in I$
$I subset.eq omega$ היא קבוצה אינדוקטיבית ולכן $I = omega$\
כלומר לכל $n in omega$, $R_n subset.eq Q$, ולכן
$
  union.big R_n = union.big G[omega] = E subset.eq Q
$
כנדרש\
$qed$
