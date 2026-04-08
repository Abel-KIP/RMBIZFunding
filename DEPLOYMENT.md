# Deployment Guide - RM Business Funding Solutions

## Quick Start (Development)

```bash
# 1. Install dependencies
pip install -r requirements.txt

# 2. Setup environment
cp .env.example .env
# Edit .env with your settings

# 3. Create database
sudo -u postgres createdb grants_db

# 4. Run migrations
python manage.py migrate

# 5. Create superuser
python manage.py createsuperuser

# 6. Seed sample data (optional)
python manage.py seed_data

# 7. Run server
python manage.py runserver
```

## Production Deployment

### 1. Server Setup (Ubuntu 20.04+)

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install dependencies
sudo apt install python3-pip python3-venv postgresql postgresql-contrib nginx redis-server -y

# Create application user
sudo useradd -m -s /bin/bash grants
sudo su - grants
```

### 2. Application Setup

```bash
# Clone/upload project
cd /home/grants
# Upload your project files here

# Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt
pip install gunicorn
```

### 3. Database Configuration

```bash
# Create PostgreSQL database
sudo -u postgres psql
CREATE DATABASE grants_db;
CREATE USER grants_user WITH PASSWORD 'secure_password';
ALTER ROLE grants_user SET client_encoding TO 'utf8';
ALTER ROLE grants_user SET default_transaction_isolation TO 'read committed';
ALTER ROLE grants_user SET timezone TO 'UTC';
GRANT ALL PRIVILEGES ON DATABASE grants_db TO grants_user;
\q
```

### 4. Environment Configuration

```bash
# Create production .env
nano .env
```

Add:
```
SECRET_KEY=your-very-secure-secret-key-here
DEBUG=False
ALLOWED_HOSTS=yourdomain.com,www.yourdomain.com

DATABASE_NAME=grants_db
DATABASE_USER=grants_user
DATABASE_PASSWORD=secure_password
DATABASE_HOST=localhost
DATABASE_PORT=5432

# Add payment credentials
STRIPE_PUBLIC_KEY=pk_live_...
STRIPE_SECRET_KEY=sk_live_...
MPESA_CONSUMER_KEY=...
MPESA_CONSUMER_SECRET=...

# Email settings
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USE_TLS=True
EMAIL_HOST_USER=your-email@gmail.com
EMAIL_HOST_PASSWORD=your-app-password

REDIS_URL=redis://localhost:6379/0
SITE_URL=https://yourdomain.com
```

### 5. Django Setup

```bash
# Run migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Collect static files
python manage.py collectstatic --noinput
```

### 6. Gunicorn Configuration

Create `/home/grants/gunicorn_config.py`:
```python
bind = "127.0.0.1:8000"
workers = 3
worker_class = "sync"
timeout = 120
accesslog = "/home/grants/logs/gunicorn_access.log"
errorlog = "/home/grants/logs/gunicorn_error.log"
loglevel = "info"
```

Create log directory:
```bash
mkdir -p /home/grants/logs
```

### 7. Systemd Service

Create `/etc/systemd/system/grants.service`:
```ini
[Unit]
Description=Grants Platform Gunicorn
After=network.target

[Service]
User=grants
Group=grants
WorkingDirectory=/home/grants/Grants
Environment="PATH=/home/grants/venv/bin"
ExecStart=/home/grants/venv/bin/gunicorn config.wsgi:application -c /home/grants/gunicorn_config.py

[Install]
WantedBy=multi-user.target
```

Enable and start:
```bash
sudo systemctl daemon-reload
sudo systemctl enable grants
sudo systemctl start grants
sudo systemctl status grants
```

### 8. Celery Services

Create `/etc/systemd/system/celery-worker.service`:
```ini
[Unit]
Description=Celery Worker
After=network.target

[Service]
Type=forking
User=grants
Group=grants
WorkingDirectory=/home/grants/Grants
Environment="PATH=/home/grants/venv/bin"
ExecStart=/home/grants/venv/bin/celery -A config worker -l info --detach

[Install]
WantedBy=multi-user.target
```

Create `/etc/systemd/system/celery-beat.service`:
```ini
[Unit]
Description=Celery Beat
After=network.target

[Service]
Type=simple
User=grants
Group=grants
WorkingDirectory=/home/grants/Grants
Environment="PATH=/home/grants/venv/bin"
ExecStart=/home/grants/venv/bin/celery -A config beat -l info

[Install]
WantedBy=multi-user.target
```

Enable services:
```bash
sudo systemctl enable celery-worker celery-beat
sudo systemctl start celery-worker celery-beat
```

### 9. Nginx Configuration

Create `/etc/nginx/sites-available/grants`:
```nginx
server {
    listen 80;
    server_name yourdomain.com www.yourdomain.com;

    client_max_body_size 20M;

    location /static/ {
        alias /home/grants/Grants/staticfiles/;
        expires 30d;
        add_header Cache-Control "public, immutable";
    }

    location /media/ {
        alias /home/grants/Grants/media/;
        expires 7d;
    }

    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_redirect off;
    }
}
```

Enable site:
```bash
sudo ln -s /etc/nginx/sites-available/grants /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

### 10. SSL Certificate (Let's Encrypt)

```bash
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
```

### 11. Firewall

```bash
sudo ufw allow 'Nginx Full'
sudo ufw allow OpenSSH
sudo ufw enable
```

## Monitoring & Maintenance

### Check Service Status
```bash
sudo systemctl status grants
sudo systemctl status celery-worker
sudo systemctl status celery-beat
sudo systemctl status nginx
```

### View Logs
```bash
# Application logs
tail -f /home/grants/logs/gunicorn_error.log

# Nginx logs
tail -f /var/log/nginx/error.log

# Django logs
tail -f /home/grants/Grants/logs/django.log
```

### Database Backup
```bash
# Create backup script
nano /home/grants/backup.sh
```

Add:
```bash
#!/bin/bash
BACKUP_DIR="/home/grants/backups"
DATE=$(date +%Y%m%d_%H%M%S)
mkdir -p $BACKUP_DIR
pg_dump -U grants_user grants_db > $BACKUP_DIR/grants_db_$DATE.sql
find $BACKUP_DIR -name "*.sql" -mtime +7 -delete
```

Make executable and add to cron:
```bash
chmod +x /home/grants/backup.sh
crontab -e
# Add: 0 2 * * * /home/grants/backup.sh
```

### Update Application
```bash
cd /home/grants/Grants
git pull  # or upload new files
source venv/bin/activate
pip install -r requirements.txt
python manage.py migrate
python manage.py collectstatic --noinput
sudo systemctl restart grants
sudo systemctl restart celery-worker celery-beat
```

## Performance Optimization

### PostgreSQL Tuning
Edit `/etc/postgresql/*/main/postgresql.conf`:
```
shared_buffers = 256MB
effective_cache_size = 1GB
maintenance_work_mem = 64MB
checkpoint_completion_target = 0.9
wal_buffers = 16MB
default_statistics_target = 100
random_page_cost = 1.1
effective_io_concurrency = 200
work_mem = 4MB
min_wal_size = 1GB
max_wal_size = 4GB
```

### Redis Configuration
Edit `/etc/redis/redis.conf`:
```
maxmemory 256mb
maxmemory-policy allkeys-lru
```

## Troubleshooting

### Application won't start
```bash
# Check logs
journalctl -u grants -n 50

# Test manually
cd /home/grants/Grants
source venv/bin/activate
gunicorn config.wsgi:application --bind 127.0.0.1:8000
```

### Static files not loading
```bash
python manage.py collectstatic --noinput
sudo chown -R grants:grants /home/grants/Grants/staticfiles
```

### Database connection issues
```bash
# Test connection
psql -U grants_user -d grants_db -h localhost
```

## Security Checklist

- [ ] DEBUG=False in production
- [ ] Strong SECRET_KEY
- [ ] HTTPS enabled
- [ ] Firewall configured
- [ ] Database password secured
- [ ] Regular backups enabled
- [ ] Log monitoring setup
- [ ] Rate limiting configured
- [ ] CSRF protection enabled
- [ ] XSS protection enabled

## Support

For issues, contact: info@rmfunding.com
