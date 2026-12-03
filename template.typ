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

// Hulp functie voor het halen van een specifieke sprite
#let sprite(name, style: "", class: "") = {
  html.elem(
    "svg",
    attrs: (
      viewbox: "0 0 16 16",
      width: "16",
      height: "16",
      style: style,
      class: class,
    ),
    {
      html.elem("use", attrs: (href: "/static/images/_sheet.svg#" + name))
    },
  )
}

// Genereert de nav bar met daarin de X laatste writeups
#let nav() = context {
  let blogs = all-writeups().slice(0, count: 3)
  let nav = html.nav({
    html.span[
      *whoami*
      #sprite("term", style: "color: var(--c-yellow);")
    ]
    html.a(href: "/")[neofetch]

    html.hr()
    html.span[
      *Writeups*
      #sprite("htb")
    ]
    for b in blogs {
      html.a(href: b.path, b.title)
    }
    html.a(href: "/writeups.html")[alle writeups]
  })

  {
    html.div(class: "nav-desktop", {
      sprite("side", class: "nav-decoration")
      nav
    })
    html.details(class: "nav-mobile", {
      nav
      html.summary[
        #sprite("koekje")
        #sprite("side", class: "nav-decoration")
      ]
    })
  }
}

#let page(body, shownav: true) = {
  html.html({
    html.head({
      html.meta(
        name: "viewport",
        content: "width=device-width, initial-scale=1.0",
      )
      html.link(rel: "icon", href: "/static/images/cookie.svg")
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
          if document.keywords != none and array.len(document.keywords) > 0 {
            html.span(style: "margin-left: 1em; font-style: italic;")[
              \[#document.keywords.join(", ")\]
            ]
          }
        }
      })
      body
    })
  })
}

