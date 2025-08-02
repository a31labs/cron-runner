# Cron Runner

A lightweight Docker container for running scheduled scripts with cron. Perfect for automation tasks,
periodic maintenance, data processing, and any recurring jobs you need to execute on a schedule.

## Features

- 😎 **Easy Deployment of Scripts**: Create python, node, bash and other scripts in scripts/.../ folder
- 🕐 **Multiple Schedule Types**: Minutely, hourly, daily, weekly, and monthly execution
- 🐳 **Docker Ready**: Easy deployment with Docker Compose
- 📝 **Comprehensive Logging**: Separate log files for each schedule type
- 🔧 **Multi-Language Support**: Run Bash, Python, Node.js scripts and more
- 🚀 **Setup Scripts**: One-time initialization scripts support
- 📊 **Real-time Monitoring**: Live log tailing in container output

## Quick Start

1. **Clone the repository**

   ```bash
   git clone https://github.com/a31labs/cron-runner.git
   cd cron-runner
   ```

2. **Add your scripts**

   ```bash
   # Add scripts to appropriate directories
   cp your-script.sh scripts/daily/
   cp backup.py scripts/weekly/
   ```

3. **Start the container**

   ```bash
   docker-compose up -d --build
   ```

4. **Monitor logs**

   ```bash
   docker logs -f cron-runner
   # or check specific log files
   tail -f logs/daily.log
   ```

## Usage

### Adding Scripts

Simply place executable scripts in the appropriate `scripts/` subdirectory:

- **Bash scripts**: Make sure they have `#!/bin/bash` shebang and are executable
- **Python scripts**: Use `#!/usr/bin/env python3` shebang
- **Node.js scripts**: Use `#!/usr/bin/env node` shebang
- **Any executable**: As long as it's executable and has proper shebang

Example bash script (`scripts/daily/backup.sh`):

```bash
#!/bin/bash
echo "Starting backup at $(date)"
# Your backup logic here
echo "Backup completed at $(date)"
```

Example Python script (`scripts/hourly/health_check.py`):

```python
#!/usr/bin/env python3
import requests
from datetime import datetime

print(f"Health check at {datetime.now()}")
# Your health check logic here
```

### Schedule Overview

| Directory   | Schedule                 | Cron Expression | Description         |
| ----------- | ------------------------ | --------------- | ------------------- |
| `minutely/` | Every minute             | `* * * * *`     | Testing, monitoring |
| `hourly/`   | Every hour               | `0 * * * *`     | Frequent tasks      |
| `daily/`    | Daily at midnight        | `0 0 * * *`     | Daily maintenance   |
| `weekly/`   | Sunday at midnight       | `0 0 * * 0`     | Weekly reports      |
| `monthly/`  | 1st of month at midnight | `0 0 1 * *`     | Monthly tasks       |

### One-time Setup Scripts

Place scripts in `setup-once/` directory to run them only when the container starts:

```bash
# scripts that run once on container startup
setup-once/
├── install-dependencies.sh
└── initialize-database.py
```

### Logs

Each schedule type has its own log file in the `logs/` directory:

- `logs/minutely.log` - Output from minutely scripts
- `logs/hourly.log` - Output from hourly scripts  
- `logs/daily.log` - Output from daily scripts
- `logs/weekly.log` - Output from weekly scripts
- `logs/monthly.log` - Output from monthly scripts

## Configuration

### Custom Cron Schedule

Edit `crontab.txt` to customize the schedule:

```bash
# Format: minute hour day month weekday user command
* * * * * root bash /runner.sh /scripts/minutely >> /logs/minutely.log 2>&1
0 */6 * * * root bash /runner.sh /scripts/hourly >> /logs/hourly.log 2>&1
```

### Environment Variables

Mount environment files or pass variables through Docker Compose:

```yaml
services:
  cron-runner:
    build: .
    environment:
      - DATABASE_URL=postgresql://user:pass@host:5432/db
      - API_KEY=your-secret-key
    env_file:
      - .env
```

### Volume Mounts

The default `docker-compose.yml` mounts:

```yaml
volumes:
  - ./scripts:/scripts           # Your scripts
  - ./logs:/logs                 # Log output
  - ./setup-once:/setup-once:ro  # Setup scripts (read-only)
```

## Examples

### Database Backup Script

`scripts/daily/backup-database.sh`:

```bash
#!/bin/bash
DATE=$(date +%Y%m%d)
pg_dump $DATABASE_URL > /backups/db_backup_$DATE.sql
echo "Database backup completed: db_backup_$DATE.sql"
```

### API Health Check

`scripts/minutely/health-check.py`:

```python
#!/usr/bin/env python3
import requests
import os

url = os.environ.get('HEALTH_CHECK_URL', 'http://localhost:8000/health')
try:
    response = requests.get(url, timeout=30)
    if response.status_code == 200:
        print("✅ Health check passed")
    else:
        print(f"❌ Health check failed: {response.status_code}")
except Exception as e:
    print(f"❌ Health check error: {e}")
```

### Log Cleanup

`scripts/weekly/cleanup-logs.sh`:

```bash
#!/bin/bash
# Clean up logs older than 30 days
find /var/log -name "*.log" -mtime +30 -delete
echo "Log cleanup completed"
```

## Troubleshooting

### Scripts Not Running

1. **Check script permissions**:

   ```bash
   chmod +x scripts/daily/your-script.sh
   ```

2. **Verify shebang line**:

   ```bash
   head -1 scripts/daily/your-script.sh
   # Should output: #!/bin/bash
   ```

3. **Check container logs**:

   ```bash
   docker logs cron-runner
   ```

### Line Ending Issues

If you see `bad interpreter: No such file or directory`, `/usr/bin/env: 'python3\r': No such file or directory,
or there are no scripts executed at all, convert line endings:

```bash
# Convert Windows line endings to Unix
dos2unix crontab.txt
dos2unix scripts/**/*
sed -i 's/\r$//' scripts/daily/your-script.sh
```

### Debugging

Enable more verbose logging by modifying `runner.sh`:

```bash
#!/bin/bash
FOLDER=$1
echo "Running scripts in $FOLDER at $(date)"
for script in $FOLDER/*; do
  if [ -x "$script" ]; then
    echo "Executing: $script"
    "$script" "$FOLDER"
    echo "Exit code: $?"
  else
    echo "Skipping non-executable: $script"
  fi
done
```

## License

MIT License - see LICENSE file for details