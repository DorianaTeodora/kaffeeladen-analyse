-- Kaffeeladen GmbH: Testdaten (fiktiv)
PRAGMA foreign_keys = ON;

-- Kunden
INSERT INTO Kunden (kunden_id, name, stadt, email) VALUES
(1, 'Max Mustermann 1', 'Stuttgart',   'max.mustermann1@example.de'),
(2, 'Max Mustermann 2', 'Esslingen',   'max.mustermann2@example.de'),
(3, 'Max Mustermann 3', 'Stuttgart',   'max.mustermann3@example.de'),
(4, 'Max Mustermann 4', 'Ludwigsburg', 'max.mustermann4@example.de'),
(5, 'Max Mustermann 5', 'Böblingen',   'max.mustermann5@example.de'),
(6, 'Max Mustermann 6', 'Stuttgart',   'max.mustermann6@example.de'),
(7, 'Max Mustermann 7', 'Waiblingen',  'max.mustermann7@example.de'),
(8, 'Max Mustermann 8', 'Esslingen',   'max.mustermann8@example.de');

-- Rechnungen (Zahlungsziel: 14 Tage)
INSERT INTO Rechnungen (rechnung_id, kunden_id, datum, betrag, mahnung_datum) VALUES
(101, 1, '2026-10-05',  45.90, NULL),
(102, 3, '2026-10-08', 120.00, NULL),
(103, 1, '2026-10-20',  32.50, '2026-11-10'),
(104, 2, '2026-10-25',  89.00, NULL),
(105, 4, '2026-11-02', 150.00, '2026-11-20'),
(106, 5, '2026-11-05',  27.80, NULL),
(107, 6, '2026-11-12',  64.50, NULL),
(108, 2, '2026-11-18', 210.00, '2026-12-15'),
(109, 7, '2026-11-25',  48.00, NULL),
(110, 3, '2026-12-03',  75.40, NULL),
(111, 8, '2026-12-10',  99.90, NULL),
(112, 6, '2026-12-15',  38.20, NULL);

-- Zahlungen
INSERT INTO Zahlungen (zahlung_id, rechnung_id, zahlungsdatum, betrag, zahlungsart) VALUES
(501, 101, '2026-10-12',  45.90, 'Überweisung'),
(502, 102, '2026-10-15',  60.00, 'PayPal'),
(503, 102, '2026-10-20',  60.00, 'PayPal'),
(504, 103, '2026-11-18',  32.50, 'Überweisung'),
(505, 104, '2026-11-02',  89.00, 'Kreditkarte'),
(506, 106, '2026-11-10',  27.80, 'PayPal'),
(507, 107, '2026-11-20',  64.50, 'Überweisung'),
(508, 108, '2026-11-28', 100.00, 'Überweisung'),
(509, 109, '2026-12-01',  48.00, 'Kreditkarte'),
(510, 112, '2026-12-18',  38.20, 'PayPal');
