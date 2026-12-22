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
יהיו $A prec.eq B$ ו-$C prec.eq D$, כאשר כאשר $C != emptyset$. הסיקו מסעיף א' כי
$
C^A prec.eq D^B
$
== סעיף ג'
תנו דוגמה המראה שלא ניתן להשמיט את ההנחה $C != emptyset$ מסעיף ב'.
= פתרון 1
== סעיף א'
נשים לב כי מכיוון ש-$U subset.eq V$ מתקיים $V=U union.sq (V without U)$
== סעיף ב'
== סעיף ג'
#pagebreak()