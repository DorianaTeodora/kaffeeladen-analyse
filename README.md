# ☕ Kaffeeladen-Analyse

Geschäftsprozess- und Verkaufsanalyse für einen fiktiven Kaffee-Onlineshop.
Portfolio-Projekt im Rahmen meines Studiums der Wirtschaftsinformatik.

## Firmenprofil

Die **Kaffeeladen GmbH** ist ein kleiner Online-Shop aus Stuttgart, der
Kaffeebohnen und Zubehör verkauft.

- **Mitarbeiter:** 3 (Geschäftsführung, Vertrieb, Buchhaltung)
- **Kunden:** ca. 200
- **Produkte:** Kaffeebohnen, gemahlener Kaffee, Zubehör (Mühlen, Filter, Tassen)

## Ausgangsproblem

Rechnungen werden bisher in Excel verwaltet. Offene Zahlungen werden oft
zu spät bemerkt, Mahnungen werden unregelmäßig verschickt, und es gibt
keinen Überblick über Umsatz und Top-Produkte.

## Projektziel

1. Den Bestell- und Rechnungsprozess mit **BPMN** modellieren (Ist- und Soll-Prozess)
2. Eine relationale **Datenbank (SQLite)** für Kunden, Produkte, Rechnungen und Zahlungen entwerfen
3. Mit **SQL** typische Geschäftsfragen beantworten (z. B. offene Posten, Umsatz pro Monat)
4. Die Ergebnisse in einem einfachen **Dashboard** darstellen

## Soll-Prozess (BPMN)

![Soll-Prozess](docs/soll-prozess.png)

**Problem im Ist-Zustand:** Rechnungen wurden in Excel verwaltet, und niemand
hat systematisch geprüft, ob Kunden fristgerecht bezahlen. Offene Forderungen
wurden oft zu spät oder gar nicht bemerkt.

**Lösung im Soll-Prozess:** Die Buchhaltung prüft jede Zahlung nach Ablauf der
Zahlungsfrist. Bei Zahlungsverzug wird eine Mahnung verschickt und eine weitere
Frist von 14 Tagen gesetzt. Bleibt die Zahlung weiterhin aus, entscheidet die
Geschäftsführung über die Beauftragung eines Inkassounternehmens.
Dadurch ist klar geregelt, **wer wann was** tun muss, und offene Posten
gehen nicht mehr verloren.

## ER-Modell

![ER-Modell](docs/er-modell.png)

Die Datenbank besteht aus drei Tabellen: **Kunden**, **Rechnungen** und
**Zahlungen**. Ein Kunde kann mehrere Rechnungen haben, und eine Rechnung
kann in mehreren Teilzahlungen beglichen werden (jeweils 1:n-Beziehung).
Das Feld `mahnung_datum` bildet den Mahnprozess aus dem BPMN-Modell ab.

## Datenbank (SQLite)

Die Datenbank wird mit dem Skript [`sql/01_create_tables.sql`](sql/01_create_tables.sql)
erstellt. Primär- und Fremdschlüssel sowie Prüfregeln (`NOT NULL`, `CHECK`, `UNIQUE`)
sichern die Datenqualität.

![Datenbankstruktur](docs/db-struktur.png)

## Testdaten und Datenqualität

Die fiktiven Testdaten werden mit [`sql/02_insert_data.sql`](sql/02_insert_data.sql)
geladen: 8 Kunden, 12 Rechnungen und 10 Zahlungen. Die Daten bilden alle Fälle
aus dem BPMN-Modell ab, z. B. pünktliche Zahlung, Teilzahlung, Zahlung nach
Mahnung und offene Posten.

Die Datenbank schützt sich selbst vor fehlerhaften Eingaben:

- **Fremdschlüssel:** Eine Rechnung für einen nicht existierenden Kunden wird abgelehnt.
- **CHECK-Regel:** Negative oder leere Beträge werden abgelehnt.

![Test Fremdschlüssel](docs/test-fremdschluessel.png)

## SQL-Analysen

Alle Abfragen befinden sich in [`sql/03_analysen.sql`](sql/03_analysen.sql).
Stichtag der Analyse: **20.12.2026**.

### 1. Umsatz pro Monat
![Umsatz pro Monat](docs/analyse-umsatz-pro-monat.png)

November ist mit 500,30 € der umsatzstärkste Monat. Der Dezember ist noch
nicht abgeschlossen und daher nur eingeschränkt vergleichbar.

### 2. Offene Posten
![Offene Posten](docs/analyse-offene-posten.png)

Vier Rechnungen sind offen, insgesamt **435,30 €**. Wichtig: Mit einem
`LEFT JOIN` werden auch Rechnungen ohne jede Zahlung gefunden.

### 3. Vergessene Mahnungen
![Vergessene Mahnungen](docs/analyse-vergessene-mahnungen.png)

Rechnung 110 ist seit dem 17.12.2026 überfällig, aber es wurde keine Mahnung
verschickt. Genau dieses Problem aus dem Ist-Zustand wird hier automatisch erkannt.

### 4. Kandidaten für Inkasso
![Inkasso](docs/analyse-inkasso.png)

Rechnung 105 (150,00 €) ist trotz Mahnung unbezahlt. Gemäß Soll-Prozess
entscheidet die Geschäftsführung über die Beauftragung eines Inkassounternehmens.

## Projektstruktur

| Ordner  | Inhalt                                     |
|---------|--------------------------------------------|
| `docs/` | BPMN-Diagramme und ER-Modell               |
| `sql/`  | SQL-Skripte (Tabellen und Abfragen)        |
| `data/` | SQLite-Datenbank                           |

## Technologien

draw.io (BPMN, ER-Modell) · SQLite · SQL · Git/GitHub

## Projektstatus

- [x] Projektstruktur und Firmenprofil
- [x] BPMN: Soll-Prozess mit Swimlanes
- [x] ER-Modell und Datenbank
- [x] SQL-Analysen
- [ ] Dashboard

---
*Hinweis: Die Kaffeeladen GmbH ist ein fiktives Unternehmen. Alle Daten sind erfunden.*
