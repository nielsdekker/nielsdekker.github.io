#let all-writeups() = {
  return query(document)
    .filter(e => e.path.starts-with("/writeups/"))
    .sorted(by: (a, b) => {
      if type(a.date) == datetime and type(b.date) == datetime {
        a.date > b.date
      } else {
        type(a.date) == datetime
      }
    })
}

#let nav() = context {
  let blogs = all-writeups().slice(0, count: 3)

  html.nav({
    html.a(href: "/")[Home]
    html.span[Blogs]
    for b in blogs {
      html.a(href: b.path, b.title)
    }
  })
}

#let page(body, shownav: true) = {
  html.html({
    html.head({
      html.title(context document.title)
      html.link(
        rel: "stylesheet",
        href: "/static/style.css",
      )
    })
    html.body({
      if shownav { nav() }
      html.main(body)
    })
  })
}

#let article(body) = {
  metadata((
    type: "article",
    date: context document.date,
    title: context document.title,
    label: label("lbl"),
  ))

  page({
    html.article({
      html.header({
        html.h1(context document.title)
        context {
          if type(document.date) == datetime {
            html.time(
              document.date.display("[year]-[month]-[day]"),
              datetime: document.date,
            )
          }
        }
      })
      body
    })
  })
}
