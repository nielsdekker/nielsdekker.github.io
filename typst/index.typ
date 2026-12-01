#import "/template.typ": article

#document(
  "index.html",
  title: "Hallo wereld",
)[
  #show: article

  = Dit is de index

  Code blocks test

  ```go
  func foo() string {
    return ""
  }
  ```
]
