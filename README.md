# EnduraTrack V1

## Cloudflare Pages + GitHub
1. Neues GitHub-Repository `enduratrack` erstellen. Alle Dateien aus diesem ZIP direkt in den Repository-Stamm hochladen (index.html muss dort liegen).
2. Cloudflare Dashboard > Workers & Pages > Create > Pages > Connect to Git. Das neue Repository auswählen (ggf. GitHub App Berechtigung ergänzen, alte Projekte nicht entfernen).
3. Framework preset: None; Build command: leer; Build output directory: `.`; Production branch: main. Deploy.
4. Auf iOS: Safari > Teilen > Zum Home-Bildschirm. Offline-Grundfunktionen via Service Worker, OCR benötigt Internet.

## Daten
V1 speichert lokal je Browser, nicht in der Cloud. Backup im Profil exportieren und auf einem anderen Gerät wiederherstellen. Keine Anmeldungen, keine privaten Cloud-Profile. schema.sql ist nur eine Vorbereitung; keine D1-Bindung oder unsichere öffentliche API nötig. FitPlan12 bleibt unverändert. CSV-Vorlage im Aktivitätsbereich herunterladen; vorhandene FitPlan12-Exporte müssen ggf. angepasst werden. Automatischer Direktimport ist nicht implementiert.

## Import
GPX/TCX: Distanz, Höhe und Zeit aus Trackpunkten bzw. TCX Lap-Werten; Roh-Höhenwerte können verrauscht sein. Sportart und Werte manuell prüfen. Screenshots: Tesseract OCR im Browser mit CDN-Sprachdateien; Erkennung heuristisch, nicht mit realen Skiline/Slopes-Screenshots getestet. CSV/JSON: standardisierte Aktivitätsfelder date,sport,title,minutes,km,up,down,active,lifts,rpe,hr,sets,source,note. Sportcodes ski,tour,strength,hike,climb,run,bike,swim. Keine native Skiline-Saison-CSV-Zuordnung und kein FIT-Import in V1. CSV-Massenimport mit Bestätigung und Duplikatprüfung. Beispielwerte in CSV-Vorlage sind fiktiv.

## Trainingslogik
Heuristische Vorschläge, keine medizinische Freigabe. 28-Tage-Median, subjektive Belastung und Saisonpriorität; keine automatische sichere Bergroute. Historische Basiswerte sind editierbar. Fehlende Daten werden nicht als schlechte Leistung bewertet. Profile sind lokal, ohne Zugriffstrennung. Kein verbindlicher Wettkampfplan. Kalender ist dynamisch, keine archivierten Planstände. Keine automatische Cloud-Synchronisierung oder Freunde-Vergleiche in V1.
