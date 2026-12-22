# Lieferdienst-Datenbank

Neben meinem Informatikstudium arbeite ich im Lieferservice. Dort kommen
Bestellungen über viele Wege rein: Lieferando, Uber Eats, Telefon oder direkt im
Laden. So ist die Idee zu diesem Projekt entstanden: eine Datenbank, die alles an
einem Ort sammelt und zeigt, was im Laden wirklich los ist.

## Aufbau

```mermaid
erDiagram
    KUNDE ||--o{ BESTELLUNG : "gibt auf"
    FAHRER |o--o{ BESTELLUNG : "liefert"
    BESTELLUNG ||--|{ BESTELLPOSITION : "enthält"
    GERICHT ||--o{ BESTELLPOSITION : "kommt vor in"
```

| Datei | Inhalt |
|---|---|
| `schema.sql` | Tabellen und Regeln |
| `testdaten.sql` | erfundene Beispieldaten |
| `abfragen.sql` | sechs Auswertungen |

## Auswertungen

- Welches Gericht wird am meisten bestellt?
- Welches Gericht bringt den meisten Umsatz?
- Über welchen Anbieter kommt der meiste Umsatz?
- Zu welcher Stunde ist am meisten los?
- Welcher Fahrer liefert am meisten?
- Aus welchem Gebiet kommen die meisten Lieferungen?

Beispiel, Umsatz pro Anbieter:

```
anbieter    bestellungen  umsatz_cent
----------  ------------  -----------
Lieferando  3             6530
Telefon     3             4830
Uber Eats   2             3420
```

## Warum so gebaut?

- **Preis in der Bestellposition:** Dort steht der Preis zum Zeitpunkt der
  Bestellung. Wird ein Gericht teurer, bleibt der alte Umsatz richtig.
- **Lieferung oder Abholung:** Eine Abholung darf keinen Fahrer haben. Das prüft
  die Datenbank selbst.
- **Geld in Cent:** Ganze Zahlen vermeiden Rundungsfehler.

## Ideen für später

- **Küche:** Wer arbeitet wann, und wer übernimmt welche Aufgaben?
- **Schichtplan:** Sind zu den stärksten Stunden genug Leute da?
- **Lager:** Welche Zutaten gehen aus und müssen nachbestellt werden?

## Starten

Du brauchst nur SQLite.

```
sqlite3 lieferdienst.db < schema.sql
sqlite3 lieferdienst.db < testdaten.sql
sqlite3 lieferdienst.db < abfragen.sql
```

Alle Daten sind frei erfunden.