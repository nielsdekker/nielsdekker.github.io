#import "/template.typ": all-writeups, page, sprite

#document(
  "writeups.html",
  title: "Writeups",
)[
  #page(context {
    html.div(class: "writeup-container", {
      let determine-class(keywords) = {
        let classes = ()
        if keywords.contains("easy") {
          classes.push("writeup-easy")
        }
        if keywords.contains("medium") {
          classes.push("writeup-medium")
        }
        if keywords.contains("hard") {
          classes.push("writeup-hard")
        }
        if keywords.contains("insane") {
          classes.push("writeup-insane")
        }

        return classes
      }

      for b in all-writeups() {
        html.a(href: b.path, class: determine-class(b.keywords), {
          html.header({
            b.title
            html.time(
              b.date.display("[year]-[month]-[day]"),
              datetime: b.date,
            )
          })
          if b.keywords.contains("linux") {
            sprite("tux")
          } else if b.keywords.contains("windows") {
            sprite("windows")
          } else {
            sprite("htb")
          }
        })
      }
    })
  })
]
