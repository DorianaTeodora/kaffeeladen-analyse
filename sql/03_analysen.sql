-- Kaffeeladen GmbH: Geschäftsanalysen
-- Stichtag der Analyse: 2026-12-20

-- 1) Umsatz pro Monat
SELECT strftime('%Y-%m', datum) AS monat,
       COUNT(*)                 AS anzahl_rechnungen,
       ROUND(SUM(betrag), 2)    AS umsatz
FROM Rechnungen
GROUP BY monat
ORDER BY monat;

-- 2) Offene Posten (nicht oder nur teilweise bezahlte Rechnungen)
SELECT r.rechnung_id,
       k.name,
       r.datum,
       r.betrag,
       COALESCE(SUM(z.betrag), 0)                      AS bezahlt,
       ROUND(r.betrag - COALESCE(SUM(z.betrag), 0), 2) AS offen
FROM Rechnungen r
JOIN Kunden k         ON k.kunden_id   = r.kunden_id
LEFT JOIN Zahlungen z ON z.rechnung_id = r.rechnung_id
GROUP BY r.rechnung_id
HAVING offen > 0
ORDER BY r.datum;

-- 3) Vergessene Mahnungen (überfällig, aber keine Mahnung verschickt)
SELECT r.rechnung_id,
       k.name,
       r.datum,
       date(r.datum, '+14 days') AS faellig_am,
       r.betrag
FROM Rechnungen r
JOIN Kunden k ON k.kunden_id = r.kunden_id
WHERE r.mahnung_datum IS NULL
  AND date(r.datum, '+14 days') < '2026-12-20'
  AND r.betrag > (SELECT COALESCE(SUM(z.betrag), 0)
                  FROM Zahlungen z
                  WHERE z.rechnung_id = r.rechnung_id);

-- 4) Kandidaten für Inkasso (Mahnfrist abgelaufen, weiterhin unbezahlt)
SELECT r.rechnung_id,
       k.name,
       r.betrag,
       r.mahnung_datum,
       date(r.mahnung_datum, '+14 days') AS mahnfrist_ende
FROM Rechnungen r
JOIN Kunden k ON k.kunden_id = r.kunden_id
WHERE r.mahnung_datum IS NOT NULL
  AND date(r.mahnung_datum, '+14 days') < '2026-12-20'
  AND r.betrag > (SELECT COALESCE(SUM(z.betrag), 0)
                  FROM Zahlungen z
                  WHERE z.rechnung_id = r.rechnung_id);
