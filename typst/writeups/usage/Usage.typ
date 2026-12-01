#import "/template.typ": article

#document(
  "/writeups/usage.html",
  title: "Usage",
  date: datetime(year: 2024, month: 4, day: 20),
  keywords: ("linux", "easy"),
)[
  #show: article

  Op poort 80 is een server te vinden (vhost `usage.htb`) waarop een login
  pagina te zien is. Hier is het mogelijk om een account aan te maken en er is
  een `admin` login die redirect naar `admin.usage.htb`

  Zelf een account aangemaakt en ook gekeken of ik hiermee op de admin pagina
  kon inloggen maar jammer genoeg werkte dat niet.

  Op de `reset password` pagina is het wel mogelijk om users te enumereren. Er
  komt namelijk terug of de user bestaat of niet.

  = SQLI

  Verder testen en het lijkt erop dat sqli mogelijk is via de _reset password_
  pagina. Een call naar `foo@test.test' ORDER BY 1 -- ; ` geeft namelijk terug
  dat de email gevonden is en dus klopt. Nu is het wel zo dat ik alleen de input
  terug krijgen en geen daadwerkelijke data. Het is dus een blinde SQLi.

  == Blind SQLi

  Met blinde SQLi kan ik al een heel eind komen. Via sqlmap de users tabel en
  admin users tabel uitegelezen, in beide zijn password hashes te vinden.

  ```
  [4 entries]
  +----+--------+--------------------------------------------------------------+
  | id | name   | password                                                     |
  +----+--------+--------------------------------------------------------------+
  | 1  | raj    | $2y$10$7ALmTTEYfRVd8Rnyep/ck.bSFKfXfsltPLkyQqSp/TT7X1wApJt4. |
  | 2  | raj    | $2y$10$rbNCGxpWp1HSpO1gQX4uPO.pDg1nszoI/UhwHvfHDdfdfo9VmDJsa |
  | 3  | 1      | $2y$10$RuXiy2WQcZlQPVbWG8eK.O9SE/mQKjX4ZsD4Abk2ukbEmlFmNt7o6 |
  | 4  | aaa    | $2y$10$RzjJT13sMsv2ViYGOwknyOKBjsVu6iO7XTfN9FBDWpul1o8rrLUMW |
  +----+--------+--------------------------------------------------------------+

  [1 entry]
  +----+--------------------------------------------------------------+----------+
  | id | password                                                     | username |
  +----+--------------------------------------------------------------+----------+
  | 1  | $2y$10$ohq2kLpBH/ri.P5wR0P3UOmc24Ydvl9DA9H1S6ooOMgH5xVfUPrL2 | admin    |
  +----+--------------------------------------------------------------+----------+
  ```

  Het kraken van de users tabel levert niet veel op maar het het admin tabel heb
  ik wel geluk. Hier vind ik de credentials `admin:whatever1`.

  = Admin dashboard

  Niet heel spannend maar er is een file upload mogelijk.... You're thinking
  what i'm thinking. Uploaden van een php script als plaatje ging heel
  makkelijk. Kwam terecht in `http://admin.usage.htb/uploads/images/rce2.php`.
  Kreeg in het eerste geval wel een error het alleen plaatjes uploaden mogelijk
  was maar via _continue editing_ knop had ik dit probleem niet.

  = Privesc

  Met de reverse shell log ik in als de `dash` user, in `/etc/passwd` is nog een
  andere user genaamd `xander` te vinden.

  In de user folder staat ook een `.monitrc` waar info instaat om met de remote
  tool van monit te connecten `usage.htb:2812` met gegevens
  `admin:3nc0d3d_pa$$w0rd`. Hiervoor moet er wel een SSH tunnel opgezet worden.

  Nog beter is dat dat wachtwoord ook voor de `xander` user is. Wat ook gelijk
  betekend dat ik een mooie checkpoint heb om later via SSH in te loggen. Xander
  heeft ook meer permissies en mag `/usr/bin/usage_management` als root
  uitvoeren.

  Deze tool kan zo te zien het een en ander uitvoeren waaronder alles in de
  `project_admin` folder. Kunnen dit natuurlijk misbruiken om de root flag te
  pakken te krijgen.

  Na wat uitpluizen met ghidra de commando's achterhaald die uitgevoerd worden:

  - `/usr/bin/7za a /var/backups/project.zip -tzip -snl -mmt -- *` voor de
    backup
  - `/usr/bin/mysqldump -A > /var/backups/mysql_backup.sql` voor mysql
  - `echo "updated"` voor het resetten van het wachtwoord

  Die laatste is dus onzin maar de eerste heeft een interessant artikel op
  #link(
    "https://book.hacktricks.xyz/linux-hardening/privilege-escalation/wildcards-spare-tricks#id-7z",
  )[hacktricks].

  Hiermee uiteindelijk de root flag te pakken gekregen.
]
