#import "/template.typ": article

#document(
  "/writeups/boardlight.html",
  title: "Boardlight",
  date: datetime(year: 2024, month: 5, day: 31),
  keywords: ("linux", "easy"),
)[
  #show: article

  In eerste instantie lijkt dit een vrij simpele company page met weinig
  interactie. Er is wel een verwijzing naar `portfolio.php` maar dat lijkt
  nergens op uit te komen. Wel zie ik dat ipv het _ip_ de pagina ook als
  `board.htb` wordt gerefereerd.

  Een `ffuf` later op subdomeinen en ik vind een `crm.board.htb` subpagina die
  een verouderde versie van dolibarr draait.

  Hier is een exploit voor die we kunnen uitbuiten alleen moeten we eerst
  inloggen. Gelukkig werkt `admin:admin` gewoon. #link(
    "https://www.swascan.com/security-advisory-dolibarr-17-0-0/",
  )[Volgen van deze blog en we hebben RCE].

  Op de server komen ik een aantal dingen tegen:
  - Een MySQL server
  - Via `etc/passwd` is te zien dat er een `larissa` user is
  - In `html/board.htb/*` zien ik geen `portfolio.php`. Dit was dus een
    red-herring
  - In `html/crm.board.htb/htdocs/conf/*` vind ik config bestanden met daarin
    ook de MySQL gegevens.

  Kijkend naar de database kom ik wel password hashes tegen maar deze kraken
  leidt tot niks. Wat wel werkt is het DB wachtwoord hergebruiken voor SSH en de
  `larissa` user. Nu heb ik SSH access met: `larissa:serverfun2$2023!!`

  = Privesc

  Linpeas gaf een aantal interessante bestanden met een SUID permissie gezet die
  niet "standaard" zijn in een Linux omgeving. Het ging hier om de
  `enlightenment` desktop omgeving en hier is een bekende CVE voor: #link(
    "https://github.com/MaherAzzouzi/CVE-2022-37706-LPE-exploit",
  )[Github POC].
]
