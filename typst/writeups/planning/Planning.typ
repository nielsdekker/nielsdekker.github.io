#import "/template.typ": article

#document(
  "/writeups/planning.html",
  title: "Planning",
  date: datetime(year: 2025, month: 6, day: 12),
  keywords: ("linux", "easy"),
)[
  #show: article

  Met fuzzing kom ik het `grafana.planning.htb` subdomein tegen. Het is mogelijk
  om op deze omgeving in te loggen met de aangeleverde credentials,
  `admin:0D5oT70Fq13EvB5r`. Er draait hier grafana v11 die vatbaar is voor een
  rce exploit. Snelle google later en heb een #link(
    "https://github.com/nollium/CVE-2024-9264",
  )[POC] gevonden.

  Hiermee komen we wel op een docker container uit maar in de configs/env vind
  ik wel een aantal secrets. Namelijk:
  ```
  # used for signing
  secret_key = SW2YcwTIb9zpOOhoPsMm

  # in env
  GF_SECURITY_ADMIN_PASSWORD=RioTecRANDEntANT!
  GF_SECURITY_ADMIN_USER=enzo
  ```

  Deze gegevens zijn genoeg om in te loggen met SSH, hiermee ook de user flag te
  pakken.

  = privesc

  In `/opt/crontabs` kom ik een script tegen met daarin een password
  `P4ssw0rdS0pRi0T3c`, daarnaast draait er ook op port 8000 iets wat beveiligt
  is met basic-auth.

  Met een beetje gokken hier kunnen inloggen als `root:P4ssw0rdS0pRi0T3c`. Dit
  is een admin omgeving voor crontabs en zo te zien kunnen we hier ook een
  command toevoegen. Tijd voor een revshell.
]
