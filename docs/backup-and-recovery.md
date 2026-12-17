# Backup and Recovery

Lab: GLPI on Kali Linux with MariaDB (fictional organisation, BurundiTech Services).

## What is backed up

The GLPI database, using `scripts/backup-database.sh`. The backup is a compressed SQL dump saved in `~/glpi-backups/` with the date and time in its name. Backups are never committed to GitHub (see `.gitignore`).

## How the backup works

1. The script runs `mariadb-dump` with `--single-transaction`, so the database stays usable during the dump.
2. The output is compressed with gzip.
3. `gzip -t` checks that the file is not corrupted.
4. File permissions are restricted with `umask 077`, because the dump contains data.

Run it:

```bash
bash scripts/backup-database.sh
```

## How the restore test works

`scripts/restore-database.sh` restores a backup into a **separate** database called `glpi_restore_test`, never over the live one. It stops if that database already exists, checks that the backup file is valid, and lists the first restored tables.

```bash
bash scripts/restore-database.sh ~/glpi-backups/FILE_NAME.sql.gz
```

## Limits of this test

- It covers the database only. A full GLPI recovery also needs the GLPI `files` folder and the encryption key (`glpicrypt.key`), which must be stored privately and not on GitHub.
- The restore test checks that tables exist. It does not yet compare the data (for example, ticket and computer counts) between the live and restored databases.

## Evidence

See `evidence/recovery-test.md` for the date, commands and result of the restore test.
