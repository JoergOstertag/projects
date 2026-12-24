---
name: komplett-check
description: Komplett-Check von projects (Sketche, 3D-Modelle, Anleitungen) (Logik, Oberflaeche, Anordnung, nichts ausgebaut, Startkombinationen, Menue/Bedienung, Workflows, Projektspezifisches). Ausloeser "mach einen Komplett-Check" / "Komplettcheck" / "komplett Check", optional mit Bereich ("... fuer <Bereich>").
---

# Komplett-Check

Die EINE Beschreibung steht in `doku/komplett-check.md` - zuerst ganz lesen,
dann danach arbeiten. Diese Datei hier ist nur der Einstieg, sie wiederholt
nichts davon (sonst laufen zwei Fassungen auseinander).

Kurz der Rahmen:

1. `git pull --ff-only`; letzter Check = juengster Bericht
   (`doku/komplett-check/<JJJJ-MM-TT>.md`); alles seitdem Geaenderte
   besonders genau ansehen.
2. Keine TODO-Datei: den Zwischenstand im Bericht nachfuehren.
3. Alle Teile 0-8 aus `doku/komplett-check.md` abarbeiten; nennt der Nutzer
   einen Bereich, nur diesen.
4. Bericht `doku/komplett-check/<JJJJ-MM-TT>.md`, beginnend mit einer
   Zusammenfassung; dieselbe Zusammenfassung in die Antwort.
5. Eindeutige Fehler sofort beheben, Entscheidungen als Frage an den Nutzer
   (wohin, steht in der Beschreibung).
