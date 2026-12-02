#import "/template.typ": page, sprite

#document(
  "index.html",
  title: "Hallo wereld",
)[
  #show: page



  #html.pre(class: "neofetch", {
    html.div(class: "neofetch-left", { sprite("cookie") })
    html.div(class: "neofetch-right", {
      html.span(style: "color: var(--c-blue)", {
        sprite("git")
        link("https://github.com/nielsdekker")[Github]
      })
      html.span(style: "color: var(--c-green)", {
        sprite("htb")
        link(
          "https://profile.hackthebox.com/profile/019c80bb-4abc-73a3-9b42-4640fc557e3b?utm_medium=copy_url",
        )[Hack the box]
      })
    })
  })
]
