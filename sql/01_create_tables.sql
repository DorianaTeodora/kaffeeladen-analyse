-- Kaffeeladen GmbH: Tabellen anlegen
PRAGMA foreign_keys = ON;

CREATE TABLE Kunden (
    kunden_id   INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    stadt       TEXT,
    email       TEXT UNIQUE
);

CREATE TABLE Rechnungen (
    rechnung_id    INTEGER PRIMARY KEY,
    kunden_id      INTEGER NOT NULL,
    datum          DATE NOT NULL,
    betrag         REAL NOT NULL CHECK (betrag > 0),
    mahnung_datum  DATE,
    FOREIGN KEY (kunden_id) REFERENCES Kunden(kunden_id)
);

CREATE TABLE Zahlungen (
    zahlung_id     INTEGER PRIMARY KEY,
    rechnung_id    INTEGER NOT NULL,
    zahlungsdatum  DATE NOT NULL,
    betrag         REAL NOT NULL CHECK (betrag > 0),
    zahlungsart    TEXT,
    FOREIGN KEY (rechnung_id) REFERENCES Rechnungen(rechnung_id)
);
