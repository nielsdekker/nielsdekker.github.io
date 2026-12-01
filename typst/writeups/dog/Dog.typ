#import "/template.typ": article

#document(
  "/writeups/dog.html",
  title: "Dog",
  date: datetime(year: 2025, month: 12, day: 4),
  keywords: ("linux", "easy"),
)[
  #show: article

  Op het eerste gezicht een vrij simpele webpagina met weinig interactiviteit.
  Wat wel aanwezig is is een login pagina. Met `ffuf` en een username wordlist
  kunnen we snel een user achterhalen die bestaat. Namelijk `john`.

  #quote[De pagina geeft aan of een username valide is of niet]

  Hierna worden we wel geblokt omdat er teveel pogingen zijn gedaan. Het is dus
  goed mogelijk dat er nog meer namen zijn.

  Via de post history komen we ook achter de naam: `dogBackDropSystem`. Wat
  schijnbaar ook een valide user is.

  = Brute force password

  Het lijkt er op dat er een ip-blok zit op het brute-forcen van een wachtwoord.
  Dit is dus geen goede attack-vector. (_Het is bijna nooit een attack vector
  met HTB_).

  = FFUF common.txt

  Een wordlist die ik te weinig gebruik is de `common.txt`, het lijkt er op dat
  er een hele stapel open staat qua git en file folders.

  Hierin vinden we twee dingen die interessant zijn, een user genaamd
  `tiffany@dog.htb` en een wachtwoord voor de database namelijk
  `BackDropJ2024DS2024`. Dit is ook het wachtwoord voor `tiffany@dog.htb` als we
  proberen in te loggen op de website en nu hebben we dus admin access.

  ```
  tiffany@dog.htb:BackDropJ2024DS2024
  ```

  = RCE

  Met de login hebben ik een RCE te pakken waarbij we een eigen shell kunnen
  uploaden (_een standard "upload plugin" met een php revshell erin_). De shell
  die terugkomt is als de `www-data` gebruiker die weinig rechten heeft. Wel kan
  ik bij de database waar meerdere usernames en password-hashes in staan.

  Terwijl hashcat draait gekeken of het wachtwoord voor meer werd hergebruikt en
  het lijkt er op dat `johncusack` ook hetzelfde `BackDropJ2024DS2024`
  wachtwoord gebruikt.

  ```bash
  ssh johncusack@dog.htb
  ```

  = Privesc

  De `johncusack` user mag `bee` met root rechten uitvoeren. Nu heeft deze
  applicatie ook de mogelijkheid om een willekeurig PHP script uit te voeren. We
  kunnen dus onze rce upload die we eerder hebben gebruikt hiervoor gebruiken om
  een root revshell te krijgen.
]
