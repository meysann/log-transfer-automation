# Log Transfer Automation

This script automatically transfers archived `.zip` log files from a source server to a backup server. To prevent disk usage from growing indefinitely, the script keeps only the latest **three** log archives on the source machine and transfers the rest.

## Purpose
- Reduce disk usage on the source server
- Maintain a minimal local backup (3 files)
- Automatically archive older logs off-server

## How It Works
1. List all `.zip` files sorted by newest first.
2. Keep the latest 3 files on the source.
3. Transfer older files to the remote server using `rsync`.
4. Delete transferred files locally.

## Scheduling Example (Cron)
0 2 * * * /usr/local/bin/transfer_logs.sh >> /var/log/transfer_logs.log 2>&1


## Requirements
- `rsync` installed
- SSH key-based authentication between servers
