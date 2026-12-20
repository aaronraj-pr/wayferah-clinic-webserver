# Way Ferah: Linux Web Server for a Doctor's Home Clinic

A small clinic website hosted on **Rocky Linux** with **Apache**, firewalld, SELinux, scripted deployment, backups and a health check.

> Status: *(update)* tested on Rocky Linux ___ on Oracle VirtualBox/Cloud on ___.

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

## Problems I faced and how I fixed them
*(Write your own.)*

## What I learned
*(Write in your own words.)*
