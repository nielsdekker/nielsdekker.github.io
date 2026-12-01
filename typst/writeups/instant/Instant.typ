#import "/template.typ": article

#document(
  "/writeups/instant.html",
  title: "Instant",
  date: datetime(year: 2025, month: 1, day: 8),
  keywords: ("linux", "medium"),
)[
  #show: article

  Via de website is een APK te downloaden en deze kan via apktool uitgelezen
  worden.

  In de data kom ik het volgende tegen:

  - Een subdomein genaamd `mywalletv1.instant.htb`
  - Een autorisatie token
    `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MSwicm9sZSI6IkFkbWluIiwid2FsSWQiOiJmMGVjYTZlNS03ODNhLTQ3MWQtOWQ4Zi0wMTYyY2JjOTAwZGIiLCJleHAiOjMzMjU5MzAzNjU2fQ.v0qyyAqDSgyoNFHU7MgRQcDA0Bw99_8AEXKGtWZ6rYA`
  - Met `rg` ook de volgende endpoints:
    - `/api/v1/initiate/transaction`
    - `/api/v1/confirm/pin`
    - `/api/v1/register`
    - `/api/v1/view/profile`
    - `/api/v1/login`
  - Verder zoeken en ik vind ook `swagger-ui.instant.htb`

  = Swagger

  Swagger UI toont een stapel API endpoints inclusief de endpoints die een token
  nodig hebben. Degene die voor nu er uit springt zijn de `/view/logs/` en
  `/read/log` endpoints, mogelijk dat hier een LFI inzit.

  - Met `/view/logs` krijg ik ook het path terug met daarin een user:
    `/home/shirohige`
  - `/read/log` verwacht een log file name en hier zit een LFI in

  Met deze informatie is het mogelijk om te kijken of er misschien een ssh
  private key aanwezig is door een call te maken om
  `/home/shirohige/.ssh/id_rsa` op te halen. En gelijk de SSH key te pakken
  waarmee ik toegang heb tot deze user.

  = Privesc

  In de `instant.db` file die gebruikt wordt door de service die draait is een
  password hash te vinden:
  `pbkdf2:sha256:600000$I5bFyb0ZzD69pNX8$e9e4ea5c280e0766612295ab9bff32e5fa1de8f6cbb6586fab7ab7bc762bd978`

  Hier kwam verder niks uit maar met verdere enumeratie vind ik een
  `/opt/backup/putty_session.dat` bestand uit. Met #link(
    "https://github.com/RainbowCache/solar_putty_crack",
  )[sp_crack] is dit te kraken.

  Hiermee staat een root login met wachtwoord `12**24nzC!r0c%q12` in.
]
