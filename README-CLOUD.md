# EnduraTrack V2 – Cloud-Konten
1. Alle Dateien inklusive Ordner functions/api ins bestehende GitHub-Repository hochladen. Pages: Framework None, Build command leer, Output directory `.`.
2. Cloudflare Dashboard > Storage & databases > D1 > Create database: `enduratrack`.
3. In der D1-Konsole den Inhalt von schema.sql ausführen (alle CREATE-Anweisungen).
4. Workers & Pages > EnduraTrack > Settings > Bindings > Add > D1 database. Variable name exakt `DB`, Datenbank `enduratrack`. Für Production; optional getrennte Preview-Datenbank. Speichern und neu deployen.
5. Website öffnen, eigenes Konto erstellen (Benutzername und mindestens 10 Zeichen Passwort). Auf jedem Gerät dieselben Anmeldedaten verwenden. Jede Person registriert ein eigenes Konto. Keine gemeinsame Passwortnutzung.
6. Im Profil kann ein bisheriges lokales Profil übernommen werden (nur auf dem ursprünglichen Browser und derselben Domain). Das ersetzt das Cloud-Profil; vorher Backup sichern. Neue Konten beginnen ohne persönliche Leistungswerte und mit pausierten Sportarten.

Änderungen werden automatisch gespeichert. Bei Netzfehler im Profil Synchronisieren wählen; vor Schließen prüfen. Gleichzeitige Bearbeitung wird über Versionsnummer erkannt; bei Konflikt Backup herunterladen und Cloud neu laden. Keine automatische Zusammenführung. Keine Offline-Anmeldung; ungespeicherte Änderungen sind nur im Arbeitsspeicher. Passwort-Reset und E-Mail-Verifizierung noch nicht vorhanden. Keine automatische FitPlan12-Synchronisierung. V1 README beschreibt historische Funktionen, nicht den Cloud-Status von V2.
