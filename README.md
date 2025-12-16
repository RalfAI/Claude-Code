# Einfache MySQL Bibliotheks-Datenbank

Eine einfache MySQL-Datenbank zum Verwalten von Büchern und Autoren.

## 📚 Übersicht

Diese Datenbank enthält zwei Haupttabellen:
- **autoren**: Speichert Informationen über Autoren
- **buecher**: Speichert Informationen über Bücher mit Verknüpfung zu Autoren

## 🚀 Installation

### Voraussetzungen
- MySQL Server (Version 5.7 oder höher)
- MySQL Client oder phpMyAdmin

### Datenbank erstellen

1. **Schema erstellen:**
```bash
mysql -u root -p < schema.sql
```

2. **Beispieldaten laden:**
```bash
mysql -u root -p < sample_data.sql
```

Alternativ können Sie die SQL-Dateien auch direkt in phpMyAdmin importieren.

## 📊 Datenbankstruktur

### Tabelle: autoren
- `autor_id` - Primärschlüssel (AUTO_INCREMENT)
- `vorname` - Vorname des Autors
- `nachname` - Nachname des Autors
- `geburtsjahr` - Geburtsjahr
- `erstellt_am` - Zeitstempel der Erstellung

### Tabelle: buecher
- `buch_id` - Primärschlüssel (AUTO_INCREMENT)
- `titel` - Buchtitel
- `autor_id` - Fremdschlüssel zu autoren
- `erscheinungsjahr` - Erscheinungsjahr
- `isbn` - ISBN-Nummer
- `seitenzahl` - Anzahl der Seiten
- `erstellt_am` - Zeitstempel der Erstellung

## 💡 Beispiel-Abfragen

### Alle Bücher mit Autorennamen anzeigen:
```sql
SELECT b.titel, CONCAT(a.vorname, ' ', a.nachname) AS autor, b.erscheinungsjahr
FROM buecher b
JOIN autoren a ON b.autor_id = a.autor_id
ORDER BY b.erscheinungsjahr;
```

### Anzahl der Bücher pro Autor:
```sql
SELECT CONCAT(a.vorname, ' ', a.nachname) AS autor, COUNT(b.buch_id) AS anzahl_buecher
FROM autoren a
LEFT JOIN buecher b ON a.autor_id = b.autor_id
GROUP BY a.autor_id
ORDER BY anzahl_buecher DESC;
```

### Bücher nach Titel suchen:
```sql
SELECT * FROM buecher WHERE titel LIKE '%Faust%';
```

## 📝 Enthaltene Beispieldaten

Die Datenbank enthält 5 deutsche Autoren und 9 klassische Werke der deutschen Literatur:
- Johann Wolfgang Goethe (Faust, Die Leiden des jungen Werther)
- Friedrich Schiller (Wilhelm Tell)
- Thomas Mann (Buddenbrooks, Der Zauberberg)
- Hermann Hesse (Siddhartha, Der Steppenwolf)
- Franz Kafka (Die Verwandlung, Der Prozess)

## 🔧 Weitere Nutzung

Sie können die Datenbank erweitern durch:
- Hinzufügen weiterer Tabellen (z.B. Kategorien, Verlage)
- Erstellen von Views für häufige Abfragen
- Hinzufügen von Stored Procedures
- Implementierung von Triggern

## 📄 Lizenz

Dieses Projekt ist frei verfügbar für Bildungszwecke.
