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