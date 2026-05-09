#set page(paper: "a4",
 margin:(0mm),
 flipped: true

)
#set text(size: 12pt)
#show heading.where(level: 1): set text(size: 18pt, tracking: 2pt, weight: 700)
#show heading.where(level: 1): set par(leading: 0.3em)

// DATA INPUT FROM CSC FILE

#let dishes = csv("dishes.csv")


// REUSABLE DISH CARD

#let dish_card(title, desc) = rect(
  height: 55mm,
  width: 95mm,
  inset: 5mm,
  stroke: 2pt,
  radius: 8mm,
)[
  #align(center)[
    #text(size: 14pt, weight: 700)[#title]
    #line(length: 80%, stroke: 1mm)

    #v(3mm)

    #emph(desc)
  ]
]

// SPLIT INTO PAGES

#let split_pages(arr, size) = {
  let out = ()

  let i = 0
  while i < arr.len() {
    let end = calc.min(i + size, arr.len())
    out = (..out, arr.slice(i, end))
    i = i + size
  }
  out
}
// RENDER PAGES
#let pages = split_pages(dishes, 4)
#for page in pages {
  grid(
    columns: (125mm, 125mm),
    rows: (85mm, 85mm),
    stroke: (paint: black, thickness: 1pt, dash: ("dot", 3mm)),
    align: center + horizon,
    ..page.map(item =>
      dish_card(item.at(0), item.at(1))
    )
  )
  pagebreak()
}
