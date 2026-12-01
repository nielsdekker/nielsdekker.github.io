#import "/template.typ": article

#document(
  "/writeups/conversor.html",
  title: "Browsed",
  date: datetime(year: 2025, month: 11, day: 01),
  keywords: ("linux", "easy"),
)[
  #show: article

  Na het aanmaken van een account op de webpagina lijkt het op een tool om mooie
  NMAP output te krijgen. Na een beetje rondklikken is ook de source code te
  downloaden van de applicatie. Mijn eerste ingeving is iets met XXE.

  = Source code observaties

  - In de source code staat ook een users.db

  = PFF

  Na wat cheaten geleerd dat XSLT ook bestanden kan wegschrijven via een
  extensie, #link(
    "https://swisskyrepo.github.io/PayloadsAllTheThings/XSLT%20Injection/#write-files-with-exslt-extension",
  )[linkje naar documentatie]. Waarom XSLT dit kan via een extra extensie geen
  idee maar dit kan natuurlijk ook gebruikt worden om extra bestanden weg te
  schrijven in de scripts folder die ik in de source code tegenkwam.

  Het volledige path is in ieder geval: `var/www/conversor.htb/scripts` (_uit
  een eerdere error gehaald_).

  En nu heb ik een revshell te pakken naar `www-data`. Hiermee kan ik ook gelijk
  de users tabel met alle hashes uit de database lezen. Hierin zijn twee users
  interessant:

  ```
  1|fismathack|5b5c3ac3a1c897c94caad48e6c71fdec
  5|admin|21232f297a57a5a743894a0e4a801fc3
  ```

  #quote[fismathack staat als developer op de about pagina ;)]

  En hiermee heb ik een user te pakken met SSH

  ```
  fismathack:Keepmesafeandwarm
  ```

  = Privesc

  Fismathack mag met `sudo` `needrestart` uitvoeren. Hierop zoeken en ik kom
  CVE-2024-48990 tegen. Hier zijn bestaande POC's voor en hiermee relatief
  eenvouding een root-shell te pakken.
]
