-- Beispieldaten für die Bibliotheks-Datenbank
USE bibliothek;

-- Beispiel-Autoren einfügen
INSERT INTO autoren (vorname, nachname, geburtsjahr) VALUES
('Johann Wolfgang', 'Goethe', 1749),
('Friedrich', 'Schiller', 1759),
('Thomas', 'Mann', 1875),
('Hermann', 'Hesse', 1877),
('Franz', 'Kafka', 1883);

-- Beispiel-Bücher einfügen
INSERT INTO buecher (titel, autor_id, erscheinungsjahr, isbn, seitenzahl) VALUES
('Faust', 1, 1808, '9783150000014', 336),
('Die Leiden des jungen Werther', 1, 1774, '9783150000021', 144),
('Wilhelm Tell', 2, 1804, '9783150000038', 128),
('Buddenbrooks', 3, 1901, '9783150000045', 752),
('Der Zauberberg', 3, 1924, '9783150000052', 1008),
('Siddhartha', 4, 1922, '9783150000069', 152),
('Der Steppenwolf', 4, 1927, '9783150000076', 288),
('Die Verwandlung', 5, 1915, '9783150000083', 80),
('Der Prozess', 5, 1925, '9783150000090', 304);
