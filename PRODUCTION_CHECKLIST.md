# Production Deployment Checklist

## Pre-Deployment

### 1. Environment Configuration
- [ ] Set `DEBUG=False` in `.env`
- [ ] Generate strong `SECRET_KEY` (50+ characters)
- [ ] Configure `ALLOWED_HOSTS` with your domain
- [ ] Set up PostgreSQL production database
- [ ] Configure Redis for Celery
- [ ] Set up email SMTP credentials
- [ ] Get Pesapal production API keys
- [ ] Set `PESAPAL_ENVIRONMENT=live`

### 2. Database Setup
```bash
# Create production database
sudo -u postgres psql
CREATE DATABASE grants_db_prod;
CREATE USER grants_prod WITH PASSWORD 'strong_password_here';
ALTER ROLE grants_prod SET client_encoding TO 'utf8';
ALTER ROLE grants_prod SET default_transaction_isolation TO 'read committed';
ALTER ROLE grants_prod SET timezone TO 'UTC';
GRANT ALL PRIVILEGES ON DATABASE grants_db_prod TO grants_prod;
\q
```

### 3. Run Migrations
```bash
source venv/bin/activate
python manage.py migrate
python manage.py createsuperuser
python manage.py seed_grants
python manage.py collectstatic --noinput
```

### 4. System Services Setup
```bash
# Copy service files
sudo cp grants.service /etc/systemd/system/
sudo cp celery_worker.service /etc/systemd/system/
sudo cp celery_beat.service /etc/systemd/system/

# Enable and start services
sudo systemctl daemon-reload
sudo systemctl enable grants
sudo systemctl enable celery_worker
sudo systemctl enable celery_beat

sudo systemctl start grants
sudo systemctl start celery_worker
sudo systemctl start celery_beat

# Check status
sudo systemctl status grants
sudo systemctl status celery_worker
sudo systemctl status celery_beat
```

### 5. Nginx Setup
```bash
# Install Nginx
sudo apt-get install nginx

# Copy configuration
sudo cp nginx_config.conf /etc/nginx/sites-available/grants

# Update paths in the file
sudo nano /etc/nginx/sites-available/grants
# Change: yourdomain.com to your actual domain
# Change: /home/abel/Desktop/My Projects/Grants to your actual path

# Enable site
sudo ln -s /etc/nginx/sites-available/grants /etc/nginx/sites-enabled/

# Test configuration
sudo nginx -t

# Restart Nginx
sudo systemctl restart nginx
```

### 6. SSL Certificate (Let's Encrypt)
```bash
# Install Certbot
sudo apt-get install certbot python3-certbot-nginx

# Get certificate
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com

# Auto-renewal is set up automatically
# Test renewal
sudo certbot renew --dry-run
```

### 7. Firewall Configuration
```bash
# Allow HTTP and HTTPS
sudo ufw allow 'Nginx Full'
sudo ufw allow OpenSSH
sudo ufw enable
```

## Post-Deployment

### 8. Monitoring Setup
- [ ] Set up log rotation for Django logs
- [ ] Monitor Gunicorn logs: `tail -f logs/gunicorn_error.log`
- [ ] Monitor Celery logs: `tail -f logs/celery_worker.log`
- [ ] Set up uptime monitoring (e.g., UptimeRobot)
- [ ] Configure error tracking (e.g., Sentry)

### 9. Backup Strategy
```bash
# Database backup script
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
pg_dump -U grants_prod grants_db_prod > backups/db_$DATE.sql
# Keep only last 30 days
find backups/ -name "db_*.sql" -mtime +30 -delete
```

- [ ] Set up automated daily database backups
- [ ] Set up media files backup
- [ ] Test restore procedure

### 10. Performance Optimization
- [ ] Enable Nginx gzip compression
- [ ] Configure browser caching
- [ ] Set up CDN for static files (optional)
- [ ] Enable database connection pooling
- [ ] Configure Redis caching

### 11. Security Hardening
- [ ] Change default PostgreSQL port
- [ ] Disable root SSH login
- [ ] Set up fail2ban
- [ ] Regular security updates: `sudo apt-get update && sudo apt-get upgrade`
- [ ] Review Django security checklist: `python manage.py check --deploy`

### 12. Testing
- [ ] Test user registration
- [ ] Test subscription payment flow
- [ ] Test Pesapal M-Pesa payment
- [ ] Test email notifications
- [ ] Test grant search and filtering
- [ ] Test admin panel functionality
- [ ] Test on mobile devices
- [ ] Load testing (optional)

## Production URLs

- **Website**: https://yourdomain.com
- **Admin Panel**: https://yourdomain.com/admin/
- **API** (if enabled): https://yourdomain.com/api/

## Maintenance Commands

```bash
# Restart services
sudo systemctl restart grants
sudo systemctl restart celery_worker
sudo systemctl restart celery_beat
sudo systemctl restart nginx

# View logs
sudo journalctl -u grants -f
sudo journalctl -u celery_worker -f
tail -f logs/django.log

# Update code
git pull origin main
source venv/bin/activate
pip install -r requirements.txt
python manage.py migrate
python manage.py collectstatic --noinput
sudo systemctl restart grants
```

## Monitoring Checklist

Daily:
- [ ] Check error logs
- [ ] Monitor payment transactions
- [ ] Review new user registrations

Weekly:
- [ ] Database backup verification
- [ ] Review analytics
- [ ] Check disk space
- [ ] Review security logs

Monthly:
- [ ] Update dependencies
- [ ] Review and archive old grants
- [ ] Analyze subscriber trends
- [ ] Performance optimization review

## Emergency Contacts

- **Hosting Provider**: [Provider support]
- **Domain Registrar**: [Registrar support]
- **Pesapal Support**: support@pesapal.com
- **Database Admin**: [Your contact]

## Rollback Procedure

If deployment fails:
```bash
# Stop services
sudo systemctl stop grants
sudo systemctl stop celery_worker
sudo systemctl stop celery_beat

# Restore database backup
psql -U grants_prod grants_db_prod < backups/db_YYYYMMDD_HHMMSS.sql

# Revert code
git checkout previous_stable_tag

# Restart services
sudo systemctl start grants
sudo systemctl start celery_worker
sudo systemctl start celery_beat
```

## Success Criteria

✅ Website loads without errors
✅ Admin panel accessible and functional
✅ Users can register and login
✅ Subscription payments work (test with small amount)
✅ Email notifications sending
✅ Grants display correctly
✅ Search and filters working
✅ SSL certificate valid
✅ All services running
✅ Logs show no critical errors
