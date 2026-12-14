# Tualo Timetracker

`tualo/timetracker` ist das Zeiterfassungsmodul für Tualo Office. Es erfasst Arbeitszeiten pro Mitarbeiter, Tag und Job. Zu jedem Eintrag gehören eine Leistungsart, ein Zeitraum oder eine Dauer und optional eine Anmerkung. Die Kalenderansicht und die Tagesliste helfen beim Auswählen und Bearbeiten bestehender Einträge.

## Voraussetzungen und Installation

Das Paket läuft in einer bestehenden Tualo-Office-Installation mit PHP, MariaDB, Ext JS und Tualo DataSets (DS). Die Stammdaten für Jobs, Jobstatus, Kalkulationen, Leistungsarten und das Organigramm müssen verfügbar sein.

1. Das Paket im Tualo-Office-Projekt mit Composer einbinden:

   ```sh
   composer require tualo/timetracker
   ```

2. Die SQL-Installation aus dem Tualo-Office-Projektordner ausführen (`<mandant>` durch die Mandanten-ID ersetzen):

   ```sh
   ./tm install-sql-timetracker --client <mandant>
   ```

   Der Befehl installiert bzw. aktualisiert Tabellen, Views und DS-Metadaten und bricht beim ersten SQL-Fehler ab. Bereits ausgeführte SQL-Anweisungen werden dabei nicht zurückgerollt. Der [Altimport](src/sql/zeiterfassung-1.sql) wird nicht ausgeführt.
3. Die generierten DS- und Ext-JS-Klassen der Anwendung aktualisieren. Wenn der Ext-JS-Compiler konfiguriert ist, geht das mit `./tm compile --client <mandant>`. Die verwendeten Rollen benötigen Leserechte für beide Auswahl-Views sowie die passenden Lese-, Anlage- und Schreibrechte für die Zeiterfassung.
4. Den Benutzer-Login über `mitarbeiter.user_login` einem Mitarbeiter zuordnen. Gibt es keine direkte Zuordnung, kann `mitarbeiter_ersatz` als Ersatzzuordnung dienen.

## Bedienung

1. Mitarbeiter und Tag auswählen.
2. Über **+** einen Eintrag anlegen oder einen vorhandenen Eintrag in der Tagesliste auswählen.
3. Job und Leistungsart wählen. Die Jobsuche schlägt ab dem ersten Zeichen passende Jobnummern vor und ergänzt den ersten Treffer. Start und Ende oder die Dauer im Format `hh:mm` eingeben.
4. Über **Speichern** oder `Strg+S` beziehungsweise `⌘S` speichern.

### Kalkulation auswählen

Die Jobliste enthält offene Jobs (`job_status.is_open = 1`). Für die Zuordnung zählen nur offene Kalkulationen (`report_states.is_open = 1`) des ausgewählten Jobs:

| Offene Kalkulationen | Verhalten |
| --- | --- |
| Keine | Das Auswahlfeld bleibt ausgeblendet. `zeiterfassung.calculation_id` wird auf `NULL` gesetzt. |
| Eine | Das Auswahlfeld bleibt ausgeblendet. Die ID wird automatisch übernommen. |
| Mehrere | Das Auswahlfeld zeigt nur Kalkulationen dieses Jobs. Vor dem Speichern muss eine davon ausgewählt werden. |

## Integration

- Das Ext-JS-Panel wird als `xtype: 'timetracker'` eingebunden.
- `GET /timetracker/mitarbeiter_id` ermittelt die Mitarbeiterzuordnung des angemeldeten Benutzers. `GET /timetracker/time` liefert die Serverzeit.
- Für separate Auswertungen kann eine View wie `view_tualo_job_zeiterfassung` den Dokumentnamen über `zeiterfassung.calculation_id` und die zugehörige Job-ID ermitteln. Diese Auswertungs-View ist nicht Teil des Pakets.

## Lizenz

[MIT](LICENSE)
