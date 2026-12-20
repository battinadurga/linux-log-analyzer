# Automated Linux Log Analyzer

A Bash-based project that automatically analyzes application log files on Linux, counts `ERROR`, `WARNING` and `INFO` messages, and generates text reports. It runs on a schedule using Cron.

## Features

- Detects `ERROR` messages in the log file
- Detects `WARNING` messages in the log file
- Counts `INFO` messages
- Generates a summary analysis report with the date and time of each run
- Creates separate error and warning reports
- Checks that the log file exists before analyzing it
- Runs automatically every 5 minutes using Cron

## Technologies Used

- Linux (Amazon Linux 2023)
- Bash scripting
- grep
- Cron

## Project Structure

```
linux-log-analyzer/
├── log-analyzer.sh     # Counts ERROR / WARNING / INFO and writes the summary report
├── monitor.sh          # Main script: runs the analyzer and creates error and warning reports
├── logs/
│   └── application.log # Sample application log that is analyzed
└── reports/
    ├── analysis-report.txt   # Summary counts with date
    ├── error-report.txt      # All ERROR lines
    └── warning-report.txt    # All WARNING lines
```

## How It Works

1. `monitor.sh` is the entry point. It starts `log-analyzer.sh`.
2. `log-analyzer.sh` checks that `logs/application.log` exists, then uses `grep -c` to count ERROR, WARNING and INFO lines and saves them in `reports/analysis-report.txt`.
3. `monitor.sh` then uses `grep` to copy all ERROR lines into `reports/error-report.txt` and all WARNING lines into `reports/warning-report.txt`.

## How to Run

```bash
git clone https://github.com/battinadurga/linux-log-analyzer.git
cd linux-log-analyzer
chmod +x monitor.sh log-analyzer.sh
./monitor.sh
```

## Sample Log (`logs/application.log`)

```
INFO: Application started
INFO: User logged in
WARNING: High memory usage
ERROR: Database connection failed
INFO: Application running
ERROR: File not found
WARNING: Disk space getting low
INFO: Application stopped
```

## Sample Output

**`reports/analysis-report.txt`**

```
Linux Log Analyzer Report
------------------------
Date: Fri Dec 18 10:50:01 UTC 2026
Total Errors: 2
Total Warnings: 2
Total Info: 4
```

**`reports/error-report.txt`**

```
ERROR: Database connection failed
ERROR: File not found
```

**`reports/warning-report.txt`**

```
WARNING: High memory usage
WARNING: Disk space getting low
```

## Automation with Cron

Install and start Cron on Amazon Linux 2023 (if it is not already running):

```bash
sudo dnf install cronie -y
sudo systemctl enable --now crond
```

Open the crontab:

```bash
crontab -e
```

Add this line to run the monitor every 5 minutes. The scripts use relative paths, so the command first moves into the project folder (change the path to where you cloned the project):

```
*/5 * * * * cd /home/ec2-user/linux-log-analyzer && ./monitor.sh
```

Check that the job is saved:

```bash
crontab -l
```

## What I Learned

- Writing Bash scripts that use variables, conditions and command substitution
- Searching and counting patterns in log files with `grep`
- Redirecting output into report files
- Scheduling recurring jobs with Cron on an AWS EC2 Linux server

## Author

**Durga Prasad B**
GitHub: [battinadurga](https://github.com/battinadurga)
