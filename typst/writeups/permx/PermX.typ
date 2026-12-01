#import "/template.typ": article

#document(
  "/writeups/permx.html",
  title: "PermX",
  date: datetime(year: 2024, month: 8, day: 17),
  keywords: ("linux", "easy"),
)[
  #show: article

  `http://permx.htb` Ziet er uit als een elearning website. Snel scrollen over
  de website toont niet echt onderdelen waar interactie mogelijk is. Er zijn wel
  forms maar dit lijkt naar niks te gaan.

  = FFUF

  Met vhost fuzzing kom ik een extra subdomain genaamd `lms.permx.htb` tegen.
  Deze pagina toont een simpele login form en iets genaamd `Chamilo`. Dit lijkt
  op een opensource LMS (_learning management system_) oplossing.

  Met wat rondzoeken vind ik #link(
    "https://nvd.nist.gov/vuln/detail/CVE-2023-4220",
  )[CVE-2023-4220] Omdat ik nog niet weten welke versie van chamilo draait is er
  geen garantie dat het werkt maar waard om te proberen.

  = CVE-2023-4220

  Met de volgende #link(
    "https://github.com/Ziad-Sakr/Chamilo-CVE-2023-4220-Exploit",
  )[POC] heb ik een reverse shell te pakken en toegang tot de server. Snel wat
  korte informatie:

  - We krijgen een shell voor `www-data`
  - Website is gehost vanuit `/var/www/chamilo`
  - Zo te zien zijn er twee users `root` en `mtz`


  = Configuration.php

  Op de server is ook een `configuration.php` bestand te vinden met daarin onder
  andere de volgende credentials `chamilo:03F6lY3uXAP2bkW8`. Met testen lijkt
  dit wachtwoord overeen te komen met de `mtz` user.

  De mtz user geeft de user flag. Met `sudo -l` is ook te zien dat deze user,
  zonder wachtwoord, `/opt/acl.sh` mag aanroepen als root. Met dit script is het
  alleen mogelijk om in de home folder permissies aan te passen.

  De truc hier is om een `symlink` te maken naar `/etc/passwd` als volgt:

  ```bash
  ln -s /etc/passwd pass

  sudo /opt/acl.sh mtz rwx pass
  ```

  Hiermee zijn er dan volledige schrijfrechten op `/etc/passwd` en is het
  relatief eenvoudig om een eigen root user toe te voegen.
]
