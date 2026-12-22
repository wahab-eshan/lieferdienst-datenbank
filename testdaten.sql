PRAGMA foreign_keys = ON;

INSERT INTO gericht (gericht_id, name, preis_cent) VALUES
    (1, 'Lachs-Maki', 590),
    (2, 'California Roll', 750),
    (3, 'Miso-Suppe', 350),
    (4, 'Chicken Teriyaki Bowl', 1190),
    (5, 'Edamame', 450);

INSERT INTO kunde (kunde_id, name, telefon, adresse, gebiet) VALUES
    (1, 'Lena Hoffmann', '040 66969001', 'Musterweg 3', 'Altona'),
    (2, 'Murat Yilmaz', '040 66969002', 'Beispielallee 12', 'Eimsbüttel'),
    (3, 'Sofia Petersen', '040 66969003', 'Testgasse 7', 'Altona'),
    (4, 'Jonas Becker', '040 66969004', 'Musterweg 21', 'Winterhude'),
    (5, 'Amira Haddad', '040 66969005', NULL, NULL);

INSERT INTO fahrer (fahrer_id, name) VALUES
    (1, 'Tim'),
    (2, 'Sara'),
    (3, 'Deniz');

INSERT INTO bestellung (bestellung_id, kunde_id, fahrer_id, art, anbieter, bestellt_am) VALUES
    (1, 1, 1, 'Lieferung', 'Lieferando', '2026-12-04 18:45'),
    (2, 2, 2, 'Lieferung', 'Uber Eats', '2026-12-04 19:10'),
    (3, 5, NULL, 'Abholung', 'Telefon', '2026-12-05 12:30'),
    (4, 3, 1, 'Lieferung', 'Lieferando', '2026-12-05 19:20'),
    (5, 1, 3, 'Lieferung', 'Telefon', '2026-12-11 19:05'),
    (6, 4, 2, 'Lieferung', 'Lieferando', '2026-12-11 19:40'),
    (7, 2, 1, 'Lieferung', 'Uber Eats', '2026-12-12 20:15'),
    (8, 5, NULL, 'Abholung', 'Telefon', '2026-12-18 13:00');


INSERT INTO bestellposition (bestellung_id, gericht_id, menge, preis_cent) VALUES
    (1, 1, 2, 550),
    (1, 3, 1, 350),
    (2, 4, 1, 1190),
    (2, 5, 1, 450),
    (3, 1, 1, 550),
    (4, 2, 2, 750),
    (4, 1, 3, 550),
    (5, 4, 2, 1190),
    (5, 3, 2, 350),
    (6, 1, 2, 590),
    (6, 2, 1, 750),
    (7, 4, 1, 1190),
    (7, 1, 1, 590),
    (8, 2, 1, 750),
    (8, 5, 1, 450);