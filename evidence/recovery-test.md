
# Database Backup and Recovery Test

## 1. Test Information

- **Project:** GLPI Helpdesk & IT Asset Management Lab
- **Date:** 13 December 2026
- **Database:** glpi
- **Test database:** glpi_restore_test
- **Operating system:** Kali Linux
- **Database server:** MariaDB 11.8.9

## 2. Backup Creation

A database backup was created using the Bash backup script.

Command:

```bash
bash scripts/backup-database.sh
```

Result:

```text
Backup saved: /root/glpi-backups/glpi_2026-12-13_070718.sql.gz
```

The script also performed an archive integrity check using `gzip -t`.

## 3. Restoration Test

The backup was restored into a separate test database to avoid modifying the original GLPI database.

Command:

```bash
bash scripts/restore-database.sh \
/root/glpi-backups/glpi_2026-12-13_070718.sql.gz
```

Result:

```text
glpi_agents
glpi_agenttypes
glpi_alerts
glpi_apiclients
glpi_applianceenvironments
glpi_appliances
glpi_appliances_items
glpi_appliances_items_relations
glpi_appliancetypes
glpi_assets_assetdefinitions

Restoration successful: glpi_restore_test
```

## 4. Test Results

| Test | Result |
|---|---|
| Backup creation | Successful |
| Compressed archive integrity | Successful |
| Test database creation | Successful |
| Database restoration | Successful |
| Table listing | Successful |
| Original database overwritten | No |

## 5. Conclusion

The database backup and restoration scripts were successfully tested.

The backup was restored into a separate MariaDB database named `glpi_restore_test`, and the restored tables were displayed successfully.

The original GLPI database was not overwritten.

This test confirms that the database backup can be restored at the MariaDB level. A complete application-level recovery test remains to be performed.
