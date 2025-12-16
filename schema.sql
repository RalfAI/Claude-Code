-- Einfache MySQL Bibliotheks-Datenbank
-- Erstellt eine Datenbank für Bücher und Autoren

-- Datenbank erstellen
CREATE DATABASE IF NOT EXISTS bibliothek;
USE bibliothek;

-- Tabelle für Autoren
CREATE TABLE IF NOT EXISTS autoren (
    autor_id INT AUTO_INCREMENT PRIMARY KEY,
    vorname VARCHAR(50) NOT NULL,
    nachname VARCHAR(50) NOT NULL,
    geburtsjahr INT,
    erstellt_am TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabelle für Bücher
CREATE TABLE IF NOT EXISTS buecher (
    buch_id INT AUTO_INCREMENT PRIMARY KEY,
    titel VARCHAR(200) NOT NULL,
    autor_id INT,
    erscheinungsjahr INT,
    isbn VARCHAR(13),
    seitenzahl INT,
    erstellt_am TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (autor_id) REFERENCES autoren(autor_id)
);

-- Index für schnellere Suche
CREATE INDEX idx_titel ON buecher(titel);
CREATE INDEX idx_autor_nachname ON autoren(nachname);
