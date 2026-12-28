#import "@preview/catppuccin:1.1.0": catppuccin, flavors
#import "@preview/iridis:0.2.0"
#import "@preview/cetz:0.5.3"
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
  #text(size: 18pt)[גיליון 6]

  #v(1cm)
  #text(size: 14pt)[יונתן אבידור - 214269565]
]
#pagebreak()
#outline()
#pagebreak()
נסמן $A approx B$ אם $A$ ו-$B$ שוות עוצמה, $A prec.eq B$ אם קיימת פונקציה חד-חד-ערכית מ-$A$ ל-$B$, ו-$A tilde.equiv B$  אם $A$ ו-$B$ דומות כקבוצות סדורות.
= שאלה 1 <q1>
== סעיף א'
יהיו $U subset.eq V$ ו-$C != emptyset$. הוכיחו בעזרת חוקי חשבון העוצמות ש-$C^U prec.eq C^V$
== סעיף ב'
יהיו $A prec.eq B$ ו-$C prec.eq D$, כאשר $C != emptyset$. הסיקו מסעיף א' כי
$
  C^A prec.eq D^B
$
== סעיף ג'
תנו דוגמה המראה שלא ניתן להשמיט את ההנחה $C != emptyset$ מסעיף ב'.
= פתרון 1
== סעיף א'
נשים לב כי מכיוון ש-$U subset.eq V$ מתקיים $V=U union.sq (V without U)$, ולכן מחשבון עוצמות
$
  C^(V) approx C^(U) times C^(V without U)
$
כעת נוכיח כי $C^U prec.eq C^(U) times C^(V without U)$ בכך שנבנה פונקציה חח"ע\
נשים לב כי $C != emptyset$ לכן בהכרח קיימת פונקציה $g: V without U -> C$, כעת נגדיר
$
  F:C^U ->C^U times C^(V without U)\
  (f: U -> C) mapsto (f, g)
$
נראה כי $F$ חח"ע,
יהיו $f_1, f_2 in C^U$ כך ש-$F(f_1)=F(f_2)$\
כלומר $(f_1,g) = (f_2,g)$, משוויון זוגות סדורים נקבל כי $f_1 = f_2$ ואכן מדובר בפונקציה חח"ע.\
מצאנו פונקציה חח"ע $F in(C^U times C^(V without U))^(C^U)$ לכן $C^U prec.eq C^(U) times C^(V without U)$\ מטרנזיטיביות שוויון עוצמות ומכך ש$approx$ הוא תנאי חזק יותר מ-$prec.eq$ נקבל כי
$
  C^U prec.eq C^U times C^(V without U) approx C^V ==> C^U prec.eq C^V
$
כנדרש\
$qed$
== סעיף ב'
על פי הנתון ש-$A prec.eq B$, קיימת פונקציה $f:A->B$ חח"ע, נסמן $U = f[A]subset.eq B$, ואז הצמצום $f :A->U$ היא חחע"ל ולכן $A approx U$, מחשבון עוצמות זה גורר כי $C^A approx C^U$\
$C != emptyset, U subset.eq B$ ולכן אפשר להשתמש סעיף א' ולקבל כי
$
  C^U prec.eq C^B
$
מטרנזיטיביות נקבל כי
$
  C^A approx C^U prec.eq C^B ==> C^A prec.eq C^B
$
מהנתון כי $C prec.eq D$, קיימת פונקציה $g:C->D$ חח"ע.\
נגדיר פונקציה
$
  Phi: C^B -> D^B\
  phi : B -> C mapsto g circle.tiny f
$
נראה כי $Phi$ חח"ע\
יהיו $phi_1,phi_2 in C^B$ כך ש-$Phi(phi_1) =Phi(phi_2)$
$
  Phi(phi_1) = Phi(phi_2) ==> forall b in B.g(phi_1(b)) = g(phi_2(b))\
  underset(==>, g" חח\"ע ") forall b in B. phi_1 (b) = phi_2 (b) ==> phi_1 = phi_2
$
לכן $Phi$ אכן חח"ע.\
הראינו כי קיימת פונקציה חח"ע $C^B -> D^B$, לכן $C^B prec.eq D^B$, מטרנזיטיביות נקבל
$
  C^A prec.eq C^B prec.eq D^B ==> C^A prec.eq D^B
$
== סעיף ג'
עבור $C=emptyset$, ניקח $A=0=emptyset, B={1}, D=0=emptyset$
$
  A prec.eq B
$
שכן הפונקציה הריקה $emptyset:emptyset -> {1}$ היא חח"ע
$
  C prec.eq D
$
שכן הן אותה קבוצה, גם כאן עם שימוש בפונקציה הריקה\
נשים לב כי $C^A=emptyset^emptyset={emptyset}$, וגם כי $D^B = emptyset^{1}=emptyset$ (שכן אין פונקציות בין ${1}$ לבין $emptyset$)\
אולם
$
  {emptyset} prec.eq.not emptyset
$
שכן אין פונקציות בין ${emptyset}$ לבין $emptyset$, בפרט אין פונקציות חח"ע
2
#pagebreak()
= שאלה 2
תהי $(A,<)$ קבוצה סדורה לינארית, ויהי $tilde$ יחס שקילות על $A$. קבוצה $C subset.eq A$ נקראת *קמורה* אם
$
  forall x,z in C, forall y in A. (x<y and y<z) ==> y in C
$
נגדיר יחס על קבוצת המנה: לכל $C,D in A \/ ~$
$
  C<' D <==> (C != D and (exists x in C, exists y in D. x<y))
$
הנוסחה מגדירה יחס, אך הוא אינו בהכרח יחס סדר.
== סעיף א'
הוכיחו ש-$<'$ הוא יחס סדר אם ורק אם כל מחלקת שקילות קמורה. הוכיחו שבמקרה זה הסדר על קבוצת המנה לינארי.
== סעיף ב'
נניח שכל מחלקות השקילות קמורות וש-$(A,<)$ סדורה היטב.\ הוכיחו שגם $(A\/tilde,<')$ סדורה היטב.
= פתרון 2
== סעיף א'
=== $==>$
נניח כי $<'$ הוא יחס סדר.\
יהיו $x,z in A$, כך ש-$x tilde z$, ונסמן את מחלקת השקילות שלהם ב-$C$.\
יהי $y in A$ כך ש- $x<y$ וגם $y<z$, נסמן את מחלקת השקילות שלו ב-$D$\
נניח בשלילה כי $y in.not C$ (כלומר $C!=D$)\
מכיוון ש-$x<y$ כאשר $x in C, y in D$, מהגדרת $<'$, נקבל כי $C<' D$ \
מכיוון ש-$y<z$, כאשר $y in D, z in C$, מהגדרת $<'$, נקבל כי $D <'C$\
קיבלנו סתירה לתכונת האי-סימטריות של יחס סדר (נובעת מטרנזיטיביות ואי-רפלקסיביות)\
לכן בהכרח $y in C$.\
קיבלנו כי
$
  forall C in A \/ tilde, forall x,z in C , forall y in A. (x < y <z ==>y in C)
$
=== $<==$
נניח כי כל מחלקות השקילות של $(A,tilde)$ הן קמורות.\
יהיו $C,D,E in A$ כך ש $D<' E and C <' D$\
מהגדרת $<'$, קיימים $x in C, y in D$ כך ש-$x<y$. בנוסף, קיימים $w in D, z in E$ כך ש-$w<z$.\
נחלק למקרים לפי $w,y$, ונשים לב כי לא ייתכן ש-$w,y$ לא עומדים ביחס $<$, שכן $<$ הוא יחס לינארי
==== $y=w$
אזי  מכיוון ש-$<$ הוא יחס סדר לינארי $x<y and y<z ==> x<z$ ולכן $C<'E$
==== $y<w$
$
  z>w>y>x ==> z > x ==> C<'E
$
==== $w<y$
אזי $w<z$, $w<y<x$ נחלק שוב למקרים (וגם כאן, מדובר בכל המקרים, שכן $<$ הוא יחס סדר לינארי)


===== $w<y<z$
#cetz.canvas({
  import cetz.draw: *

  let pts = (
    (1, $x$),
    (2.5, $w$),
    (4, $y$),
    (5.5, $z$),
  )

  line((0, 0), (6.5, 0), stroke: 1.2pt + flavors.mocha.colors.subtext1.rgb, mark: (end: ">"))
  for (pos, label) in pts {
    line((pos, 0.15), (pos, -0.15), stroke: 1pt + flavors.mocha.colors.subtext1.rgb)
    content((pos, -0.5), text(fill: flavors.mocha.colors.text.rgb, label))
  }
})

אזי $x<y<z$ ושוב $C<E'$
===== $w<z<y$
#cetz.canvas({
  import cetz.draw: *

  let pts = (
    (1, $x$),
    (2.5, $w$),
    (4, $z$),
    (5.5, $y$),
  )

  // Main number line
  line((0, 0), (6.5, 0), stroke: 1.2pt + flavors.mocha.colors.subtext1.rgb, mark: (end: ">"))

  // Ticks and labels
  for (pos, label) in pts {
    line((pos, 0.15), (pos, -0.15), stroke: 1pt + flavors.mocha.colors.subtext1.rgb)
    content((pos, -0.5), text(fill: flavors.mocha.colors.text.rgb, label))
  }

  line((2.5, 0.25), (5.5, 0.25), stroke: (paint: flavors.mocha.colors.red.rgb, dash: "dashed"))
})
אזי מכיוון ש-$D$ קמורה, $z in D$, אולם מחלקות שקילות הן זרות, ולכן סתירה (שכן מהגדרה, $z in E$). לכן סיטואציה זו לא תתכן.\
הראינו שלכל מקרה שהוא, $C<'E$ ומכאן $<'$ הוא יחס טרנזיטיבי.\
מהגדרת $<'$, לכל $(C,D) in <'$ מתקיים $C != D$ ולכן $<'$ הוא יחס אי-רפלקסיבי\
הראינו כי $<'$ הוא יחס טרנזיטיבי ואי-רפלקסיבי ולכן לפי הגדרה הוא יחס סדר.\
משרירותיות $C,E$ הראינו שכל שתי מחלקות שקילות עומדות ביחס, לכן היחס לינארי
== סעיף ב'
מסעיף א', מכיוון שכל מחלקות השקילות הן קמורות, $<'$ הוא יחס סדר על $A \/ tilde$, נראה כי הוא סדר טוב.\
תהא $emptyset != X subset.eq A\/ ~$, נגדיר $U= union.big X subset.eq A$.\
מכיוון ש-$(A,<)$ סדורה היטב, ו-$U != emptyset subset.eq A$ ($U$ היא איחוד של קבוצה לא ריקה של קבוצות לא ריקות, ולכן לא ריקה), נקבל כי קיים $m in U$ מינימום.\
נסמן $M= [m]_tilde in X$ ונטען כי $M$ הוא איבר המינימום של $X$.\
יהי $C != M in X$, ויהי $c in C$.\
מאחר ש-$c in U$, ו-$m = min(U)$, בהכרח מתקיים $m<=c$, אומנם $c in C != M$, לכן מכיוון שמחלקות שקילות הן זרות $c != m$ ולכן $m< c$.\
מהגדרת $<'$ , נקבל כי $M<'C$. הראינו כי לכל $C!=M in X$, $M<'C$, לכן $M$ הוא המינימום של $X$.\
משרירותיות $X$, קיבלנו כי לכל תת-קבוצה לא ריקה של $A \/ tilde$ קיים מינימום, לכן $(A \/ tilde, <')$ סדורה היטב.
#pagebreak()
= שאלה 3
== סעיף א'
יהיו $A,B,C$ קבוצות סדורות היטב. הוכיחו באמצעות אינדוקציה שלמה את חוק הצמצום משמאל:
$
  A+B tilde.equiv A+C==> B tilde.equiv C
$
== סעיף ב'
האם מתקיים גם חוק הצמצום מימין? כלומר האם לכל קבוצות סדרות היטב שאינן ריקות $A,B,C$ מתקיים
$
  A+C tilde.equiv B+C==> A tilde.equiv B
$
= פתרון 3
== סעיף א'
נתון כי $A+B tilde.equiv A+C$ ולכן קיים דמיון סדר $f:A+B->A+C$\
תחיל בטענת עזר
=== טענת עזר
$
  forall a in A. f(a) = a
$
=== הוכחת טענת העזר
נגדיר את הקבוצה הבאה
$
  S= {a in A: f(a) = a}subset.eq A
$
ונראה כי היא אינדוקטיבית
יהי $a in A$, נניח כי $R_a subset.eq S$, נרצה להראות כי $a in S$\
נניח בשלילה כי $f(a)<a$ מאחר ש-$a in A$, וכל איבר ב-$C$ גדול מכל איבר ב-$A$, כל איבר ב-$A+C$ אשר קטן מ-$a$ בהכרח מגיע מ-$A$. לכן $f(a)in A$, נסמן $x=f(a)$, מכיוון ש-$x<a$, $x in R_a subset.eq S$ ולכן $x in S$, כלומר $f(x) = x$\
נזכר כי $x=f(a)$, כלומר $f(x)=f(a)$, אולם $x<a$, ובפרט $x!= a$, קיבלנו כי קיימים שני מקורות שונים עם אותה תמונה, בסתירה להיות $f$ חח"ע.\
כעת נניח בשלילה כי $a<f(a)$ .\
מכיוון ש-$f$ על $A+C$ו-$a in A subset.eq A+C$ , קיים $y in A+B$ כך ש-$f(a)=y$\
כיוןן ש-$f$ שומר סדר ו-$f(y)<f(a)$, בהכרח $y<a$, מכיוון ש-$y<a, a in A$, בהכרח $y in A$ (שכן איברי $A$ קודמים לכל איברי $B$), לכן מהנחת האינדוקציה $y=f(y)$, קיבלנו כי $y=f(y)=a$ בסתירה לכך ש-$y<a$\
מכך ש-$<$ הוא סדר טוב הוא בפרט לינארי ולכם אם לא מתקיים $a<f(a)$ וגם לא מתקיים $f(a)<a$, בהכרח מתקיים $a=f(a)$
=== הוכחת הסעיף
הראינו ש-$f[A]=A$, מכיוון ש-$f:A+B->A+C$ היא חחע"ל, הצמצום שלה ל-$B$ היא פונקציה ל-$C$, כלומר $f|_(B):B->C$, והיא גם חחע"ל. מאחר ש-$f$ שומרת סדר גם $f|_B$, לכן היא דמיון סדר ומכאן $B tilde.equiv C$\
כנדרש\
$qed$
== סעיף ב'
לא! נספק דוגמה נגדית\
$
  A = 1\
  B= 2\
  C= omega\
  > = in
$
כולן קבוצות סדורות היטב שאינן ריקות, מתקיים
$
  A+C tilde.equiv omega\
  B+C tilde.equiv omega
$
לכן חוק הצמצום מימין מתקבל נקבל כי $A tilde.equiv B$, כלומר שקיים דמיון סדר $f:A->B$, בפרט $f$ חחע"ל, וזה לא אפשרי שכן $A approx.not B$.
