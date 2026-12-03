#import "/template.typ": page, sprite

#document(
  "index.html",
  title: "neofetch",
)[
  #show: page

  #html.pre(class: "neofetch", {
    html.div(class: "neofetch-left", { sprite("cookie") })
    html.div(class: "neofetch-right", {
      html.h1()[Niels Dekker]
      html.div(class: "neofetch-right-overview", {
        html.span[Uptime]
        html.span[Sinds 1991]
        html.span[Mail]
        html.span[Zie URL]
        // Git
        html.span[Current branch]
        link("https://github.com/nielsdekker")[Github #sprite("git")]
        // HTB
        html.span[Hacker rank]
        link(
          "https://profile.hackthebox.com/profile/019c80bb-4abc-73a3-9b42-4640fc557e3b",
        )[Hack the box #sprite("htb")]
      })
    })
  })
]
