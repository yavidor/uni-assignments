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
== סעיף א'
הוכיחו שלכל $n, m in omega$ מתקיים
$
  (m times {0}) union (n times {1}) approx m + n
$
== סעיף ב'
הוכיחו שלכל $m,n in omega$ מתקיים
$
  m times n approx m dot.c n
$
== סעיף ג'
הוכיחו שלכל $m,n in omega$ מתקיים
$
  cal(F)_(n,m) approx m^n
$
== סעיף ד'
הוכיחו שאם $m,n in omega$ ו-$m in n$ אז
$
  m dot.c m in n dot.c n
$
הסיקו שהפונקציה
$
  q : omega -> omega \
  q(n) = n dot.c n
$
חד-חד-ערכית
= פתרון 1
== סעיף א'
=== למה - מכפלה קרטזית של קבוצה סופית ויחידון
תהנא $A, B$ קבוצות.\
אזי $ A approx (A times {B}) $
=== הוכחת הלמה
נשים לב כי ב-${B}$ יש איבר אחד, ולכן
$
  A times {B} = {(a, B) : a in A}
$
כעת נראה כי קיימת פונקציה חחע"ל מ-$A$ אל $A times {B}$
$
  f: A -> A times {B}\
  a mapsto (a, B)
$
נראה כי היא חח"ע.\
יהיו $a_1,a_2 in A$ כך ש-$f(a_1)=f(a_2)$. נשים לב כי $ f(a_1) = (a_1,B), f(a_2)=(a_2,B) $ ומכאן $(a_1,B)=(a_2,B)$, מכיוון שזוגותל סדורים הם שווים רק אם האיברים שלהם בכל קואורדינטה שווים נקבל כי $a_1=a_2$, ולכן הפונקציה חח"ע. נראה כי על. יהי $(a,B) in A times {B}$, מהגדרת המכפלה הקרטזית קיים $a in A$ המתאים לזוג הסדור הזה. נשים לב כי $f(a) = (a,B)$, כלומר מצאנו מקור ל-$(a,B)$ תחת $f$, לכן $f$ על.
=== הוכחת הסעיף
יהי $m in omega$ קבוע.\
נגדיר את הקבוצה הבאה
$
  I = {n in omega : (m times {0}) union (n times {1}) approx n+m}
$
=== $0 in I$
מהלמה, $(m times {0}) union (0 times {1}) approx m union 0$, נשים לב כי $ m union 0 = m union emptyset = m=m+0 $
מכאן ש
$
  (m times {0}) union (0 times {1}) approx m + 0 ==> 0 in I
$
=== $n in I ==> (n+1) in I$
יהי $n in I$, נשים לב כי
$
  (m times {0}) union ((n+1) times {1}) = (m times {0}) union ((n union {n}) times {1})\
  underset(=, "דיסטריבוטיביות, אסוציאטיביות") (m times {0}) union (n times {1}) union ({n} times {1}) \
  underset(=, "מכפלה קטרזית של יחידונים") (m times {0}) union (n times {1}) union {(n,1)}
$
${(n,1)}$ הוא יחידון, ולא מתקיים $(n,1) in (m times {0}) union (n times {1})$, ולכן שתי הקבוצות זרות.\
נשים לב כי מכיוון ש-$n in I$, מתקיים ש-$(m times {0}) union (n times {1})approx m+n$ ו-${(n,1})$ הוא יחידון ובכך ${(n,1)}approx 1$.\
מכיוון שהקבוצות זרות וממשפט 3.6 נקבל כי $(m times {0}) union ((n+1) times {1}) approx m+n+1$, לכן $(n+1) in I$\
הראינו כי $0 in I and n in I ==> (n+1) in I$ ולכן $I subset.eq omega$ היא קבוצה אינדוקטיבית, לכן $I = omega$, או במילים אחרות,\ לכל $n in omega$ מתקיים $m times {0}) union (n times {1}) approx m + n$\
כנדרש\
$qed$
== סעיף ב'
יהי $m in omega$ נגדיר קבוצה
$
  I = {n in omega: m times n approx m dot.c n}
$
=== $0 in I$
נשים לב כי $m dot.c 0 = 0 = emptyset$, וכי $m times 0 = m times emptyset = emptyset$ (שכן אין איברים בקבוצה הריקה שיכולים לעמוד בזוג סדור עם איברים ב-$m$), מכאן ש-$m dot.c 0 = m times 0$ ולכן מכיוון ש-$approx$ הוא יחס שקילות, $m dot.c 0 = emptyset approx emptyset = m times 0$, לכן $0 in I$
=== $n in I ==> (n+1) in I$
יהי $n in I$, נתבונן ב-$m dot.c (n+1)$, מהגדרת הכגפל לפי משפט הרקורסיה מתקיים $m dot.c (n+1) = (m dot.c n) + m$
בנוסף, $ m times (n+1) = m times (n union {n}= (m times n) union (m times {n}) $
ונשים לב שבביטוי האחרון מדובר באיחוד של קבוצות זרות (שכן $n in.not n$ ולכן אין זוגות סדורים משותפים).\
כעת, מכיוון ש-$n in I$ אנחנו יוודעים כי קיימת פונקציה חחע"ל $f: m times n->m dot.c n$, מהלמה בסעיף א' אנחנו יודעים כי קיימת פונקציה חחע"ל $g: m times {n} -> m$
כעת נגדיר את הפונקציה הבאה
$
  h: m times (n+1) -> ((m dot.c n) times {0}) union (m times {1})\
  (m times (n+1)) in.rev X mapsto cases((f(X),0) quad & X in m times n, (g(X),1) quad & X in m times {n})
$
($h$ מוגדרת היטב מכיוון שכפי שכבר הראינו $(m times n) inter (m times {n}) = emptyset$)\
נראה ש-$h$ חחע"ל
==== $h$ חח"ע
יהיו $X_1, X_2 in m times (n+1)$ כך ש-$h(X_1)=h(X_2)$, נחלק למקרים
===== $X_1,X_2 in m times n$
במצב הזה
$
  h(X_1)= (f(X_1),0) = (f(X_2),0) = h(X_2)
$
משוויון זוגות סדורים, נקבל כי $f(X_1)=f(X_2)$, מכיוון ש-$f$ חח"ע נקבל כי $X_1=X_2$
===== $X_1,X_2 in m times {n}$
במצב הזה
$
  h(X_1) = (g(X_1),1) = (g(X_2),1) = h(X_2)
$
וכמו קודם, משוויון זוגות סדורים ומכך ש-$g$ חח"ע נקבל כי
$X_1 = X_2$
===== $X_1$ ו-$X_2$ מגיעים מענפים שונים
נניח בה"כ כי $X_1 in m times n, X_2 in m times {n}$\
אזי
$h(X_1) = (f(X_1),0) = (g(X_2),1) = h(X_2)$
משוויון זוגות סדורים נקבל כי $0=1$, סתירה. לכן בהכרח $X_1,X_2$ מגיעים מאותו ענף של המקור.\
מכאן שלכל אפשרות מתקבל כי $h(X_1)=h(X_2) ==> X_1 = X_2$, ומכאן ש-$h$ חח"ע
==== $h$ על
יהי $Y in ((m dot.c n) times {0}) union (m times {1})$
מכיוון שמדובר באיחוד זר, ניתן להפריד למצבים זרים
===== $Y in (m dot.c n) times {0}$
זה אומר ש $Y= (y,0)$ כאשר $y in m dot.c n$\
מכיוון ש-$f$ היא פונקציה על, קיים $X in m times n subset.eq m times (n+1)$ כך ש-$f(X)=y$, לכן מהגדרת $h$ נקבל כי
$
  h(X) = (f(X),0) = (y,0) = Y
$
מצאנו מקור ל-$Y$
===== $Y in m times {1}$
זה אומר ש-$Y=(y,1)$ כאשר $y in m$.\
מכיוון ש-$g$ פונקציה על, קיים $X in m times {n} subset.eq m times (n+1)$ כך ש $g(X)=y$
לכן מהגדרת $h$ נקבל כי
$
  h(X) = (g(X),1)=(y,1) = Y
$
גם באפשרות הזו מצאנו מקור ל-$Y$, לכן $h$ על.\
הראנו ש-$h$ חח"ע ועל ולכן
$
  m times (n+1) approx ((m dot.c n) times {0}) union (m times {1})
$
מסעיף א' נקבל כי $((m dot.c n) times {0}) union (m times {1}) approx (m dot.c n) + m$\
מההגדרה של כפל לפי משפט הרקורסיה נקבל כי $ (m dot.c n) + m = m dot.c (n+1) $
לבסוף, מטרנזיטיביות שקילות עוצמות נקבל
$
  m times (n+1) approx m dot.c (n+1)
$
לכן $(n+1) in I$.
הראינו כי $0 in I$ וכי $n in I ==> (n+1) in I$, לכן $I subset.eq omega$ היא אינדוקטיבית ומכך $omega = I$, לכן לכל $n in omega$ מתקיים $m times n approx m dot.c n$, כנדרש\
$qed$
== סעיף ג'
יהי $m in omega$
נגדיר את הקבוצה הבאה
$
  I = {n in omega: cal(F)_(n,m) approx m^n}
$
==== $0 in I$
מהגדרת החזקה לפי משפט הרקורסיה $m^0=1={emptyset}$, וזה כולל את $m=0$ שכן אז $0^0 = 1$ בנוסף, נשים לב שהפונקציה היחידה מ-$0=emptyset$ אל $m$ (שוב, ללא תלות ב-$m$) היא הפונקציה הריקה ולכן $cal(F)_(0,m) = {emptyset}$
כל קבוצה היא שוות עוצמה לעצמה (פונקציית הזהות מהקבוצה לעצמה היא חחע"ל) ולכן
$
  m^0 = {emptyset} approx {emptyset} = cal(F)_(0,m)
$
לכן $0 in I$
===== $n in I ==> (n+1) in I$
יהי $n in I$\
נבנה פונקציה חחע"ל $F:cal(F)_(n+1,m)-> cal(F)_(n,m) times m$ בצורה הבאה
$
  F(f) = (f|_(n),f(n))
$
===== $F$ חח"ע
יהיו $f_1,f_2$ כך ש-$F(f_1) = F(f_2)$\
$
  F(f_1) = (f_1|_(n),f_1(n)) = (f_2|_(n), f_2(n)) = F(f_2)
$
משוויון זוגות סדורים נקבל כי $f_1|_(n) = f_2|_(n)$ וכי $f_1(n) = f_2(n)$\
משוויון פונקציות זה אומר כי לכל $i in n = {0,1,...,n-1}$ מתקיים $f_1|_(n) (i) = f_2|_(n) (i)$
אם נוסיף לכך את זה ש-$f_1(n) = f_2(n)$ נקבל כי
$ forall i in n+1 = {0,1,...,n}. f_1 (i) = f_2(i) $
מכיוון שזהו התחום כולו של $f_1,f_2$ קיבלנו כי הן שוות לכל איבר בתחום, ולכן $f_1 = f_2$
===== $F$ על
יהיו $(f,k) in cal(F)_(n,m) times m$,
נגדיר $phi: (n+1) -> m$ כך
$
  phi(i) = cases(f(i)quad& i in {0,1,dots,n-1}, k quad& i = n)
$
$phi in cal(F)_(n+1,m)$ ומתקיים
$
  F(phi) = (f,k)
$
ולכן מצאנו מקור ל-$(f,k)$ ב-$F$\
$F$ חחע"ל ולכן
$
  cal(F)_(n+1,m) approx cal(F)_(n,m) times m
$
$n in I$ ולכן $cal(F)_(n,m) approx m^n$ ולכן ממשפט 3.6 $cal(F)_(n+1,m) approx m^n times m$\
מסעיף ב' נקבל כי
$
  m^n times n approx m^n dot.c m
$
ומהגדרת החזקה לפי משפט הרקורסיה נקבל
$
  m^n dot.c m = m^(n+1)
$
מטרנזיטיביות שקילות עוצמות נקבל
$
  cal(F)_(n+1,m) approx m^(n+1)
$
לכן $(n+1) in I$
הראינו כי $0 in I$ וכי $n in I ==> (n+1) in I$, לכן $I subset.eq omega$ היא אינדוקטיבית ומכך $omega = I$, לכן לכל $n in omega$ מתקיים $cal(F)_(n,m) approx m^n$, כנדרש\
$qed$
== סעיף ד'
לפי סעיף ב', קיימת פונקציה $phi: m dot.c m -> m times m$ חחע"ל, בנוסף $m in n$ ונשים לב כי
$
  m in n ==> m subset.eq n ==> m times m subset.eq n times n
$
ולכן $m times m subset.eq n times n$
ומכאן נוכל להגדיר את הפונקציה הבאה
$
  psi: (m dot.c m) + 1 -> (n times n)\
  psi(k) = cases(phi(k) quad & k in m dot.c m, (m,m) quad & k = m dot.c m)
$
זו פונקציה מוגדרת היטב שכן $forall k in omega. k in.not k$, ובפרט $m dot.c m in.not m dot.c m$\
זו גם הסיבה ש-$(m,m)in (n times n) without (m times m)$, ולכן אין איבר $k in m times m$ כך ש-$phi(k) = (m,m)$, מכך ומכך ש-$phi$ חח"ע, נקבל כי $psi$ חח"ע.\
נשים לב כי מסעיף ב' קיימת פונקציה $g: n times n -> n dot.c n$ חחע"ל $g circle.tiny psi: (m dot.c m) + 1 -> n dot.c n$ היא חח"ע כהרכבה של שתי חח"ע \
נזכר במשפט הבא
$
  forall r,s in omega. r subset.eq s <==> exists f in cal(F)_(r,s). f "חח\"ע"
$
ולכן $(m dot.c m) + 1 subset.eq n dot.c n$, בנוסף, מכיוון שלכל $k in omega. k subset k+1$ מתקיים
$
  m dot.c m subset (m dot.c m) + 1 subset.eq n dot.c n
$
נזכר בעוד משפט
$
  forall r,s in omega. r in s <==> r subset s
$
ולכן
$
  m dot.c m in n dot.c n
$
=== $q$ חח"ע
יהיו $r,s in omega$ כך ש-$q(r) = q(s)$ נחלק למקרים
==== $r = s$
אם $r = s$ סיימנו
=== $r in s$
מהחלק הראשון של הסעיף אנחנו יודעים ש-$r dot.c r in s dot.c s$, לכן $q(r) in q(s)$, בסתירה לכך ש-$q(r)=q(s)$, לכן מצב זה אינו אפשרי
=== $s in r$
מהחלק הראשון של הסעיף אנחנו יודעים ש-$s dot.c r in s dot.c s$, לכן $q(s) in q(r)$, בסתירה לכך ש-$q(r)=q(s)$, לכן מצב זה אינו אפשרי
הראינו שאם $q(r) = q(s)$ אזי $r = s$, לכן $q$ חח"ע
= שאלה 2
== סעיף א'
תהי
$
  S = {k in omega:exists n in omega. k = n dot.c n}
$
הוכיחו ש-$S$ אין סופית
== סעיף ב'
תהי
$
  T = {(m,n) in omega times omega: m in n}
$
הוכיחו כי $T approx omega times omega$
= פתרון 2
== סעיף א'
נראה כי $S$ שוות עוצמה ל-$omega$, ולכן אינסופית
=== $S$ קאש"ע $omega$
נתבונן בפונקציה
$
  I_omega|_S: S -> omega
$
הצמצום של פונקציית הזהות של $omega$ ל-$S$, ניתן לעשות זאת כי $S$ מוגדרת בהפרדה מ-$omega$ ולכן $S subset.eq omega$\
פונקציית הזהות היא חחע"ל ובפרט חח"ע
=== $omega$ קאש"ע $S$
בשאלה $1$ סעיף ד' הראינו כי הפונקציה $q: omega -> omega quad q(n) = n dot.c n$ היא פונקציה חח"ע,
ומהגדרת $S$ ואקסיומת ההיקף מתקיים $q[omega] = S$, לכן $q:omega -> S$ חח"ע
=== שוויון עוצמות
הראינו כי $omega$ קאש"ע ל-$S$ וגם $S$ קאש"ע ל-$omega$, לכן ממשפט קנטור (שרדר) ברשנטיין $omega$ ש"ע ל-$S$ ולכן $S$ אינוספית\
כנדרש\
$qed$
== סעיף ב'
=== $T$ קאש"ע $omega times omega$
גם כאן, כמו בסעיף א', $T$ מוגדרת בהפרדה מ-$omega times omega$, ולכן פונקציית הזהות של $omega times omega$ בצמצום ל-$T$ היא פונקציה חח"ע מ-$T$ ל-$omega times omega$
=== $omega times omega$ קאש"ע ל-$T$
נגדיר
$
  f: omega times omega -> T\
  f((a,b)) = (a,a+b+1)
$
אכן מדובר בפונקציה שכן לכל $(a,b) in omega times omega$ קיים ויחיד $(a,a+b+1)$, וגם מתקיים $a in a + b+1$ ולכן $(a,a+b+1) in T$\
נראה כי $f$ חח"ע\
יהיו $(a_1,b_1), (a_2,b_2)$ כך ש-$f(a_1,b_1)= f(a_2,b_2)$, כלומר $(a_1,a_1+b_1+1)= (a_2,a_2+b_2+1)$\
משוויון זוגות סדורים אכן מתקיים $a_1 = a_2$ לכן
$
  b_1 + a_2 + 1 = b_2 + a_2 + 1
$
מחוק הצמצום מתקיים
$
  b_1 = b_2
$
וכעת משוויון זוגות סדורים (הצד השני של האמ"מ) נקבל
$
  a_1 = a_2 and b_1 = b_2 <==> (a_1, b_1) = (a_2,b_2)
$
לכן הזוגות שווים ו-$f$ חח"ע\
=== שוויון עוצמות
הראינו כי $omega times omega$ קאש"ע ל-$T$ וגם $T$ קאש"ע ל-$omega times omega$, לכן ממשפט קנטור (שרדר) ברשנטיין $omega times omega$ ש"ע ל-$T$\
כנדרש\
$qed$
