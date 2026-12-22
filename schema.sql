CREATE TABLE kunde (
    kunde_id  INTEGER PRIMARY KEY,
    name      TEXT NOT NULL,
    telefon   TEXT NOT NULL,
    adresse   TEXT,
    gebiet    TEXT
); 

CREATE TABLE gericht (
    gericht_id  INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    preis_cent  INTEGER NOT NULL
);

CREATE TABLE bestellung (
    bestellung_id  INTEGER PRIMARY KEY,
    kunde_id       INTEGER NOT NULL,
    anbieter       TEXT NOT NULL,
    bestellt_am    TEXT NOT NULL,
    FOREIGN KEY (kunde_id) REFERENCES kunde(kunde_id)
);

CREATE TABLE bestellposition (
    bestellung_id  INTEGER NOT NULL,
    gericht_id     INTEGER NOT NULL,
    menge          INTEGER NOT NULL CHECK (menge > 0),
    preis_cent     INTEGER NOT NULL,
    PRIMARY KEY (bestellung_id, gericht_id),
    FOREIGN KEY (bestellung_id) REFERENCES bestellung(bestellung_id),
    FOREIGN KEY (gericht_id) REFERENCES gericht(gericht_id)
);