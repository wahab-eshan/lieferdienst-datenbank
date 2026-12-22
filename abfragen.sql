.headers on
.mode column


-- Welches Gericht wird am meisten bestellt?
SELECT gericht.name, SUM(bestellposition.menge) AS anzahl
FROM bestellposition
JOIN gericht ON bestellposition.gericht_id = gericht.gericht_id
GROUP BY gericht.gericht_id
ORDER BY anzahl DESC;

-- Welches Gericht bringt den meisten Umsatz?
SELECT gericht.name, SUM(bestellposition.menge * bestellposition.preis_cent) AS umsatz_cent
FROM bestellposition
JOIN gericht ON bestellposition.gericht_id = gericht.gericht_id
GROUP BY gericht.gericht_id
ORDER BY umsatz_cent DESC;

-- Über welchen Anbieter kommt der meiste Umsatz?
SELECT bestellung.anbieter,
       COUNT(DISTINCT bestellung.bestellung_id) AS bestellungen,
       SUM(bestellposition.menge * bestellposition.preis_cent) AS umsatz_cent
FROM bestellung
JOIN bestellposition ON bestellposition.bestellung_id = bestellung.bestellung_id
GROUP BY bestellung.anbieter
ORDER BY umsatz_cent DESC;

-- Zu welcher Stunde ist am meisten los?
SELECT strftime('%H', bestellt_am) AS stunde,
       COUNT(*) AS bestellungen
FROM bestellung
GROUP BY stunde
ORDER BY bestellungen DESC, stunde;

-- Welcher Fahrer liefert am meisten?
SELECT fahrer.name,
       COUNT(bestellung.bestellung_id) AS lieferungen
FROM fahrer
LEFT JOIN bestellung ON bestellung.fahrer_id = fahrer.fahrer_id
GROUP BY fahrer.fahrer_id
ORDER BY lieferungen DESC;

-- Aus welchem Gebiet kommen die meisten Lieferungen?
SELECT kunde.gebiet,
       COUNT(*) AS lieferungen
FROM bestellung
JOIN kunde ON kunde.kunde_id = bestellung.kunde_id
WHERE bestellung.art = 'Lieferung'
GROUP BY kunde.gebiet
ORDER BY lieferungen DESC;