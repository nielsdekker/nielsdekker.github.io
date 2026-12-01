#import "/template.typ": all-writeups, page

#document(
  "writeups.html",
  title: "Writeups",
)[
  #page(context {
    html.div(class: "writeup-container", {
      let determine-class(keywords) = {
        let classes = ()
        if keywords.contains("linux") {
          classes.push("writeup-linux")
        }
        if keywords.contains("easy") {
          classes.push("writeup-easy")
        }
        if keywords.contains("medium") {
          classes.push("writeup-medium")
        }
        if keywords.contains("hard") {
          classes.push("writeup-hard")
        }
        if keywords.contains("insance") {
          classes.push("writeup-insane")
        }

        return classes
      }

      for b in all-writeups() {
        html.a(href: b.path, class: determine-class(b.keywords), {
          b.title
          b.keywords.join(", ")
          b.date.display("[year]-[month]-[day]")
        })
      }
    })
  })
]
