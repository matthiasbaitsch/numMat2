# TODO

## Grundgerüst

- [X]  Rendern mit Python testen
- [X]  Notebook-Erzeugung mit Python prüfen (Kernel `python3` im `.ipynb`, Gerüst `# ...`)
- [X]  GitHub-Repo `numMat2` anlegen, Pages aktivieren
- [ ]  Einführung ausbauen (Material: `../../numMat/02-folien/00-einfuehrung`), Video „NM 01 Begrüßung“
  (https://youtu.be/MbV3t8TYWRU, 16:50) einbinden
- [X]  Lernpfad-Skript: Skript-Book in `lernpfad/skript/c/` erzeugen, `make render-skript`
- [X]  Skript-Book rendern (HTML und PDF mit Typst)
- [X]  Am Schluss, wenn ~~Skript~~, ~~Veranstaltung~~ und ~~Aufgaben ab Anfangswertprobleme 02~~ auf loi-moi laufen: ~~`skripte/make-learning-path.jl` und `make prepare-render` entfernen~~, ~~`CLAUDE.md` (Notebooks, Auslieferung, Lernpfad-Skript) anpassen~~
- [X]  ~~`skripte/copy-templates.jl` ersetzen~~: Die Umgebung im Wurzelordner ist eingecheckt und die Vorlage, `make update-packages` kopiert sie in die Ordnerstruktur der Studierenden; `bausteine/_templates/`, `skripte/` und Julia im Workflow entfernt.
- [ ]  Lösung überlegen, wenn Skript und Folien dieselben Bilder verwenden (bisher doppelt, z.B. in Anfangswertprobleme 01)

## Themen

| Nr. | Teil | Titel | Skript (LaTeX) | Notizen | Aufgaben aus |
|---|---|---|---|---|---|
| 01 | Stabtragwerke | Modellierung | `s-01` | S 01 | – |
| 02 | Stabtragwerke | Stabendkräfte | `s-02` bis Stabendkräfte | S 02–05 | 1.0 Blatt 1, 2.0 Blatt 2 |
| 03 | Stabtragwerke | Datenstrukturen und Visualisierung | – | – | 2.0 Blatt 2 (Erzeugung und Darstellung) |
| 04 | Stabtragwerke | Berechnung | `s-02` ab Kräftegleichgewicht | S 06 | 2.0 Blätter 3 und 4 |
| 05 | Stabtragwerke | Postprocessing | – | – | 2.0 Blatt 4 (Darstellung, Anwendungen) |
| 01 | Anfangswertprobleme | Einführung | `a-01` (Einleitung) | | |
| 02 | Anfangswertprobleme | Lösung für eine unbekannte Funktion | `a-01` | vor-corona `02-awps` | 2.0 Blatt 5 |
| 03 | Anfangswertprobleme | Lösung für mehrere unbekannte Funktionen | `a-03` | – | 1.0 Blatt 8 |
| 04 | Anfangswertprobleme | Genauigkeit und Startwerte | – | NM A 5 | 2.0 Blatt 6 (ohne Van der Pol) |
| 01 | Wärmeleitung | Grundlagen | – | NM W 01–03 | 2.0 Blatt 7 |
| 02 | Wärmeleitung | Stabilität | – | NM W 04 | 2.0 Blatt 7 (implizites Euler) |
| – | Geparkt | Massepunkte | `a-02` | vor-corona `03-dynamik` | 1.0 Blatt 6 |

Je Thema: Skript · Folien · Aufgaben (mit Python-Musterlösung)

- [X]  Stabtragwerke 01 Modellierung: ~~Skript~~ · ~~Folien~~
- [X]  Stabtragwerke 02 Stabendkräfte: ~~Skript~~ · ~~Folien~~ · ~~Aufgaben~~
- [ ]  Stabtragwerke 03 Datenstrukturen und Visualisierung: Skript · ~~Aufgaben~~
- [X]  Stabtragwerke 04 Berechnung: ~~Skript~~ · ~~Folien~~ · ~~Aufgaben~~
- [ ]  Stabtragwerke 05 Postprocessing: Skript · ~~Aufgaben~~
- [X]  Anfangswertprobleme 02 Lösung für eine unbekannte Funktion: ~~Skript~~ · ~~Folien~~ · ~~Aufgaben~~
- [X]  Geparkt: Massepunkte: ~~Skript~~ · ~~Folien~~ · ~~Aufgaben~~
- [ ]  Anfangswertprobleme 03 Lösung für mehrere unbekannte Funktionen: ~~Skript~~ (ohne Anwendungen) · Folien · Aufgaben
  - Folien: `../../numMat/99-vor-corona/03-notizen/03-dynamik-massepunkte.pdf` Seiten 3, 4 (Einmassenschwinger als
    System erster Ordnung, Beispiel) und 9 (Mehrmassenschwinger) als eigene Datei, z.B.
    `NM A 3 Massepunktsysteme.pdf` (Dateinamen in `c/notizen` müssen eindeutig sein)
  - Aufgaben: 1.0 Blatt 8 (SEIR-Modell, Zweimassenschwinger, Musterlösung in `uebungsblatt-08/`); 2.0 Blatt 6
    Abschnitt "Erweiterung Programmcode" (Löser für Systeme)
  - Python: `odesolve.py` aus Anfangswertprobleme 02 kopieren, die Löser können schon Vektoren als Anfangswert; Einmassenschwinger aus
    `../../numMat_2.0/01-uebungsaufgaben/musterloesungen/anfangswertprobleme-julia/einmassenschwinger.qmd`
- [ ]  Anfangswertprobleme 04 Genauigkeit und Startwerte: Folien · Aufgaben
  - Folien: Notiz NM A 5 Eigenschaften (`../../numMat/03-notizen-videos/NM A 5 Eigenschaften.pdf`), Seite 16 von
    `03-dynamik-massepunkte.pdf` (Abhängigkeit von Startwerten)
  - Aufgaben: 2.0 Blatt 6 (Genauigkeit mit Zykloide, Startwerte mit Lorenz), 1.0 Blatt 7; Python-Lösungen in
    `../../numMat_2.0/01-uebungsaufgaben/musterloesungen/anfangswertprobleme-python` (`01-genauigkeit.ipynb`,
    `03-startwerte.ipynb`)
- [ ]  Wärmeleitung 01 Grundlagen: Folien · Aufgaben
  - Folien: NM W 01–03 (`../../numMat/03-notizen-videos/`)
  - Aufgaben: 2.0 Blatt 7 ohne Stabilität, 1.0 Blatt 9; Python-Lösungen `instationaer-1.*.ipynb`,
    `instationaer_ar.py`, `instationaer_hilfsfunktionen.py`
- [ ]  Wärmeleitung 02 Stabilität: Folien · Aufgaben
  - Folien: NM W 04
  - Aufgaben: 2.0 Blatt 7 Abschnitte "Stabilität des Lösungsverfahrens" und "Implizites Euler-Verfahren"
  - Systematisch: Testgleichung, Schrittweitenbeschränkung, implizites Euler-Verfahren (siehe CLAUDE.md)

## Inhalte langfristig

- [ ]  Skripttexte für Anfangswertprobleme 04 und Wärmeleitung 01–02 schreiben (bisher nur Notizen)
- [ ]  Skript Anfangswertprobleme 03: Abschnitt Anwendungen schreiben (SEIR-Modell, Massepunktsysteme wie Zweimassenschwinger und
  Doppelpendel als System erster Ordnung), Material: Videos A 4, 1.0 Blatt 8
- [ ]  Neue Notizen für Anfangswertprobleme 02 (Lösung für eine unbekannte Funktion) und Massepunkte (geparkt): die Folien nutzen vorerst blasse Bleistiftseiten
  aus `../../numMat/99-vor-corona/03-notizen/` (`02-awps.pdf` Seiten 1–6, `03-dynamik-massepunkte.pdf` Seiten 1, 2,
  12, 13; Hochformat, schlecht lesbar)
- [ ]  Videos für Anfangswertprobleme 02 (Lösung für eine unbekannte Funktion) aufnehmen (fehlen in der Playlist)
- [ ]  Videos mit Matlab (A 4.2.3, A 4.2.5, A 5.2.2, A 5.2.4) durch Python-Fassungen ersetzen
- [ ]  Zusatzthemen aus der Playlist einordnen: „NM Z 01 FVM 2D“ (https://youtu.be/ter-OxxZZqU, 4:36),
  „NM Z 02 1 Akustik FVM 1D“ (https://youtu.be/oiUoPpKUwr8, 33:39), z.B. für Studienarbeiten
- [X]  MATLAB-/Mathematica-Grafiken im Skript als Python-Code neu erzeugen
- [ ]  Geparkt: Aufgabe Van der Pol (Stabilität als Phänomen bei den Anfangswertproblemen), Material 2.0 Blatt 6
  (`../../numMat_2.0/aufgaben/06-systeme-von-dgln/06-systeme-von-dgln.qmd`), Python-Lösung
  `../../numMat_2.0/01-uebungsaufgaben/musterloesungen/anfangswertprobleme-python/02-stabilitaet.ipynb`; ggf. als
  Reserve oder bei der Wärmeleitung zum Vergleich

## Extension `tinh`

- [ ]  Schlichteres Book-Layout für `tinh-notes-typst` (todo in quarto-tinh), danach `make update-extension`
