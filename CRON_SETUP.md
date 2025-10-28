# Automated Daily Remarks Conversion

This document explains how to set up automated daily conversion of ReMarkable documents to markdown and PDF using cron.

## Schedule

The cron job is configured to run daily at **10:00 AM IST** (4:30 AM UTC).

## Setup Instructions

### 1. Make sure Docker is running

The cron job requires Docker Desktop (or Docker daemon) to be running on your system.

### 2. Add the cron job

Open your crontab for editing:

```bash
crontab -e
```

Add the following line to run the conversion daily at 10 AM IST:

```cron
# Run remarks converter daily at 10 AM IST (4:30 AM UTC)
30 4 * * * /Users/parashuram/claude/remarks-fork/run-remarks-cron.sh
```

Save and exit the editor.

### 3. Verify the cron job

Check that the cron job was added successfully:

```bash
crontab -l
```

### 4. Monitor the logs

The script logs all runs to:

```
~/claude/remarkable-output/remarks-cron.log
```

You can view recent activity with:

```bash
tail -f ~/claude/remarkable-output/remarks-cron.log
```

## Manual Testing

To test the script manually without waiting for the scheduled time:

```bash
cd /Users/parashuram/claude/remarks-fork
./run-remarks-cron.sh
```

## Troubleshooting

### Cron job not running

1. Check that Docker Desktop is set to start automatically at login
2. Verify the script path in your crontab is correct
3. Check the log file for error messages

### Permission issues

If you encounter permission errors, ensure the script is executable:

```bash
chmod +x /Users/parashuram/claude/remarks-fork/run-remarks-cron.sh
```

### Path issues

Cron runs with a minimal environment. If you encounter "command not found" errors, you may need to add full paths to `docker-compose` in the script.

## Disabling the Cron Job

To disable the automated conversion:

```bash
crontab -e
```

Comment out or delete the remarks converter line, then save and exit.
