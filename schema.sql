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