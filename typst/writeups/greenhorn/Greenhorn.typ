#import "/template.typ": article

#document(
  "/writeups/greenhorn.html",
  title: "Greenhorn",
  date: datetime(year: 2024, month: 9, day: 3),
  keywords: ("linux", "easy"),
)[
  #show: article

  Naast een hele grote hoeveelheid bestanden die andere achtergelaten hebben is
  er op `/login.php` een login pagina. Daarnaast zijn er ook een meerdere
  poorten open.

  = :3000

  Op poort 3000 is een git repo met daarin de code van de gehoste CMS. In de
  settings hiervan is ook een password hash te vinden.

  ```
  <?php
  $ww = 'd5443aef1b64544f3685bf112f6c405218c573c7279a831b1fe9612e3a4d770486743c5580556c0d838b51749de15530f87fb793afdcc689b6b39024d7790163';
  ?>
  ```

  Met hashcat krijgen ik hier het wachtwoord `iloveyou1` uit. Hiermee is het
  mogelijk om in te loggen op de CMS.

  = pluck cms

  Na wat rondzoeken vind ik `CVE-2023-50564`, waar de pluck CMS versie die hier
  draait (_v4.7.18_) vatbaar voor is. In het kort komt het er op neer dat je via
  de modules upload php files kan uploaden.

  1 Revshell later en we hebben toegang tot de server.

  = Junior

  Op de server vind ik 3 users die interessant zijn:

  - root
  - www-data (hiermee kreeg ik de revshell)
  - junior

  Via `su junior` en het eerder genoemde wachtwoord hebben we user access te
  pakken. Na het toevoegen van onze SSH-key hebben we ook gelijk een makkelijke
  manier om in te loggen mocht de shell om wat voor reden dan ook wegvallen.

  = Privesc

  In de `~` van junior vind ik een PDF over `OpenVAS`. Wat interessant is is dat
  hier een obfuscated password in staat. Met #link(
    "https://github.com/spipm/Depix",
  )[depix] is dit te ontrafelen om de daadwerkelijke tekst krijgen.

  Eenmaal de-obfuscated krijg ik de tekst
  `sidefromsidetheothersidesidefromsidetheotherside`. Dit lijkt ook het
  wachtwoord voor de root user te zijn.
]
