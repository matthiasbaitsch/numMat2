# Umstellung LaTeX-Skript → Quarto

Stand: 3. November 2026. Quelle: `../../numMat/01-skript`. Die Kapitel liegen als `skript/skript.qmd` in den Themen
unter `bausteine/`, loi-moi setzt sie zum Book `lernpfad/skript` zusammen.

## Überblick

| Altes Kapitel | Thema |
|---|---|
| `__s-01-modellbildung` | `01-stabtragwerke/01-modellierung` |
| `__s-02-fachwerkstab` bis Abschnitt Stabendkräfte | `01-stabtragwerke/02-stabendkraefte` |
| `__s-02-fachwerkstab` ab Abschnitt Kräftegleichgewicht | `01-stabtragwerke/04-berechnung` |
| `__a-01-eine-unbekannte-funktion` | `02-anfangswertprobleme/01-einfuehrung` (Einleitung) und `02-anfangswertprobleme/02-loesung-eine-unbekannte` |
| `__a-02-dynamik-massepunkt` | `_geparkt/massepunkte` (geparkt) |
| `__a-03-mehrere-unbekannte-funktionen` | `02-anfangswertprobleme/03-loesung-mehrere-unbekannte` |

## Allgemeine Entscheidungen

- Wie in Mathematik B: Text neben Bild untereinander, `\paragraph{Titel.}` als Überschrift `#### Titel` (ohne
  Nummer, tinh-notes nummeriert nur bis Ebene 3).
- Abbildungen mit mehreren Bildern: Bilder mit `width` in Prozent nebeneinander in einer Zeile (eine Zeile je
  Bildreihe), Breiten aus den Seitenverhältnissen, so dass die Bilder einer Reihe gleich hoch sind. Nicht mit
  `layout="[[…],[…]]"`: Quarto macht daraus bei Typst ein Gitter mit einer Spalte ohne Bildbreiten.
- Rasterbilder in PDFs mit `pdftoppm -cropbox`, sonst kommt die ganze Seite (MediaBox) statt des Ausschnitts.
- Makros aufgelöst: `\mmund` → `\quad\text{und}\quad`, `\mlin` → `_{\text{lin}}`; `\mmat`, `\R`, `\mtran`, `\SI`
  kommen aus der Extension tinh.
- `\intertext`, `multline` und `align` (nicht in MathJax) als `aligned` bzw. getrennte Gleichungen.
- Zeichnungen per `pdf2svg` aus `*-eps-converted-to.pdf` als SVG, Originale (EPS, PDF) in `skript/bilder/orig/`.
  Rasterbilder in PDFs (`everything-is-3d`, `hoersaal-h9`) mit `pdftoppm -r 300 -cropbox` als PNG. Fotos mit sprechenden
  Namen (`knoten-muengsten.jpg` statt `geruest-06302.jpg` usw.).
- Literatur (`numerische-mathematik-skript.bib`) nach `bausteine/bibliographie.bib`, Literaturverzeichnis in
  `lernpfad/skript/literatur.qmd`.
- Tippfehler und Kommas stillschweigend korrigiert; inhaltliche Korrekturen siehe unten.

## Modellierung von Stabtragwerken

- Listen mit `\pro`/`\con` als zwei Listen „Vorteile“ und „Nachteile“.

## Fachwerke

- Kapitel geteilt: „Fachwerke: Stabendkräfte“ (Einleitung, Grundidee, Stabendkräfte) und „Fachwerke: Berechnung“
  (Rechenbeispiel, Assemblierungsmatrix, Berechnungsprozedur).
- Korrekturen:
  - Tangentialebene: $f : \R^2 \to \R$ statt $f : \R^2 \to \R^2$.
  - Linearisierte Normalkraft: Summanden in der Reihenfolge $u_{11}, u_{12}, u_{21}, u_{22}$ (vorher $u_{11}, u_{21},
    u_{12}, u_{22}$).
  - Knotenlast: $\mathbf{F}_2 = (0, R_{22})^\top$ statt $(0, R_{12})^\top$.
  - Beitrag von Stab 1: $\mathbf{t}_0$ statt $\mathbf{t}$ und $l_0$ statt $l$; globale Stabendkräfte mit Hut.
  - Normalkraft Stab 2: $\mathbf{d}_0 = (0, 1)^\top$ und Verschiebungsdifferenz $(0.027, 0.0045)^\top$ (vorher
    $(1, 0)^\top$ und $(0.0045, 0)^\top$, Ergebnis 90 kN war richtig). Rechenbeispiel mit Python nachgerechnet.
  - Normalkräfte: Formel und Stabrichtungen (aus der Abbildung) vorangestellt, $EA = 60000$ kN genannt (vorher
    ohne Einheit, während die Verschiebungen in MN gerechnet wurden).
- Beispiel Indexvektor als `#exm-indexvektor`.

## Anfangswertprobleme erster Ordnung

- Kästen mit Rechenvorschriften (`framed`) als Definitionen `#def-euler`, `#def-halbschritt`, `#def-runge-kutta`, Bild
  und Formel untereinander. Anfangswertproblem als `#def-anfangswertproblem`, Beispiele als `#exm-…`.
- Bild `halbschritt-integration-2` war nicht referenziert, jetzt aus dem Beispiel zum Halbschrittverfahren.
- Richtungsfeld `beispiel-dgl` (vorher Mathematica) und `numerische-loesung` (vorher MATLAB) als ausgeführte Python-Zellen im Skript, MATLAB-Code und Mathematica-Notebook nicht übernommen.
- Korrekturen:
  - Beispiel Anfangswertproblem: $F(x, y) = x - y$ statt $y - x$ (passt zur Differentialgleichung und zur Lösung).
  - Richtungsfeld zum Beispiel Anfangswertproblem: Lösung mit $y(0) = 1$ wie im Text statt $y(0) = 1/2$.
  - Leonhard statt Leonard Euler.

## Bewegung von Massepunkten

- Korrekturen:
  - Auto im Kreis: Querbeschleunigung $(625/162)/9.81 \approx 0.39\,g$ statt $0.04\,g$.
  - Dämpfer: Dämpfungskonstante $c$ (wie in der Formel) statt $d$.
  - Doppelpendel, Gleichung (f1): fehlende Klammer ergänzt, rechte Seite
    $-\dot\theta_1^2\cos\theta_1(\tan\theta_1-\tan\theta_2) - \dot\theta_2^2\cos\theta_2(\tan\theta_1-\tan\theta_2) - g/l$
    statt $(2\tan\theta_1+\tan\theta_2)$ bzw. $(\tan\theta_1+\tan\theta_2)$. Mit sympy geprüft: (f2) und die
    Endgleichungen waren richtig.
  - Abschnitt „Dynamik des Massepunktes“ → „Dynamik des Massepunkts“ (wie „Kinematik des Massepunkts“).

## Anfangswertprobleme mit mehreren unbekannten Funktionen

- Abbildungen `flowfield` und `flowfield-all` (vorher MATLAB) als ausgeführte Python-Zellen im Skript, MATLAB-Code nicht übernommen. `flowfield` ist eine Abbildung mit drei Teilbildern und Farbskala statt drei Bildern. Startpunkte für `flowfield-all` bei $-7 \leq x_2 \leq 5$ statt $-7 \leq x_2 \leq 7$ (Partikel von unten füllen das Gebiet unten rechts, oben ist es ohnehin dicht), Pfade nach der Zeit eingefärbt, Bildunterschrift um "Die Farbe gibt den Zeitpunkt an." ergänzt.
- Rechenvorschrift Euler für Systeme als `#def-euler-system`, Verweis auf das Kapitel zu einer unbekannten
  Funktion mit `@sec-anfangswertprobleme`.
- Abschnitt „Anwendungen“ (SIR-Modell, Massepunktsysteme) weggelassen, im Original nur „TODO“ (siehe `todo.md`).
- Korrekturen:
  - Gebiet „von 20 m auf 10 m“ statt „von 10 m auf 20 m“ (passend zu $[0, 20] \times [-5, 5]$).
  - d'Alembert statt d'Alambert.
  - Bildunterschrift `flowfield-all`: $x_2$-Achse statt $y$-Achse.
  - „Die Rechnung können Sie dem Matlab-File auf Moodle entnehmen“ → „Die Rechnung lässt sich leicht programmieren“.
