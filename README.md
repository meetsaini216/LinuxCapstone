# Linux Admin Toolkit

**Student:** Meet | **Roll No:** 2601940065 | **Course:** MCA (AI/ML)

A set of Bash scripts that automate common Linux system administration and monitoring tasks, controlled from one menu.

## Features
| Script | Purpose |
|---|---|
| `scripts/system_info.sh` | Hostname, OS, kernel, uptime, CPU, RAM |
| `scripts/disk_monitor.sh` | Disk usage per partition, alert above threshold |
| `scripts/resource_monitor.sh` | CPU load and memory usage, top processes |
| `scripts/user_manager.sh` | List / add / delete / lock users |
| `scripts/backup.sh` | Timestamped `.tar.gz` backup, keeps latest 5 |
| `scripts/log_cleanup.sh` | Deletes `.log` files older than N days |
| `scripts/service_check.sh` | Checks if services (cron, ssh) are running |
| `scripts/health_report.sh` | Runs all checks and saves one report |

All actions are logged to `logs/toolkit.log`. Thresholds are set in `config/toolkit.conf`.

## Folder structure
```
linux-admin-toolkit/
├── toolkit.sh            # main menu
├── config/toolkit.conf   # thresholds & settings
├── scripts/              # all modules
├── sample_data/          # sample files for backup testing
├── logs/                 # toolkit.log + sample health report
└── backups/              # created backups
```

## How to run
```bash
git clone https://github.com/<your-username>/linux-admin-toolkit.git
cd linux-admin-toolkit
chmod +x toolkit.sh scripts/*.sh
./toolkit.sh                         # interactive menu
```
Run modules directly:
```bash
bash scripts/system_info.sh
bash scripts/disk_monitor.sh
bash scripts/backup.sh /path/to/folder
sudo bash scripts/user_manager.sh add newuser   # user changes need sudo
```

## Automate with cron
```bash
crontab -e
0 * * * * /path/to/linux-admin-toolkit/scripts/health_report.sh   # hourly health report
0 2 * * * /path/to/linux-admin-toolkit/scripts/backup.sh /home/user/data   # daily backup 2 AM
```

## Requirements
Linux (Ubuntu/Debian/CentOS), Bash 4+, standard tools: `df`, `free`, `ps`, `tar`, `find`, `useradd`.
