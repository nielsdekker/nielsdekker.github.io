#import "/template.typ": article

#document(
  "/writeups/keeper.html",
  title: "Keeper",
  date: datetime(year: 2023, month: 9, day: 22),
  keywords: ("linux", "easy"),
)[
  #show: article

  Op poort 80 is een redirect naar `tickets.keeper.htb`, op deze pagina staat
  v4.4.4 van _request tracker_. Kijkend naar mogelijk standaard logins vind ik
  `root:password` en hiermee ook toegang tot de request tracker!

  Rondkijkend in deze applicatie kom ik een aantal interessante tickets tegen:

  ```
  I have saved the file to my home directory and removed the attachment for security reasons.

  Once my investigation of the crash dump is complete, I will let you know.
  ```

  #quote[
    Wat suggereert dat er een attachment met belangrijke info aanwezig is in de
    home folder
  ]

  Maar de volgende comment voor `lnorgaard` is interessanter:

  ```
  New user. Initial password set to Welcome2023!
  ```

  `lnorgaard:Welcome2023!` Werkt voor SSH!

  = PrivEsc

  In de home folder kom ik inderdaad een interessant bestand tegen, namelijk een
  `keepass.dmp` file. #link(
    "https://github.com/vdohney/keepass-password-dumper",
  )[Keepass-password-dumper] is een tool om dit uit te lezen. Als ik dit draai
  krijg ik de volgende data:

  ```
  Password candidates (character positions):
  Unknown characters are displayed as "\u25cf"
  1.:     \u25cf
  2.:     �, �, ,, l, `, -, ', ], �, A, I, :, =, _, c, M,
  3.:     d,
  4.:     g,
  5.:     r,
  6.:     �,
  7.:     d,
  8.:      ,
  9.:     m,
  10.:    e,
  11.:    d,
  12.:     ,
  13.:    f,
  14.:    l,
  15.:    �,
  16.:    d,
  17.:    e,
  Combined: \u25cf{�, �, ,, l, `, -, ', ], �, A, I, :, =, _, c, M}dgr�d med fl�de
  ```

  Niet het meest duidelijke maar werkbaar, als ik `dgr�d med fl�de` in google
  plak krijg ik `r�dgr�d med fl�de` terug als suggestie, wat een traditioneel
  gerecht is. Dit proberen als wachtwoord werkt ook voor keepass!

  = PrivEsc

  In Keepass staan twee interessante notes:

  - Een wachtwoord voor de root user `F4><3K0nd!`
  - Een `putty` key file

  Het wachtwoord werkt jammer genoeg niet voor root maar het omzetten van de
  putty key file naar een private key geeft wel SSH toegang als de root user.
]
