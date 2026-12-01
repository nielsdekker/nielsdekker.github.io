#import "/template.typ": article

#document(
  "/writeups/facts.html",
  title: "Facts",
  date: datetime(year: 2026, month: 2, day: 5),
  keywords: ("linux", "easy"),
)[
  #show: article

  Rond klikken op de pagina toont niet echt dingen om te exploiteren, er zijn
  wel comments maar het lijkt er niet op dat ik zelf comments kan plaatsen. Met
  fuzzing en nmap vind ik wel het volgende:

  - Poort 54321 die open staat
  - Een `/admin` met daarop `Camaleon CMS`

  = Camaleon

  Voor Camaleon kan ik een account aanmaken en registreren. Dit is wel een
  account zonder enige admin rechten. Met CVE-2025-2304 is het wel mogelijk om
  admin rechten aan mijzelf toe te wijzen.

  Eenmaal admin zie ik dat er een file-storage is ingesteld via S3. De secret en
  key hiervan zijn te gebruiken om de bucket op poort 54321 te benaderen. Hierin
  is een `/internal` folder waar een SSH-key in staat.

  = SSH

  De SSH key is niet de gouden oplossing die ik hoopte, ik weet namelijk niet
  welke user bij deze key hoort. Uiteindelijk kom ik terecht op CVE-2024-46987
  voor Camaleon die opgelost zou moeten zijn in V2.8.2 maar gek genoeg wel
  werkt. Hiermee kan ik `/etc/passwd` uitlezen en nu heb ik de user die ik zoek.
  Het is of:

  - `william`
  - `trivia`

  Met proberen blijkt de key voor `trivia` te zijn maar de key heeft wel een
  password :(

  = JohnTheRipper

  Via `john` kan ik ook SSH keys brute-forcen en dit blijkt de oplossing te
  zijn. Ik vind wachtwoord: `dragonballz` en hiermee heb ik SSH toegang op de
  `trivia` user.

  Trivia mag bij de home folder van `william` en hiermee de user-flag te pakken!

  = Privesc

  Met `sudo -l` zie ik dat ik `facter` kan uitvoeren. Op #link(
    "https://gtfobins.org/gtfobins/facter/",
  )[GTFOBins] zie ik dat ik via `facter` als root een ruby bestand kan
  uitvoeren.

  Kleine command later en we hebben root.

  ```ruby
  # Ruby file: /tmp/fff/exploit.rb
  exec("/bin/bash")
  ```

  ```bash
  sudo facter --custom-dir /tmp/fff/
  ```
]
