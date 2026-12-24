# Komplett-Check

Ausloeser: "mach einen Komplett-Check" (auch "Komplettcheck", "komplett
Check"). Ohne weitere Angabe das ganze Projekt; nennt der Nutzer einen Teil
("... fuer <Teil>"), nur diesen. Claude startet ihn ueber den Skill
`.claude/skills/komplett-check` (liest diese Datei).

Herkunft: uebernommen aus dem Komplett-Check der Fantasy-Datenbank
(Nutzer 2026-11-07: "Mach eine neue Kategorie komplett Check. ... Merke dir
dafür das in diesem komplett-check gehört: Logikcheck. oberflächen-check.
Check ob alles sinnvoll angeordnet ist. Check das nichts ausgebaut worden ist
was schon mal funktioniert hat. Check das in allen startkombinationen die
Sachen zusammenpassen. Die menüstruktur übersichtlich ist. Der Benutzer in
seinen workflows gut geführt wird."), auf alle eigenen Projekte verteilt am
2026-12-24 ("übernehme die infos zum Komplett check in das Projekt. Mache das
für alle meine eigenen Projekte auf GitHub"). Die allgemeinen Teile 0-7 sind
in allen Projekten gleich; was nur dieses Projekt betrifft, steht in Teil 8.

Diese Datei ist die EINE Beschreibung fuer dieses Projekt. Aendert der
Nutzer, was dazugehoert, hier aendern (und im Changelog vermerken).

Rhythmus: nur auf Ansage (globale Regel "Scans ... weniger haeufig").


## 0. Vorbereitung

- `git pull --ff-only`, Arbeitsbaum ansehen (`git status`).
- Letzter Check = juengste Datei in `doku/komplett-check/` (Name = Datum).
  Alles, was seitdem geaendert wurde (`git log --since=<datum> --stat`,
  Changelog), wird besonders genau angesehen. Gibt es noch keinen: die
  letzten 30 Tage.
- Eine TODO-Datei hat dieses Repository nicht: den Zwischenstand im
  Bericht nachfuehren (er ist lang und kann ueber eine
  Kontext-Zusammenfassung gehen), den Bericht zwischendurch committen.


## 1. Logikcheck

- Werkzeuge zuerst: Build ohne Warnungen, Testsuite gruen, Linter (Python:
  `flake8 --select=F`, dazu `ruff`; Skripte ohne Endung als Dateiliste
  mitgeben), Compiler-Warnungen, `shellcheck` fuer Shell-Skripte.
- Danach gezielt lesen: seit dem letzten Check geaenderte Stellen samt
  Aufrufern und Aufgerufenen; Suchliste der globalen Regel "Logik-Check"
  (verdrehte Bedingungen, Off-by-one, verschluckte Exceptions,
  ungepruefte Rueckgabewerte, nicht geschlossene Ressourcen, Kommentar
  vs. Code ...).
- GLEICHES UEBERALL GLEICH: nicht Datei fuer Datei, sondern QUER pruefen.
  Jede Einstellung/Option, die der Nutzer setzen kann: per grep ALLE
  Stellen suchen, die sie lesen, und pruefen, ob sie dort wirkt. Fuer jede
  zentrale Hilfsfunktion greppen, ob Stellen dasselbe noch selbst machen
  (kopierter Block) - zusammenfassen statt jede Kopie zu flicken, und wo
  es geht als Test festhalten, damit es nicht wiederkommt.
- Rechnet es richtig? Stichproben gegen Datenblatt, Spezifikation oder
  Handrechnung.
- Security-Scan nach der globalen Regel gleich mit (Command Injection,
  Deserialisierung, Credentials, TLS, Temp-Dateien ...); kein Secret und
  keine Interna im Repository (globale Regel "Kein Repository auf GitHub
  enthaelt Secrets oder Interna"), auch nicht in der Historie.
- Der Komplett-Check ersetzt den kompletten Logik-Check und den
  Security-Scan; das Datum steht im Namen des Berichts (keine TODO mit
  Datumszeilen).


## 2. Oberflaechen-Check

Jede Stelle, an der ein Mensch das Projekt bedient oder abliest:
Weboberflaeche, App, Display, serielle Konsole, Kommandozeile mit `--help`/
`--man`, Ausdrucke, Zeichnungen.
- Webseiten/Apps in Chromium headless als Bild, in den Groessen, in denen
  das Projekt benutzt wird (mindestens PC 1280x720 und Handy 390x844).
  Knoepfe fuer den Finger gross genug (44 px), keine waagerechte
  Rollleiste der ganzen Seite, nichts ueberlappt, Konsole ohne Fehler.
- Meldungen, Hilfetexte und Beschriftungen: verstaendlich, einheitlich,
  in der Sprache des Projekts; Fehler sagen, was zu tun ist.


## 3. Sinnvoll angeordnet?

- Das Haeufigste oben und ohne Suchen erreichbar; Seltenes und
  Gefaehrliches (Loeschen, Zuruecksetzen, Flashen, Formatieren) abgesetzt
  und mit Rueckfrage; Zusammengehoeriges beieinander.
- Gleiches sieht gleich aus und steht an gleicher Stelle.
- Auch im Code und im Repository: liegt jede Datei dort, wo man sie sucht
  (gemeinsame Werkzeuge an einer Stelle, keine Kopien)?


## 4. Nichts ausgebaut, was schon funktioniert hat

- `git log`/`git diff` seit dem letzten Check: entfernte Funktionen,
  Optionen, Befehle, Knoepfe, Menuepunkte, Seiten; geloeschte Tests oder
  Testfaelle.
- Changelog: jede Bitte des Nutzers seit dem letzten Check - ist das
  Ergebnis noch da und tut es noch? Spaetere Aenderungen ueberschreiben
  gern fruehere Wuensche. Widersprechen sich zwei Wuensche: als Frage in
  die TODO.
- README (Ist-Zustand) gegen den Code: steht dort etwas, das es nicht mehr
  gibt, oder fehlt etwas? Dasselbe fuer jede andere Doku-Datei.
- Ausnahme- und Referenzlisten der Tests: sind sie gewachsen? (Nie
  erweitern, um gruen zu werden.)


## 5. Alle Startkombinationen

In jeder sinnvollen Kombination ansehen, ob die Teile zusammenpassen:
- Plattform: Ubuntu, Cygwin, Windows nativ (globale Regel "Alles
  portabel"); was nur nach Aktenlage portabel ist, ehrlich benennen.
- Zustand: erster Start ohne Config/Daten, normaler Betrieb, nach
  Neustart/Stromausfall, nach Update von einer aelteren Version.
- Konfiguration: Vorgaben, alle Schalter, fehlende/fehlerhafte Werte.
- Rolle/Zugang: wer es benutzt (Nutzer, Admin, nicht angemeldet, anderer
  Rechner).
- Daten: leer, viel, Sonderfaelle.
Passt alles zusammen (gleiche Zahlen, Namen, Zustaende an allen Stellen)?


## 6. Menue- und Bedienstruktur

- Menues, Befehlslisten, Optionen, Konsolenbefehle: doppelte Eintraege
  (DOPPELTES IST EIN LOGIKFEHLER - selbst aufloesen, nicht fragen), tote
  Eintraege, Erreichbares ohne Eintrag, Tiefe, Benennung (was der Nutzer
  sagt, nicht interne Namen), Reihenfolge nach Haeufigkeit.


## 7. Workflows

Die Hauptablaeufe Schritt fuer Schritt durchspielen (Liste in Teil 8) und
je Schritt fragen: Weiss der Nutzer, was als Naechstes kommt? Gibt es einen
Rueckweg? Sagt das Programm, wenn etwas fehlt (statt still nichts zu tun)?
Dazu Einrichten auf einem neuen Rechner nach README.


## 8. Projektspezifisch

Sammlung aelterer Bastelprojekte und Beispiele (oeffentliches
Repository). Kein gemeinsamer Build, keine Testsuite, keine eigene
TODO- und Changelog-Datei: Befunde kommen in den Bericht, und was offen
bleibt, nennt die Zusammenfassung an den Nutzer. Nennt der Nutzer einen
Bereich ("... fuer 3D-Things"), nur diesen.

Die Bereiche:
- Einstieg und Anleitungen: `programming/` (`README.md`,
  `Fehlersuche.md`, `QualityControl.md`), `hand-wash-timers/`
  (Einsteigerprojekt, mit Neopixeln bzw. Servo, Gehaeuse als OpenSCAD).
- Sketche fuer die Arduino-IDE (`.ino`): `ESP8266/Wemos-D1-Mini/`
  (darunter `3D-Scanner` mit mitgelieferten fremden Bibliotheken unter
  `libraries/`), `Arduino/UNO/Multi-Function-Shield/`,
  `Arduino/DmxSimple-Artnet-DMX-ArduinoNetwork/`; `ESP32/HiGrow`
  (Beschreibung und Bilder).
- 3D-Modelle: `3D-Things/` und `myOpenScadLib/` (OpenSCAD); `stl/` und
  Bilder erzeugt `bin/update-stl-and-images.sh` aus den `.scad`-Dateien.
- `tasmota/` (Bilder), `bin/` (Hilfsskripte), `Jenkinsfile` (nur
  Platzhalter-Stufen mit `echo`).

Besonders pruefen:
- OEFFENTLICH: keine Adressen, Rechnernamen, SSIDs, Passwoerter oder
  Schluessel in Sketchen, Skripten und Bildern (globale Regel; am
  2026-12-21 stand eine private Adresse in
  `ESP8266/Wemos-D1-Mini/3D-Scanner/get-result-files.sh`).
  `.push-check-erlaubt` nur fuer die fremden Bibliotheken.
- Fremdcode unter `*/libraries/` ist von Logik-Check und Review
  ausgenommen; geprueft wird nur, ob dort Interna liegen.
- Sind `stl/` und Bilder aktuell zu den `.scad`-Dateien (Zeitstempel im
  git-Log, Stichprobe mit `bin/update-stl-and-images.sh`)?
- Links in den README-Dateien (relative Pfade, Bilder) gehen noch.
- Die Skripte unter `bin/` laufen unter Ubuntu und Cygwin (globale
  Regel; `bin/update-stl-and-images.sh` sucht OpenSCAD an festen Pfaden
  fuer macOS, Linux und Cygwin).

Teile, die nur eingeschraenkt passen:
- Teil 2 und 6: es gibt keine Weboberflaeche und kein Menue; geprueft
  werden die README-Seiten (Gliederung, Bilder, Verweise) und die
  Ausgaben der Sketche auf der seriellen Konsole, soweit im Quelltext
  lesbar.
- Teil 5: Sketche nur nach Aktenlage (Board und Bibliotheken laut
  Kommentar/README); ohne Board in den Bericht als "nicht geprueft".

Workflows (Teil 7): Einsteiger folgt `programming/README.md` und baut den
Hand Wash Timer nach `hand-wash-timers/README.md` - sind Schritte,
Teileliste und Verweise vollstaendig?


## Ergebnis

- Bericht `doku/komplett-check/<JJJJ-MM-TT>.md`. Er BEGINNT MIT EINER
  ZUSAMMENFASSUNG (wenige Saetze: wichtigste Funde, was behoben ist, was
  offen ist / zu entscheiden); danach je Teil 1-8, was geprueft wurde (auch
  "nichts gefunden"), Befunde mit Datei:Zeile. Bilder nur als Verweis ins
  Scratchpad, nicht committen.
- Eindeutige Fehler (Absturz, falsche Rechnung, toter Link, verlorene
  Funktion) sofort beheben - nach den ueblichen Regeln (Ursache statt
  Symptom, Begruendung in der Commit-Meldung, commit und push).
- Alles, was eine Entscheidung braucht (Anordnung, umbauen, Ablauf
  aendern, widersprechende Wuensche), als Frage in den Bericht und an den
  Nutzer - nicht eigenmaechtig umbauen.
- Was ohne Hardware/Geraet/anderen Rechner nicht pruefbar war: im Bericht
  als "nicht geprueft" mit Ort.
- Am Ende dem Nutzer dieselbe Zusammenfassung wie im Bericht.
