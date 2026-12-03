#set smartquote(enabled: false)
#set raw(theme: "/syntax.tmTheme")
#set quote(block: true)
#show link: it => {
  if (
    target() == "html" and type(it.dest) == str and it.dest.starts-with("http")
  ) {
    html.a(
      href: it.dest,
      target: "_blank",
      rel: ("noopener", "noreferrer"),
    )[#it.body]
  } else {
    it
  }
}
