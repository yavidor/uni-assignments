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
#outline()
#pagebreak()
= שאלה 1 <q1>
בתרגול הגדרנו את החיבור באמצעות משפט הרקורסיה, כך שלכל $u,v in omega$ מתקיים
$
  u+0 = u, quad u + (v+1) = (u+v)+1
$
הוכחנו שהחיבור הסוציאטיבי, ושפעולת העוקב חד-חד-ערכית. בכל סעיף ניתן להשתמש בסעיפים הקודמים, אך אין להניח קומוטטיביות לפני סעיף ג.
== סעיף א'
הראו ש-$0$ הוא איבר ניטרלי לחיבור שוהוא האיבר הינטרלי היחיד.
== סעיף ב'
הוכיחו כי לכל $u,v in omega$ מתקיים $(u+1)+v=(u+v)+1$
== סעיף ג'
הוכיחו כי לכל $u, v in omega$
מתקיים $u+v=v+u$
== סעיף ד'
הוכיחו את חוק הצמצום: לכל $u,v,w in omega$, אם $v+w = u+w$ אז $u=v$
= פתרון 1
#pagebreak()
= שאךה 2
== סעיף א'
הוכיחו באמצעות עקרון האינדוקציה השלמה שלכל קבוצה לא ריקה $B subset.eq omega$ קיים $n in B$ כך ש-$N inter B = emptyset$. כלומר ל-$B$ יש איבר קטן ביותר.
== סעיף ב'
הסיקו שלא קיימת פונקציה $f:omega->omega$ המקיימת
$
  forall n in omega. f(n+1) in f(n)
$
= פתרון 2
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
  G(0) = Delta_A union R union R^(-1) quad G(n+1) = G(n) union (G(n) circle.small G(n))
$
ציינו את קבוצת הערכים, הערך ההתחלתי ופונקציית המעבר, ונמקו את קיומה של פונקציית המעבר כקבוצה. בהמשך נסמן $R_n = G(n)$
== סעיף ב'
הוכיחו שלכל $n in omega$ היחס $R_n$ רפלקסיבי וסימטרי, ושלכל $n, m in omega$ עם $n<=m$ מתקיים $R_n subset.eq R_m$.
== סעיף ג'
נגדיר $E=union.big G[omega]$. נמקו מדוע $E$ היא קבוצה, והוכיחו שהיא יחס שקילות על $A$ המכיל את $R$.
== סעיף ד'
הוכיחו שלכל יחס שקילות $Q$ על $A$ המכיל את $R$ מתקיים $E subset.eq Q$. כלומר, $E$ הוא יחס השקילות הקטן ביותר על $A$ המכיל את $R$.
= פתרון 3

