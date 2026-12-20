# Way Ferah: Linux Web Server for a Doctor's Home Clinic

A small clinic website hosted on **Rocky Linux** with **Apache**, firewalld, SELinux, scripted deployment, backups and a health check.

> Status: tested on Rocky Linux 10.2 in VirtualBox (NAT networking, SSH via port forwarding).

## What it shows
Linux administration in a real project: `dnf`, `systemctl`, `firewall-cmd`, file permissions and SELinux (`restorecon`), Bash automation, cron backups.

## Structure
```
site/                  Website. Clinic details live in site/config.js
  config.example.js    Template (config.js is not committed)
  assets/              Logos
scripts/
  setup_webserver.sh   Install Apache, open firewall, deploy site
  backup.sh            Backup with 7-day retention
  healthcheck.sh       Service, HTTP and disk check
```

## Run
```bash
sudo ./scripts/setup_webserver.sh
./scripts/healthcheck.sh
```
Backup with cron (as root): `0 2 * * * /full/path/to/scripts/backup.sh`

## Content rules
- Information only: no patient data, testimonials or claims of cures.
- Doctors should check NMC and state medical council rules on websites before going live.

## Roadmap
1. Static site on Apache (this version)
2. HTTPS with Let's Encrypt, SSH hardening, fail2ban
3. Appointment-request backend (Python + database) behind Apache

## Screenshots
![Website](screenshots/01-website.png)
![VS Code over SSH](screenshots/02-vscode-ssh.png)
![Setup script](screenshots/03-setup-script.png)
![Health check OK and DOWN](screenshots/04-healthcheck-ok-and-down.png)
![Backup](screenshots/05-backup.png)

## Problems I faced and how I fixed them
| Problem | Cause | Fix |
|---|---|---|
| `git clone` asked for a username | The repo was private | Made it public, since it holds no secrets |
| `-bash: etc: Is a directory` | A space instead of `/` in the path | Retyped the path correctly |
| Page did not change after editing | I edited `config.example.js`, but the page loads `config.js` | Edited the right file |
| `Connection refused` on SSH | The VirtualBox port forwarding rule was missing | Added it and checked with `netstat` |
| `chmod: cannot access '*.tar.gz'` | After locking the folder, my shell could not expand `*` | Used `sudo find ... -exec chmod` |
| Backups readable by every user | Default file permissions | Added `umask 077` to the script |

## What I learned
- Managing Apache with `systemctl`, and opening ports with `firewall-cmd`
- Why SELinux contexts matter (`restorecon`) and how file permissions work
- Writing a Bash script with `set -euo pipefail`, and what exit codes mean
- Scheduling with cron, and testing a backup by restoring it
- Logging in with SSH as a normal user and using `sudo`
- Keeping private settings out of Git (`.gitignore`)
