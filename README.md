# Linux Sysadmin Scripts

[![tests](https://github.com/Kkou-u/linux-sysadmin-scripts/actions/workflows/tests.yml/badge.svg)](https://github.com/Kkou-u/linux-sysadmin-scripts/actions/workflows/tests.yml)
![Bash](https://img.shields.io/badge/Bash-5-4EAA25)

Small Bash scripts for daily server work, and a [cheat sheet](cheatsheet.md).

| Script | What it does |
| --- | --- |
| [health-check.sh](scripts/health-check.sh) | Shows uptime, load, memory, disks and top processes |
| [disk-alert.sh](scripts/disk-alert.sh) | Warns when a filesystem is over a limit |
| [backup.sh](scripts/backup.sh) | Compresses a folder, verifies it and keeps the newest copies |
| [failed-logins.sh](scripts/failed-logins.sh) | Counts failed SSH logins per address |

## Usage

```bash
bash scripts/health-check.sh
bash scripts/disk-alert.sh 90
bash scripts/backup.sh /var/www /srv/backups 7
bash scripts/failed-logins.sh sample_data/auth.log
```

```
3 attempts from 203.0.113.7
1 attempts from 198.51.100.23
```

To run a check every morning, add a line with `crontab -e`:

```
0 7 * * * /opt/scripts/disk-alert.sh 85
```

## Tests

```bash
bash tests/run-tests.sh
```

## Limitations

- Written for GNU/Linux (Debian and Ubuntu style log paths).
- Backups stay on the same machine unless the backup folder is a mounted share.

All sample data is fictional.
