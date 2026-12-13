# Tualo Timetracker

`tualo/timetracker` ist das Zeiterfassungsmodul für Tualo Office. Es erfasst Arbeitszeiten pro Mitarbeiter, Tag und Job. Zu jedem Eintrag gehören eine Leistungsart, ein Zeitraum oder eine Dauer und optional eine Anmerkung. Die Kalenderansicht und die Tagesliste helfen beim Auswählen und Bearbeiten bestehender Einträge.

## Voraussetzungen und Installation

Das Paket läuft in einer bestehenden Tualo-Office-Installation mit PHP, MariaDB, Ext JS und Tualo DataSets (DS). Die Stammdaten für Jobs, Jobstatus, Kalkulationen, Leistungsarten und das Organigramm müssen verfügbar sein.

1. Das Paket im Tualo-Office-Projekt mit Composer einbinden:

   ```sh
   composer require tualo/timetracker
   ```

2. Die SQL-Definitionen in der Mandantendatenbank einspielen:
   - [zeiterfassung.sql](src/sql/zeiterfassung.sql) für die Zeiterfassung, die Mitarbeiter-Tabelle und die DS-Metadaten.
   - [mitarbeiter_ersatz.sql](src/sql/mitarbeiter_ersatz.sql) und [view_readtable_mitarbeiter.sql](src/sql/view_readtable_mitarbeiter.sql) für die Mitarbeiterzuordnung und -anzeige.
   - [view_tualo_job_timetracker.sql](src/sql/view_tualo_job_timetracker.sql), danach [view_tualo_job_calculation_timetracker.sql](src/sql/view_tualo_job_calculation_timetracker.sql) für die Job- und Kalkulationsauswahl.
3. Die generierten DS- und Ext-JS-Klassen der Anwendung aktualisieren. Die verwendeten Rollen benötigen Leserechte für beide Auswahl-Views sowie die passenden Lese-, Anlage- und Schreibrechte für die Zeiterfassung.
4. Den Benutzer-Login über `mitarbeiter.user_login` einem Mitarbeiter zuordnen. Gibt es keine direkte Zuordnung, kann `mitarbeiter_ersatz` als Ersatzzuordnung dienen.

## Bedienung

1. Mitarbeiter und Tag auswählen.
2. Über **+** einen Eintrag anlegen oder einen vorhandenen Eintrag in der Tagesliste auswählen.
3. Job und Leistungsart wählen. Start und Ende oder die Dauer im Format `hh:mm` eingeben.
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
