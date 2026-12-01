#import "/template.typ": article
#document(
  "/writeups/runner.html",
  title: "Runner",
  date: datetime(year: 2024, month: 5, day: 17),
  keywords: ("linux", "easy"),
)[
  #show: article

  Nmap vindt naast de standaard poorten ook een poort 8000. Dit wordt
  gedetecteerd als `nagios-nsca`. Een http call geeft puur een 404 terug maar
  dit betekend wel dat er een HTTP server draait.

  = Company website

  Met ffuf en rondklikken vind ik hier niks interessants. Er zijn in ieder geval
  geen overduidelijke hints dat hier meer draait dan verwacht.

  = Nagios

  Dit lijkt op een _monitoring-agent_ voor linux. Lijkt ook op een mooie om
  verder te onderzoeken. Puur spelend met wat mogelijke endpoints kom ik al de
  volgende tegen:

  - `/health` Lijkt op een standaard health endpoint
  - `/version` Geeft `0.0.0-src` terug.

  = Speciale wordlist

  Met nagios kwam ik nergens, op aanraden een custom wordlist gemaakt voor sub
  domain enumeratie en daarmee een hit gekregen op `teamcity.runner.htb`.

  = TeamCity

  Om te beginnen kwam ik dit tegen, #link(
    "https://blog.jetbrains.com/teamcity/2024/03/additional-critical-security-issues-affecting-teamcity-on-premises-cve-2024-27198-and-cve-2024-27199-update-to-2023-11-4-now/",
  )[_critical security issues affecting teamcity on premise_]. En ook een #link(
    "https://www.rapid7.com/blog/post/2024/03/04/etr-cve-2024-27198-and-cve-2024-27199-jetbrains-teamcity-multiple-authentication-bypass-vulnerabilities-fixed/",
  )[linkje naar rapid 7]. Deze CVE geeft volledig toegang tot alles inclusief
  een RCE, wat een feest.

  Kleine exploit later en we hebben toegang tot het admin dashboard. Daarnaast
  is er ook een metasploit module hiervoor om het te automatiseren. In het kort
  komt het er op neer dat we via het admin dashboard een plugin uploaden met
  daarin een reverse shell.

  == De TeamCity container

  Na exploiteren kom ik in de TeamCity container terecht. In de
  `/data/teamcity_server/datadir/system` staat een `hsqldb` database met daarin
  de users die gebruikt zijn voor de TeamCity omgeving inclusief de password
  hashes.

  Van de _matthew_ user het wachtwoord kunnen kraken: `piper123`. Hiermee jammer
  genoeg geen SSH toegang. Inloggen als de matthew user in teamcity geeft ook
  niet echt extra of meer info.

  = id_rsa

  Met matthew user kwam ik niet veel verder maar in de data folder was ook een
  `id_rsa` te vinden. Met deze key kan ik inloggen als `john` via ssh. Hierbij
  ook gelijk de `user` flag te pakken.

  = Privesc

  Met netstat een aantal open poorten gevonden waaronder poort `9443`, na het
  opzetten van een port-forward kom ik op een inlog voor portainer terecht waar
  ik in kan loggen met de eerder ontdekte gegevens van Matthew.

  In portainer vind ik twee containers, de eerste draait _TeamCity_ met een
  standaard user. De tweede, `test_pe`, draait als root. Als ik hier dus een
  volume aan kan hangen dan heb ik PrivEsc te pakken.

  Uiteindelijk een volume aangemaakt met de opties:
  - type: none
  - o: bind
  - device: /

  Een extra container aangemaakt waar ik dit volume in heb gemapped en we hebben
  toegang tot alle bestanden in root en dus ook de root flag.
]
